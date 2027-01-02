package com.maxzrb.piliexo

import android.os.Looper
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.StandardMethodCodec
import java.io.ByteArrayOutputStream
import java.io.File
import java.nio.ByteBuffer
import java.util.concurrent.CompletableFuture
import java.util.concurrent.CopyOnWriteArrayList
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicInteger
import mockwebserver3.Dispatcher
import mockwebserver3.MockResponse
import mockwebserver3.MockWebServer
import mockwebserver3.RecordedRequest
import mockwebserver3.SocketEffect
import okhttp3.OkHttpClient
import okio.Buffer
import org.junit.After
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config

@RunWith(RobolectricTestRunner::class)
@Config(manifest = Config.NONE)
class MpvAudioStreamTest {
    private val server = MockWebServer()
    private val client = OkHttpClient.Builder().retryOnConnectionFailure(false)
        .readTimeout(1, TimeUnit.SECONDS).build()
    private val events = CopyOnWriteArrayList<String>()
    private var sample = "0123456789ab".toByteArray()
    private var cutAt = 3

    @Test
    fun akamaiUsesBoundedRequestsIncludingSeekAndLastChunk() {
        val input = javaClass.getResourceAsStream("/fixtures/mpv-audio-range")!!
        val actual = input.bufferedReader().useLines { rows ->
            rows.map { row ->
                val (host, position, length) = row.split(' ')
                mpvAudioRange(host, position.toLong(), length.toLong())
            }.toList()
        }
        val ref = javaClass.getResourceAsStream("/ref/fate/mpv-audio-range")!!
        assertEquals(ref.bufferedReader().use { it.readLines() }, actual)
    }

    @Before
    fun start() {
        server.dispatcher = object : Dispatcher() {
            override fun dispatch(request: RecordedRequest): MockResponse {
                val name = request.url.encodedPath.drop(1)
                val range = request.headers["Range"]!!
                val start = range.removePrefix("bytes=").removeSuffix("-").toInt()
                events.add("$name@$start")
                val reply = MockResponse.Builder()
                if (request.headers["User-Agent"] != "mpv-test" ||
                    request.headers["Referer"] != "https://example.org/" ||
                    request.headers["Accept-Encoding"] != "identity" ||
                    range != "bytes=$start-") return reply.code(400).build()
                when (name) {
                    "403", "503" -> return reply.code(name.toInt()).build()
                    "full" -> return reply.body(Buffer().write(sample)).build()
                    "login" -> reply.setHeader("Content-Type", "text/html")
                    "silent" -> reply.headersDelay(2, TimeUnit.SECONDS)
                    "slow" -> reply.throttleBody(144, 3, TimeUnit.SECONDS)
                    "first" -> reply.bodyDelay(1300, TimeUnit.MILLISECONDS)
                }
                val first = if (name == "offset") 0 else start
                val total = sample.size + if (name == "length") 1 else 0
                val end = if (name == "limited") minOf(start + 4, sample.size) else sample.size
                val bytes = when (name) {
                    "cut" -> minOf(cutAt, end - first)
                    "empty" -> 0
                    else -> end - first
                }
                if (bytes < end - first) reply.onResponseEnd(SocketEffect.CloseSocket())
                return reply.code(206).body(Buffer().write(sample, first, bytes))
                    .setHeader("Content-Range", "bytes $first-${end - 1}/$total")
                    .setHeader("Content-Length", end - first).build()
            }
        }
        server.start()
    }

    @After
    fun stop() {
        client.connectionPool.evictAll()
        server.close()
    }

    private fun urls(names: String) = if (names == "-") emptyList()
        else names.split(',').map { server.url("/$it").toString() }

    private fun track(names: String, refresh: ((List<String>) -> Unit) -> Unit) =
        MpvAudioTrack(urls(names), { client }, "mpv-test", "https://example.org/", refresh)

    private fun readAll(stream: MpvAudioStream, capacity: Int = 2): ByteArray? {
        val buffer = ByteBuffer.allocateDirect(capacity)
        val out = ByteArrayOutputStream()
        while (true) {
            buffer.clear()
            val n = stream.read(buffer)
            if (n < 0) return null
            if (n == 0) return out.toByteArray()
            assertEquals(n, buffer.position())
            buffer.flip()
            out.write(ByteArray(n).also { buffer.get(it) })
        }
    }

    private fun lines(path: String) =
        javaClass.getResourceAsStream(path)!!.bufferedReader().use { it.readLines() }

    @Test
    fun pluginRequestsOnlyReplacementUrlsAndReleasesTheSession() {
        val codec = StandardMethodCodec.INSTANCE
        val name = "com.maxzrb.piliexo/mpv_audio"
        var handler: BinaryMessenger.BinaryMessageHandler? = null
        var active: String? = null
        val bridge = object : BinaryMessenger {
            override fun setMessageHandler(channel: String, listener: BinaryMessenger.BinaryMessageHandler?) {
                assertEquals(name, channel)
                handler = listener
            }
            override fun send(channel: String, message: ByteBuffer?) = error("不应单向传输音频数据")
            override fun send(channel: String, message: ByteBuffer?, callback: BinaryMessenger.BinaryReply?) {
                val call = codec.decodeMethodCall(message!!.apply { flip() })
                assertEquals(name, channel)
                assertEquals(active, call.arguments)
                assertEquals("refresh", call.method)
                events.add(call.method)
                callback!!.reply(codec.encodeSuccessEnvelope(urls("signed")).apply { flip() })
            }
        }
        fun invoke(method: String, args: Any): Any? {
            var result: Any? = null
            val request = codec.encodeMethodCall(MethodCall(method, args)).apply { flip() }
            handler!!.onMessage(request) { result = codec.decodeEnvelope(it!!.apply { flip() }) }
            return result
        }

        val plugin = MpvAudioPlugin(bridge)
        try {
            val uri = invoke("prepare", mapOf(
                "urls" to urls("cut,403"),
                "userAgent" to "mpv-test",
                "referer" to "https://example.org/",
            )) as String
            active = uri
            assertTrue(uri.startsWith("piliaudio://"))
            assertEquals(0, server.requestCount)
            val stream = MpvAudioStream.open(uri)!!
            val job = CompletableFuture.supplyAsync { readAll(stream) }
            val main = shadowOf(Looper.getMainLooper())
            val deadline = System.nanoTime() + TimeUnit.SECONDS.toNanos(5)
            while (!job.isDone && System.nanoTime() < deadline) {
                main.idle()
                Thread.yield()
            }
            assertArrayEquals(sample, job.get(1, TimeUnit.SECONDS))
            assertEquals(listOf("cut@0", "403@3", "refresh", "signed@3"), events)
            invoke("release", uri)
            assertNull(MpvAudioStream.open(uri))
            assertTrue(stream.cancelled)
            stream.close()
        } finally {
            plugin.dispose()
        }
        assertNull(handler)
    }

    @Test(timeout = 15000)
    fun resumesAtDeliveredByteAndOnlyRenewsAfterExhaustion() {
        val actual = lines("/fixtures/mpv-audio-stream").map { input ->
            events.clear()
            val (name, nodes, fresh, seeks) = input.split(' ')
            val track = track(nodes) { reply ->
                events.add("refresh")
                reply(urls(fresh))
            }
            val stream = track.createReader()!!
            assertEquals(0L, stream.seek(0))
            val output = seeks.split(',').joinToString(" ") {
                val start = it.toLong()
                assertEquals(start, stream.seek(start))
                val length = stream.size()
                val bytes = readAll(stream)
                if (bytes == null) {
                    assertEquals(-1, stream.read(ByteBuffer.allocateDirect(4)))
                    "ERROR"
                } else {
                    assertEquals(sample.size.toLong(), length)
                    assertEquals(0, stream.read(ByteBuffer.allocateDirect(4)))
                    if (bytes.isEmpty()) "EOF" else bytes.decodeToString()
                }
            }
            stream.close()
            track.close()
            "$name | ${events.joinToString(" ")} | $output"
        }
        assertEquals(lines("/ref/fate/mpv-audio-stream"), actual)
    }

    // 两段分别为 80 字节 / 20 秒、96 字节 / 10 秒，首段始终从字节 64 开始。
    private fun indexedAudio(version: Int) = ByteBuffer.allocate(240).apply {
        val wide = version == 1
        if (!wide) putInt(8).putInt(0x66747970)
        putInt(if (wide) 64 else 56).putInt(0x73696478)
        putInt(version shl 24).putInt(1).putInt(1000)
        if (wide) putLong(0).putLong(0) else putInt(0).putInt(0)
        putInt(2)
        putInt(80).putInt(20000).putInt(0)
        putInt(96).putInt(10000).putInt(0)
        while (hasRemaining()) put(position().toByte())
    }.array()

    @Test
    fun remainingTimeUsesTheAudioSegmentAndActiveRate() {
        val result = lines("/fixtures/mpv-audio-timeout").map { input ->
            val fields = input.split(' ')
            val audio = indexedAudio(fields[1].toInt())
            val index = MpvAudioIndex()
            for (i in 0 until 64) {
                val chunk = ByteBuffer.wrap(audio, i, 1)
                index.append(chunk, i, 1, i.toLong(), audio.size.toLong())
                assertEquals(i, chunk.position())
            }
            val end = index.bufferedUntilMs(fields[2].toLong())
            val wait = fields[5].toLong()
            val limit = if (end == null) 5000 else
                audioReadTimeoutMs(wait, end - fields[3].toLong(), fields[4].toDouble())
            val action = if (wait >= limit) "switch" else "keep"
            fields.first() + " " + (end ?: "-") + " " + limit + " " + action
        }
        assertEquals(lines("/ref/fate/mpv-audio-timeout"), result)
    }

    @Test
    fun malformedAndMissingIndexesLeavePlaybackAlone() {
        for (bytes in listOf(
            indexedAudio(1).apply { this[4] = 0 },
            indexedAudio(1).apply { this[28] = -1 },
            indexedAudio(0).apply { this[40] = -1 },
            indexedAudio(1).apply { fill(0, 16, 20) },
            ByteArray(32),
        )) {
            val index = MpvAudioIndex()
            index.append(ByteBuffer.wrap(bytes), 0, bytes.size, 0, bytes.size.toLong())
            assertNull(index.bufferedUntilMs(144))
        }
    }

    @Test
    fun stalledBodySwitchesAtExactByteWhenSpeedIncreases() {
        sample = indexedAudio(1)
        val track = MpvAudioTrack(urls("slow,backup"), {
            client.newBuilder().readTimeout(5, TimeUnit.SECONDS).build()
        }, "mpv-test", "https://example.org/") { error("备用线路可用") }
        val stream = track.createReader()!!
        try {
            val head = ByteBuffer.allocateDirect(144)
            while (head.hasRemaining()) assertTrue(stream.read(head) > 0)
            val rest = CompletableFuture.supplyAsync { readAll(stream) }
            assertTrue(server.takeRequest(1, TimeUnit.SECONDS) != null)
            assertNull(server.takeRequest(1000, TimeUnit.MILLISECONDS))
            track.checkReads(16000, 1.0)
            assertNull(server.takeRequest(150, TimeUnit.MILLISECONDS))
            track.checkReads(18000, 2.0)
            assertArrayEquals(sample.copyOfRange(144, 240), rest.get(1500, TimeUnit.MILLISECONDS))
            assertEquals(listOf("slow@0", "backup@144"), events)
        } finally {
            stream.close()
            track.close()
        }
    }

    @Test
    fun slowFirstByteDoesNotTriggerASecondRequest() {
        sample = indexedAudio(1)
        val track = MpvAudioTrack(urls("first,backup"), {
            client.newBuilder().readTimeout(5, TimeUnit.SECONDS).build()
        }, "mpv-test", "https://example.org/") { error("首包无需刷新") }
        val stream = track.createReader()!!
        try {
            val job = CompletableFuture.supplyAsync { readAll(stream) }
            assertTrue(server.takeRequest(1, TimeUnit.SECONDS) != null)
            assertNull(server.takeRequest(900, TimeUnit.MILLISECONDS))
            track.checkReads(18000, 2.0)
            assertArrayEquals(sample, job.get(3, TimeUnit.SECONDS))
            assertEquals(listOf("first@0"), events)
        } finally {
            stream.close()
            track.close()
        }
    }

    @Test
    fun fragmentedAudioIsByteIdenticalAcrossRenewal() {
        sample = System.getenv("PILIEXO_TEST_AUDIO_FRAGMENT")?.let { File(it).readBytes() }
            ?: ByteArray(99170) { ((it * 31) xor (it shr 8)).toByte() }
        cutAt = sample.size / 3
        val track = track("cut,403") { it(urls("signed")) }
        val stream = track.createReader()!!
        try {
            assertArrayEquals(sample, readAll(stream, 65536))
            assertEquals(listOf("cut@0", "403@$cutAt", "signed@$cutAt"), events)
        } finally {
            stream.close()
            track.close()
        }
    }

    @Test
    fun concurrentReadersShareRefreshAndCancellationWakesThem() {
        val count = AtomicInteger()
        val pending = CompletableFuture<(List<String>) -> Unit>()
        val track = track("403") {
            count.incrementAndGet()
            pending.complete(it)
        }
        val readers = List(2) { track.createReader()!! }
        val jobs = readers.map { CompletableFuture.supplyAsync { readAll(it) } }
        try {
            val reply = pending.get(3, TimeUnit.SECONDS)
            repeat(2) { assertTrue(server.takeRequest(3, TimeUnit.SECONDS) != null) }
            readers.first().cancel()
            assertNull(jobs.first().get(1, TimeUnit.SECONDS))
            reply(urls("signed"))
            assertArrayEquals(sample, jobs.last().get(3, TimeUnit.SECONDS))
            assertEquals(1, count.get())
        } finally {
            track.close()
            readers.forEach { it.close() }
        }
    }

    @Test
    fun releaseInterruptsPendingNetworkReadWithoutTryingBackup() {
        val track = track("silent,backup") { error("释放后不能重新取址") }
        val reader = track.createReader()!!
        val job = CompletableFuture.supplyAsync { readAll(reader) }
        try {
            assertTrue(server.takeRequest(3, TimeUnit.SECONDS) != null)
            track.close()
            assertNull(job.get(3, TimeUnit.SECONDS))
            assertEquals(1, server.requestCount)
        } finally {
            reader.close()
            track.close()
        }
    }

    @Test
    fun releaseRejectsLateSignatureAndStopsOpeningReaders() {
        val pending = CompletableFuture<(List<String>) -> Unit>()
        val track = track("403") { pending.complete(it) }
        val reader = track.createReader()!!
        val job = CompletableFuture.supplyAsync { readAll(reader) }
        val reply = pending.get(3, TimeUnit.SECONDS)
        track.close()
        assertNull(job.get(1, TimeUnit.SECONDS))
        reply(urls("signed"))
        assertNull(track.createReader())
        assertEquals(listOf("403@0"), events)
        reader.close()
    }
}
