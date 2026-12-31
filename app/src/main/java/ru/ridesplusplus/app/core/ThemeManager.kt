package ru.ridesplusplus.app.core

import android.app.Activity
import android.content.Context
import android.content.res.Configuration
import android.graphics.drawable.ColorDrawable
import android.os.Build
import android.view.View
import android.view.Window
import android.view.WindowManager
import androidx.appcompat.app.AppCompatDelegate
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsControllerCompat
import com.google.android.material.color.MaterialColors
import ru.ridesplusplus.app.R

/**
 * Темы приложения. Акцентный цвет всегда фирменный зелёный «Подорожника»
 * (палитра brand_* в ресурсах), поэтому пользовательских акцентов больше нет.
 */
object ThemeManager {
    const val DEFAULT_ACCENT = 0xFF2E7D32.toInt()
    private const val FALLBACK_DARK_SURFACE = 0xFF111411.toInt()
    private const val FALLBACK_LIGHT_SURFACE = 0xFFFCFDF6.toInt()
    private const val FALLBACK_DARK_NAV = 0xFF111411.toInt()

    fun prefs(context: Context) = AppPrefs.prefs(context)

    /** Применяет AMOLED-оверлей (до setContentView) и системные панели. */
    fun apply(activity: Activity?) {
        if (activity == null) return
        try {
            val night = isNight(activity)
            if (night && prefs(activity).getBoolean(PrefKeys.AMOLED, true)) {
                activity.theme.applyStyle(R.style.ThemeOverlay_Rides_Amoled, true)
            }
            applyBars(activity, night)
            val decor = activity.window?.decorView
            if (decor != null) {
                decor.post {
                    try {
                        applyBars(activity, night)
                    } catch (_: Throwable) {
                    }
                }
            }
        } catch (_: Throwable) {
        }
    }

    fun isNight(context: Context): Boolean {
        val mode = context.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK
        return mode == Configuration.UI_MODE_NIGHT_YES
    }

    /** Сохраняет выбранный режим темы для AppCompatDelegate. */
    fun applyNightMode(context: Context) {
        val pref = prefs(context).getString(PrefKeys.THEME, "default") ?: "default"
        val mode = when (pref) {
            "light" -> AppCompatDelegate.MODE_NIGHT_NO
            "dark" -> AppCompatDelegate.MODE_NIGHT_YES
            else -> AppCompatDelegate.MODE_NIGHT_FOLLOW_SYSTEM
        }
        try {
            AppCompatDelegate.setDefaultNightMode(mode)
        } catch (_: Throwable) {
        }
    }

    fun color(context: Context, attr: Int, fallback: Int): Int {
        return try {
            MaterialColors.getColor(context, attr, fallback)
        } catch (_: Throwable) {
            fallback
        }
    }

    @Suppress("DEPRECATION")
    fun applyBars(activity: Activity, night: Boolean) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.LOLLIPOP) return
        val window: Window = activity.window ?: return
        val surface = color(
            activity,
            com.google.android.material.R.attr.colorSurface,
            if (night) FALLBACK_DARK_SURFACE else FALLBACK_LIGHT_SURFACE,
        )
        window.addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS)
        window.statusBarColor = surface
        // На Android 6–7 нет светлых иконок навигации: для светлой темы
        // оставляем тёмную панель, чтобы кнопки были видны.
        val navColor = if (!night && Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
            FALLBACK_DARK_NAV
        } else {
            surface
        }
        window.navigationBarColor = navColor
        window.setBackgroundDrawable(ColorDrawable(surface))
        val decor: View? = window.decorView
        if (decor != null) {
            decor.setBackgroundColor(surface)
            val controller: WindowInsetsControllerCompat = WindowCompat.getInsetsController(window, decor)
            controller.isAppearanceLightStatusBars = !night
            controller.isAppearanceLightNavigationBars = !night
            var flags = View.SYSTEM_UI_FLAG_LAYOUT_STABLE
            if (!night) {
                flags = flags or View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    flags = flags or View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR
                }
            }
            decor.systemUiVisibility = flags
        }
    }
}
