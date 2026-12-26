package com.maxzrb.piliexo

import android.app.Activity
import android.content.ComponentName
import android.content.Context
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.content.res.Resources
import android.graphics.Bitmap
import android.graphics.Canvas
import android.os.Build
import android.util.Log
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.StandardMethodCodec
import java.io.ByteArrayOutputStream

internal enum class LauncherIcon(val id: String, val resource: Int, val splashTheme: Int) {
    ORIGINAL("Original", R.mipmap.ic_launcher, R.style.OriginalLaunchTheme),
    // 清除系统保存的覆盖值，让默认方案始终使用清单里的启动主题。
    CHRISTMAS("Christmas", R.mipmap.ic_launcher_christmas, Resources.ID_NULL),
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
        // 后续节日使用独立入口，旧图标和清单默认值都保留，确认后才关闭现有入口。
        val others = LauncherIcon.entries.filter { it != target && enabled(it) }
        val enable = component(target)
        val previous = manager.getComponentEnabledSetting(enable)
        val alreadyEnabled = enabled(target)
        if (alreadyEnabled && others.isEmpty()) return

        val flags = PackageManager.DONT_KILL_APP
        val on = PackageManager.COMPONENT_ENABLED_STATE_ENABLED
        val off = PackageManager.COMPONENT_ENABLED_STATE_DISABLED
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            manager.setComponentEnabledSettings(
                buildList {
                    add(PackageManager.ComponentEnabledSetting(enable, on, flags))
                    for (other in others) {
                        add(PackageManager.ComponentEnabledSetting(component(other), off, flags))
                    }
                },
            )
        } else {
            // 旧系统分两次写入，先保证有可启动的入口，再关闭旧入口。
            if (!alreadyEnabled) manager.setComponentEnabledSetting(enable, on, flags)
            try {
                for (other in others) {
                    manager.setComponentEnabledSetting(component(other), off, flags)
                }
            } catch (error: RuntimeException) {
                if (!alreadyEnabled && others.any(::enabled)) {
                    manager.setComponentEnabledSetting(enable, previous, flags)
                }
                throw error
            }
        }
        check(enabled(target) && others.none(::enabled))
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

internal class LauncherIconPlugin(private val activity: Activity, messenger: BinaryMessenger) {
    private val icons = LauncherIcons(activity.applicationContext)
    private var splashRestored = false

    // 旧包已经切到原生图标的用户，在升级后的首帧显示后补齐系统保存的启动主题。
    fun restoreSplashTheme() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S || splashRestored) return
        splashRestored = true
        updateSplashTheme()
    }

    private fun updateSplashTheme(selected: LauncherIcon? = null) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S || activity.isDestroyed) return
        try {
            val icon = selected ?: icons.selected()
            if (selected != null || icon.splashTheme != Resources.ID_NULL) {
                activity.splashScreen.setSplashScreenTheme(icon.splashTheme)
            }
        } catch (error: RuntimeException) {
            // 桌面入口已独立生效，系统拒绝写入启动主题时仍应允许正常进入应用。
            Log.w("LauncherIcon", "无法同步启动图标", error)
        }
    }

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
                        activity.runOnUiThread {
                            updateSplashTheme(target)
                            result.success(target.id)
                        }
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
