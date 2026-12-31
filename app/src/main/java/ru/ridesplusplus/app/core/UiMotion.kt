package ru.ridesplusplus.app.core

import android.app.Activity
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.view.animation.DecelerateInterpolator
import android.view.animation.PathInterpolator

/** Быстрые современные анимации: появление экрана, отклик карточек, reveal-эффекты. */
object UiMotion {
    private const val ENTER_DURATION = 200L
    private val enterInterpolator = PathInterpolator(0.05f, 0.7f, 0.1f, 1f)
    private val pressInterpolator = DecelerateInterpolator()

    fun enterScreen(activity: Activity?) {
        if (activity == null || activity.window == null) return
        val decor = activity.window.decorView ?: return
        decor.post {
            try {
                if (activity.isFinishing || activity.isDestroyed) return@post
                animateContent(activity)
            } catch (_: Throwable) {
            }
        }
    }

    private fun animateContent(activity: Activity) {
        val content = activity.findViewById<View>(android.R.id.content)
        if (content !is ViewGroup || content.childCount == 0) return
        val root = content.getChildAt(0)
        if (root !is ViewGroup) return
        val target = findScrollContent(root) ?: root
        stagger(target)
    }

    private fun findScrollContent(root: ViewGroup): ViewGroup? {
        for (i in 0 until root.childCount) {
            val child = root.getChildAt(i)
            if (child is ViewGroup && child.javaClass.name.endsWith("NestedScrollView")) {
                if (child.childCount > 0 && child.getChildAt(0) is ViewGroup) {
                    return child.getChildAt(0) as ViewGroup
                }
            }
        }
        return null
    }

    private fun stagger(group: ViewGroup) {
        val visible = (0 until group.childCount).count { group.getChildAt(it).visibility == View.VISIBLE }
        if (visible == 0) return
        val step = minOf(18L, ENTER_DURATION / maxOf(1, visible - 1))
        val dy = 10f * group.resources.displayMetrics.density
        var index = 0
        for (i in 0 until group.childCount) {
            val child = group.getChildAt(i)
            if (child.visibility != View.VISIBLE) continue
            val delay = index * step
            val targetAlpha = child.alpha
            child.alpha = 0f
            child.translationY = dy
            child.animate()
                .alpha(targetAlpha)
                .translationY(0f)
                .setStartDelay(delay)
                .setDuration(ENTER_DURATION)
                .setInterpolator(enterInterpolator)
                .start()
            index++
        }
    }

    /** Плавное появление элемента снизу (например, карточки Telegram). */
    fun reveal(view: View?, fromDp: Float = 16f, duration: Long = 180L) {
        if (view == null) return
        view.animate().cancel()
        view.alpha = 0f
        view.translationY = fromDp * view.resources.displayMetrics.density
        view.animate()
            .alpha(1f)
            .translationY(0f)
            .setDuration(duration)
            .setInterpolator(enterInterpolator)
            .start()
    }

    /** Мягкое уменьшение карточки при нажатии; не мешает обычному OnClickListener. */
    fun press(view: View?) {
        if (view == null) return
        view.setOnTouchListener { v, event ->
            when (event.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    v.animate().cancel()
                    v.animate().scaleX(0.97f).scaleY(0.97f)
                        .setDuration(80L)
                        .setInterpolator(pressInterpolator)
                        .start()
                }
                MotionEvent.ACTION_UP, MotionEvent.ACTION_CANCEL -> {
                    v.animate().cancel()
                    v.animate().scaleX(1f).scaleY(1f)
                        .setDuration(140L)
                        .setInterpolator(pressInterpolator)
                        .start()
                }
            }
            false
        }
    }
}
