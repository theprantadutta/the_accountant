package com.pranta.the_accountant

import android.content.Intent
import android.graphics.Color
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.view.ViewGroup
import android.view.WindowManager
import android.widget.FrameLayout
import android.window.SplashScreenView
import androidx.annotation.RequiresApi
import androidx.core.view.WindowCompat
import androidx.fragment.app.FragmentActivity
import io.flutter.embedding.android.FlutterEngineConfigurator
import io.flutter.embedding.android.FlutterFragment
import io.flutter.embedding.android.TransparencyMode
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugins.GeneratedPluginRegistrant

/**
 * Hosts the Flutter view, and the splash over it.
 *
 * Not a FlutterFragmentActivity, which starts the engine before the window can
 * draw: on a mid-range phone that is two seconds of a still icon. Here the
 * splash is on screen and moving first, and the engine starts behind it. The
 * rest is what that class does: pass the activity's events on to the fragment.
 */
class MainActivity : FragmentActivity(), FlutterEngineConfigurator {
    private companion object {
        const val FLUTTER = "flutter_fragment"
    }

    private var splash: AlpineSplash? = null

    private val flutter: FlutterFragment?
        get() = supportFragmentManager.findFragmentByTag(FLUTTER) as? FlutterFragment

    override fun onCreate(savedInstanceState: Bundle?) {
        setTheme(R.style.NormalTheme)
        super.onCreate(savedInstanceState)
        // Full height from the first frame, so the splash never changes size.
        WindowCompat.setDecorFitsSystemWindows(window, false)
        // Without this the system paints its own black strips behind the bars.
        window.addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS)
        @Suppress("DEPRECATION")
        window.statusBarColor = Color.TRANSPARENT
        @Suppress("DEPRECATION")
        window.navigationBarColor = Color.TRANSPARENT
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            window.isNavigationBarContrastEnforced = false
        }
        setContentView(
            FrameLayout(this).apply { id = R.id.flutter_container },
            ViewGroup.LayoutParams(-1, -1),
        )
        splash = AlpineSplash.attach(this, onMoving = ::startFlutter)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            splashScreen.setOnExitAnimationListener(::takeOver)
        }
    }

    /**
     * Swaps the system splash for ours, which is showing the same thing
     * underneath, once the mark has finished drawing itself.
     */
    @RequiresApi(Build.VERSION_CODES.S)
    private fun takeOver(system: SplashScreenView) {
        val start = system.iconAnimationStart?.toEpochMilli() ?: 0L
        val length = system.iconAnimationDuration?.toMillis() ?: 0L
        val left = if (start == 0L) 0L else start + length - System.currentTimeMillis()
        system.postDelayed({
            system.remove()
            splash?.begin()
        }, left.coerceIn(0L, length))
    }

    private fun startFlutter() {
        if (isFinishing || isDestroyed || flutter != null) return
        val fragment = FlutterFragment.withNewEngine()
            .shouldAutomaticallyHandleOnBackPressed(true)
            .shouldDelayFirstAndroidViewDraw(false)
            // A see-through one, the default, is drawn on top of the splash:
            // its first frame would cut the splash short.
            .transparencyMode(TransparencyMode.opaque)
            .build<FlutterFragment>()
        // State loss is fine: a restored activity comes back through onCreate.
        supportFragmentManager.beginTransaction()
            .add(R.id.flutter_container, fragment, FLUTTER)
            .commitAllowingStateLoss()
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        GeneratedPluginRegistrant.registerWith(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        MethodChannel(messenger, "the_accountant/splash").setMethodCallHandler { call, result ->
            when (call.method) {
                "leave" -> splash?.leave { result.success(null) } ?: result.success(null)
                "remember" -> {
                    AlpineSplash.remember(
                        this,
                        call.argument<Boolean>("night"),
                        call.argument<String>("language") ?: "en",
                    )
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
        // Google's test devices (Firebase Test Lab, which runs Play's
        // pre-launch report) set this, so the app can keep them out of
        // Analytics.
        MethodChannel(messenger, "the_accountant/device").setMethodCallHandler { call, result ->
            when (call.method) {
                "isTestLab" -> result.success(
                    Settings.System.getString(contentResolver, "firebase.test.lab") == "true"
                )
                else -> result.notImplemented()
            }
        }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) = Unit

    // ------------------------------------------------- passed on to Flutter

    override fun onPostResume() {
        super.onPostResume()
        flutter?.onPostResume()
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        // Before Flutter is up, plugins read the activity's own intent instead.
        setIntent(intent)
        flutter?.onNewIntent(intent)
    }

    override fun onUserLeaveHint() {
        super.onUserLeaveHint()
        flutter?.onUserLeaveHint()
    }

    override fun onTrimMemory(level: Int) {
        super.onTrimMemory(level)
        flutter?.onTrimMemory(level)
    }

    @Deprecated("Flutter plugins still answer through it")
    override fun onRequestPermissionsResult(
        requestCode: Int, permissions: Array<out String>, grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        flutter?.onRequestPermissionsResult(requestCode, permissions, grantResults)
    }

    @Deprecated("Flutter plugins still answer through it")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        @Suppress("DEPRECATION")
        super.onActivityResult(requestCode, resultCode, data)
        flutter?.onActivityResult(requestCode, resultCode, data)
    }
}
