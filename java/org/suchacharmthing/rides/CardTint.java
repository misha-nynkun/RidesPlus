package org.suchacharmthing.rides;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Applies the same tonal Material You treatment that the rest of the card screen uses. */
public final class CardTint {
    private CardTint() {}

    public static void applyBalance(LinearLayout card, long resource) {
        if (card == null) return;
        Context ctx = card.getContext();
        long trips = Math.max(0L, resource / 65L);
        int bg;
        int fg;
        if (trips <= 0L) {
            bg = color(ctx, "colorErrorContainer", 0xFFF9DEDC);
            fg = color(ctx, "colorOnErrorContainer", 0xFF410E0B);
        } else if (trips <= 2L) {
            bg = color(ctx, "colorTertiaryContainer", 0xFFE8DEF8);
            fg = color(ctx, "colorOnTertiaryContainer", 0xFF1D192B);
        } else {
            bg = color(ctx, "colorPrimaryContainer", 0xFFD8F5D2);
            fg = color(ctx, "colorOnPrimaryContainer", 0xFF002204);
        }
        GradientDrawable drawable = new GradientDrawable();
        drawable.setShape(GradientDrawable.RECTANGLE);
        drawable.setColor(bg);
        drawable.setCornerRadius(dp(ctx, 28f));
        card.setBackground(drawable);
        tintText(card, fg);
    }

    private static void tintText(View view, int color) {
        if (view instanceof TextView) {
            ((TextView) view).setTextColor(color);
        }
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                tintText(group.getChildAt(i), color);
            }
        }
    }

    static int color(Context ctx, String attrName, int fallback) {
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

    private static float dp(Context ctx, float value) {
        return value * ctx.getResources().getDisplayMetrics().density;
    }
}
