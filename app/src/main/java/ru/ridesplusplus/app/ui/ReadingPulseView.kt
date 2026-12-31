package ru.ridesplusplus.app.ui

import android.animation.ValueAnimator
import android.content.Context
import android.graphics.Canvas
import android.graphics.Paint
import android.util.AttributeSet
import android.view.View
import android.view.animation.LinearInterpolator
import androidx.core.graphics.ColorUtils
import com.google.android.material.color.MaterialColors

/**
 * Мягкие расходящиеся кольца вокруг иконки NFC. Рисуются в одном Canvas
 * без создания объектов в onDraw, поэтому анимация лёгкая и плавная.
 */
class ReadingPulseView @JvmOverloads constructor(
    context: Context,
    attrs: AttributeSet? = null,
) : View(context, attrs) {
    private val density = resources.displayMetrics.density
    private val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        style = Paint.Style.STROKE
        strokeCap = Paint.Cap.ROUND
    }
    private val baseColor = MaterialColors.getColor(
        context,
        com.google.android.material.R.attr.colorPrimary,
        0xFF2E7D32.toInt(),
    )
    private var phase = 0f
    private var running = false

    private val animator = ValueAnimator.ofFloat(0f, 1f).apply {
        duration = 1150L
        repeatCount = ValueAnimator.INFINITE
        interpolator = LinearInterpolator()
        addUpdateListener {
            phase = it.animatedValue as Float
            invalidate()
        }
    }

    fun start() {
        if (running || !isAttachedToWindow) return
        running = true
        if (!animator.isStarted) animator.start() else animator.resume()
    }

    fun stop() {
        if (!running) return
        running = false
        animator.cancel()
    }

    override fun onAttachedToWindow() {
        super.onAttachedToWindow()
        if (running && !animator.isStarted) animator.start()
    }

    override fun onDetachedFromWindow() {
        stop()
        super.onDetachedFromWindow()
    }

    override fun onDraw(canvas: Canvas) {
        val cx = width / 2f
        val cy = height / 2f
        val maxRadius = minOf(width, height) / 2f - 1.5f * density
        val minRadius = 67f * density
        for (i in 0 until 3) {
            val t = (phase + i / 3f) % 1f
            val radius = minRadius + (maxRadius - minRadius) * t
            val alpha = ((1f - t) * (1f - t) * 0.62f * 255f).toInt().coerceIn(0, 255)
            paint.color = ColorUtils.setAlphaComponent(baseColor, alpha)
            paint.strokeWidth = (2.2f - 0.9f * t) * density
            canvas.drawCircle(cx, cy, radius, paint)
        }
    }
}
