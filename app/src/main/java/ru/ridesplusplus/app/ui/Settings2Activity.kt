package ru.ridesplusplus.app.ui

import android.content.ComponentName
import android.content.Intent
import android.content.SharedPreferences
import android.content.pm.PackageManager
import android.graphics.Typeface
import android.os.Bundle
import android.view.Gravity
import android.view.LayoutInflater
import android.view.View
import android.widget.CompoundButton
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView
import androidx.appcompat.widget.SwitchCompat
import com.google.android.material.button.MaterialButton
import ru.ridesplusplus.app.R
import ru.ridesplusplus.app.core.AppPrefs
import ru.ridesplusplus.app.core.Links
import ru.ridesplusplus.app.core.PrefKeys
import ru.ridesplusplus.app.core.ThemeManager
import ru.ridesplusplus.app.core.UiMotion

/** Карточный экран настроек в стиле Material You. */
class Settings2Activity : BaseActivity() {
    private lateinit var prefs: SharedPreferences
    private lateinit var container: LinearLayout

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_settings2)
        prefs = AppPrefs.prefs(this)
        container = findViewById(R.id.settingsContainer)
        findViewById<MaterialButton>(R.id.ibBack).setOnClickListener { goBack() }
        build()
        UiMotion.enterScreen(this)
    }

    private fun build() {
        addSection("Приложение")
        addRow(R.drawable.ic_palette, "Внешний вид", getString(R.string.appearance_summary)) {
            startActivity(Intent(this, AppearanceActivity::class.java))
        }
        val sortSummary = arrayOfNulls<TextView>(1)
        sortSummary[0] = addRow(R.drawable.ic_sort, "Сортировка карт", SortDialog.labelFor(this)) {
            SortDialog.show(this, Runnable {
                sortSummary[0]?.text = SortDialog.labelFor(this)
            })
        }
        addBackgroundSwitch()

        addSection("БСК")
        addReminderSwitch()

        addSection("О приложении")
        addRow(R.drawable.ic_info_outline_24dp, "Информация", getString(R.string.info_summary)) {
            startActivity(Intent(this, InfoActivity::class.java))
        }

        addSection("Поддержка")
        addRow(R.drawable.ic_telegram, "Telegram-канал", "@Rides_SPB · Обновления и новости") {
            Links.openChannel(this)
        }
        addRow(R.drawable.ic_rating, "Тема на 4PDA", "Открыть обсуждение на 4PDA") {
            Links.openFourpda(this)
        }
        addPromoRow(
            "🦐",
            "Invisible Shrimp",
            "Ваш личный сервис цифровой приватности. Защитите ваше интернет-подключение в общедоступных точках доступа!",
        ) {
            Links.openShrimp(this)
        }
        addFooter("Rides + ${versionName()} (2027)")
    }

    private fun addSection(title: String) {
        val view = TextView(this)
        view.text = title
        view.textSize = 13f
        view.typeface = Typeface.DEFAULT_BOLD
        view.setTextColor(ThemeManager.color(this, com.google.android.material.R.attr.colorPrimary, ThemeManager.DEFAULT_ACCENT))
        view.setPadding(dp(8), dp(18), dp(8), dp(4))
        container.addView(view)
    }

    private fun addRow(icon: Int, title: String, summary: String, action: Runnable): TextView? {
        val row = LayoutInflater.from(this).inflate(R.layout.settings_item_row, container, false)
        setIcon(row, icon)
        setText(row, R.id.settingsRowTitle, title)
        setText(row, R.id.settingsRowSummary, summary)
        bindRowAction(row, action)
        container.addView(row)
        return row.findViewById<TextView>(R.id.settingsRowSummary)
    }

    private fun bindRowAction(row: View, action: Runnable?) {
        val chevron = row.findViewById<View>(R.id.settingsRowChevron)
        if (action == null) {
            row.setOnClickListener(null)
            row.isClickable = false
            row.isFocusable = false
            row.alpha = 0.72f
            chevron?.visibility = View.GONE
            return
        }
        row.setOnClickListener { action.run() }
        UiMotion.press(row)
    }

    private fun addBackgroundSwitch() {
        val checked = prefs.getBoolean(PrefKeys.BACKGROUND_READING, true)
        val row = LayoutInflater.from(this).inflate(R.layout.settings_switch_row, container, false)
        setIcon(row, R.drawable.ic_nfc)
        setText(row, R.id.settingsRowTitle, "Фоновое чтение")
        val summary = row.findViewById<TextView>(R.id.settingsRowSummary)
        summary.text = getString(
            if (checked) R.string.background_summary_on else R.string.background_summary_off,
        )
        val sw = row.findViewById<SwitchCompat>(R.id.settingsRowSwitch)
        sw.isChecked = checked
        sw.setOnCheckedChangeListener { _: CompoundButton, value: Boolean ->
            prefs.edit().putBoolean(PrefKeys.BACKGROUND_READING, value).apply()
            summary.text = getString(
                if (value) R.string.background_summary_on else R.string.background_summary_off,
            )
            setBackgroundComponent(value)
            if (value) {
                M3MessageDialog.show(
                    this,
                    getString(R.string.background_dialog_title),
                    getString(R.string.background_dialog_text),
                    getString(R.string.background_dialog_ok_button),
                )
            }
        }
        container.addView(row)
    }

    private fun addReminderSwitch() {
        val checked = prefs.getBoolean(PrefKeys.AUTO_NOTIFICATION, true)
        val row = LayoutInflater.from(this).inflate(R.layout.settings_switch_row, container, false)
        setIcon(row, R.drawable.ic_notification)
        setText(row, R.id.settingsRowTitle, "Напоминание")
        val summary = row.findViewById<TextView>(R.id.settingsRowSummary)
        summary.text = getString(
            if (checked) R.string.notification_summary_on else R.string.notification_summary_off,
        )
        val sw = row.findViewById<SwitchCompat>(R.id.settingsRowSwitch)
        sw.isChecked = checked
        sw.setOnCheckedChangeListener { _: CompoundButton, value: Boolean ->
            prefs.edit().putBoolean(PrefKeys.AUTO_NOTIFICATION, value).apply()
            summary.text = getString(
                if (value) R.string.notification_summary_on else R.string.notification_summary_off,
            )
        }
        container.addView(row)
    }

    private fun addPromoRow(emoji: String, title: String, summary: String, action: Runnable) {
        val row = LayoutInflater.from(this).inflate(R.layout.settings_promo_row, container, false)
        row.findViewById<TextView>(R.id.settingsRowEmoji)?.text = emoji
        setText(row, R.id.settingsRowTitle, title)
        setText(row, R.id.settingsRowSummary, summary)
        row.setOnClickListener { action.run() }
        UiMotion.press(row)
        container.addView(row)
    }

    private fun addFooter(text: String) {
        val view = TextView(this)
        view.text = text
        view.textSize = 11f
        view.gravity = Gravity.CENTER
        view.setTextColor(
            ThemeManager.color(this, com.google.android.material.R.attr.colorOnSurfaceVariant, 0xFF43483F.toInt()),
        )
        view.setPadding(dp(8), dp(24), dp(8), 0)
        container.addView(view)
    }

    private fun setBackgroundComponent(enabled: Boolean) {
        try {
            val component = ComponentName(this, BackgroundReadingActivity::class.java)
            packageManager.setComponentEnabledSetting(
                component,
                if (enabled) {
                    PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                } else {
                    PackageManager.COMPONENT_ENABLED_STATE_DISABLED
                },
                PackageManager.DONT_KILL_APP,
            )
        } catch (_: Throwable) {
        }
    }

    private fun setIcon(row: View, icon: Int) {
        if (icon != 0) row.findViewById<ImageView>(R.id.settingsRowIcon)?.setImageResource(icon)
    }

    private fun setText(row: View, id: Int, value: String) {
        row.findViewById<TextView>(id)?.text = value
    }

    private fun versionName(): String {
        return try {
            packageManager.getPackageInfo(packageName, 0).versionName ?: "3.1.0"
        } catch (_: Throwable) {
            "3.1.0"
        }
    }

    private fun dp(value: Int): Int =
        Math.round(value * resources.displayMetrics.density)
}
