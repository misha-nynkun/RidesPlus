package org.suchacharmthing.rides;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.util.DisplayMetrics;

import java.util.WeakHashMap;

/** Масштаб интерфейса приложения: 95%, 100%, 105% или 110%. */
public final class UiScale {
    public static final String KEY = "uiScale";
    public static final int DEFAULT_PERCENT = 100;
    public static final int[] VALUES = {95, 100, 105, 110};
    public static final String TEXT_KEY = "textScale";
    public static final int DEFAULT_TEXT_PERCENT = 100;
    public static final int[] TEXT_VALUES = {100, 110, 120, 130};

    private static final WeakHashMap<Activity, String> SIGNATURES = new WeakHashMap<>();

    private UiScale() {}

    public static int normalize(int percent) {
        for (int value : VALUES) {
            if (value == percent) return value;
        }
        return DEFAULT_PERCENT;
    }

    public static int getPercent(Context context) {
        if (context == null) return DEFAULT_PERCENT;
        try {
            return normalize(ThemeManager.prefs(context).getInt(KEY, DEFAULT_PERCENT));
        } catch (Throwable ignored) {
            return DEFAULT_PERCENT;
        }
    }

    public static int normalizeText(int percent) {
        for (int value : TEXT_VALUES) {
            if (value == percent) return value;
        }
        return DEFAULT_TEXT_PERCENT;
    }

    public static int getTextPercent(Context context) {
        if (context == null) return DEFAULT_TEXT_PERCENT;
        try {
            return normalizeText(ThemeManager.prefs(context).getInt(
                    TEXT_KEY, DEFAULT_TEXT_PERCENT));
        } catch (Throwable ignored) {
            return DEFAULT_TEXT_PERCENT;
        }
    }

    private static String signature(Context context) {
        try {
            SharedPreferences sp = ThemeManager.prefs(context);
            return sp.getString("themePref", "default")
                    + "|" + sp.getBoolean("amoled", true)
                    + "|" + sp.getInt("accentSeed", ThemeManager.DEFAULT_ACCENT)
                    + "|" + normalize(sp.getInt(KEY, DEFAULT_PERCENT))
                    + "|" + normalizeText(sp.getInt(TEXT_KEY, DEFAULT_TEXT_PERCENT));
        } catch (Throwable ignored) {
            return "";
        }
    }

    /** Если внешний вид изменился на другом экране — мягко пересоздаём Activity. */
    public static void checkAndRecreate(Activity activity) {
        if (activity == null || activity.isFinishing() || activity.isDestroyed()) return;
        try {
            String applied = SIGNATURES.get(activity);
            String current = signature(activity);
            if (applied != null && !applied.equals(current)) {
                activity.recreate();
            }
        } catch (Throwable ignored) {
        }
    }

    /**
     * Масштабирует плотность ресурсов Activity: вместе с текстом
     * пропорционально меняются отступы, карточки и элементы управления.
     */
    public static Context wrap(Activity activity, Context base) {
        if (base == null) return null;
        try {
            if (activity != null) SIGNATURES.put(activity, signature(base));
            int percent = getPercent(base);
            int textPercent = getTextPercent(base);
            boolean scaleUi = percent != DEFAULT_PERCENT;
            boolean scaleText = textPercent != DEFAULT_TEXT_PERCENT;
            if (!scaleUi && !scaleText) return base;
            Configuration config = new Configuration(base.getResources().getConfiguration());
            if (scaleUi) {
                float scale = percent / 100f;
                DisplayMetrics metrics = base.getResources().getDisplayMetrics();
                int baseDpi = config.densityDpi > 0 ? config.densityDpi : metrics.densityDpi;
                if (baseDpi <= 0) return base;
                config.densityDpi = Math.max(72, Math.round(baseDpi * scale));
                if (config.screenWidthDp > 0) {
                    config.screenWidthDp = Math.max(1, Math.round(config.screenWidthDp / scale));
                }
                if (config.screenHeightDp > 0) {
                    config.screenHeightDp = Math.max(1, Math.round(config.screenHeightDp / scale));
                }
                if (config.smallestScreenWidthDp > 0) {
                    config.smallestScreenWidthDp = Math.max(1,
                            Math.round(config.smallestScreenWidthDp / scale));
                }
            }
            if (scaleText) {
                float baseFont = config.fontScale > 0f ? config.fontScale : 1f;
                config.fontScale = baseFont * (textPercent / 100f);
            }
            return base.createConfigurationContext(config);
        } catch (Throwable ignored) {
            return base;
        }
    }
}
