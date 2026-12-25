package com.maxzrb.piliexo

import android.content.ComponentName
import android.content.Context
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.graphics.Bitmap
import android.graphics.Canvas
import android.os.Build
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMethodCodec
import java.io.ByteArrayOutputStream

internal enum class LauncherIcon(val id: String, val resource: Int) {
    ORIGINAL("Original", R.mipmap.ic_launcher),
    CHRISTMAS("Christmas", R.mipmap.ic_launcher_christmas),
}

internal class LauncherIcons(private val context: Context) {
    private val manager = context.packageManager

    private fun component(icon: LauncherIcon) =
        ComponentName(context, "${context.packageName}.launcher.${icon.id}")

    private fun enabled(icon: LauncherIcon): Boolean =
        when (manager.getComponentEnabledSetting(component(icon))) {
            PackageManager.COMPONENT_ENABLED_STATE_DEFAULT -> icon == LauncherIcon.CHRISTMAS
            PackageManager.COMPONENT_ENABLED_STATE_ENABLED -> true
            else -> false
        }

    fun selected(): LauncherIcon = LauncherIcon.entries.first(::enabled)

    fun select(target: LauncherIcon) {
        val other = LauncherIcon.entries.single { it != target }
        val enable = component(target)
        val disable = component(other)
        val previous = manager.getComponentEnabledSetting(enable)
        val alreadyEnabled = enabled(target)
        if (alreadyEnabled && !enabled(other)) return

        val flags = PackageManager.DONT_KILL_APP
        val on = PackageManager.COMPONENT_ENABLED_STATE_ENABLED
        val off = PackageManager.COMPONENT_ENABLED_STATE_DISABLED
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            manager.setComponentEnabledSettings(
                listOf(
                    PackageManager.ComponentEnabledSetting(enable, on, flags),
                    PackageManager.ComponentEnabledSetting(disable, off, flags),
                ),
            )
        } else {
            // 旧系统分两次写入，先保证有可启动的入口，再关闭旧入口。
            if (!alreadyEnabled) manager.setComponentEnabledSetting(enable, on, flags)
            try {
                manager.setComponentEnabledSetting(disable, off, flags)
            } catch (error: RuntimeException) {
                if (!alreadyEnabled && enabled(other)) {
                    manager.setComponentEnabledSetting(enable, previous, flags)
                }
                throw error
            }
        }
        check(enabled(target) && !enabled(other))
    }

    fun images(currentOnly: Boolean): Map<String, Any> {
        val current = selected()
        val light = configuration(Configuration.UI_MODE_NIGHT_NO)
        val dark = configuration(Configuration.UI_MODE_NIGHT_YES)
        return buildMap {
            put("selected", current.id)
            for (icon in LauncherIcon.entries) {
                if (!currentOnly || icon == current) {
                    put(icon.id, listOf(render(light, icon), render(dark, icon)))
                }
            }
        }
    }

    // 只覆盖资源的夜间限定符，保留设备的图标蒙版、壁纸取色和屏幕密度。
    private fun configuration(mode: Int): Context =
        context.createConfigurationContext(Configuration().apply { uiMode = mode })

    private fun render(source: Context, icon: LauncherIcon): ByteArray {
        val size = 432
        val drawable = requireNotNull(source.getDrawable(icon.resource))
        val bitmap = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
        return try {
            drawable.setBounds(0, 0, size, size)
            drawable.draw(Canvas(bitmap))
            ByteArrayOutputStream().use {
                check(bitmap.compress(Bitmap.CompressFormat.PNG, 100, it))
                it.toByteArray()
            }
        } finally {
            bitmap.recycle()
        }
    }
}

internal class LauncherIconPlugin(context: Context, messenger: BinaryMessenger) {
    private val icons = LauncherIcons(context)

    // 串行执行图标渲染和组件切换，避免占用 Flutter 平台线程。
    private val channel = MethodChannel(
        messenger,
        "com.maxzrb.piliexo/launcher_icon",
        StandardMethodCodec.INSTANCE,
        messenger.makeBackgroundTaskQueue(),
    )

    init {
        channel.setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "images" -> result.success(icons.images(call.arguments == true))
                    "select" -> {
                        val target = LauncherIcon.entries.single { it.id == call.arguments }
                        icons.select(target)
                        result.success(target.id)
                    }
                    else -> result.notImplemented()
                }
            } catch (error: RuntimeException) {
                result.error("launcher_icon", error.message, null)
            }
        }
    }

    fun dispose() = channel.setMethodCallHandler(null)
}
