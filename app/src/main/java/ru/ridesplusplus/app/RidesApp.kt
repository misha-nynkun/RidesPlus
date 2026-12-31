package ru.ridesplusplus.app

import android.app.Application
import android.app.NotificationChannel
import android.app.NotificationManager
import android.os.Build
import ru.ridesplusplus.app.core.ThemeManager
import ru.ridesplusplus.app.notifications.TimerNotifier

class RidesApp : Application() {
    override fun onCreate() {
        super.onCreate()
        ThemeManager.applyNightMode(this)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val nm = getSystemService(NotificationManager::class.java) ?: return
            val channel = NotificationChannel(
                getString(R.string.channel_id),
                getString(R.string.channel_name),
                NotificationManager.IMPORTANCE_DEFAULT,
            ).apply {
                description = getString(R.string.channel_description)
            }
            nm.createNotificationChannel(channel)
            TimerNotifier.ensureChannel(this)
        }
    }
}
