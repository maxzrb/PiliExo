package com.maxzrb.piliexo

import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.CompletableFuture
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicLong
import okhttp3.OkHttpClient

/** 通道只传候选地址。连接、读取和续传都在 mpv 读流线程执行。 */
internal class MpvAudioPlugin(messenger: BinaryMessenger) {
    private val channel = MethodChannel(messenger, "com.maxzrb.piliexo/mpv_audio")
    private val main = Handler(Looper.getMainLooper())
    private val sessions = mutableSetOf<String>()

    companion object {
        private val sequence = AtomicLong()
        // 首次准备分轨时与视频打开并行初始化连接池，仅在读流线程取结果。
        private val client by lazy {
            CompletableFuture.supplyAsync {
                OkHttpClient.Builder()
                    .connectTimeout(3, TimeUnit.SECONDS)
                    .readTimeout(5, TimeUnit.SECONDS)
                    .retryOnConnectionFailure(false)
                    .build()
            }
        }
    }

    init {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "install" -> {
                    val installed = try {
                        System.loadLibrary("piliexo_mpv_surface")
                        MpvAudioStream.install((call.arguments as Number).toLong())
                    } catch (_: UnsatisfiedLinkError) {
                        false
                    }
                    result.success(installed)
                }
                "prepare" -> {
                    val urls = call.argument<List<String>>("urls").orEmpty()
                    if (urls.isEmpty()) return@setMethodCallHandler result.success(null)
                    val uri = "piliaudio://${sequence.incrementAndGet()}.m4s"
                    val track = MpvAudioTrack(
                        urls, client::join, call.argument<String>("userAgent")!!,
                        call.argument<String>("referer")!!,
                    ) { complete ->
                        main.post {
                            if (uri !in sessions) {
                                complete(emptyList())
                                return@post
                            }
                            channel.invokeMethod("refresh", uri, object : MethodChannel.Result {
                                override fun success(result: Any?) {
                                    complete((result as? List<*>)?.filterIsInstance<String>().orEmpty())
                                }
                                override fun error(code: String, message: String?, details: Any?) = complete(emptyList())
                                override fun notImplemented() = complete(emptyList())
                            })
                        }
                    }
                    MpvAudioStream.tracks[uri] = track
                    sessions.add(uri)
                    result.success(uri)
                }
                "clock" -> {
                    val args = call.arguments as List<*>
                    val uri = args[0] as String
                    if (uri in sessions) {
                        MpvAudioStream.tracks[uri]?.checkReads(
                            (args[1] as Number).toLong(), (args[2] as Number).toDouble(),
                        )
                    }
                    result.success(null)
                }
                "release" -> {
                    val uri = call.arguments as String
                    if (sessions.remove(uri)) MpvAudioStream.tracks.remove(uri)?.close()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    fun dispose() {
        channel.setMethodCallHandler(null)
        sessions.forEach { MpvAudioStream.tracks.remove(it)?.close() }
        sessions.clear()
    }
}
