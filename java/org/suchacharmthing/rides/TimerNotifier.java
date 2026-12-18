package org.suchacharmthing.rides;

import android.app.Activity;
import android.app.AlarmManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.os.Build;

import java.util.Locale;

/**
 * A silent, ongoing notification that counts down the 60-minute transfer window.
 * It is not removed by "Clear all": the user can dismiss it with its own action.
 */
public final class TimerNotifier {
    public static final String ACTION_TICK = "org.suchacharmthing.rides.TIMER_TICK";
    public static final String ACTION_STOP = "org.suchacharmthing.rides.TIMER_STOP";
    public static final String CHANNEL_ID = "transfer_timer";
    private static final int NOTIFICATION_ID = 7712;
    private static final int ALARM_REQUEST = 7711;

    private TimerNotifier() {}

    public static void ensurePermission(Activity activity) {
        if (Build.VERSION.SDK_INT < 33 || activity == null) return;
        try {
            if (activity.checkSelfPermission("android.permission.POST_NOTIFICATIONS")
                    != PackageManager.PERMISSION_GRANTED) {
                activity.requestPermissions(
                        new String[]{"android.permission.POST_NOTIFICATIONS"}, 7713);
            }
        } catch (Throwable ignored) {
        }
    }

    /** Called after the card has been saved by ReadingActivity. */
    public static void onCardRead(Context ctx, Object card) {
        CardTimer timer = CardTimer.from(card);
        if (timer == null || timer.type == 3) {
            cancel(ctx);
            return;
        }
        if (!timer.active() || !timer.matchesCurrentRide()) {
            // Only clear a timer that belongs to this card; a scan of another card must not
            // silently remove a valid countdown.
            SharedPreferences sp = ThemeManager.prefs(ctx);
            String current = sp.getString("timer_card", "");
            if (current.length() == 0 || current.equals(timer.number)) cancel(ctx);
            return;
        }
        long expiry = System.currentTimeMillis() + timer.secondsLeft() * 1000L;
        SharedPreferences.Editor e = ThemeManager.prefs(ctx).edit();
        e.putLong("timer_expiry", expiry);
        e.putInt("timer_fare", timer.nextFare());
        e.putString("timer_name", timer.name == null ? "" : timer.name);
        e.putString("timer_card", timer.number == null ? "" : timer.number);
        e.apply();
        if (show(ctx, expiry, timer.nextFare(), timer.name)) schedule(ctx);
    }

    public static void update(Context ctx) {
        SharedPreferences sp = ThemeManager.prefs(ctx);
        long expiry = sp.getLong("timer_expiry", 0L);
        if (expiry <= System.currentTimeMillis()) {
            cancel(ctx);
            return;
        }
        show(ctx, expiry, sp.getInt("timer_fare", 14), sp.getString("timer_name", ""));
    }

    public static void reschedule(Context ctx) {
        SharedPreferences sp = ThemeManager.prefs(ctx);
        long expiry = sp.getLong("timer_expiry", 0L);
        if (expiry > System.currentTimeMillis()) {
            update(ctx);
            schedule(ctx);
        } else if (expiry != 0L) {
            cancel(ctx);
        }
    }

    public static void cancel(Context ctx) {
        try {
            NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null) nm.cancel(NOTIFICATION_ID);
        } catch (Throwable ignored) {
        }
        try {
            AlarmManager am = (AlarmManager) ctx.getSystemService(Context.ALARM_SERVICE);
            if (am != null) am.cancel(tickIntent(ctx));
        } catch (Throwable ignored) {
        }
        SharedPreferences.Editor e = ThemeManager.prefs(ctx).edit();
        e.remove("timer_expiry");
        e.remove("timer_fare");
        e.remove("timer_name");
        e.remove("timer_card");
        e.apply();
    }

    private static boolean show(Context ctx, long expiry, int fare, String name) {
        if (Build.VERSION.SDK_INT >= 33) {
            try {
                if (ctx.checkSelfPermission("android.permission.POST_NOTIFICATIONS")
                        != PackageManager.PERMISSION_GRANTED) return false;
            } catch (Throwable ignored) {
                return false;
            }
        }
        try {
            ensureChannel(ctx);
            long left = Math.max(0L, expiry - System.currentTimeMillis());
            String time = format(left);
            String cost = fare <= 0 ? "следующая поездка бесплатно" : "следующая поездка " + fare + " ₽";
            String text = "До обнуления " + time + " · " + cost;
            String title = "Тариф «60 минут» активен";
            String full = text + (name == null || name.length() == 0 ? "" : "\nКарта: " + name);

            Notification.Builder builder;
            if (Build.VERSION.SDK_INT >= 26) {
                builder = new Notification.Builder(ctx, CHANNEL_ID);
            } else {
                builder = new Notification.Builder(ctx);
            }
            builder.setSmallIcon(icon(ctx));
            builder.setContentTitle(title);
            builder.setContentText(text);
            builder.setOngoing(true);
            builder.setAutoCancel(false);
            builder.setSound(null);
            builder.setVibrate(null);
            builder.setProgress(3600, (int) Math.max(0L, Math.min(3600L, left / 1000L)), false);
            if (Build.VERSION.SDK_INT >= 16) {
                builder.setStyle(new Notification.BigTextStyle().bigText(full));
                builder.setOnlyAlertOnce(true);
                builder.setPriority(Notification.PRIORITY_LOW);
            }
            if (Build.VERSION.SDK_INT >= 17) {
                builder.setShowWhen(false);
            }
            if (Build.VERSION.SDK_INT >= 21) {
                builder.setCategory(Notification.CATEGORY_STATUS);
                builder.setVisibility(Notification.VISIBILITY_PRIVATE);
                int accent = ThemeManager.color(ctx, "colorPrimary", ThemeManager.DEFAULT_ACCENT);
                builder.setColor(accent);
            }

            Intent launch = ctx.getPackageManager().getLaunchIntentForPackage(ctx.getPackageName());
            if (launch != null) {
                launch.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
                builder.setContentIntent(PendingIntent.getActivity(ctx, 7710, launch, piFlags()));
            }
            PendingIntent hide = PendingIntent.getBroadcast(
                    ctx, 7714, new Intent(ctx, TimerReceiver.class).setAction(ACTION_STOP), piFlags());
            if (Build.VERSION.SDK_INT >= 20) {
                builder.addAction(new Notification.Action.Builder(
                        icon(ctx), "Скрыть", hide).build());
            } else if (Build.VERSION.SDK_INT >= 16) {
                builder.addAction(icon(ctx), "Скрыть", hide);
            }
            NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm == null) return false;
            nm.notify(NOTIFICATION_ID, builder.build());
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static void ensureChannel(Context ctx) {
        if (Build.VERSION.SDK_INT < 26) return;
        NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm == null || nm.getNotificationChannel(CHANNEL_ID) != null) return;
        NotificationChannel channel = new NotificationChannel(
                CHANNEL_ID, "Пересадочный таймер", NotificationManager.IMPORTANCE_LOW);
        channel.setDescription("Тихий отсчёт 60 минут после поездки в наземном транспорте");
        channel.setSound(null, null);
        channel.enableVibration(false);
        channel.setShowBadge(false);
        channel.setLockscreenVisibility(Notification.VISIBILITY_PRIVATE);
        nm.createNotificationChannel(channel);
    }

    private static void schedule(Context ctx) {
        try {
            AlarmManager am = (AlarmManager) ctx.getSystemService(Context.ALARM_SERVICE);
            if (am == null) return;
            long at = System.currentTimeMillis() + 1000L;
            am.setRepeating(AlarmManager.RTC, at, 10_000L, tickIntent(ctx));
        } catch (Throwable ignored) {
        }
    }

    private static PendingIntent tickIntent(Context ctx) {
        Intent i = new Intent(ctx, TimerReceiver.class).setAction(ACTION_TICK);
        return PendingIntent.getBroadcast(ctx, ALARM_REQUEST, i, piFlags());
    }

    private static int piFlags() {
        return Build.VERSION.SDK_INT >= 23
                ? PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE
                : PendingIntent.FLAG_UPDATE_CURRENT;
    }

    private static int icon(Context ctx) {
        if (Build.VERSION.SDK_INT < 21) return android.R.drawable.ic_popup_reminder;
        int id = ctx.getResources().getIdentifier(
                "ic_timer_notification", "drawable", ctx.getPackageName());
        return id != 0 ? id : android.R.drawable.ic_popup_reminder;
    }

    public static String format(long millis) {
        long total = Math.max(0L, millis / 1000L);
        return String.format(Locale.US, "%d:%02d", total / 60L, total % 60L);
    }
}
