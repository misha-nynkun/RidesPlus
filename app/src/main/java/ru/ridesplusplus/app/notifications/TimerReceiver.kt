package ru.ridesplusplus.app.notifications

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

class TimerReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent?) {
        if (intent == null) return
        try {
            when (intent.action) {
                TimerNotifier.ACTION_TICK -> TimerNotifier.update(context)
                TimerNotifier.ACTION_STOP -> TimerNotifier.cancel(context)
                Intent.ACTION_BOOT_COMPLETED -> TimerNotifier.reschedule(context)
            }
        } catch (_: Throwable) {
        }
    }
}
