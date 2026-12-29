package com.pranta.the_accountant

import android.app.Activity
import android.content.Context
import android.content.res.Configuration
import android.content.res.Resources
import android.graphics.PixelFormat
import android.graphics.PorterDuff
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.provider.Settings
import android.view.Choreographer
import android.view.Surface
import android.view.SurfaceHolder
import android.view.SurfaceView
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import androidx.core.view.WindowCompat
import java.util.Locale

/**
 * The animated splash, over the Flutter view until the app has something to
 * show.
 *
 * It runs on a surface and a thread of its own. Flutter's engine, the plugins
 * and the app's first Dart all start on the main thread, which would freeze an
 * ordinary view animation for most of its length.
 */
internal class AlpineSplash private constructor(
    private val activity: Activity,
    /** The landscape has started: the main thread is free to be blocked. */
    private val onMoving: () -> Unit,
) {
    companion object {
        private const val PREFS = "alpine_splash"

        /** Leaves by itself if Flutter never says it is ready. */
        private const val LONGEST_MS = 10_000L

        fun attach(activity: Activity, onMoving: () -> Unit): AlpineSplash =
            AlpineSplash(activity, onMoving).also { it.show() }

        /**
         * Remembers the app's own mode and language for the next launch.
         * [night] is null when the app follows the phone.
         *
         * From Android 12 the system draws the first screen itself, in the
         * phone's mode, so it has to be told of the app's as well.
         */
        fun remember(activity: Activity, night: Boolean?, language: String) {
            activity.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().run {
                if (night == null) remove("night") else putBoolean("night", night)
                putString("language", language)
                val told = night != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S
                putBoolean("systemTold", told)
                apply()
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                activity.splashScreen.setSplashScreenTheme(
                    when (night) {
                        null -> Resources.ID_NULL
                        true -> R.style.LaunchThemeNight
                        false -> R.style.LaunchThemeDay
                    }
                )
            }
        }

        // `splashTagline` in the ARB files.
        private val TAGLINES = mapOf(
            "en" to "Money, brighter.",
            "am" to "ገንዘብ፣ በብሩህ።",
            "bn" to "টাকা, আরও উজ্জ্বল।",
            "de" to "Geld, nur heller.",
            "fa" to "پول، روشن‌تر.",
            "fr" to "L'argent, plus clair.",
            "hi" to "पैसा, और रौशन।",
            "ms" to "Wang, lebih ceria.",
            "pt" to "Dinheiro, mais claro.",
            "sw" to "Pesa, kwa uwazi zaidi.",
            "ar" to "أموالك أوضح.",
            "es" to "Tu dinero, más claro.",
            "id" to "Uang, lebih cerah.",
            "it" to "I tuoi soldi, più chiari.",
            "th" to "เรื่องเงิน สดใสขึ้น",
        )
    }

    private val main = Handler(Looper.getMainLooper())
    private val night: Boolean

    /** The mode of the still screen before this one, which we start out as. */
    private val groundNight: Boolean
    private val tagline: String

    /** Set in Developer options or by "Remove animations". */
    private val still = Settings.Global.getFloat(
        activity.contentResolver, Settings.Global.ANIMATOR_DURATION_SCALE, 1f,
    ) == 0f

    private var container: FrameLayout? = null
    private var backing: View? = null

    /** uptimeMillis; 0 until known. Read by the render thread. */
    @Volatile private var startAt = 0L
    @Volatile private var exitAsked = false
    @Volatile private var exitAt = 0L
    private var onGone: (() -> Unit)? = null

    init {
        val prefs = activity.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val phoneNight = activity.resources.configuration.uiMode and
            Configuration.UI_MODE_NIGHT_MASK == Configuration.UI_MODE_NIGHT_YES
        night = prefs.getBoolean("night", phoneNight)
        groundNight = if (prefs.getBoolean("systemTold", false)) night else phoneNight
        val language = prefs.getString("language", null) ?: Locale.getDefault().language
        tagline = TAGLINES[language] ?: TAGLINES.getValue("en")
    }

    private fun show() {
        val root = activity.window.decorView as ViewGroup
        // The first frame again, under the surface, until that has drawn one.
        val mode = Configuration(activity.resources.configuration).apply {
            uiMode = uiMode and Configuration.UI_MODE_NIGHT_MASK.inv() or
                if (groundNight) Configuration.UI_MODE_NIGHT_YES else Configuration.UI_MODE_NIGHT_NO
        }
        val first = View(activity).apply {
            background = activity.createConfigurationContext(mode)
                .getDrawable(R.drawable.launch_background)
        }
        backing = first
        val box = FrameLayout(activity).apply {
            isClickable = true
            importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
            addView(first)
            addView(SceneView(activity))
        }
        container = box
        root.addView(box, ViewGroup.LayoutParams(-1, -1))
        // Before Android 12 nothing comes first; after it, the system splash
        // calls [begin] as it goes, but not on every kind of launch.
        main.postDelayed(
            { begin() },
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) 0L else 700L,
        )
        main.postDelayed({ leave {} }, LONGEST_MS)
    }

    /** The system splash is gone: the landscape may start to move. */
    fun begin() {
        if (startAt != 0L) return
        startAt = SystemClock.uptimeMillis()
        WindowCompat.getInsetsController(activity.window, activity.window.decorView).run {
            isAppearanceLightStatusBars = !night
            isAppearanceLightNavigationBars = false
        }
        // Two frames on, so the system splash is really off the screen.
        Choreographer.getInstance().postFrameCallback {
            Choreographer.getInstance().postFrameCallback { onMoving() }
        }
    }

    /** Uncovers the app once the entrance has finished, then calls [then]. */
    fun leave(then: () -> Unit) {
        if (container == null) return then()
        val earlier = onGone
        onGone = { earlier?.invoke(); then() }
        if (exitAsked) return
        begin()
        exitAsked = true
    }

    private fun gone() {
        val box = container ?: return
        container = null
        backing = null
        main.removeCallbacksAndMessages(null)
        (box.parent as? ViewGroup)?.removeView(box)
        onGone?.invoke()
        onGone = null
    }

    private inner class SceneView(context: Context) : SurfaceView(context), SurfaceHolder.Callback {
        private var loop: Loop? = null

        init {
            setZOrderOnTop(true)
            holder.setFormat(PixelFormat.TRANSLUCENT)
            holder.addCallback(this)
        }

        override fun surfaceCreated(holder: SurfaceHolder) = Unit

        override fun surfaceChanged(holder: SurfaceHolder, format: Int, width: Int, height: Int) {
            loop?.finish()
            loop = Loop(holder.surface, width, height, resources.displayMetrics.density)
                .also { it.start() }
        }

        override fun surfaceDestroyed(holder: SurfaceHolder) {
            loop?.finish()
            loop = null
            // Sent to the background mid-way out: nothing left to animate.
            if (exitAsked) main.post { gone() }
        }
    }

    private inner class Loop(
        private val surface: Surface,
        private val width: Int,
        private val height: Int,
        private val density: Float,
    ) : Thread("alpine-splash") {
        @Volatile private var running = true

        fun finish() {
            running = false
            join()
        }

        override fun run() {
            val scene = SplashScene(
                activity, width.toFloat(), height.toFloat(), density, night, groundNight, tagline,
            )
            try {
                scene.prepare()
                var uncovered = false
                while (running) {
                    val now = SystemClock.uptimeMillis()
                    val t = when {
                        startAt == 0L -> 0f
                        still -> SplashScene.ENTRANCE_MS
                        else -> (now - startAt).toFloat()
                    }
                    if (exitAsked && exitAt == 0L && t >= SplashScene.ENTRANCE_MS) {
                        exitAt = now
                        if (!uncovered) {
                            uncovered = true
                            // This frame is opaque, so the swap is unseen.
                            main.post { backing?.visibility = View.GONE }
                        }
                    }
                    // Two frames' grace for the backing to be taken away.
                    val out = if (exitAt == 0L) 0f
                    else ((now - exitAt - 34) / SplashScene.EXIT_MS).coerceIn(0f, 1f)
                    if (!frame(scene, t, out)) break
                    if (out >= 1f) {
                        main.post { gone() }
                        break
                    }
                    val spent = SystemClock.uptimeMillis() - now
                    if (spent < 6) sleep(6 - spent)
                }
            } catch (_: Exception) {
                // A splash must never be what stops the app from opening.
                main.post { gone() }
            } finally {
                scene.recycle()
            }
        }

        private fun frame(scene: SplashScene, t: Float, exit: Float): Boolean {
            if (!surface.isValid) return false
            val canvas = surface.lockHardwareCanvas() ?: return false
            try {
                canvas.drawColor(0, PorterDuff.Mode.CLEAR)
                scene.draw(canvas, t, exit)
            } finally {
                surface.unlockCanvasAndPost(canvas)
            }
            return true
        }
    }
}
