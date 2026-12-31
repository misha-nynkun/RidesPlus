package ru.ridesplusplus.app.notifications

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build
import ru.ridesplusplus.app.core.Formats
import ru.ridesplusplus.app.data.CardInfo

object BskAlarm {
    private const val ACTION_REMIND = "ru.ridesplusplus.app.BSK_REMIND"

    private fun pendingIntent(context: Context, card: CardInfo): PendingIntent {
        val intent = Intent(context, AlarmReceiver::class.java).apply {
            action = ACTION_REMIND
            putExtra("cardNumber", card.number)
        }
        val flags = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        } else {
            PendingIntent.FLAG_UPDATE_CURRENT
        }
        return PendingIntent.getBroadcast(
            context,
            Formats.notificationIdForCard(card.number),
            intent,
            flags,
        )
    }

    fun schedule(context: Context, card: CardInfo) {
        try {
            val am = context.getSystemService(Context.ALARM_SERVICE) as? AlarmManager ?: return
            val triggerAt = Formats.alarmTime(
                card.resource,
                card.bskDaysBefore,
                card.bskNotifyHour,
                card.bskNotifyMinute,
            )
            am.set(AlarmManager.RTC_WAKEUP, triggerAt, pendingIntent(context, card))
        } catch (_: Throwable) {
        }
    }

    fun cancel(context: Context, card: CardInfo) {
        try {
            val am = context.getSystemService(Context.ALARM_SERVICE) as? AlarmManager ?: return
            am.cancel(pendingIntent(context, card))
        } catch (_: Throwable) {
        }
    }
}
