package ru.ridesplusplus.app.core

import android.content.Context
import android.graphics.drawable.GradientDrawable
import android.view.View
import android.view.ViewGroup
import android.widget.LinearLayout
import android.widget.TextView

/** Тональная Material You-подсветка карточки баланса. */
object CardTint {
    fun applyBalance(card: LinearLayout?, resource: Long) {
        if (card == null) return
        val ctx = card.context
        val trips = maxOf(0L, resource / Formats.FARE_SINGLE)
        val (bgFallback, fgFallback) = when {
            trips <= 0L -> 0xFFF9DEDC.toInt() to 0xFF410E0B.toInt()
            trips <= 2L -> 0xFFE8DEF8.toInt() to 0xFF1D192B.toInt()
            else -> 0xFFD8F5D2.toInt() to 0xFF002204.toInt()
        }
        val bg = when {
            trips <= 0L -> ThemeManager.color(ctx, com.google.android.material.R.attr.colorErrorContainer, bgFallback)
            trips <= 2L -> ThemeManager.color(ctx, com.google.android.material.R.attr.colorTertiaryContainer, bgFallback)
            else -> ThemeManager.color(ctx, com.google.android.material.R.attr.colorPrimaryContainer, bgFallback)
        }
        val fg = when {
            trips <= 0L -> ThemeManager.color(ctx, com.google.android.material.R.attr.colorOnErrorContainer, fgFallback)
            trips <= 2L -> ThemeManager.color(ctx, com.google.android.material.R.attr.colorOnTertiaryContainer, fgFallback)
            else -> ThemeManager.color(ctx, com.google.android.material.R.attr.colorOnPrimaryContainer, fgFallback)
        }
        val drawable = GradientDrawable()
        drawable.shape = GradientDrawable.RECTANGLE
        drawable.setColor(bg)
        drawable.cornerRadius = 28f * ctx.resources.displayMetrics.density
        card.background = drawable
        tintText(card, fg)
    }

    private fun tintText(view: View, color: Int) {
        if (view is TextView) view.setTextColor(color)
        if (view is ViewGroup) {
            for (i in 0 until view.childCount) tintText(view.getChildAt(i), color)
        }
    }
}
