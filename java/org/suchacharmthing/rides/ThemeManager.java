package org.suchacharmthing.rides;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.util.Log;
import android.util.TypedValue;
import android.view.View;
import android.view.Window;
import android.view.WindowInsetsController;

import java.lang.reflect.Method;

/**
 * Applies the selected accent overlay and the optional true-black overlay before an activity
 * inflates its content. Night mode itself is handled by AppCompatDelegate through P.i.e().
 */
public final class ThemeManager {
    public static final String PREFS_SUFFIX = "_preferences";
    public static final int DEFAULT_ACCENT = 0xFF2E7D32;
    public static final int ACCENT_STEPS = 24;

    private ThemeManager() {}

    public static SharedPreferences prefs(Context ctx) {
        String name = ctx.getPackageName() + PREFS_SUFFIX;
        return ctx.getSharedPreferences(name, Context.MODE_PRIVATE);
    }

    public static void apply(Activity activity) {
        if (activity == null) return;
        try {
            SharedPreferences sp = prefs(activity);
            int accent = sp.getInt("accentSeed", DEFAULT_ACCENT);
            boolean night = isNight(activity);
            int overlay = style(activity, "ThemeOverlay_Rides_Accent" + nearestHue(accent));
            if (overlay != 0) {
                activity.getTheme().applyStyle(overlay, true);
            }
            if (night && sp.getBoolean("amoled", true)) {
                int black = style(activity, "ThemeOverlay_Rides_Amoled");
                if (black != 0) activity.getTheme().applyStyle(black, true);
            }
            applyBars(activity, night);
            View decor = activity.getWindow() == null ? null : activity.getWindow().getDecorView();
            if (decor != null) {
                final boolean dark = night;
                decor.post(() -> {
                    try {
                        applyBars(activity, dark);
                    } catch (Throwable ignored) {
                    }
                });
            }
        } catch (Throwable t) {
            Log.e("RidesTheme", "apply failed", t);
        }
    }

    public static int nearestHue(int color) {
        float[] hsv = new float[3];
        Color.colorToHSV(color, hsv);
        if (hsv[1] < 0.08f) return 8; // neutral colours fall back to the brand green
        int index = Math.round(hsv[0] / (360f / ACCENT_STEPS));
        return ((index % ACCENT_STEPS) + ACCENT_STEPS) % ACCENT_STEPS;
    }

    public static boolean isNight(Context ctx) {
        int mode = ctx.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK;
        return mode == Configuration.UI_MODE_NIGHT_YES;
    }

    public static void applyNightMode(Context ctx) {
        try {
            String pref = prefs(ctx).getString("themePref", "default");
            Class<?> cls = Class.forName("P.i");
            Method method = cls.getMethod("e", String.class);
            method.invoke(null, pref);
        } catch (Throwable ignored) {
        }
    }

    public static int color(Context ctx, String attrName, int fallback) {
        try {
            Resources res = ctx.getResources();
            int attr = res.getIdentifier(attrName, "attr", ctx.getPackageName());
            if (attr == 0) return fallback;
            TypedValue tv = new TypedValue();
            if (!ctx.getTheme().resolveAttribute(attr, tv, true)) return fallback;
            if (tv.resourceId != 0) return res.getColor(tv.resourceId);
            return tv.data;
        } catch (Throwable ignored) {
            return fallback;
        }
    }

    public static void applyBars(Activity activity, boolean night) {
        if (Build.VERSION.SDK_INT < 21) return;
        Window window = activity.getWindow();
        if (window == null) return;
        int surface = color(activity, "colorSurface", night ? 0xFF111411 : 0xFFFCFDF6);
        window.addFlags(android.view.WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS);
        window.setStatusBarColor(surface);
        // На Android 6–7 (API 23–25) ещё нет светлых иконок навигации:
        // для светлой темы оставляем тёмную панель, чтобы кнопки были видны.
        int navSurface = (!night && Build.VERSION.SDK_INT < 26) ? 0xFF111411 : surface;
        window.setNavigationBarColor(navSurface);
        window.setBackgroundDrawable(new ColorDrawable(surface));
        View decor = window.getDecorView();
        if (decor != null) decor.setBackgroundColor(surface);
        int flags = View.SYSTEM_UI_FLAG_LAYOUT_STABLE;
        if (!night) {
            flags |= View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
            if (Build.VERSION.SDK_INT >= 26) flags |= View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
        }
        if (decor != null) decor.setSystemUiVisibility(flags);
        if (Build.VERSION.SDK_INT >= 30) {
            WindowInsetsController controller = window.getInsetsController();
            if (controller != null) {
                int mask = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
                        | WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS;
                controller.setSystemBarsAppearance(night ? 0 : mask, mask);
            }
        }
    }

    private static int style(Context ctx, String name) {
        int id = ctx.getResources().getIdentifier(name, "style", ctx.getPackageName());
        if (id == 0) {
            id = ctx.getResources().getIdentifier(
                    name.replace('_', '.'), "style", ctx.getPackageName());
        }
        return id;
    }
}
