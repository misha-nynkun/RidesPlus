package org.suchacharmthing.rides;

import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.nfc.NfcAdapter;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.Window;
import android.view.WindowInsetsController;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.Toast;

import java.lang.reflect.Method;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Short Material You card-reading screen shown before the NFC payload is parsed. */
public final class ReadingUi {
    private static final Handler HANDLER = new Handler(Looper.getMainLooper());
    private static final ExecutorService WORKER = Executors.newSingleThreadExecutor();
    private static final Map<Activity, Runnable> PENDING = new WeakHashMap<>();
    private static final Map<Activity, Integer> VERSIONS = new WeakHashMap<>();
    private static int nextVersion = 1;

    private ReadingUi() {}

    public static void start(Activity activity) {
        if (activity == null) return;
        start(activity, activity.getIntent());
    }

    public static void start(Activity activity, Intent intent) {
        if (activity == null) return;
        prepare(activity);
        if (activity.isFinishing()) return;
        Runnable old = PENDING.remove(activity);
        if (old != null) HANDLER.removeCallbacks(old);
        final Intent source = intent != null ? intent : activity.getIntent();
        if (!NfcCompat.hasTag(source)) {
            // MainActivity получила карту в reader mode и открыла экран чтения.
            // Здесь reader mode включается заново и остаётся активным, пока
            // экран чтения на переднем плане — карта читается надёжно.
            awaitTag(activity);
            return;
        }
        final int version = nextVersion++;
        VERSIONS.put(activity, version);
        final Intent payload = NfcCompat.withMifare(source);
        final Runnable runnable = () -> {
            if (!Integer.valueOf(version).equals(VERSIONS.get(activity))) return;
            PENDING.remove(activity);
            read(activity, payload);
        };
        PENDING.put(activity, runnable);
        HANDLER.postDelayed(runnable, 80L);
    }

    private static void awaitTag(final Activity activity) {
        final int version = nextVersion++;
        VERSIONS.put(activity, version);
        boolean listening = NfcCompat.listenForTag(activity, tag -> {
            if (activity.isFinishing() || activity.isDestroyed()) return;
            if (!Integer.valueOf(version).equals(VERSIONS.get(activity))) return;
            Intent tagged = new Intent(activity, ReadingActivity.class)
                    .putExtra(NfcAdapter.EXTRA_TAG, tag);
            start(activity, tagged);
        });
        if (!listening) {
            fail(activity, "Включите NFC");
        }
    }

    private static View prepare(Activity activity) {
        try {
            int rootId = activity.getResources().getIdentifier(
                    "readingRoot", "id", activity.getPackageName());
            if (rootId != 0) {
                View existing = activity.findViewById(rootId);
                if (existing != null) return existing;
            }
            ThemeManager.apply(activity);
            int layout = activity.getResources().getIdentifier(
                    "activity_reading", "layout", activity.getPackageName());
            if (layout == 0) return null;
            activity.setContentView(layout);
            View root = rootId == 0 ? null : activity.findViewById(rootId);
            forceBars(activity, root);
            View decor = activity.getWindow().getDecorView();
            if (decor != null) {
                decor.post(() -> {
                    try {
                        forceBars(activity, root);
                    } catch (Throwable ignored) {
                    }
                });
            }
            int iconId = activity.getResources().getIdentifier(
                    "readingIcon", "id", activity.getPackageName());
            View icon = iconId == 0 ? null : activity.findViewById(iconId);
            if (icon != null) {
                ObjectAnimator pulse = ObjectAnimator.ofFloat(icon, "scaleX", 1f, 1.045f, 1f);
                pulse.setDuration(1000L);
                pulse.setRepeatCount(ValueAnimator.INFINITE);
                pulse.setInterpolator(new AccelerateDecelerateInterpolator());
                pulse.start();
                ObjectAnimator alpha = ObjectAnimator.ofFloat(icon, "alpha", 0.72f, 1f, 0.72f);
                alpha.setDuration(1000L);
                alpha.setRepeatCount(ValueAnimator.INFINITE);
                alpha.setInterpolator(new AccelerateDecelerateInterpolator());
                alpha.start();
            }
            return rootId == 0 ? null : activity.findViewById(rootId);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static void forceBars(Activity activity, View root) {
        try {
            int surface = 0;
            if (root != null && root.getBackground() instanceof ColorDrawable) {
                surface = ((ColorDrawable) root.getBackground()).getColor();
            }
            if (surface == 0) {
                surface = ThemeManager.color(activity, "colorSurface",
                        ThemeManager.isNight(activity) ? 0xFF111411 : 0xFFFCFDF6);
            }
            int r = Color.red(surface);
            int g = Color.green(surface);
            int b = Color.blue(surface);
            boolean light = (0.299f * r + 0.587f * g + 0.114f * b) / 255f > 0.5f;
            Window window = activity.getWindow();
            window.addFlags(android.view.WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS);
            window.setStatusBarColor(surface);
            int navSurface = (light && Build.VERSION.SDK_INT < 26) ? 0xFF111411 : surface;
            window.setNavigationBarColor(navSurface);
            View decor = window.getDecorView();
            if (decor != null) {
                int flags = View.SYSTEM_UI_FLAG_LAYOUT_STABLE;
                if (light) {
                    flags |= View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
                    if (Build.VERSION.SDK_INT >= 26) {
                        flags |= View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
                    }
                }
                decor.setSystemUiVisibility(flags);
                if (Build.VERSION.SDK_INT >= 30) {
                    WindowInsetsController controller = window.getInsetsController();
                    if (controller != null) {
                        int mask = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
                                | WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS;
                        controller.setSystemBarsAppearance(light ? mask : 0, mask);
                    }
                }
            }
        } catch (Throwable ignored) {
        }
    }

    public static void launchCard(final Activity activity, final Intent cardIntent) {
        if (activity == null) return;
        HANDLER.post(() -> {
            if (activity.isFinishing() || activity.isDestroyed()) return;
            markDone(activity);
            HANDLER.postDelayed(() -> {
                try {
                    if (!activity.isFinishing() && !activity.isDestroyed()) {
                        activity.startActivity(cardIntent);
                        activity.finish();
                    }
                } catch (Throwable ignored) {
                    try {
                        activity.finish();
                    } catch (Throwable ignored2) {
                    }
                }
            }, 280L);
        });
    }

    /** Безопасно показывает ошибку чтения и закрывает экран из любого потока. */
    public static void fail(final Activity activity, final String message) {
        if (activity == null) return;
        HANDLER.post(() -> {
            if (activity.isFinishing() || activity.isDestroyed()) return;
            try {
                if (message != null && message.length() != 0) {
                    Toast.makeText(activity, message, Toast.LENGTH_SHORT).show();
                }
            } catch (Throwable ignored) {
            }
            try {
                activity.finish();
            } catch (Throwable ignored) {
            }
        });
    }

    private static void markDone(Activity activity) {
        try {
            int titleId = activity.getResources().getIdentifier(
                    "readingTitle", "id", activity.getPackageName());
            if (titleId != 0) {
                View title = activity.findViewById(titleId);
                if (title instanceof android.widget.TextView) {
                    ((android.widget.TextView) title).setText("Готово");
                }
            }
            int subtitleId = activity.getResources().getIdentifier(
                    "readingSubtitle", "id", activity.getPackageName());
            if (subtitleId != 0) {
                View subtitle = activity.findViewById(subtitleId);
                if (subtitle instanceof android.widget.TextView) {
                    ((android.widget.TextView) subtitle).setText("Открываем карту…");
                }
            }
            int progressId = activity.getResources().getIdentifier(
                    "readingProgress", "id", activity.getPackageName());
            if (progressId != 0) {
                View progress = activity.findViewById(progressId);
                if (progress != null) progress.setVisibility(View.GONE);
            }
        } catch (Throwable ignored) {
        }
    }

    /**
     * Чтение MIFARE-карты уходит в фоновый поток: главный поток остаётся свободным,
     * поэтому анимация на экране «Читаем карту» не дёргается во время обмена с картой.
     */
    private static void read(final Activity activity, final Intent intent) {
        if (activity == null || activity.isFinishing()) return;
        WORKER.execute(() -> {
            if (activity.isFinishing() || activity.isDestroyed()) return;
            try {
                Method method = activity.getClass().getMethod("u", Intent.class);
                method.invoke(activity, intent);
            } catch (Throwable t) {
                fail(activity, null);
            }
        });
    }
}
