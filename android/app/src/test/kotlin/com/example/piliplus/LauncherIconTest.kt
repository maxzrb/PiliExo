package com.maxzrb.piliexo

import android.R.attr.windowSplashScreenAnimatedIcon
import android.content.ComponentName
import android.content.Intent
import android.content.res.Configuration
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.drawable.AdaptiveIconDrawable
import android.graphics.drawable.ColorDrawable
import android.net.Uri
import android.util.TypedValue
import io.flutter.embedding.android.FlutterActivityLaunchConfigs
import java.io.File
import org.junit.Assert.assertEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.annotation.GraphicsMode

@RunWith(RobolectricTestRunner::class)
class LauncherIconTest {
    @Test
    fun christmasColorsFollowSystemAppearance() {
        val app = RuntimeEnvironment.getApplication()
        for ((mode, expected) in listOf(
            Configuration.UI_MODE_NIGHT_NO to 0xFFCEEFDF.toInt(),
            Configuration.UI_MODE_NIGHT_YES to 0xFF086549.toInt(),
        )) {
            val context = app.createConfigurationContext(Configuration().apply { uiMode = mode })
            val icon = context.getDrawable(R.mipmap.ic_launcher_christmas) as AdaptiveIconDrawable
            assertEquals(expected, (icon.background as ColorDrawable).color)
        }
    }

    @Test
    @GraphicsMode(GraphicsMode.Mode.NATIVE)
    fun launchIconIsRoundAndFollowsTheEnabledLauncher() {
        val root = generateSequence(File(System.getProperty("user.dir")!!)) { it.parentFile }
            .first { File(it, "pubspec.yaml").exists() }
        val app = RuntimeEnvironment.getApplication()
        val input = File(root, "test/fixtures/launcher_icon/selection.txt")
        val actual = buildString {
            for (action in input.readLines(Charsets.UTF_8)) {
                val icons = LauncherIcons(app)
                if (action != "default") {
                    icons.select(LauncherIcon.entries.single { it.id == action })
                }
                val selected = icons.selected()
                val themeId = if (action == "default") {
                    app.packageManager.getActivityInfo(ComponentName(app, MainActivity::class.java), 0)
                        .themeResource
                } else {
                    selected.splashTheme
                }
                for ((name, mode) in listOf(
                    "light" to Configuration.UI_MODE_NIGHT_NO,
                    "dark" to Configuration.UI_MODE_NIGHT_YES,
                )) {
                    val context = app.createConfigurationContext(Configuration().apply { uiMode = mode })
                    val theme = context.resources.newTheme()
                    theme.applyStyle(themeId, true)
                    val icon = TypedValue()
                    check(theme.resolveAttribute(windowSplashScreenAnimatedIcon, icon, true)) {
                        "启动主题未指定图标"
                    }
                    val drawable = requireNotNull(context.getDrawable(icon.resourceId))
                    val launcher = context.getDrawable(selected.resource) as AdaptiveIconDrawable
                    val background = (launcher.background as ColorDrawable).color
                    val image = Bitmap.createBitmap(288, 288, Bitmap.Config.ARGB_8888)
                    drawable.setBounds(0, 0, 288, 288)
                    drawable.draw(Canvas(image))
                    // 在安全圆的对角线外和四个轴向内侧采样，避免把方形或空图判为通过。
                    for (x in listOf(64, 224)) {
                        for (y in listOf(64, 224)) {
                            assertEquals(0, Color.alpha(image.getPixel(x, y)))
                        }
                    }
                    for ((x, y) in listOf(144 to 54, 144 to 234, 54 to 144, 234 to 144)) {
                        assertEquals(background, image.getPixel(x, y))
                    }
                    assertEquals(true, (82..206).any { x ->
                        image.getPixel(x, 144) != background
                    })
                    appendLine("$action $name ${context.resources.getResourceEntryName(icon.resourceId)}")
                    image.recycle()
                }
            }
        }
        assertEquals(File(root, "test/ref/fate/launcher-icon-splash").readLines(), actual.lines().dropLast(1))
    }

    @Test
    fun externalLinksUseOnlyAppLinksForEveryEntry() {
        val app = RuntimeEnvironment.getApplication()
        val manager = app.packageManager
        val input = javaClass.getResourceAsStream("/fixtures/launcher-deeplinks")!!
        val actual = input.bufferedReader().useLines { lines ->
            lines.map { row ->
                val (entry, value) = row.split(' ')
                val intent = when (entry) {
                    "launcher" -> {
                        LauncherIcons(app).select(LauncherIcon.entries.single { it.id == value })
                        Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER)
                    }
                    "view" -> Intent(Intent.ACTION_VIEW, Uri.parse(value))
                        .addCategory(Intent.CATEGORY_BROWSABLE)
                    else -> error(entry)
                }
                // Flutter 读取启动组件自身的元数据，桌面别名和目标 Activity 需要分别验证。
                val info = manager.queryIntentActivities(
                    intent.setPackage(app.packageName),
                    PackageManager.GET_META_DATA,
                ).single().activityInfo
                val enabled = FlutterActivityLaunchConfigs.deepLinkEnabled(info.metaData)
                "${info.name.substringAfterLast('.')} flutter=$enabled"
            }.toList()
        }
        val ref = javaClass.getResourceAsStream("/ref/fate/launcher-deeplinks")!!
        assertEquals(ref.bufferedReader().use { it.readLines() }, actual)
    }

    @Test
    fun upgradePreservesManualLauncherOverrides() {
        val app = RuntimeEnvironment.getApplication()
        val manager = app.packageManager
        val intent = Intent(Intent.ACTION_MAIN)
            .addCategory(Intent.CATEGORY_LAUNCHER)
            .setPackage(app.packageName)
        val actions = javaClass.getResourceAsStream("/fixtures/launcher-upgrade")!!
        val actual = actions.bufferedReader().useLines { lines ->
            lines.map { row ->
                val (name, original, christmas) = row.split(' ')
                // 复现旧版切换时系统保存的成对覆盖值，以及从未切换的默认状态。
                for ((id, state) in listOf("Original" to original, "Christmas" to christmas)) {
                    val component = ComponentName(app, app.packageName + ".launcher." + id)
                    val value = when (state) {
                        "default" -> PackageManager.COMPONENT_ENABLED_STATE_DEFAULT
                        "on" -> PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                        "off" -> PackageManager.COMPONENT_ENABLED_STATE_DISABLED
                        else -> error(state)
                    }
                    manager.setComponentEnabledSetting(component, value, PackageManager.DONT_KILL_APP)
                }
                val selected = LauncherIcons(app).selected()
                val entry = manager.queryIntentActivities(intent, 0).single().activityInfo
                val theme = app.resources.getResourceEntryName(selected.splashTheme)
                listOf(name, entry.name.substringAfterLast('.'), selected.id, theme).joinToString(" ")
            }.toList()
        }
        val ref = javaClass.getResourceAsStream("/ref/fate/launcher-upgrade")!!
        assertEquals(ref.bufferedReader().use { it.readLines() }, actual)
    }

    @Test
    fun onlySelectedLauncherIsVisibleAfterReopening() {
        val root = generateSequence(File(System.getProperty("user.dir")!!)) { it.parentFile }
            .first { File(it, "pubspec.yaml").exists() }
        val input = File(root, "test/fixtures/launcher_icon/selection.txt")
        val context = RuntimeEnvironment.getApplication()
        val intent = Intent(Intent.ACTION_MAIN)
            .addCategory(Intent.CATEGORY_LAUNCHER)
            .setPackage(context.packageName)
        assertEquals(
            setOf("selected", "Original", "Christmas"),
            LauncherIcons(context).images(currentOnly = false).keys,
        )
        val actual = buildString {
            for (action in input.readLines(Charsets.UTF_8)) {
                if (action != "default") {
                    LauncherIcons(context).select(LauncherIcon.entries.single { it.id == action })
                }
                val images = LauncherIcons(context).images(currentOnly = true)
                val selected = images.getValue("selected") as String
                assertEquals(setOf("selected", selected), images.keys)
                assertEquals(2, (images.getValue(selected) as List<*>).size)
                val activity = context.packageManager.queryIntentActivities(intent, 0)
                    .single().activityInfo
                assertEquals("com.maxzrb.piliexo.MainActivity", activity.targetActivity)
                val expectedIcon = if (selected == "Original") {
                    R.mipmap.ic_launcher
                } else {
                    R.mipmap.ic_launcher_christmas
                }
                assertEquals(expectedIcon, activity.icon)
                appendLine("$action $selected ${activity.name.substringAfterLast('.')}")
            }
        }
        assertEquals(File(root, "test/ref/fate/launcher-icon-selection").readText(), actual)
    }
}
