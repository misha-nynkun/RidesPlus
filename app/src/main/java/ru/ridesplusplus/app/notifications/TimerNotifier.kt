package ru.ridesplusplus.app.notifications

import android.Manifest
import android.app.Activity
import android.app.AlarmManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.ContextCompat
import ru.ridesplusplus.app.R
import ru.ridesplusplus.app.core.AppPrefs
import ru.ridesplusplus.app.core.PrefKeys
import ru.ridesplusplus.app.core.ThemeManager
import ru.ridesplusplus.app.data.CardInfo
import java.util.Locale

/**
 * Тихий постоянный отсчёт 60 минут после поездки в наземном транспорте.
 * Уведомление не убирается кнопкой «Очистить всё»; скрывается своей кнопкой.
 */
object TimerNotifier {
    const val ACTION_TICK = "ru.ridesplusplus.app.TIMER_TICK"
    const val ACTION_STOP = "ru.ridesplusplus.app.TIMER_STOP"
    const val CHANNEL_ID = "transfer_timer"
    private const val NOTIFICATION_ID = 7712
    private const val ALARM_REQUEST = 7711

    fun ensurePermission(activity: Activity?) {
        if (activity == null || Build.VERSION.SDK_INT < 33) return
        try {
            if (ContextCompat.checkSelfPermission(activity, Manifest.permission.POST_NOTIFICATIONS) !=
                PackageManager.PERMISSION_GRANTED
            ) {
                activity.requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 7713)
            }
        } catch (_: Throwable) {
        }
    }

    /** Вызывается после сохранения считанной карты. */
    fun onCardRead(ctx: Context, card: CardInfo) {
        if (card.type == CardInfo.TYPE_BSK) {
            val current = AppPrefs.prefs(ctx).getString(PrefKeys.TIMER_CARD, "") ?: ""
            if (current.isEmpty() || current == card.number) cancel(ctx)
            return
        }
        if (!card.transferActive() || !card.matchesCurrentRide()) {
            // Сканирование другой карты не должно молча убирать активный таймер.
            val prefs = AppPrefs.prefs(ctx)
            val current = prefs.getString(PrefKeys.TIMER_CARD, "") ?: ""
            if (current.isEmpty() || current == card.number) cancel(ctx)
            return
        }
        val expiry = System.currentTimeMillis() + card.secondsLeft() * 1000L
        AppPrefs.prefs(ctx).edit()
            .putLong(PrefKeys.TIMER_EXPIRY, expiry)
            .putInt(PrefKeys.TIMER_FARE, card.nextTransferFare())
            .putString(PrefKeys.TIMER_NAME, card.name)
            .putString(PrefKeys.TIMER_CARD, card.number)
            .apply()
        if (show(ctx, expiry, card.nextTransferFare(), card.name)) schedule(ctx)
    }

    fun update(ctx: Context) {
        val prefs = AppPrefs.prefs(ctx)
        val expiry = prefs.getLong(PrefKeys.TIMER_EXPIRY, 0L)
        if (expiry <= System.currentTimeMillis()) {
            cancel(ctx)
            return
        }
        val fare = prefs.getInt(PrefKeys.TIMER_FARE, 16)
        val name = prefs.getString(PrefKeys.TIMER_NAME, "") ?: ""
        if (show(ctx, expiry, fare, name)) schedule(ctx)
    }

    fun reschedule(ctx: Context) {
        val prefs = AppPrefs.prefs(ctx)
        val expiry = prefs.getLong(PrefKeys.TIMER_EXPIRY, 0L)
        if (expiry > System.currentTimeMillis()) {
            update(ctx)
            schedule(ctx)
        } else if (expiry != 0L) {
            cancel(ctx)
        }
    }

    fun cancel(ctx: Context) {
        try {
            NotificationManagerCompat.from(ctx).cancel(NOTIFICATION_ID)
        } catch (_: Throwable) {
        }
        try {
            val am = ctx.getSystemService(Context.ALARM_SERVICE) as? AlarmManager
            am?.cancel(tickIntent(ctx))
        } catch (_: Throwable) {
        }
        AppPrefs.prefs(ctx).edit()
            .remove(PrefKeys.TIMER_EXPIRY)
            .remove(PrefKeys.TIMER_FARE)
            .remove(PrefKeys.TIMER_NAME)
            .remove(PrefKeys.TIMER_CARD)
            .apply()
    }

    private fun show(ctx: Context, expiry: Long, fare: Int, name: String): Boolean {
        if (Build.VERSION.SDK_INT >= 33) {
            try {
                if (ContextCompat.checkSelfPermission(ctx, Manifest.permission.POST_NOTIFICATIONS) !=
                    PackageManager.PERMISSION_GRANTED
                ) {
                    return false
                }
            } catch (_: Throwable) {
                return false
            }
        }
        return try {
            ensureChannel(ctx)
            val left = maxOf(0L, expiry - System.currentTimeMillis())
            val time = format(left)
            val cost = if (fare <= 0) "следующая поездка бесплатно" else "следующая поездка $fare ₽"
            val text = "До обнуления $time · $cost"
            val title = "Тариф «60 минут» активен"
            val full = text + if (name.isEmpty()) "" else "\nКарта: $name"
            val seconds = (left / 1000L).coerceIn(0L, 3600L).toInt()

            val builder = NotificationCompat.Builder(ctx, CHANNEL_ID)
                .setSmallIcon(R.drawable.ic_timer_notification)
                .setContentTitle(title)
                .setContentText(text)
                .setStyle(NotificationCompat.BigTextStyle().bigText(full))
                .setOngoing(true)
                .setAutoCancel(false)
                .setOnlyAlertOnce(true)
                .setSilent(true)
                .setProgress(3600, seconds, false)
                .setPriority(NotificationCompat.PRIORITY_LOW)
                .setCategory(NotificationCompat.CATEGORY_STATUS)
                .setVisibility(NotificationCompat.VISIBILITY_PRIVATE)
                .setShowWhen(false)
                .setColor(ThemeManager.color(ctx, com.google.android.material.R.attr.colorPrimary, ThemeManager.DEFAULT_ACCENT))

            val launch = ctx.packageManager.getLaunchIntentForPackage(ctx.packageName)
            if (launch != null) {
                launch.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
                builder.setContentIntent(PendingIntent.getActivity(ctx, 7710, launch, piFlags()))
            }
            val hide = PendingIntent.getBroadcast(
                ctx,
                7714,
                Intent(ctx, TimerReceiver::class.java).setAction(ACTION_STOP),
                piFlags(),
            )
            builder.addAction(R.drawable.ic_timer_notification, "Скрыть", hide)
            val nm = NotificationManagerCompat.from(ctx)
            nm.notify(NOTIFICATION_ID, builder.build())
            true
        } catch (_: Throwable) {
            false
        }
    }

    fun ensureChannel(ctx: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val nm = ctx.getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager ?: return
        if (nm.getNotificationChannel(CHANNEL_ID) != null) return
        val channel = NotificationChannel(
            CHANNEL_ID,
            "Пересадочный таймер",
            NotificationManager.IMPORTANCE_LOW,
        ).apply {
            description = "Тихий отсчёт 60 минут после поездки в наземном транспорте"
            setSound(null, null)
            enableVibration(false)
            setShowBadge(false)
            lockscreenVisibility = Notification.VISIBILITY_PRIVATE
        }
        nm.createNotificationChannel(channel)
    }

    private fun schedule(ctx: Context) {
        try {
            val am = ctx.getSystemService(Context.ALARM_SERVICE) as? AlarmManager ?: return
            val at = System.currentTimeMillis() + 1000L
            am.setRepeating(AlarmManager.RTC, at, 10_000L, tickIntent(ctx))
        } catch (_: Throwable) {
        }
    }

    private fun tickIntent(ctx: Context): PendingIntent {
        val i = Intent(ctx, TimerReceiver::class.java).setAction(ACTION_TICK)
        return PendingIntent.getBroadcast(ctx, ALARM_REQUEST, i, piFlags())
    }

    private fun piFlags(): Int = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
    } else {
        PendingIntent.FLAG_UPDATE_CURRENT
    }

    fun format(millis: Long): String {
        val total = maxOf(0L, millis / 1000L)
        return String.format(Locale.US, "%d:%02d", total / 60L, total % 60L)
    }
}
