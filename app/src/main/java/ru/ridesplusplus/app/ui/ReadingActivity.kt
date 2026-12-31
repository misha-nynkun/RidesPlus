package ru.ridesplusplus.app.ui

import android.animation.ObjectAnimator
import android.animation.PropertyValuesHolder
import android.content.Intent
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.view.View
import android.view.animation.AccelerateDecelerateInterpolator
import android.view.animation.PathInterpolator
import android.widget.ImageView
import android.widget.ProgressBar
import android.widget.TextView
import android.widget.Toast
import ru.ridesplusplus.app.R
import ru.ridesplusplus.app.core.AppPrefs
import ru.ridesplusplus.app.core.NfcCompat
import ru.ridesplusplus.app.core.PrefKeys
import ru.ridesplusplus.app.data.CardDatabase
import ru.ridesplusplus.app.data.CardInfo
import ru.ridesplusplus.app.data.CardReader
import ru.ridesplusplus.app.notifications.BskAlarm
import ru.ridesplusplus.app.notifications.TimerNotifier

/** Экран чтения NFC-карты: быстрая живая анимация, разбор блоков и переход к карте. */
class ReadingActivity : BaseActivity() {
    private val handler = Handler(Looper.getMainLooper())
    private var version = 0
    private var busy = false
    private var done = false
    private var pulse: ReadingPulseView? = null
    private var iconFloat: ObjectAnimator? = null

    private val fastOut = PathInterpolator(0.05f, 0.7f, 0.1f, 1f)

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        applyModernTransitions(
            R.anim.rides_reading_enter,
            R.anim.rides_open_exit,
            R.anim.rides_close_enter,
            R.anim.rides_reading_exit,
        )
        setContentView(R.layout.activity_reading)
        pulse = findViewById(R.id.readingPulse)
        playEnterAnimation()
        startReading(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        startReading(intent)
    }

    override fun onResume() {
        super.onResume()
        if (!done) startPulseAndFloat()
    }

    override fun onPause() {
        super.onPause()
        NfcCompat.disable(this)
        stopPulseAndFloat()
    }

    override fun onDestroy() {
        version++
        handler.removeCallbacksAndMessages(null)
        stopPulseAndFloat()
        super.onDestroy()
    }

    private fun playEnterAnimation() {
        val content = findViewById<View>(R.id.readingContent) ?: return
        val density = resources.displayMetrics.density
        content.alpha = 0f
        content.scaleX = 0.94f
        content.scaleY = 0.94f
        content.translationY = 14f * density
        content.post {
            if (isFinishing || isDestroyed) return@post
            content.animate()
                .alpha(1f)
                .scaleX(1f)
                .scaleY(1f)
                .translationY(0f)
                .setDuration(170L)
                .setInterpolator(fastOut)
                .start()
        }
    }

    private fun startPulseAndFloat() {
        pulse?.start()
        val icon = findViewById<ImageView>(R.id.readingIcon) ?: return
        if (iconFloat == null) {
            iconFloat = ObjectAnimator.ofPropertyValuesHolder(
                icon,
                PropertyValuesHolder.ofFloat(View.SCALE_X, 1f, 1.035f, 1f),
                PropertyValuesHolder.ofFloat(View.SCALE_Y, 1f, 1.035f, 1f),
            ).apply {
                duration = 1050L
                repeatCount = ObjectAnimator.INFINITE
                interpolator = AccelerateDecelerateInterpolator()
                start()
            }
        } else {
            iconFloat?.resume()
        }
    }

    private fun stopPulseAndFloat() {
        pulse?.stop()
        iconFloat?.cancel()
        iconFloat = null
        if (!done) {
            findViewById<ImageView>(R.id.readingIcon)?.let {
                it.scaleX = 1f
                it.scaleY = 1f
            }
        }
    }

    private fun resetReadingUi() {
        done = false
        findViewById<TextView>(R.id.readingTitle)?.let {
            it.animate().cancel()
            it.text = getString(R.string.reading_title)
            it.alpha = 1f
            it.scaleX = 1f
            it.scaleY = 1f
        }
        findViewById<TextView>(R.id.readingSubtitle)?.let {
            it.animate().cancel()
            it.text = getString(R.string.reading_subtitle)
            it.alpha = 1f
        }
        findViewById<TextView>(R.id.readingHint)?.let {
            it.animate().cancel()
            it.alpha = 1f
            it.visibility = View.VISIBLE
        }
        findViewById<ProgressBar>(R.id.readingProgress)?.let {
            it.animate().cancel()
            it.alpha = 1f
            it.visibility = View.VISIBLE
        }
        findViewById<ImageView>(R.id.readingIcon)?.let {
            it.animate().cancel()
            it.visibility = View.VISIBLE
            it.alpha = 1f
            it.scaleX = 1f
            it.scaleY = 1f
        }
        findViewById<ImageView>(R.id.readingCheck)?.let {
            it.animate().cancel()
            it.visibility = View.GONE
            it.alpha = 1f
            it.scaleX = 1f
            it.scaleY = 1f
        }
        pulse?.alpha = 1f
    }

    private fun startReading(intent: Intent?) {
        if (isFinishing) return
        val currentVersion = ++version
        busy = false
        resetReadingUi()
        startPulseAndFloat()
        if (intent != null && NfcCompat.hasTag(intent)) {
            val fixed = NfcCompat.withMifare(intent)
            val tag = NfcCompat.tagFromIntent(fixed)
            handler.postDelayed({
                if (currentVersion == version && !isFinishing && !isDestroyed) {
                    if (tag != null) readTag(tag, currentVersion) else fail(getString(R.string.error_tag_is_null))
                }
            }, 35L)
            return
        }
        val listening = NfcCompat.listenForTag(this) { tag ->
            if (currentVersion == version && !isFinishing && !isDestroyed) {
                readTag(tag, currentVersion)
            }
        }
        if (!listening) {
            fail("Включите NFC")
        }
    }

    private fun readTag(tag: android.nfc.Tag, currentVersion: Int) {
        if (busy) return
        busy = true
        Thread {
            val result = try {
                Result.success(CardReader.read(tag))
            } catch (e: CardReader.CardReadException) {
                Result.failure<CardInfo>(e)
            } catch (e: Throwable) {
                Result.failure<CardInfo>(e)
            }
            handler.post {
                if (currentVersion != version || isFinishing || isDestroyed) return@post
                result.fold(
                    onSuccess = { card -> onCardRead(card) },
                    onFailure = { error -> onReadError(error) },
                )
            }
        }.start()
    }

    private fun onCardRead(card: CardInfo) {
        try {
            val db = CardDatabase.get(this)
            val existing = db.getByNumber(card.number)
            val prefs = AppPrefs.prefs(this)
            if (existing != null) {
                card.name = existing.name
                card.bskReminderEnabled = existing.bskReminderEnabled
                card.bskDaysBefore = existing.bskDaysBefore
                card.bskNotifyHour = existing.bskNotifyHour
                card.bskNotifyMinute = existing.bskNotifyMinute
            }
            if (card.type == CardInfo.TYPE_BSK &&
                prefs.getBoolean(PrefKeys.AUTO_NOTIFICATION, true)
            ) {
                card.bskReminderEnabled = 1
            }
            db.upsert(card)
            if (card.type == CardInfo.TYPE_BSK) {
                if (card.bskReminderEnabled == 1) BskAlarm.schedule(this, card)
                else BskAlarm.cancel(this, card)
            }
            TimerNotifier.onCardRead(this, card)
            markDone()
            handler.postDelayed({
                if (isFinishing || isDestroyed) return@postDelayed
                try {
                    startActivity(
                        Intent(this, CardActivity::class.java)
                            .putExtra("cardNumber", card.number),
                    )
                } finally {
                    finish()
                }
            }, 150L)
        } catch (e: Throwable) {
            fail(getString(R.string.error_reading))
        }
    }

    private fun onReadError(error: Throwable) {
        val message = when ((error as? CardReader.CardReadException)?.error) {
            CardReader.Error.TAG_NULL -> getString(R.string.error_tag_is_null)
            CardReader.Error.UNSUPPORTED -> getString(R.string.unsupported_card_type)
            else -> getString(R.string.error_reading)
        }
        fail(message)
    }

    private fun markDone() {
        done = true
        stopPulseAndFloat()
        pulse?.animate()?.alpha(0f)?.setDuration(120L)?.start()

        val icon = findViewById<ImageView>(R.id.readingIcon)
        val check = findViewById<ImageView>(R.id.readingCheck)
        icon?.animate()
            ?.alpha(0f)
            ?.scaleX(0.65f)
            ?.scaleY(0.65f)
            ?.setDuration(90L)
            ?.withEndAction { icon.visibility = View.INVISIBLE }
            ?.start()
        check?.let {
            it.animate().cancel()
            it.visibility = View.VISIBLE
            it.alpha = 0f
            it.scaleX = 0.45f
            it.scaleY = 0.45f
            it.animate()
                .alpha(1f)
                .scaleX(1f)
                .scaleY(1f)
                .setDuration(175L)
                .setInterpolator(fastOut)
                .start()
        }
        (icon?.parent?.parent as? View)?.let { card ->
            card.animate().cancel()
            card.animate()
                .scaleX(1.06f)
                .scaleY(1.06f)
                .setDuration(100L)
                .setInterpolator(fastOut)
                .withEndAction {
                    card.animate().scaleX(1f).scaleY(1f).setDuration(110L).start()
                }
                .start()
        }

        findViewById<TextView>(R.id.readingTitle)?.let {
            it.animate().cancel()
            it.text = "Готово"
            it.alpha = 0.2f
            it.scaleX = 0.96f
            it.scaleY = 0.96f
            it.animate().alpha(1f).scaleX(1f).scaleY(1f).setDuration(140L).setInterpolator(fastOut).start()
        }
        findViewById<TextView>(R.id.readingSubtitle)?.let {
            it.animate().cancel()
            it.text = "Открываем карту…"
            it.alpha = 0.2f
            it.animate().alpha(1f).setDuration(140L).start()
        }
        findViewById<ProgressBar>(R.id.readingProgress)?.let {
            it.animate().cancel()
            it.animate().alpha(0f).setDuration(90L).withEndAction { it.visibility = View.GONE }.start()
        }
        findViewById<TextView>(R.id.readingHint)?.let {
            it.animate().cancel()
            it.animate().alpha(0f).setDuration(90L).withEndAction { it.visibility = View.INVISIBLE }.start()
        }
    }

    private fun fail(message: String?) {
        try {
            if (!message.isNullOrEmpty()) {
                Toast.makeText(this, message, Toast.LENGTH_SHORT).show()
            }
        } catch (_: Throwable) {
        }
        try {
            finish()
        } catch (_: Throwable) {
        }
    }
}
