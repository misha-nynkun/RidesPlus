package org.suchacharmthing.rides;

import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.os.Bundle;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import e.j;

/** Card-based Material You settings screen; every item is its own rounded surface. */
public final class Settings2Activity extends j {
    private SharedPreferences prefs;
    private LinearLayout container;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        ThemeManager.apply(this);
        int layout = layout("activity_settings2");
        if (layout == 0) {
            finish();
            return;
        }
        setContentView(layout);
        prefs = ThemeManager.prefs(this);
        container = (LinearLayout) findViewById(id("settingsContainer"));
        if (container == null) {
            finish();
            return;
        }
        build();
    }

    private void build() {
        addSection("Приложение");
        addRow(icon("ic_palette"), "Внешний вид",
                "AMOLED, тема, акцент, масштаб и текст",
                () -> startActivity(new Intent(this, AppearanceActivity.class)));
                final TextView[] sortSummary = new TextView[1];
        sortSummary[0] = addRow(icon("ic_sort"), "Сортировка карт",
                SortDialog.labelFor(this),
                () -> SortDialog.show(this,
                        () -> sortSummary[0].setText(SortDialog.labelFor(this))));

        addSection("БСК");
        addReminderSwitch();

        addSection("О приложении");
        addRow(icon("ic_info_outline_24dp"), "Информация",
                "Тарифы, суточные билеты, электрички и лимиты",
                () -> startActivity(new Intent(this, InfoActivity.class)));

        addSection("Поддержка");
        addRow(icon("ic_telegram"), "Telegram-канал",
                "@Rides_SPB · Обновления и новости",
                () -> Links.openChannel(this));
        addRow(icon("ic_rating"), "Тема на 4PDA",
                "Открыть обсуждение на 4PDA", () -> Links.openFourpda(this));
        addPromoRow("🦐", "Invisible Shrimp",
                "Ваш личный сервис цифровой приватности. Защитите ваше интернет-подключение в общедоступных точках доступа!",
                () -> Links.openShrimp(this));
        addFooter("Rides + " + versionName() + " (2026)");
        UiMotion.enterScreen(this);
    }

    private void addSection(String title) {
        TextView view = new TextView(this);
        view.setText(title);
        view.setTextSize(13f);
        view.setTypeface(Typeface.DEFAULT_BOLD);
        view.setTextColor(ThemeManager.color(this, "colorPrimary", ThemeManager.DEFAULT_ACCENT));
        view.setPadding(dp(8), dp(18), dp(8), dp(4));
        container.addView(view);
    }

    private TextView addRow(int icon, String title, String summary, Runnable action) {
        View row = inflate("settings_item_row");
        if (row == null) return new TextView(this);
        setIcon(row, icon);
        setText(row, "settingsRowTitle", title);
        setText(row, "settingsRowSummary", summary);
        bindRowAction(row, action);
        container.addView(row);
        View summaryView = row.findViewById(id("settingsRowSummary"));
        return summaryView instanceof TextView ? (TextView) summaryView : new TextView(this);
    }

    private void bindRowAction(View row, Runnable action) {
        View chevron = row.findViewById(id("settingsRowChevron"));
        if (action == null) {
            row.setOnClickListener(null);
            row.setClickable(false);
            row.setFocusable(false);
            row.setAlpha(0.72f);
            if (chevron != null) chevron.setVisibility(View.GONE);
            return;
        }
        row.setOnClickListener(v -> action.run());
        UiMotion.press(row);
    }

    private void addBackgroundSwitch() {
        boolean checked = prefs.getBoolean("background", true);
        View row = inflate("settings_switch_row");
        if (row == null) return;
        setIcon(row, icon("ic_nfc"));
        setText(row, "settingsRowTitle", "Фоновое чтение");
        TextView summary = text(row, "settingsRowSummary");
        summary.setText(checked ? string("background_summary_on") : string("background_summary_off"));
        CompoundButton sw = compound(row, "settingsRowSwitch");
        if (sw != null) {
            sw.setChecked(checked);
            sw.setOnCheckedChangeListener((button, value) -> {
                prefs.edit().putBoolean("background", value).apply();
                summary.setText(value ? string("background_summary_on") : string("background_summary_off"));
                setBackgroundComponent(value);
                if (value) {
                    M3MessageDialog.show(this, "Фоновое чтение",
                            "Активация фонового чтения может происходить с некоторой задержкой.",
                            "OK", null);
                }
            });
        }
        container.addView(row);
    }

    private void addReminderSwitch() {
        boolean checked = prefs.getBoolean("autoNotification", true);
        View row = inflate("settings_switch_row");
        if (row == null) return;
        setIcon(row, icon("ic_notification"));
        setText(row, "settingsRowTitle", "Напоминание");
        TextView summary = text(row, "settingsRowSummary");
        summary.setText(checked ? string("notification_summary_on") : string("notification_summary_off"));
        CompoundButton sw = compound(row, "settingsRowSwitch");
        if (sw != null) {
            sw.setChecked(checked);
            sw.setOnCheckedChangeListener((button, value) -> {
                prefs.edit().putBoolean("autoNotification", value).apply();
                summary.setText(value ? string("notification_summary_on") : string("notification_summary_off"));
            });
        }
        container.addView(row);
    }

    private void addPromoRow(String emoji, String title, String summary, Runnable action) {
        View row = inflate("settings_promo_row");
        if (row == null) return;
        View emojiView = row.findViewById(id("settingsRowEmoji"));
        if (emojiView instanceof TextView) ((TextView) emojiView).setText(emoji);
        setText(row, "settingsRowTitle", title);
        setText(row, "settingsRowSummary", summary);
        row.setOnClickListener(v -> {
            if (action != null) action.run();
        });
        UiMotion.press(row);
        container.addView(row);
    }

    private void addFooter(String text) {
        TextView view = new TextView(this);
        view.setText(text);
        view.setTextSize(11f);
        view.setGravity(Gravity.CENTER);
        view.setTextColor(ThemeManager.color(this, "colorOnSurfaceVariant", 0xFF43483F));
        view.setPadding(dp(8), dp(24), dp(8), 0);
        container.addView(view);
    }

    private void setBackgroundComponent(boolean enabled) {
        try {
            ComponentName component = new ComponentName(this,
                    "org.suchacharmthing.rides.BackgroundReadingActivity");
            getPackageManager().setComponentEnabledSetting(component,
                    enabled ? PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                            : PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
                    PackageManager.DONT_KILL_APP);
        } catch (Throwable ignored) {
        }
    }

    private View inflate(String name) {
        int layout = layout(name);
        if (layout == 0) return null;
        return LayoutInflater.from(this).inflate(layout, container, false);
    }

    private void setIcon(View row, int icon) {
        View view = row.findViewById(id("settingsRowIcon"));
        if (view instanceof ImageView && icon != 0) ((ImageView) view).setImageResource(icon);
    }

    private void setText(View row, String name, String value) {
        TextView view = text(row, name);
        if (view != null) view.setText(value);
    }

    private TextView text(View row, String name) {
        View view = row.findViewById(id(name));
        return view instanceof TextView ? (TextView) view : new TextView(this);
    }

    private CompoundButton compound(View row, String name) {
        View view = row.findViewById(id(name));
        return view instanceof CompoundButton ? (CompoundButton) view : null;
    }

    private int icon(String name) {
        return getResources().getIdentifier(name, "drawable", getPackageName());
    }

    private int layout(String name) {
        return getResources().getIdentifier(name, "layout", getPackageName());
    }

    private int id(String name) {
        return getResources().getIdentifier(name, "id", getPackageName());
    }

    private String string(String name) {
        int id = getResources().getIdentifier(name, "string", getPackageName());
        return id == 0 ? "" : getString(id);
    }

    private String versionName() {
        try {
            return getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
        } catch (Throwable ignored) {
            return "3.0.0";
        }
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    public void onBackClick(View view) {
        finish();
    }
}
