package org.suchacharmthing.rides;

import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.GridLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import e.j;

import com.google.android.material.button.MaterialButton;

import java.util.Locale;

public final class AppearanceActivity extends j {
    private static final int DEFAULT_ACCENT = 0xFF2E7D32;
    private SharedPreferences prefs;
    private int accent = DEFAULT_ACCENT;
    private String themePref = "default";
    private boolean amoled;
    private int uiScale = UiScale.DEFAULT_PERCENT;
    private int textScale = UiScale.DEFAULT_TEXT_PERCENT;
    private GridLayout grid;
    private ImageView accentPreview;
    private TextView accentHex;
    private static final int[] PRESET_INDEX = {0, 2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22};
    private static final String[] PRESET_NAMES = {
            "Красный", "Оранжевый", "Жёлтый", "Салатовый",
            "Зелёный", "Изумрудный", "Бирюзовый", "Голубой",
            "Синий", "Фиолетовый", "Пурпурный", "Розовый"
    };
    private static final int GRID_COLUMNS = 4;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        ThemeManager.apply(this);
        int layout = getResources().getIdentifier("activity_appearance", "layout", getPackageName());
        if (layout == 0) {
            finish();
            return;
        }
        setContentView(layout);
        prefs = ThemeManager.prefs(this);
        accent = prefs.getInt("accentSeed", DEFAULT_ACCENT);
        themePref = prefs.getString("themePref", "default");
        amoled = prefs.getBoolean("amoled", true);
        uiScale = UiScale.getPercent(this);
        textScale = UiScale.getTextPercent(this);
        grid = (GridLayout) findViewById(id("colorGrid"));
        accentPreview = (ImageView) findViewById(id("accentPreview"));
        accentHex = (TextView) findViewById(id("accentHex"));
        updateAccentPreview(accent);
        updateAccentHex(accent);
        EditText hex = (EditText) findViewById(id("hexInput"));
        if (hex != null) hex.setText(String.format(Locale.US, "#%06X", accent & 0xFFFFFF));
        bindTheme();
        bindSwitches();
        bindScale();
        bindTextScale();
        renderSwatches();
        bindCustomColor();
        updatePreview();
        UiMotion.enterScreen(this);
    }

    private void bindTheme() {
        MaterialButton system = (MaterialButton) findViewById(id("btnThemeSystem"));
        MaterialButton light = (MaterialButton) findViewById(id("btnThemeLight"));
        MaterialButton dark = (MaterialButton) findViewById(id("btnThemeDark"));
        MaterialButton initial = system;
        if ("light".equals(themePref)) initial = light;
        else if ("dark".equals(themePref)) initial = dark;
        if (initial != null) initial.setChecked(true);
        if (system != null) system.setOnClickListener(v -> {
            themePref = "default";
            ((MaterialButton) v).setChecked(true);
            applyNow();
        });
        if (light != null) light.setOnClickListener(v -> {
            themePref = "light";
            ((MaterialButton) v).setChecked(true);
            applyNow();
        });
        if (dark != null) dark.setOnClickListener(v -> {
            themePref = "dark";
            ((MaterialButton) v).setChecked(true);
            applyNow();
        });
    }

    private void bindSwitches() {
        View amoledView = findViewById(id("switchAmoled"));
        if (amoledView instanceof CompoundButton) {
            CompoundButton sw = (CompoundButton) amoledView;
            sw.setChecked(amoled);
            sw.setOnCheckedChangeListener((buttonView, isChecked) -> {
                if (amoled == isChecked) return;
                amoled = isChecked;
                applyNow();
            });
        }
    }

    private void bindScale() {
        int[][] buttons = {
                {id("btnScale95"), 95},
                {id("btnScale100"), 100},
                {id("btnScale105"), 105},
                {id("btnScale110"), 110}
        };
        for (int[] pair : buttons) {
            View view = findViewById(pair[0]);
            if (!(view instanceof MaterialButton)) continue;
            final MaterialButton button = (MaterialButton) view;
            final int value = pair[1];
            button.setChecked(uiScale == value);
            button.setOnClickListener(v -> {
                if (uiScale == value) return;
                uiScale = value;
                button.setChecked(true);
                applyNow();
            });
        }
    }

    private void bindTextScale() {
        int[][] buttons = {
                {id("btnText100"), 100},
                {id("btnText110"), 110},
                {id("btnText120"), 120},
                {id("btnText130"), 130}
        };
        for (int[] pair : buttons) {
            View view = findViewById(pair[0]);
            if (!(view instanceof MaterialButton)) continue;
            final MaterialButton button = (MaterialButton) view;
            final int value = pair[1];
            button.setChecked(textScale == value);
            button.setOnClickListener(v -> {
                if (textScale == value) return;
                textScale = value;
                button.setChecked(true);
                applyNow();
            });
        }
    }

    private void renderSwatches() {
        if (grid == null) return;
        grid.removeAllViews();
        final int selected = ThemeManager.nearestHue(accent);
        final int swatchSize = dp(44);
        final int primary = ThemeManager.color(this, "colorPrimary", ThemeManager.DEFAULT_ACCENT);
        final int normal = ThemeManager.color(this, "colorOnSurfaceVariant", 0xFF43483F);
        final int ring = ThemeManager.color(this, "colorOnSurface", 0xFF1A1C19);
        final int outline = ThemeManager.color(this, "colorOutlineVariant", 0xFFC3C8BC);
        final int rippleBg = getResources().getIdentifier(
                "rides_card_ripple", "drawable", getPackageName());
        int gridWidth = getResources().getDisplayMetrics().widthPixels - dp(32);
        final int itemWidth = Math.max(dp(64), gridWidth / GRID_COLUMNS);
        for (int p = 0; p < PRESET_INDEX.length; p++) {
            final int index = PRESET_INDEX[p];
            final int color = presetColor(index);
            final boolean isSelected = index == selected;
            LinearLayout item = new LinearLayout(this);
            item.setOrientation(LinearLayout.VERTICAL);
            item.setGravity(Gravity.CENTER_HORIZONTAL);
            item.setPadding(dp(4), dp(8), dp(4), dp(8));
            item.setClickable(true);
            item.setFocusable(true);
            if (rippleBg != 0) item.setBackgroundResource(rippleBg);
            GridLayout.LayoutParams lp = new GridLayout.LayoutParams();
            lp.width = itemWidth;
            lp.height = GridLayout.LayoutParams.WRAP_CONTENT;
            lp.columnSpec = GridLayout.spec(p % GRID_COLUMNS);
            lp.rowSpec = GridLayout.spec(p / GRID_COLUMNS);
            lp.setGravity(Gravity.CENTER);
            item.setLayoutParams(lp);

            View circle = new View(this);
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(swatchSize, swatchSize);
            clp.gravity = Gravity.CENTER_HORIZONTAL;
            circle.setLayoutParams(clp);
            GradientDrawable drawable = new GradientDrawable();
            drawable.setShape(GradientDrawable.OVAL);
            drawable.setColor(color);
            drawable.setStroke(dp(isSelected ? 3 : 1), isSelected ? ring : outline);
            circle.setBackground(drawable);
            item.addView(circle);

            TextView label = new TextView(this);
            label.setText(PRESET_NAMES[p]);
            label.setTextSize(11f);
            label.setGravity(Gravity.CENTER);
            label.setMaxLines(2);
            label.setEllipsize(TextUtils.TruncateAt.END);
            label.setTextColor(isSelected ? primary : normal);
            if (isSelected) label.setTypeface(Typeface.DEFAULT_BOLD);
            LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            llp.topMargin = dp(6);
            label.setLayoutParams(llp);
            item.addView(label);

            item.setOnClickListener(v -> {
                accent = color;
                applyNow();
            });
            UiMotion.press(item);
            grid.addView(item);
        }
    }

    private int presetColor(int index) {
        try {
            int res = getResources().getIdentifier(
                    "accent_" + index + "_primary", "color", getPackageName());
            if (res != 0) return getResources().getColor(res, getTheme());
        } catch (Throwable ignored) {
        }
        float hue = index * (360f / ThemeManager.ACCENT_STEPS);
        return Color.HSVToColor(new float[]{hue, 0.65f, 0.59f});
    }

    private void updateAccentPreview(int color) {
        if (accentPreview == null) return;
        GradientDrawable drawable = new GradientDrawable();
        drawable.setShape(GradientDrawable.OVAL);
        drawable.setColor(color);
        drawable.setStroke(dp(1), ThemeManager.color(this, "colorOutlineVariant", 0xFFC3C8BC));
        accentPreview.setBackground(drawable);
    }

    private void updateAccentHex(int color) {
        if (accentHex != null) {
            accentHex.setText(String.format(Locale.US, "#%06X", color & 0xFFFFFF));
        }
    }

    private void bindCustomColor() {
        View button = findViewById(id("btnCustomColor"));
        if (button != null) {
            button.setOnClickListener(v -> {
                EditText hex = (EditText) findViewById(id("hexInput"));
                if (hex == null) return;
                String text = hex.getText().toString().trim();
                try {
                    if (!text.startsWith("#")) text = "#" + text;
                    int color = Color.parseColor(text);
                    accent = color;
                    applyNow();
                } catch (Throwable e) {
                    Toast.makeText(this, getStringSafe("appearance_bad_hex",
                            "Введите цвет в формате #RRGGBB"), Toast.LENGTH_SHORT).show();
                }
            });
        }
    }

    /** Сохраняет выбранный вариант и сразу пересоздаёт экран с новыми настройками. */
    private void applyNow() {
        try {
            SharedPreferences.Editor e = prefs.edit();
            e.putString("themePref", themePref);
            e.putBoolean("amoled", amoled);
            e.putInt("accentSeed", accent);
            e.putInt(UiScale.KEY, UiScale.normalize(uiScale));
            e.putInt(UiScale.TEXT_KEY, UiScale.normalizeText(textScale));
            e.apply();
            ThemeManager.applyNightMode(this);
            recreate();
        } catch (Throwable ignored) {
        }
    }

    private void updatePreview() {
        View card = findViewById(id("previewCard"));
        if (!(card instanceof androidx.cardview.widget.CardView)) return;
        boolean night = ThemeManager.isNight(this);
        float[] hsv = new float[3];
        Color.colorToHSV(accent, hsv);
        if (hsv[1] < 0.08f) {
            hsv[0] = 123f; // brand green, matching ThemeManager.nearestHue fallback
        }
        int bg = Color.HSVToColor(new float[]{hsv[0], night ? 0.45f : 0.55f, night ? 0.28f : 0.90f});
        int fg = Color.HSVToColor(new float[]{hsv[0], night ? 0.55f : 0.45f, night ? 0.92f : 0.16f});
        ((androidx.cardview.widget.CardView) card).setCardBackgroundColor(bg);
        tintPreview(card, fg);
    }

    private void tintPreview(View view, int color) {
        if (view instanceof TextView && !(view instanceof MaterialButton)) {
            ((TextView) view).setTextColor(color);
        }
        if (view instanceof android.view.ViewGroup) {
            android.view.ViewGroup group = (android.view.ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                tintPreview(group.getChildAt(i), color);
            }
        }
    }

    public void onBackClick(View view) {
        finish();
    }

    private int id(String name) {
        return getResources().getIdentifier(name, "id", getPackageName());
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    private String getStringSafe(String name, String fallback) {
        int id = getResources().getIdentifier(name, "string", getPackageName());
        return id == 0 ? fallback : getString(id);
    }
}
