package com.maxzrb.piliexo

import android.R.attr.windowSplashScreenAnimatedIcon
import android.content.ComponentName
import android.content.Intent
import android.content.res.Configuration
import android.content.res.Resources
import android.graphics.drawable.AdaptiveIconDrawable
import android.graphics.drawable.ColorDrawable
import android.util.TypedValue
import java.io.File
import org.junit.Assert.assertEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment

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
    fun launchThemeUsesTheSameIconAsTheEnabledLauncher() {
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
                val themeId = if (selected.splashTheme == Resources.ID_NULL) {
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
                    assertEquals(selected.resource, icon.resourceId)
                    appendLine("$action $name ${context.resources.getResourceEntryName(icon.resourceId)}")
                }
            }
        }
        assertEquals(File(root, "test/ref/fate/launcher-icon-splash").readLines(), actual.lines().dropLast(1))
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
