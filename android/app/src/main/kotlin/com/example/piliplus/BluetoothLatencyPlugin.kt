package com.maxzrb.piliexo

import android.content.Context
import android.hardware.display.DisplayManager
import android.media.AudioDeviceCallback
import android.media.AudioDeviceInfo
import android.media.AudioManager
import android.os.Handler
import android.os.Looper
import android.view.Display
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/**
 * 读取当前 Android 蓝牙输出信息，并向 Media3 视频渲染器提供统一的画面延迟。
 *
 * Android 普通应用拿不到活动 Bluetooth codec，codec 区间由 Dart 设置层选择；
 * 这里只报告音频协议、设备名、刷新率和主机缓冲区事实。
 */
class BluetoothLatencyPlugin(
    context: Context,
    messenger: BinaryMessenger,
) : MethodChannel.MethodCallHandler {
    companion object {
        const val CHANNEL = "com.maxzrb.piliexo/bluetooth_latency"

        @Volatile
        private var videoDelayUs = 0L

        fun currentVideoDelayUs(): Long = videoDelayUs
    }

    private val appContext = context.applicationContext
    private val audioManager = appContext.getSystemService(AudioManager::class.java)
    private val displayManager = appContext.getSystemService(DisplayManager::class.java)
    private val channel = MethodChannel(messenger, CHANNEL)
    private val mainHandler = Handler(Looper.getMainLooper())
    private val deviceCallback = object : AudioDeviceCallback() {
        override fun onAudioDevicesAdded(addedDevices: Array<out AudioDeviceInfo>) {
            notifyOutputChanged(addedDevices)
        }

        override fun onAudioDevicesRemoved(removedDevices: Array<out AudioDeviceInfo>) {
            notifyOutputChanged(removedDevices)
        }
    }

    init {
        channel.setMethodCallHandler(this)
        audioManager.registerAudioDeviceCallback(deviceCallback, mainHandler)
    }

    private fun notifyOutputChanged(devices: Array<out AudioDeviceInfo>) {
        if (devices.any { it.isSink && bluetoothProtocol(it.type) != null }) {
            channel.invokeMethod("outputChanged", null)
        }
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "getOutputInfo" -> result.success(readOutputInfo())
            "setVideoDelayMs" -> {
                val delayMs = (call.arguments as? Number)?.toInt() ?: 0
                videoDelayUs = delayMs.coerceIn(0, 600).toLong() * 1000L
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    fun dispose() {
        audioManager.unregisterAudioDeviceCallback(deviceCallback)
        channel.setMethodCallHandler(null)
    }

    private fun readOutputInfo(): Map<String, Any?> {
        val selected = findBluetoothOutput()
        val refreshRate = runCatching {
            displayManager.getDisplay(Display.DEFAULT_DISPLAY)?.refreshRate ?: 60f
        }.getOrDefault(60f)
        val sampleRate = runCatching {
            audioManager.getProperty(AudioManager.PROPERTY_OUTPUT_SAMPLE_RATE)
                ?.toIntOrNull() ?: 0
        }.getOrDefault(0)
        val framesPerBuffer = runCatching {
            audioManager.getProperty(AudioManager.PROPERTY_OUTPUT_FRAMES_PER_BUFFER)
                ?.toIntOrNull() ?: 0
        }.getOrDefault(0)

        if (selected == null) {
            return mapOf(
                "isBluetooth" to false,
                "connected" to false,
                "active" to false,
                "protocol" to "none",
                "deviceName" to "",
                "refreshRate" to refreshRate,
                "sampleRate" to sampleRate,
                "framesPerBuffer" to framesPerBuffer,
            )
        }

        val protocol = bluetoothProtocol(selected.type) ?: "unknown"
        return mapOf(
            "isBluetooth" to true,
            "connected" to true,
            // AudioManager 不公开活动媒体路由；检测到已连接蓝牙输出时允许补偿，
            // 用户可在“额外补偿”里确认实际听感并随时关闭。
            "active" to true,
            "protocol" to protocol,
            "deviceName" to (selected.productName?.toString() ?: ""),
            "refreshRate" to refreshRate,
            "sampleRate" to sampleRate,
            "framesPerBuffer" to framesPerBuffer,
        )
    }

    private fun bluetoothProtocol(type: Int): String? = when (type) {
        AudioDeviceInfo.TYPE_BLUETOOTH_A2DP -> "a2dp"
        AudioDeviceInfo.TYPE_BLUETOOTH_SCO -> "hfp"
        AudioDeviceInfo.TYPE_BLE_HEADSET,
        AudioDeviceInfo.TYPE_BLE_SPEAKER,
        AudioDeviceInfo.TYPE_HEARING_AID -> "leAudio"
        else -> null
    }

    private fun findBluetoothOutput(): AudioDeviceInfo? {
        val devices = runCatching {
            audioManager.getDevices(AudioManager.GET_DEVICES_OUTPUTS)
        }.getOrDefault(emptyArray())
        return devices
            .filter { it.isSink && bluetoothProtocol(it.type) != null }
            .minByOrNull {
                when (it.type) {
                    AudioDeviceInfo.TYPE_BLUETOOTH_A2DP -> 0
                    AudioDeviceInfo.TYPE_BLE_HEADSET,
                    AudioDeviceInfo.TYPE_BLE_SPEAKER,
                    AudioDeviceInfo.TYPE_HEARING_AID -> 1
                    AudioDeviceInfo.TYPE_BLUETOOTH_SCO -> 2
                    else -> 3
                }
            }
    }

}
