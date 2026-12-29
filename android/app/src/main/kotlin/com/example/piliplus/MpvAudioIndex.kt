package com.maxzrb.piliexo

import java.nio.ByteBuffer
import kotlin.math.roundToLong
import okio.Buffer

/** 独立音轨不在 mpv 主解封装器的缓存统计中。只查看已收到的 DASH 头，不另发请求。 */
internal class MpvAudioIndex {
    private var header: Buffer? = Buffer()
    private var consumed = 0L
    private var offsets = LongArray(0)
    private var times = LongArray(0)

    val collecting get() = header != null
    val ready get() = offsets.isNotEmpty()

    fun append(src: ByteBuffer, start: Int, count: Int, position: Long, length: Long) {
        val data = header ?: return
        // 非连续头、无索引文件或超大头继续使用原网络超时。
        if (position != consumed + data.size || position + count > 1024 * 1024) {
            header = null
            return
        }
        val part = src.duplicate()
        part.position(start)
        part.limit(start + count)
        data.write(part)
        while (data.size >= 8) {
            val size = data.getInt(0).toLong() and 0xffffffffL
            if (size < 8 || size > 1024 * 1024) {
                header = null
                return
            }
            val type = data.getInt(4)
            if (type == 0x6d6f6f66 || type == 0x6d646174) { // moof 或 mdat
                header = null
                return
            }
            if (data.size < size) return
            consumed += size
            if (type == 0x73696478) { // sidx
                header = null
                data.skip(8)
                parse(data, size, length)
                return
            }
            data.skip(size)
        }
    }

    private fun Buffer.getInt(at: Long): Int {
        var value = 0
        for (i in 0..3) value = (value shl 8) or (this[at + i].toInt() and 255)
        return value
    }

    private fun parse(data: Buffer, size: Long, length: Long) {
        if (size < 32) return
        val version = data.readByte().toInt()
        if (version !in 0..1 || version == 1 && size < 40) return
        data.skip(7)
        val scale = data.readInt().toLong() and 0xffffffffL
        if (scale == 0L) return
        // 文件内分段从媒体起点累计。首段偏移相对于 sidx 结尾。
        data.skip(if (version == 0) 4 else 8)
        val first = if (version == 0) data.readInt().toLong() and 0xffffffffL else data.readLong()
        if (first < 0 || first > length - consumed) return
        data.skip(2)
        val entries = data.readShort().toInt() and 0xffff
        if (entries == 0 || size != 32L + version * 8 + entries * 12) return
        val bytes = LongArray(entries + 1)
        val ms = LongArray(entries + 1)
        bytes[0] = consumed + first
        var ticks = 0L
        for (i in 1..entries) {
            val span = data.readInt()
            val duration = data.readInt().toLong() and 0xffffffffL
            data.skip(4)
            // 高位为 1 表示子索引，不能按媒体片段推算。
            if (span <= 0 || span > length - bytes[i - 1] || duration == 0L) return
            bytes[i] = bytes[i - 1] + span
            ticks += duration
            ms[i] = ticks * 1000 / scale
        }
        offsets = bytes
        times = ms
    }

    /** 限制误差在单个分片内，避免整条可变码率音轨按平均码率换算产生累积偏差。 */
    fun bufferedUntilMs(position: Long): Long? {
        if (offsets.isEmpty() || position !in offsets.first()..offsets.last()) return null
        val index = offsets.binarySearch(position)
        if (index >= 0) return times[index]
        val next = index.inv()
        val prev = next - 1
        val ratio = (position - offsets[prev]).toDouble() / (offsets[next] - offsets[prev])
        return times[prev] + ((times[next] - times[prev]) * ratio).toLong()
    }
}

/** 复用播放中的时钟采样，按实际可播放的墙钟时间给续传留出余量。 */
internal fun audioReadTimeoutMs(waitedMs: Long, remainingMs: Long, speed: Double): Long {
    if (speed <= 0 || !speed.isFinite()) return 5000
    val available = waitedMs + remainingMs.coerceAtLeast(0) / speed
    // 留出至少 1.5 秒给备用连接和取址。短暂抖动不切换，最迟仍由 OkHttp 在 5 秒超时。
    return minOf(available * 0.6, available - 1500).roundToLong().coerceIn(750, 5000)
}
