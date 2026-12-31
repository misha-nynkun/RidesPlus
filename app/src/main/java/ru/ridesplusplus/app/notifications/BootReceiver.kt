package ru.ridesplusplus.app.notifications

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import ru.ridesplusplus.app.data.CardDatabase

class BootReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent?) {
        if (intent?.action != Intent.ACTION_BOOT_COMPLETED) return
        try {
            for (card in CardDatabase.get(context).getAll()) {
                if (card.type == 3 && card.bskReminderEnabled == 1) {
                    BskAlarm.schedule(context, card)
                }
            }
        } catch (_: Throwable) {
        }
        TimerNotifier.reschedule(context)
    }
}
