package ru.ridesplusplus.app.ui

import android.content.Context
import android.os.Build
import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity
import ru.ridesplusplus.app.R
import ru.ridesplusplus.app.core.ThemeManager
import ru.ridesplusplus.app.core.UiScale

/** Базовый экран: масштабирование, тема, переходы и современный жест «назад». */
abstract class BaseActivity : AppCompatActivity() {
    private lateinit var predictiveBack: PredictiveBackController

    override fun attachBaseContext(newBase: Context) {
        super.attachBaseContext(UiScale.wrap(this, newBase))
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        ThemeManager.apply(this)
        applyModernTransitions(
            R.anim.rides_open_enter,
            R.anim.rides_open_exit,
            R.anim.rides_close_enter,
            R.anim.rides_close_exit,
        )
        predictiveBack = PredictiveBackController(this).also { it.attach() }
    }

    override fun onResume() {
        super.onResume()
        UiScale.checkAndRecreate(this)
    }

    /** На Android 14+ задаёт быстрые персонализированные переходы между экранами. */
    protected fun applyModernTransitions(
        openEnter: Int,
        openExit: Int,
        closeEnter: Int,
        closeExit: Int,
    ) {
        if (Build.VERSION.SDK_INT >= 34) {
            try {
                overrideActivityTransition(OVERRIDE_TRANSITION_OPEN, openEnter, openExit)
                overrideActivityTransition(OVERRIDE_TRANSITION_CLOSE, closeEnter, closeExit)
            } catch (_: Throwable) {
            }
        }
    }

    /** Кнопка «Назад» в шапке проходит через тот же обработчик, что и системный жест. */
    protected fun goBack() {
        if (isFinishing || isDestroyed) return
        onBackPressedDispatcher.onBackPressed()
    }
}
