package ru.ridesplusplus.app.ui

import android.animation.ValueAnimator
import android.graphics.Outline
import android.view.View
import android.view.ViewOutlineProvider
import android.view.animation.PathInterpolator
import androidx.activity.BackEventCompat
import androidx.activity.OnBackPressedCallback

/**
 * Жест «назад» как в современных Android: во время свайпа контент плавно
 * уменьшается, слегка уезжает по направлению жеста, приподнимается со скруглением
 * углов и затем мягко возвращается при отмене. На Android 14+ работает
 * интерактивный predictive back, на более старых версиях — обычный back
 * с системной/темной анимацией закрытия.
 */
class PredictiveBackController(private val activity: BaseActivity) {
    private var root: View? = null
    private var progress = 0f
    private var direction = 1f
    private var radius = 0f
    private var animator: ValueAnimator? = null
    private var finishing = false
    private val density = activity.resources.displayMetrics.density

    private val outlineProvider = object : ViewOutlineProvider() {
        override fun getOutline(view: View, outline: Outline) {
            outline.setRoundRect(0, 0, view.width, view.height, radius)
        }
    }

    fun attach() {
        activity.onBackPressedDispatcher.addCallback(
            activity,
            object : OnBackPressedCallback(true) {
                override fun handleOnBackStarted(backEvent: BackEventCompat) = onStarted(backEvent)
                override fun handleOnBackProgressed(backEvent: BackEventCompat) = onProgressed(backEvent)
                override fun handleOnBackCancelled() = onCancelled()
                override fun handleOnBackPressed() = onPressed()
            },
        )
    }

    private fun onStarted(event: BackEventCompat) {
        if (finishing) return
        cancelAnimator()
        val content = activity.findViewById<View>(android.R.id.content) ?: return
        root = content
        content.animate().cancel()
        content.pivotX = content.width / 2f
        content.pivotY = content.height / 2f
        content.outlineProvider = outlineProvider
        content.clipToOutline = true
        direction = if (event.swipeEdge == BackEventCompat.EDGE_LEFT) 1f else -1f
        progress = 0f
        applyProgress(0f)
    }

    private fun onProgressed(event: BackEventCompat) {
        if (finishing) return
        val content = root ?: return
        progress = event.progress.coerceIn(0f, 1f)
        content.animate().cancel()
        applyProgress(progress)
    }

    private fun applyProgress(p: Float) {
        val content = root ?: return
        val width = content.width.takeIf { it > 0 } ?: activity.resources.displayMetrics.widthPixels
        content.scaleX = 1f - 0.06f * p
        content.scaleY = 1f - 0.06f * p
        content.translationX = direction * width * 0.05f * p
        content.alpha = 1f - 0.16f * p
        radius = 28f * density * p
        content.invalidateOutline()
    }

    private fun onCancelled() {
        val content = root ?: return
        cancelAnimator()
        val from = progress
        animator = ValueAnimator.ofFloat(from, 0f).apply {
            duration = 160L
            interpolator = PathInterpolator(0.05f, 0.7f, 0.1f, 1f)
            addUpdateListener {
                progress = it.animatedValue as Float
                applyProgress(progress)
            }
            addListener(object : android.animation.AnimatorListenerAdapter() {
                override fun onAnimationEnd(animation: android.animation.Animator) {
                    reset(content)
                }
            })
            start()
        }
    }

    private fun onPressed() {
        if (finishing) return
        finishing = true
        root?.animate()?.cancel()
        // Закрытие экрана выполняет системная/темная анимация перехода;
        // при predictive back контент уже визуально сдвинут в сторону жеста.
        activity.finish()
    }

    private fun reset(content: View) {
        content.scaleX = 1f
        content.scaleY = 1f
        content.translationX = 0f
        content.alpha = 1f
        content.clipToOutline = false
        content.outlineProvider = null
        root = null
        progress = 0f
        radius = 0f
    }

    private fun cancelAnimator() {
        animator?.cancel()
        animator = null
    }
}
