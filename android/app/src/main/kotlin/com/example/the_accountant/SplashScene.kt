package com.pranta.the_accountant

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.LinearGradient
import android.graphics.Matrix
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import android.graphics.Shader
import android.graphics.Typeface
import android.view.animation.PathInterpolator
import kotlin.math.max
import kotlin.math.min
import kotlin.math.sin

/**
 * The opening landscape, drawn frame by frame: the mark climbs, the ranges rise
 * under it at different speeds, and the sun (or moon) follows them up.
 *
 * The same picture as `AlpineRange` in alpine_scene.dart, with the same random
 * seed, so a long wait can hand over to the Flutter copy without a jump. Change
 * the two, and SplashScene.swift, together.
 */
internal class SplashScene(
    context: Context,
    private val w: Float,
    private val h: Float,
    private val dp: Float,
    /** The app's own mode, which may differ from the phone's. */
    private val night: Boolean,
    /** The phone's mode, which is what the system splash was drawn in. */
    private val groundNight: Boolean,
    private val tagline: String,
) {
    companion object {
        /** From the flat system splash to the finished picture. */
        const val ENTRANCE_MS = 1150f
        const val EXIT_MS = 380f

        const val GROUND_DAY = 0xFFF1E2FB.toInt()
        const val GROUND_NIGHT = 0xFF242A5A.toInt()

        private val DAY = longArrayOf(
            0xFFD5B5F4, 0xFFA797E6, 0xFFFFF4EB, 0xFFCBC7FF, 0xFF887CDA, 0xFF6559BA,
            0xFF493C92, 0xFF282359, 0xFFF6D3DD, 0xFF8684E6, 0xFFFFF8D5,
        )
        private val NIGHT = longArrayOf(
            0xFF9384DB, 0xFF514DA0, 0xFFD1CAFA, 0xFF797BD1, 0xFF3D438F, 0xFF272D68,
            0xFF141D48, 0xFF0A122D, 0xFF7776CC, 0xFF1F2967, 0xFFFFEFCE,
        )
        private const val MARK = 92f
    }

    private val c = (if (night) NIGHT else DAY).map { it.toInt() }

    private val rangeH = h * .55f
    private val rangeTop = h - rangeH
    private val sx = w / 358f
    private val sy = rangeH / 420f
    private val grid = Matrix().apply { setScale(sx, sy) }

    private val compact = h / dp < 640f
    private val markTop = h * (if (compact) .07f else .19f)

    private val fill = Paint(Paint.ANTI_ALIAS_FLAG)
    private val image = Paint(Paint.FILTER_BITMAP_FLAG)

    private class Star(val x: Float, val y: Float, val r: Float)
    private class Glint(val x: Float, val y: Float, val w: Float, val alpha: Float)

    private val stars = ArrayList<Star>()
    private val glints = ArrayList<Glint>()

    private lateinit var far: Bitmap
    private lateinit var mid: Bitmap
    private lateinit var shores: Bitmap
    private lateinit var front: Bitmap

    private val sky = Paint().apply {
        shader = LinearGradient(
            0f, 0f, 0f, h,
            if (night) intArrayOf(0xFF101736.toInt(), 0xFF303571.toInt(), 0xFF7262BF.toInt())
            else intArrayOf(0xFFD5D2FF.toInt(), 0xFFF6E4FA.toInt(), 0xFFFFD5C3.toInt()),
            floatArrayOf(0f, .52f, .75f),
            Shader.TileMode.CLAMP,
        )
    }

    private fun face(context: Context, file: String): Typeface = try {
        Typeface.createFromAsset(context.assets, "flutter_assets/assets/fonts/$file")
    } catch (_: RuntimeException) {
        Typeface.DEFAULT_BOLD
    }

    private val titlePaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        typeface = face(context, "DMSans-Bold.ttf")
        textSize = 32 * dp
        letterSpacing = -.0375f
        textAlign = Paint.Align.CENTER
        color = if (night) 0xFFFFFFFF.toInt() else 0xFF25213F.toInt()
    }
    private val taglinePaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        typeface = face(context, "DMSans-Medium.ttf")
        textSize = 16 * dp
        textAlign = Paint.Align.CENTER
        color = if (night) 0xFFDDDFFF.toInt() else 0xFF5B5480.toInt()
    }

    // ------------------------------------------------------------ the drawing

    private var seed = 247L
    private fun rand(): Float {
        seed = seed * 16807L % 2147483647L
        return seed / 2147483647f
    }

    /** Paints the ranges once; every frame after that only moves them. */
    fun prepare() {
        seed = 247L
        if (night) {
            repeat(48) {
                val x = (rand() * 358).toInt().toFloat()
                val y = (rand() * 90).toInt().toFloat()
                stars += Star(x * sx, y * sy, (if (rand() > .8f) 1.3f else .65f) * sy)
            }
        }

        far = layer { canvas ->
            poly(canvas, c[0], 0, 91, 31, 78, 61, 90, 89, 71, 119, 92, 169, 82, 213, 114, 248, 88,
                265, 96, 311, 58, 358, 86, 358, 236, 0, 236)
            poly(canvas, c[1], 0, 91, 56, 113, 94, 86, 111, 100, 155, 69, 170, 71, 197, 38, 216, 64,
                229, 68, 258, 104, 310, 84, 358, 103, 358, 233, 0, 233)
            poly(canvas, c[2], 128, 89, 155, 69, 170, 71, 197, 38, 216, 64, 229, 68, 251, 96,
                218, 78, 220, 90, 202, 74, 201, 85, 190, 69, 160, 92, 163, 78)
            poly(canvas, c[3], 197, 38, 216, 64, 229, 68, 251, 96, 220, 79, 220, 90, 203, 74,
                202, 85, 196, 63, 184, 69)
            // Solid to the foot, for while the nearer land is still rising.
            poly(canvas, c[1], 0, 230, 358, 230, 358, 421, 0, 421)
        }
        mid = layer { canvas ->
            poly(canvas, c[4], 0, 97, 38, 120, 66, 116, 117, 148, 166, 124, 193, 125, 249, 104,
                263, 108, 316, 73, 358, 94, 358, 236, 0, 236)
            shape(canvas, c[5]) {
                moveTo(0f, 109f)
                quadTo(48f, 114f, 118f, 163f)
                lineTo(194f, 193f)
                quadTo(235f, 146f, 296f, 134f)
                lineTo(358f, 103f)
                lineTo(358f, 237f)
                lineTo(0f, 237f)
                close()
            }
            poly(canvas, c[6], 0, 136, 45, 151, 90, 180, 133, 191, 213, 225, 0, 225)
            poly(canvas, c[6], 358, 133, 325, 148, 297, 178, 240, 201, 211, 225, 358, 225)
            grove(canvas, 0, 139, 130, 28, 42, c[6], 59)
            grove(canvas, 358, 139, -117, 31, 34, c[6], 67)
            // The lake.
            canvas.drawRect(0f, 224 * sy, w, rangeH, Paint().apply {
                shader = LinearGradient(
                    0f, 224 * sy, 0f, rangeH, c[8], c[9], Shader.TileMode.CLAMP,
                )
            })
        }
        for (i in 0 until 92) {
            val x = Math.floor(256.0 + (rand() - .5f) * (25 + i * 1.35f)).toFloat()
            val gw = 2 + (rand() * 24).toInt()
            glints += Glint(x * sx, (225 + i * 1.54f) * sy, gw * sx, .16f + rand() * .5f)
        }
        shores = layer { canvas ->
            poly(canvas, c[6], 0, 191, 117, 208, 183, 230, 0, 245)
            poly(canvas, c[6], 358, 183, 311, 198, 255, 219, 217, 228, 358, 239)
            grove(canvas, 0, 195, 128, 65, 34, c[6], 20)
            grove(canvas, 358, 196, -102, 62, 32, c[6], 25)
            poly(canvas, c[6], 0, 233, 54, 247, 105, 272, 155, 284, 0, 297)
            poly(canvas, c[6], 358, 239, 293, 255, 248, 267, 358, 277)
            grove(canvas, 0, 245, 113, 73, 39, c[6], 35)
            grove(canvas, 358, 241, -90, 51, 32, c[6], 26)
        }
        front = layer { canvas ->
            shape(canvas, c[7]) {
                moveTo(0f, 271f)
                quadTo(83f, 319f, 114f, 371f)
                lineTo(190f, 408f)
                lineTo(259f, 368f)
                lineTo(358f, 313f)
                lineTo(358f, 421f)
                lineTo(0f, 421f)
                close()
            }
            grove(canvas, 0, 302, 168, 155, 42, c[7], 113)
            grove(canvas, 358, 334, -125, 125, 36, c[7], 60)
        }
    }

    private fun layer(draw: (Canvas) -> Unit): Bitmap {
        val b = Bitmap.createBitmap(max(1, w.toInt()), max(1, rangeH.toInt()), Bitmap.Config.ARGB_8888)
        draw(Canvas(b))
        return b
    }

    private fun shape(canvas: Canvas, color: Int, build: Path.() -> Unit) {
        val p = Path().apply(build)
        p.transform(grid)
        fill.color = color
        canvas.drawPath(p, fill)
    }

    private fun poly(canvas: Canvas, color: Int, vararg pts: Int) = shape(canvas, color) {
        moveTo(pts[0].toFloat(), pts[1].toFloat())
        for (i in 2 until pts.size - 1 step 2) lineTo(pts[i].toFloat(), pts[i + 1].toFloat())
        close()
    }

    private val fir = Path().apply {
        val pts = intArrayOf(
            0, -100, -7, -75, -4, -77, -12, -57, -7, -59, -17, -39, -11, -42, -22, -19, -15, -23,
            -27, -2, -3, -6, -3, 8, 3, 8, 3, -6, 27, -2, 15, -23, 22, -19, 11, -42, 17, -39, 7, -59,
            12, -57, 4, -77, 7, -75,
        )
        moveTo(0f, -100f)
        for (i in 2 until pts.size - 1 step 2) lineTo(pts[i].toFloat(), pts[i + 1].toFloat())
        close()
    }

    private fun grove(
        canvas: Canvas, x: Int, y: Int, gw: Int, gh: Int, n: Int, color: Int, dy: Int,
    ) {
        fill.color = color
        for (i in 0 until n) {
            val f = i / n.toFloat()
            val s = gh * (.31f + .75f * rand()) * (1 - f * .68f)
            canvas.save()
            canvas.translate((x + gw * f) * sx, (y + dy * f) * sy)
            canvas.scale(s / 100 * sy, s / 100 * sy)
            canvas.drawPath(fir, fill)
            canvas.restore()
        }
    }

    // --------------------------------------------------------------- a frame

    // The mark leads; the land comes up from under the screen after it, the
    // nearest ground travelling furthest.
    private val climbEase = PathInterpolator(.3f, 0f, .1f, 1f)
    private val riseEase = PathInterpolator(.22f, .8f, .24f, 1f)
    private val easeOut = PathInterpolator(0f, 0f, .2f, 1f)
    private val easeIn = PathInterpolator(.4f, 0f, 1f, 1f)

    private fun phase(t: Float, from: Float, to: Float) = ((t - from) / (to - from)).coerceIn(0f, 1f)

    /**
     * Draws the picture [t] ms after the system splash went, [exit] of the way
     * (0 to 1) through leaving.
     */
    fun draw(canvas: Canvas, t: Float, exit: Float) {
        val leave = easeIn.getInterpolation(exit)
        val layer = if (exit > 0) {
            canvas.saveLayerAlpha(null, ((1 - easeOut.getInterpolation(exit)) * 255).toInt())
        } else -1

        canvas.drawColor(if (groundNight) GROUND_NIGHT else GROUND_DAY)
        val skyIn = easeOut.getInterpolation(phase(t, 0f, 450f))
        sky.alpha = (skyIn * 255).toInt()
        canvas.drawRect(0f, 0f, w, h, sky)

        fun rise(from: Float, to: Float) = riseEase.getInterpolation(phase(t, from, to))
        fun land(b: Bitmap, from: Float, to: Float, travel: Float, sink: Float) {
            val p = rise(from, to)
            canvas.drawBitmap(b, 0f, rangeTop + rangeH * travel * (1 - p) + sink * leave * dp, image)
        }

        drawSky(canvas, t, rise(260f, 1120f), skyIn, leave)
        land(far, 40f, 820f, .95f, 28f)
        land(mid, 90f, 900f, 1f, 48f)
        drawGlints(canvas, t, rise(90f, 900f), leave)
        land(shores, 140f, 980f, 1.05f, 72f)
        land(front, 190f, 1060f, 1.1f, 114f)

        val climb = climbEase.getInterpolation(phase(t, 0f, 700f))
        val rest = (h - MARK * dp) / 2
        drawMark(canvas, rest + (markTop - rest) * climb - 14 * dp * leave)

        val word = phase(t, 560f, 900f)
        if (word > 0) {
            val p = easeOut.getInterpolation(word)
            val lift = (10 * (1 - p) - 14 * leave) * dp
            val top = markTop + (MARK + 20) * dp + lift
            titlePaint.alpha = (p * 255).toInt()
            canvas.drawText("The Accountant", w / 2, top + 32 * dp, titlePaint)
            val p2 = easeOut.getInterpolation(phase(t, 650f, 990f))
            taglinePaint.alpha = (p2 * 255).toInt()
            canvas.drawText(tagline, w / 2, top + 61 * dp, taglinePaint)
        }
        if (layer >= 0) canvas.restoreToCount(layer)
    }

    private fun tint(color: Int, alpha: Float): Int =
        (color and 0x00FFFFFF) or ((alpha.coerceIn(0f, 1f) * 255).toInt() shl 24)

    private fun drawSky(canvas: Canvas, t: Float, up: Float, shown: Float, leave: Float) {
        canvas.save()
        canvas.translate(0f, rangeTop)
        val cx = 262 * sx
        val cy = 59 * sy + (1 - up) * rangeH + leave * 40 * dp
        // The halo breathes, slowly.
        val breath = 1 + .035f * sin(t / 900f) * up
        fill.color = tint(c[10], .1f * shown)
        canvas.drawCircle(cx, cy, 54 * sy * breath, fill)
        fill.color = tint(c[10], .17f * shown)
        canvas.drawCircle(cx, cy, 41 * sy * breath, fill)
        fill.color = tint(c[10], shown)
        if (night) {
            canvas.save()
            canvas.translate(cx, cy)
            canvas.scale(sy, sy)
            canvas.drawPath(crescent, fill)
            canvas.restore()
            for ((i, s) in stars.withIndex()) {
                val twinkle = .72f * (.7f + .3f * sin(t / 420f + i * 1.7f))
                fill.color = tint(0xFFFFFFFF.toInt(), twinkle * shown)
                canvas.drawCircle(s.x, s.y, s.r, fill)
            }
        } else {
            canvas.drawCircle(cx, cy, 31 * sy, fill)
            // The birds glide in and keep drifting.
            birds.color = tint(0xFF64529C.toInt(), up)
            birds.strokeWidth = 1.6f * sy
            canvas.translate((-26 * (1 - up)) * dp + t / 1000f * 1.4f * dp, (8 * (1 - up)) * dp)
            canvas.drawPath(flock, birds)
        }
        canvas.restore()
    }

    private val birds = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        style = Paint.Style.STROKE
        strokeCap = Paint.Cap.ROUND
    }
    private val flock = Path().apply {
        moveTo(45f, 61f)
        rQuadTo(7f, -3f, 11f, 3f)
        rQuadTo(4f, -7f, 12f, -6f)
        rMoveTo(14f, -16f)
        rQuadTo(6f, -2f, 9f, 3f)
        rQuadTo(3f, -6f, 9f, -5f)
        rMoveTo(7f, 20f)
        rQuadTo(4f, -1f, 6f, 2f)
        rQuadTo(2f, -4f, 6f, -3f)
        transform(grid)
    }

    /** The moon: a disc with another taken out of it, tips at (7,-30), (29,10). */
    private val crescent = Path().apply {
        arcThrough(7f, -30f, 29f, 10f, 31f, outer = true)
        arcThrough(29f, 10f, 7f, -30f, 29f, outer = false)
        close()
    }

    private fun Path.arcThrough(
        x0: Float, y0: Float, x1: Float, y1: Float, r: Float, outer: Boolean,
    ) {
        // The centre lies to the lower left of the chord for the outer arc's
        // long way round, and to the upper right for the inner one.
        val mx = (x0 + x1) / 2
        val my = (y0 + y1) / 2
        val dx = x1 - x0
        val dy = y1 - y0
        val len = kotlin.math.hypot(dx, dy)
        val off = kotlin.math.sqrt(max(0f, r * r - len * len / 4))
        // Unit normal pointing away from the lit side.
        val nx = -kotlin.math.abs(dy) / len
        val ny = kotlin.math.abs(dx) / len
        val side = if (outer) 1f else -1f
        val cx = mx + nx * off * side
        val cy = my + ny * off * side
        val a0 = Math.toDegrees(kotlin.math.atan2((y0 - cy).toDouble(), (x0 - cx).toDouble())).toFloat()
        val a1 = Math.toDegrees(kotlin.math.atan2((y1 - cy).toDouble(), (x1 - cx).toDouble())).toFloat()
        var sweep = a1 - a0
        if (outer) {
            while (sweep >= 0) sweep -= 360f
        } else {
            while (sweep <= -180) sweep += 360f
            while (sweep > 180) sweep -= 360f
        }
        arcTo(RectF(cx - r, cy - r, cx + r, cy + r), a0, sweep, outer)
    }

    private fun drawGlints(canvas: Canvas, t: Float, up: Float, leave: Float) {
        if (up <= 0) return
        canvas.save()
        canvas.translate(0f, rangeTop + rangeH * (1 - up) + 48 * leave * dp)
        for ((i, g) in glints.withIndex()) {
            val shimmer = .75f + .25f * sin(t / 260f + i * 2.1f)
            fill.color = tint(c[10], g.alpha * shimmer * up)
            val drift = sin(t / 700f + i) * 1.6f * dp
            canvas.drawRect(g.x + drift, g.y, g.x + g.w + drift, g.y + 1.3f * sy, fill)
        }
        canvas.restore()
    }

    // The app mark, on its own 92-unit grid; res/drawable/splash_mark.xml is
    // the same drawing for the system splash.
    private val markFill = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        shader = LinearGradient(
            0f, 0f, 45f, 90f, 0xFFA88CFF.toInt(), 0xFF5131C3.toInt(), Shader.TileMode.CLAMP,
        )
    }
    private val line = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        style = Paint.Style.STROKE
        strokeJoin = Paint.Join.ROUND
    }
    private val roof = Path().apply {
        moveTo(20f, 43f); lineTo(42f, 21f); quadTo(45f, 18f, 48f, 22f); lineTo(62f, 39f)
    }
    private val wallet = Path().apply {
        moveTo(68f, 45f); rLineTo(0f, -2f); rQuadTo(0f, -5f, -6f, -5f); lineTo(27f, 38f)
        rQuadTo(-7f, 0f, -7f, 7f); rLineTo(0f, 18f); rQuadTo(0f, 7f, 7f, 7f); rLineTo(35f, 0f)
        rQuadTo(6f, 0f, 6f, -6f); rLineTo(0f, -4f)
    }

    private fun drawMark(canvas: Canvas, top: Float) {
        canvas.save()
        canvas.translate((w - MARK * dp) / 2, top)
        canvas.scale(dp, dp)
        canvas.drawRoundRect(1f, 1f, 91f, 91f, 27f, 27f, markFill)
        line.strokeCap = Paint.Cap.BUTT
        line.strokeWidth = 1f
        line.color = 0x66FFFFFF
        canvas.drawRoundRect(1f, 1f, 91f, 91f, 27f, 27f, line)
        line.strokeWidth = 6f
        line.color = 0xFFDED2FF.toInt()
        canvas.drawPath(roof, line)
        line.strokeCap = Paint.Cap.ROUND
        line.color = 0xFFFFFFFF.toInt()
        canvas.drawPath(wallet, line)
        fill.color = 0xFFFFFFFF.toInt()
        canvas.drawRoundRect(50f, 46f, 74f, 62f, 8f, 8f, fill)
        fill.color = 0xFF714DDA.toInt()
        canvas.drawCircle(58f, 54f, 3f, fill)
        canvas.restore()
    }

    fun recycle() {
        if (::far.isInitialized) far.recycle()
        if (::mid.isInitialized) mid.recycle()
        if (::shores.isInitialized) shores.recycle()
        if (::front.isInitialized) front.recycle()
    }
}
