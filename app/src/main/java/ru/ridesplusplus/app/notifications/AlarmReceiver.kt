package ru.ridesplusplus.app.notifications

import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import ru.ridesplusplus.app.R
import ru.ridesplusplus.app.core.Formats
import ru.ridesplusplus.app.data.CardDatabase
import ru.ridesplusplus.app.ui.CardActivity

/** Напоминание по БСК: «Пора пополнить». */
class AlarmReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent?) {
        val number = intent?.getStringExtra("cardNumber") ?: return
        val db = CardDatabase.get(context)
        val card = db.getByNumber(number) ?: return
        card.bskReminderEnabled = 0
        db.upsert(card)

        try {
            val flags = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            } else {
                PendingIntent.FLAG_UPDATE_CURRENT
            }
            val contentIntent = PendingIntent.getActivity(
                context,
                0,
                Intent(context, CardActivity::class.java)
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
                    .putExtra("cardNumber", card.number),
                flags,
            )
            val notification = NotificationCompat.Builder(context, context.getString(R.string.channel_id))
                .setSmallIcon(R.drawable.ic_alarm)
                .setContentTitle(card.name.take(512))
                .setContentText(context.getString(R.string.bsk_notify_text))
                .setContentIntent(contentIntent)
                .setAutoCancel(true)
                .setOnlyAlertOnce(true)
                .build()
            NotificationManagerCompat.from(context)
                .notify(Formats.notificationIdForCard(card.number), notification)
        } catch (_: Throwable) {
        }
    }
}
