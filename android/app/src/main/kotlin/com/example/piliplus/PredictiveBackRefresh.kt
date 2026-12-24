package com.maxzrb.piliexo

import android.app.Activity
import android.os.Build
import android.view.Display
import android.view.Surface
import android.view.SurfaceView
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

/** 只给 Flutter 画面提供续拖帧率提示，不改窗口显示模式或系统设置。 */
internal class PredictiveBackRefresh(private val activity: Activity) {
    var view: SurfaceView? = null
    private var channel: MethodChannel? = null
    private var beforeHold: Display.Mode? = null
    private var requested: Surface? = null

    fun register(messenger: BinaryMessenger) {
        if (Build.VERSION.SDK_INT < 34) return
        channel = MethodChannel(messenger, "com.maxzrb.piliexo/back_refresh").apply {
            setMethodCallHandler { call, result ->
                when (call.method) {
                    "pause" -> {
                        if (beforeHold == null) beforeHold = view?.display?.mode
                        clearHint()
                    }
                    "resume" -> resume()
                    "end" -> end()
                    else -> return@setMethodCallHandler result.notImplemented()
                }
                result.success(null)
            }
        }
    }

    private fun resume() {
        if (Build.VERSION.SDK_INT < 34 || requested != null) return
        val previous = beforeHold ?: return
        val surfaceView = view ?: return
        val current = surfaceView.display?.mode ?: return
        val attrs = activity.window.attributes
        if (attrs.preferredDisplayModeId != 0 || attrs.preferredRefreshRate != 0f ||
            previous.physicalWidth != current.physicalWidth ||
            previous.physicalHeight != current.physicalHeight ||
            previous.refreshRate <= current.refreshRate
        ) return
        val surface = surfaceView.holder.surface
        if (!surface.isValid) return
        surface.setFrameRate(
            previous.refreshRate, Surface.FRAME_RATE_COMPATIBILITY_DEFAULT,
            Surface.CHANGE_FRAME_RATE_ONLY_IF_SEAMLESS,
        )
        requested = surface
    }

    private fun clearHint() {
        val surface = requested ?: return
        requested = null
        if (Build.VERSION.SDK_INT >= 34 && surface.isValid) surface.clearFrameRate()
    }

    fun end() {
        clearHint()
        beforeHold = null
    }

    fun dispose() {
        end()
        channel?.setMethodCallHandler(null)
        channel = null
        view = null
    }
}
