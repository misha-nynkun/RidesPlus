package ru.ridesplusplus.app.core

import android.content.Context
import android.content.SharedPreferences

/** Единое хранилище пользовательских настроек приложения. */
object AppPrefs {
    private const val SUFFIX = "_preferences"

    fun prefs(context: Context): SharedPreferences =
        context.getSharedPreferences(context.packageName + SUFFIX, Context.MODE_PRIVATE)
}

object PrefKeys {
    const val THEME = "themePref"
    const val AMOLED = "amoled"
    const val UI_SCALE = "uiScale"
    const val TEXT_SCALE = "textScale"
    const val SORT_TYPE = "sortType"
    const val BACKGROUND_READING = "background"
    const val AUTO_NOTIFICATION = "autoNotification"
    const val DONATION_HIDE = "donation_hide"
    const val FIRST_TIME = "first_time"

    // Данные таймера «60 минут» в уведомлении.
    const val TIMER_EXPIRY = "timer_expiry"
    const val TIMER_FARE = "timer_fare"
    const val TIMER_NAME = "timer_name"
    const val TIMER_CARD = "timer_card"
}
