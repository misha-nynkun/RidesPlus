package ru.ridesplusplus.app.ui

import android.app.Activity
import android.content.Intent
import android.os.Bundle

/**
 * Прозрачный вход для NFC-метки, когда приложение свёрнуто (TECH_DISCOVERED).
 * Не рисует интерфейс и не применяет тему — сразу передаёт метку экрану чтения,
 * чтобы фоновая анимация начиналась максимально быстро.
 */
class BackgroundReadingActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        forward(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        forward(intent)
    }

    private fun forward(source: Intent?) {
        try {
            if (source != null) {
                val target = Intent(this, ReadingActivity::class.java)
                target.action = source.action
                source.extras?.let { target.putExtras(it) }
                startActivity(target)
            }
        } catch (_: Throwable) {
        }
        finish()
        try {
            @Suppress("DEPRECATION")
            overridePendingTransition(0, 0)
        } catch (_: Throwable) {
        }
    }
}
