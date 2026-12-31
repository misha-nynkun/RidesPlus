package ru.ridesplusplus.app.core

import android.app.Activity
import android.content.Context
import android.content.res.Configuration
import android.util.DisplayMetrics
import java.util.WeakHashMap

/** Масштаб интерфейса (95–110%) и масштаб текста (100–130%). */
object UiScale {
    const val KEY = PrefKeys.UI_SCALE
    const val DEFAULT_PERCENT = 100
    val VALUES = intArrayOf(95, 100, 105, 110)
    const val TEXT_KEY = PrefKeys.TEXT_SCALE
    const val DEFAULT_TEXT_PERCENT = 100
    val TEXT_VALUES = intArrayOf(100, 110, 120, 130)

    private val signatures = WeakHashMap<Activity, String>()

    fun normalize(percent: Int): Int = if (percent in VALUES) percent else DEFAULT_PERCENT

    fun getPercent(context: Context?): Int {
        if (context == null) return DEFAULT_PERCENT
        return try {
            normalize(ThemeManager.prefs(context).getInt(KEY, DEFAULT_PERCENT))
        } catch (_: Throwable) {
            DEFAULT_PERCENT
        }
    }

    fun normalizeText(percent: Int): Int = if (percent in TEXT_VALUES) percent else DEFAULT_TEXT_PERCENT

    fun getTextPercent(context: Context?): Int {
        if (context == null) return DEFAULT_TEXT_PERCENT
        return try {
            normalizeText(ThemeManager.prefs(context).getInt(TEXT_KEY, DEFAULT_TEXT_PERCENT))
        } catch (_: Throwable) {
            DEFAULT_TEXT_PERCENT
        }
    }

    private fun signature(context: Context): String = try {
        val sp = ThemeManager.prefs(context)
        listOf(
            sp.getString(PrefKeys.THEME, "default") ?: "default",
            sp.getBoolean(PrefKeys.AMOLED, true),
            normalize(sp.getInt(KEY, DEFAULT_PERCENT)),
            normalizeText(sp.getInt(TEXT_KEY, DEFAULT_TEXT_PERCENT)),
        ).joinToString("|")
    } catch (_: Throwable) {
        ""
    }

    /** Если внешний вид изменился на другом экране — мягко пересоздаём Activity. */
    fun checkAndRecreate(activity: Activity?) {
        if (activity == null || activity.isFinishing || activity.isDestroyed) return
        try {
            val applied = signatures[activity]
            val current = signature(activity)
            if (applied != null && applied != current) {
                signatures.remove(activity)
                activity.recreate()
            }
        } catch (_: Throwable) {
        }
    }

    /**
     * Масштабирует плотность ресурсов Activity: вместе с текстом
     * пропорционально меняются отступы, карточки и элементы управления.
     */
    fun wrap(activity: Activity?, base: Context?): Context? {
        if (base == null) return null
        return try {
            if (activity != null) signatures[activity] = signature(base)
            val percent = getPercent(base)
            val textPercent = getTextPercent(base)
            val scaleUi = percent != DEFAULT_PERCENT
            val scaleText = textPercent != DEFAULT_TEXT_PERCENT
            if (!scaleUi && !scaleText) return base
            val config = Configuration(base.resources.configuration)
            if (scaleUi) {
                val scale = percent / 100f
                val metrics: DisplayMetrics = base.resources.displayMetrics
                val baseDpi = if (config.densityDpi > 0) config.densityDpi else metrics.densityDpi
                if (baseDpi <= 0) return base
                config.densityDpi = maxOf(72, Math.round(baseDpi * scale))
                if (config.screenWidthDp > 0) {
                    config.screenWidthDp = maxOf(1, Math.round(config.screenWidthDp / scale))
                }
                if (config.screenHeightDp > 0) {
                    config.screenHeightDp = maxOf(1, Math.round(config.screenHeightDp / scale))
                }
                if (config.smallestScreenWidthDp > 0) {
                    config.smallestScreenWidthDp = maxOf(
                        1,
                        Math.round(config.smallestScreenWidthDp / scale),
                    )
                }
            }
            if (scaleText) {
                val baseFont = if (config.fontScale > 0f) config.fontScale else 1f
                config.fontScale = baseFont * (textPercent / 100f)
            }
            base.createConfigurationContext(config)
        } catch (_: Throwable) {
            base
        }
    }
}
