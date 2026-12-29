package com.maxzrb.piliexo

import android.content.res.Configuration
import android.os.Build
import android.os.Bundle
import android.view.WindowManager.LayoutParams
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.android.FlutterSurfaceView
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : AudioServiceActivity() {
    private val backRefresh = PredictiveBackRefresh(this)
    private var hdrMedia3Plugin: HdrMedia3Plugin? = null
    private var mpvAudioPlugin: MpvAudioPlugin? = null
    private var mpvHdrPlugin: MpvHdrPlugin? = null
    private var hapticFeedbackPlugin: HapticFeedbackPlugin? = null
    private var androidUpdatePlugin: AndroidUpdatePlugin? = null
    private var launcherIconPlugin: LauncherIconPlugin? = null
    private var bluetoothLatencyPlugin: BluetoothLatencyPlugin? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        backRefresh.register(flutterEngine.dartExecutor.binaryMessenger)
        hdrMedia3Plugin = HdrMedia3Plugin(this, flutterEngine.dartExecutor.binaryMessenger)
        hdrMedia3Plugin?.register(flutterEngine)
        mpvAudioPlugin = MpvAudioPlugin(flutterEngine.dartExecutor.binaryMessenger)
        mpvHdrPlugin = MpvHdrPlugin(this, flutterEngine)
        hapticFeedbackPlugin = HapticFeedbackPlugin(this, flutterEngine.dartExecutor.binaryMessenger)
        hapticFeedbackPlugin?.register()
        androidUpdatePlugin = AndroidUpdatePlugin(this, flutterEngine.dartExecutor.binaryMessenger)
        androidUpdatePlugin?.register()
        launcherIconPlugin = LauncherIconPlugin(
            this,
            flutterEngine.dartExecutor.binaryMessenger,
        )
        bluetoothLatencyPlugin = BluetoothLatencyPlugin(
            this,
            flutterEngine.dartExecutor.binaryMessenger,
        )
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        backRefresh.dispose()
        mpvAudioPlugin?.dispose()
        mpvAudioPlugin = null
        mpvHdrPlugin?.dispose()
        mpvHdrPlugin = null
        hdrMedia3Plugin?.dispose()
        hdrMedia3Plugin = null
        hapticFeedbackPlugin?.dispose()
        hapticFeedbackPlugin = null
        androidUpdatePlugin?.dispose()
        androidUpdatePlugin = null
        launcherIconPlugin?.dispose()
        launcherIconPlugin = null
        bluetoothLatencyPlugin?.dispose()
        bluetoothLatencyPlugin = null
        super.cleanUpFlutterEngine(flutterEngine)
    }

    override fun onFlutterUiDisplayed() {
        super.onFlutterUiDisplayed()
        launcherIconPlugin?.restoreSplashTheme()
    }

    override fun onFlutterSurfaceViewCreated(flutterSurfaceView: FlutterSurfaceView) {
        super.onFlutterSurfaceViewCreated(flutterSurfaceView)
        backRefresh.view = flutterSurfaceView
    }

    override fun onPause() {
        backRefresh.end()
        super.onPause()
    }

    override fun onConfigurationChanged(newConfig: Configuration) {
        super.onConfigurationChanged(newConfig)
        if (AndroidHelper.isFoldable) {
            AndroidHelper.ToDart.onConfigurationChanged?.run()
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            window.attributes.layoutInDisplayCutoutMode =
                LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES
        }
    }

    override fun onUserLeaveHint() {
        super.onUserLeaveHint()
        AndroidHelper.ToDart.onUserLeaveHint?.run()
    }

    override fun onPictureInPictureModeChanged(isInPictureInPictureMode: Boolean, newConfig: Configuration?) {
        super.onPictureInPictureModeChanged(isInPictureInPictureMode, newConfig)
        AndroidHelper.isPipMode = isInPictureInPictureMode
    }
}
