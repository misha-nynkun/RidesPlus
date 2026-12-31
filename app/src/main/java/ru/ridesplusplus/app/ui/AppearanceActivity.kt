package ru.ridesplusplus.app.ui

import android.content.SharedPreferences
import android.os.Bundle
import androidx.appcompat.widget.SwitchCompat
import com.google.android.material.button.MaterialButton
import com.google.android.material.button.MaterialButtonToggleGroup
import ru.ridesplusplus.app.R
import ru.ridesplusplus.app.core.AppPrefs
import ru.ridesplusplus.app.core.PrefKeys
import ru.ridesplusplus.app.core.ThemeManager
import ru.ridesplusplus.app.core.UiMotion
import ru.ridesplusplus.app.core.UiScale

/** Настройки внешнего вида: тема, AMOLED, масштаб интерфейса и текста. */
class AppearanceActivity : BaseActivity() {
    private lateinit var prefs: SharedPreferences
    private var themePref = "default"
    private var appliedThemePref = "default"
    private var amoled = true
    private var uiScale = UiScale.DEFAULT_PERCENT
    private var textScale = UiScale.DEFAULT_TEXT_PERCENT

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_appearance)
        prefs = AppPrefs.prefs(this)
        themePref = prefs.getString(PrefKeys.THEME, "default") ?: "default"
        appliedThemePref = themePref
        amoled = prefs.getBoolean(PrefKeys.AMOLED, true)
        uiScale = UiScale.getPercent(this)
        textScale = UiScale.getTextPercent(this)

        findViewById<MaterialButton>(R.id.ibBack).setOnClickListener { goBack() }
        bindTheme()
        bindAmoled()
        bindScale()
        bindTextScale()
        UiMotion.enterScreen(this)
    }

    private fun bindTheme() {
        val group = findViewById<MaterialButtonToggleGroup>(R.id.themeGroup)
        val system = findViewById<MaterialButton>(R.id.btnThemeSystem)
        val light = findViewById<MaterialButton>(R.id.btnThemeLight)
        val dark = findViewById<MaterialButton>(R.id.btnThemeDark)
        val current = when (themePref) {
            "light" -> light
            "dark" -> dark
            else -> system
        }
        group.check(current.id)
        system.setOnClickListener {
            selectTheme("default", system)
        }
        light.setOnClickListener {
            selectTheme("light", light)
        }
        dark.setOnClickListener {
            selectTheme("dark", dark)
        }
    }

    private fun selectTheme(value: String, button: MaterialButton) {
        if (themePref == value) {
            button.isChecked = true
            return
        }
        themePref = value
        button.isChecked = true
        applyNow()
    }

    private fun bindAmoled() {
        val switch = findViewById<SwitchCompat>(R.id.switchAmoled)
        switch.isChecked = amoled
        switch.setOnCheckedChangeListener { _, checked ->
            if (amoled == checked) return@setOnCheckedChangeListener
            amoled = checked
            applyNow()
        }
    }

    private fun bindScale() {
        val group = findViewById<MaterialButtonToggleGroup>(R.id.scaleGroup)
        val buttons = listOf(
            R.id.btnScale95 to 95,
            R.id.btnScale100 to 100,
            R.id.btnScale105 to 105,
            R.id.btnScale110 to 110,
        )
        for ((id, value) in buttons) {
            val button = findViewById<MaterialButton>(id)
            if (uiScale == value) group.check(id)
            button.setOnClickListener {
                if (uiScale == value) {
                    button.isChecked = true
                    return@setOnClickListener
                }
                uiScale = value
                button.isChecked = true
                applyNow()
            }
        }
    }

    private fun bindTextScale() {
        val group = findViewById<MaterialButtonToggleGroup>(R.id.textScaleGroup)
        val buttons = listOf(
            R.id.btnText100 to 100,
            R.id.btnText110 to 110,
            R.id.btnText120 to 120,
            R.id.btnText130 to 130,
        )
        for ((id, value) in buttons) {
            val button = findViewById<MaterialButton>(id)
            if (textScale == value) group.check(id)
            button.setOnClickListener {
                if (textScale == value) {
                    button.isChecked = true
                    return@setOnClickListener
                }
                textScale = value
                button.isChecked = true
                applyNow()
            }
        }
    }

    /** Сохраняет настройки и пересоздаёт экран; смена темы применяется через AppCompatDelegate. */
    private fun applyNow() {
        try {
            val themeChanged = themePref != appliedThemePref
            prefs.edit()
                .putString(PrefKeys.THEME, themePref)
                .putBoolean(PrefKeys.AMOLED, amoled)
                .putInt(PrefKeys.UI_SCALE, UiScale.normalize(uiScale))
                .putInt(PrefKeys.TEXT_SCALE, UiScale.normalizeText(textScale))
                .apply()
            appliedThemePref = themePref
            if (themeChanged) {
                ThemeManager.applyNightMode(this)
            } else {
                recreate()
            }
        } catch (_: Throwable) {
        }
    }
}
