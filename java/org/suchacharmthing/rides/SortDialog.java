package org.suchacharmthing.rides;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

import androidx.preference.Preference;

/** A rounded Material You card-sort dialog. */
public final class SortDialog {
    private static final String[] VALUES = {"name", "date", "nameReverse", "dateReverse"};
    private static final String[] LABELS = {
            "По названию", "По дате обновления",
            "По названию (обратный порядок)", "По дате (обратный порядок)"
    };

    private SortDialog() {}

    public static void show(Context ctx, Runnable onChanged) {
        show(ctx, null, onChanged);
    }

    public static void show(Preference preference) {
        Context ctx = context(preference);
        if (ctx != null) show(ctx, preference, null);
    }

    public static String labelFor(Context ctx) {
        String value = ThemeManager.prefs(ctx).getString("sortType", "name");
        for (int i = 0; i < VALUES.length; i++) {
            if (VALUES[i].equals(value)) return LABELS[i];
        }
        return LABELS[0];
    }

    private static void show(Context ctx, Preference preference, Runnable onChanged) {
        String current = ThemeManager.prefs(ctx).getString("sortType", "name");
        Dialog dialog = dialog(ctx);
        if (dialog == null) return;
        TextView title = (TextView) dialog.findViewById(id(ctx, "dialogTitle"));
        TextView message = (TextView) dialog.findViewById(id(ctx, "dialogMessage"));
        View positive = dialog.findViewById(id(ctx, "dialogPositive"));
        View negative = dialog.findViewById(id(ctx, "dialogNegative"));
        View scroll = dialog.findViewById(id(ctx, "dialogListScroll"));
        LinearLayout list = (LinearLayout) dialog.findViewById(id(ctx, "dialogList"));
        if (title != null) title.setText("Сортировка карт");
        if (message != null) message.setText("Выберите порядок карт в списке:");
        if (positive != null) positive.setVisibility(View.GONE);
        if (negative instanceof TextView) {
            ((TextView) negative).setText("Отмена");
            negative.setOnClickListener(v -> dialog.dismiss());
        }
        if (scroll != null) {
            scroll.setVisibility(View.VISIBLE);
            int row = (int) (56 * ctx.getResources().getDisplayMetrics().density);
            scroll.getLayoutParams().height = row * VALUES.length;
            scroll.requestLayout();
        }
        if (list == null) return;
        LayoutInflater inflater = LayoutInflater.from(ctx);
        int rowId = ctx.getResources().getIdentifier(
                "sort_row", "layout", ctx.getPackageName());
        if (rowId == 0) return;
        int primary = ThemeManager.color(ctx, "colorPrimary", ThemeManager.DEFAULT_ACCENT);
        int normal = ThemeManager.color(ctx, "colorOnSurface", 0xFF1A1C19);
        for (int i = 0; i < VALUES.length; i++) {
            final String value = VALUES[i];
            final String label = LABELS[i];
            View row = inflater.inflate(rowId, list, false);
            if (row instanceof TextView) {
                TextView text = (TextView) row;
                text.setText((value.equals(current) ? "✓  " : "     ") + label);
                text.setTextColor(value.equals(current) ? primary : normal);
            }
            row.setOnClickListener(v -> {
                ThemeManager.prefs(ctx).edit().putString("sortType", value).apply();
                if (preference != null) updateSummary(preference, label);
                if (onChanged != null) onChanged.run();
                dialog.dismiss();
            });
            list.addView(row);
        }
        dialog.show();
    }

    public static void updateSummary(Preference preference) {
        Context ctx = context(preference);
        if (ctx == null) return;
        updateSummary(preference, labelFor(ctx));
    }

    private static void updateSummary(Preference preference, String label) {
        try {
            Method method = preference.getClass().getMethod("v", CharSequence.class);
            method.invoke(preference, label);
        } catch (Throwable ignored) {
        }
    }

    private static Context context(Preference preference) {
        try {
            Field field = preference.getClass().getField("a");
            Object value = field.get(preference);
            return value instanceof Context ? (Context) value : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static Dialog dialog(Context ctx) {
        int layout = ctx.getResources().getIdentifier(
                "dialog_bank", "layout", ctx.getPackageName());
        if (layout == 0) return null;
        Dialog dialog = new Dialog(ctx);
        dialog.requestWindowFeature(android.view.Window.FEATURE_NO_TITLE);
        dialog.setContentView(LayoutInflater.from(ctx).inflate(layout, null));
        dialog.setCancelable(true);
        dialog.setCanceledOnTouchOutside(true);
        if (dialog.getWindow() != null) {
            dialog.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            int width = (int) (ctx.getResources().getDisplayMetrics().widthPixels * 0.92f);
            dialog.getWindow().setLayout(width, WindowManager.LayoutParams.WRAP_CONTENT);
        }
        return dialog;
    }

    private static int id(Context ctx, String name) {
        return ctx.getResources().getIdentifier(name, "id", ctx.getPackageName());
    }
}
