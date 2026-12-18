package org.suchacharmthing.rides;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

public final class TimerReceiver extends BroadcastReceiver {
    @Override
    public void onReceive(Context context, Intent intent) {
        if (intent == null) return;
        String action = intent.getAction();
        try {
            if (TimerNotifier.ACTION_TICK.equals(action)) {
                TimerNotifier.update(context);
            } else if (TimerNotifier.ACTION_STOP.equals(action)) {
                TimerNotifier.cancel(context);
            } else if (Intent.ACTION_BOOT_COMPLETED.equals(action)) {
                TimerNotifier.reschedule(context);
            }
        } catch (Throwable ignored) {
        }
    }
}
