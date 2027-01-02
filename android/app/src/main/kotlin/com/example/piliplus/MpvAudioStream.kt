package com.maxzrb.piliexo

import java.io.IOException
import java.nio.ByteBuffer
import java.util.concurrent.CompletableFuture
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.TimeUnit
import java.util.concurrent.locks.ReentrantLock
import kotlin.concurrent.withLock
import okhttp3.Call
import okhttp3.HttpUrl.Companion.toHttpUrl
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.Response

/** 同一音轨重新打开或跳转时共用已验证的文件长度、可用节点和刷新请求。 */
internal class MpvAudioTrack(
    urls: List<String>,
    val client: () -> OkHttpClient,
    val userAgent: String,
    val referer: String,
    private val refresh: ((List<String>) -> Unit) -> Unit,
) {
    class Nodes(urls: List<String>) {
        val urls = urls.distinct()
        @Volatile var preferred = this.urls.first()
    }

    @Volatile var nodes = Nodes(urls)
        private set
    @Volatile var length = -1L
        private set
    private val lock = ReentrantLock()
    private val changed = lock.newCondition()
    private val readers = mutableSetOf<MpvAudioStream>()
    private var pending: Any? = null
    private var closed = false
    private var failedAt: Long? = null

    fun createReader(): MpvAudioStream? = lock.withLock {
        if (closed) null else MpvAudioStream(this).also { readers.add(it) }
    }

    fun release(reader: MpvAudioStream) = lock.withLock {
        readers.remove(reader)
        changed.signalAll()
    }

    fun checkReads(audioMs: Long, speed: Double) = lock.withLock {
        readers.forEach { it.checkRead(audioMs, speed) }
    }

    fun close() {
        val active = lock.withLock {
            closed = true
            pending = null
            changed.signalAll()
            readers.toList()
        }
        active.forEach { it.cancel() }
    }

    fun acceptLength(value: Long): Boolean = lock.withLock {
        if (length < 0 && value > 0) length = value
        value > 0 && value == length
    }

    fun markFailed(current: Nodes) = lock.withLock {
        if (nodes === current) failedAt = System.nanoTime()
    }

    /** 仅解封装线程等待，释放、取消、超时均能退出。过期回复不能覆盖下一轮。 */
    fun renew(previous: Nodes, reader: MpvAudioStream): Nodes? = lock.withLock {
        if (closed || reader.cancelled) return null
        if (nodes !== previous) return nodes
        if (pending == null) {
            val last = failedAt
            if (last != null && System.nanoTime() - last < TimeUnit.SECONDS.toNanos(10)) return null
            val token = Any()
            pending = token
            refresh { urls ->
                lock.withLock {
                    if (pending === token) {
                        if (urls.isNotEmpty()) nodes = Nodes(urls)
                        failedAt = if (urls.isEmpty()) System.nanoTime() else null
                        pending = null
                        changed.signalAll()
                    }
                }
            }
        }
        var remaining = TimeUnit.SECONDS.toNanos(10)
        while (pending != null && nodes === previous && !closed && !reader.cancelled) {
            if (remaining <= 0) {
                pending = null
                failedAt = System.nanoTime()
                changed.signalAll()
                break
            }
            remaining = changed.awaitNanos(remaining)
        }
        nodes.takeIf { it !== previous && !closed && !reader.cancelled }
    }
}

// 每次重连按实际节点选择范围，换源到普通 CDN 时仍沿用开放式请求。
internal fun mpvAudioRange(host: String, position: Long, length: Long): String {
    if (host != "upos-hz-mirrorakam.akamaized.net") return "bytes=$position-"
    val limit = position + 4L * 1024 * 1024 - 1
    val last = if (length > 0) minOf(limit, length - 1) else limit
    return "bytes=$position-$last"
}

/** libmpv 只读流。除 cancel 外，以下回调由 mpv 串行调用。 */
internal class MpvAudioStream(private val track: MpvAudioTrack) {
    companion object {
        private val contentRange = Regex("bytes (\\d+)-(\\d+)/(\\d+)")
        val tracks = ConcurrentHashMap<String, MpvAudioTrack>()

        @JvmStatic external fun install(handle: Long): Boolean
        @JvmStatic fun open(uri: String): MpvAudioStream? = tracks[uri]?.createReader()
    }

    private val index = MpvAudioIndex()
    @Volatile private var waitingSince = 0L
    private var position = 0L
    private var end = -1L
    private var response: Response? = null
    private var current = track.nodes
    private var selected: String? = null
    private var exhausted = false
    @Volatile private var call: Call? = null
    @Volatile var cancelled = false
        private set

    fun cancel() {
        cancelled = true
        call?.cancel()
        track.release(this)
    }

    fun close() {
        cancel()
        disconnect()
    }

    private fun disconnect() {
        response?.close()
        response = null
        call = null
    }

    fun seek(offset: Long): Long {
        if (cancelled || offset < 0 || (track.length >= 0 && offset > track.length)) return -20
        // mpv 打开时会先试探 seek(0)，不发起第二条请求。
        if (position != offset) {
            // 跳转时不等 OkHttp 排空旧响应体。
            if (position <= end) call?.cancel()
            disconnect()
            position = offset
            candidates = null
            renewed = false
            exhausted = false
        }
        return position
    }

    fun size(): Long {
        if (track.length < 0 && !connect()) return -18
        return track.length
    }

    // 只对已正常供数的响应提前超时。首次连接、跳转后的首包及备用地址握手沿用原超时。
    fun checkRead(audioMs: Long, speed: Double) {
        val since = waitingSince
        if (since == 0L || cancelled || audioMs < 0) return
        val waited = TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - since)
        if (waited < 750) return
        val endMs = index.bufferedUntilMs(position) ?: return
        if (waited < audioReadTimeoutMs(waited, endMs - audioMs, speed)) return
        val active = call ?: return
        // 取消网络调用让原读循环按字节续传，不取消 mpv 读者。避免中断刚刚恢复的下一次读。
        CompletableFuture.runAsync {
            if (waitingSince == since && call === active && !cancelled) active.cancel()
        }
    }

    fun read(dst: ByteBuffer): Int {
        if (cancelled) return -1
        if (position == track.length || !dst.hasRemaining()) return 0
        while (!cancelled) {
            // 节点可能限制一次 Range 的长度，完整短段后可以沿用这个节点。
            if (position > end && response != null) disconnect()
            if (response == null && !connect()) return -1
            val limit = dst.limit()
            val start = dst.position()
            val count = try {
                dst.limit(start + minOf(dst.remaining().toLong(), end - position + 1).toInt())
                if (candidates == null && index.ready) waitingSince = System.nanoTime()
                response!!.body.source().read(dst)
            } catch (_: IOException) {
                -1
            } finally {
                waitingSince = 0L
                dst.limit(limit)
            }
            if (count > 0) {
                if (index.collecting) index.append(dst, start, count, position, track.length)
                position += count
                if (position == track.length) disconnect()
                if (candidates != null) {
                    current.preferred = selected!!
                    candidates = null
                    renewed = false
                }
                return count
            }
            // 读到声明结尾之前断开，只有已交付给 mpv 的字节才能计入续传位置。
            dst.position(start)
            disconnect()
            if (candidates == null) remainingNodes(selected)
        }
        return -1
    }

    private var candidates: Iterator<String>? = null
    private var renewed = false

    private fun remainingNodes(failed: String?) {
        current = track.nodes
        val order = linkedSetOf(current.preferred)
        order.addAll(current.urls)
        if (failed != null) order.remove(failed)
        candidates = order.iterator()
    }

    // 首次打开、seek 和中途短读共用候选序列；收到有效正文才算恢复。
    private fun connect(): Boolean {
        if (cancelled || exhausted) return false
        if (candidates == null) remainingNodes(null)
        while (!cancelled) {
            val next = candidates!!
            if (next.hasNext()) {
                if (openNode(next.next())) return true
                continue
            }
            if (renewed) {
                track.markFailed(current)
                break
            }
            current = track.renew(current, this) ?: break
            candidates = current.urls.iterator()
            renewed = true
        }
        exhausted = true
        return false
    }

    private fun openNode(url: String): Boolean {
        if (cancelled) return false
        selected = url
        try {
            val node = url.toHttpUrl()
            val request = Request.Builder().url(node)
                .header("User-Agent", track.userAgent)
                .header("Referer", track.referer)
                .header("Accept-Encoding", "identity")
                .header("Range", mpvAudioRange(node.host, position, track.length))
                .build()
            val active = track.client().newCall(request)
            call = active
            if (cancelled) {
                active.cancel()
                return false
            }
            val input = active.execute()
            response = input
            if (cancelled || !valid(input)) {
                disconnect()
                return false
            }
            return true
        } catch (_: IOException) {
            return false
        } catch (_: IllegalArgumentException) {
            // 无效地址只淘汰当前节点，不输出签名 URL。
            return false
        }
    }

    private fun valid(input: Response): Boolean {
        if (!input.header("Content-Encoding", "identity").equals("identity", true)) return false
        val type = input.header("Content-Type").orEmpty()
        if (type.startsWith("text/html", true) || type.startsWith("application/json", true)) return false
        val bytes = input.body.contentLength()
        if (input.code == 200 && position == 0L && track.acceptLength(bytes)) {
            end = bytes - 1
            return true
        }
        if (input.code != 206) return false
        val range = contentRange.matchEntire(input.header("Content-Range").orEmpty()) ?: return false
        val first = range.groupValues[1].toLongOrNull() ?: return false
        val last = range.groupValues[2].toLongOrNull() ?: return false
        val total = range.groupValues[3].toLongOrNull() ?: return false
        if (first != position || last < first || last >= total ||
            (bytes >= 0 && bytes != last - first + 1) || !track.acceptLength(total)) return false
        end = last
        return true
    }
}
