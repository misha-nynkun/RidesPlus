package ru.ridesplusplus.app.ui

import android.content.Intent
import android.os.Bundle
import android.provider.Settings
import android.view.HapticFeedbackConstants
import android.view.View
import android.widget.CheckBox
import android.widget.LinearLayout
import android.widget.TextView
import androidx.core.app.NotificationManagerCompat
import androidx.recyclerview.widget.DefaultItemAnimator
import androidx.recyclerview.widget.ItemTouchHelper
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.google.android.material.button.MaterialButton
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.google.android.material.snackbar.Snackbar
import ru.ridesplusplus.app.R
import ru.ridesplusplus.app.core.AppPrefs
import ru.ridesplusplus.app.core.Formats
import ru.ridesplusplus.app.core.Links
import ru.ridesplusplus.app.core.NfcCompat
import ru.ridesplusplus.app.core.PrefKeys
import ru.ridesplusplus.app.core.UiMotion
import ru.ridesplusplus.app.data.CardDatabase
import ru.ridesplusplus.app.data.CardInfo
import ru.ridesplusplus.app.notifications.BskAlarm
import ru.ridesplusplus.app.notifications.TimerNotifier

class MainActivity : BaseActivity() {
    private lateinit var rvCards: RecyclerView
    private lateinit var llEmpty: LinearLayout
    private lateinit var tvNoCardText: TextView
    private lateinit var cvDonation: View
    private lateinit var cbDonationDoNotAsk: CheckBox
    private lateinit var btnTelegram: MaterialButton
    private lateinit var adapter: CardAdapter
    private lateinit var swipeCallback: SwipeDeleteCallback

    private var titleTapCount = 0
    private var donationDismissedForSession = false
    private var deleteDialogShowing = false
    private var snackbarShown = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        TimerNotifier.ensurePermission(this)

        rvCards = findViewById(R.id.rvCards)
        llEmpty = findViewById(R.id.llEmptyList)
        tvNoCardText = findViewById(R.id.tvNoCardText)
        cvDonation = findViewById(R.id.cvDonation)
        cbDonationDoNotAsk = findViewById(R.id.cbDonationDoNotAsk)
        btnTelegram = findViewById(R.id.btnTelegramChannel)

        if (!packageManager.hasSystemFeature("android.hardware.nfc")) {
            tvNoCardText.text = getString(R.string.compat_warning)
        }

        adapter = CardAdapter(
            onClick = { card -> openCard(card) },
            onLongClick = { card, position, view ->
                view.performHapticFeedback(HapticFeedbackConstants.LONG_PRESS)
                confirmDelete(card, position, fromSwipe = false)
            },
        )
        rvCards.layoutManager = LinearLayoutManager(this)
        rvCards.itemAnimator = DefaultItemAnimator().apply {
            addDuration = 170L
            removeDuration = 150L
            moveDuration = 170L
            changeDuration = 150L
        }
        rvCards.adapter = adapter
        swipeCallback = SwipeDeleteCallback { position, holder ->
            if (position !in 0 until adapter.itemCount) return@SwipeDeleteCallback
            val card = adapter.cardAt(position)
            if (card == null) {
                adapter.notifyItemChanged(position)
                return@SwipeDeleteCallback
            }
            confirmDelete(card, position, fromSwipe = true, holder = holder)
        }
        ItemTouchHelper(swipeCallback).attachToRecyclerView(rvCards)

        findViewById<MaterialButton>(R.id.ibFares).setOnClickListener {
            startActivity(Intent(this, InfoActivity::class.java))
        }
        findViewById<MaterialButton>(R.id.ibSettings).setOnClickListener {
            startActivity(Intent(this, Settings2Activity::class.java))
        }
        findViewById<TextView>(R.id.tvAppTitle).setOnClickListener {
            titleTapCount++
            if (titleTapCount >= 5) {
                titleTapCount = 0
                addSampleCard()
            }
        }

        bindDonationCard()
        UiMotion.enterScreen(this)
    }

    override fun onResume() {
        super.onResume()
        NfcCompat.enable(this)
        TimerNotifier.update(this)
        refreshCards()
        refreshDonationCard()
        showNfcDisabledWarningIfNeeded()
    }

    override fun onPause() {
        NfcCompat.disable(this)
        super.onPause()
    }

    private fun refreshCards() {
        val cards = CardDatabase.get(this).getAll()
        SortDialog.sort(cards, this)
        adapter.submit(cards)
        val empty = cards.isEmpty()
        llEmpty.visibility = if (empty) View.VISIBLE else View.GONE
        rvCards.visibility = if (empty) View.GONE else View.VISIBLE
    }

    private fun openCard(card: CardInfo) {
        startActivity(
            Intent(this, CardActivity::class.java).putExtra("cardNumber", card.number),
        )
    }

    private fun confirmDelete(
        card: CardInfo,
        position: Int,
        fromSwipe: Boolean,
        holder: RecyclerView.ViewHolder? = null,
    ) {
        if (deleteDialogShowing) {
            if (fromSwipe && position in 0 until adapter.itemCount) adapter.notifyItemChanged(position)
            return
        }
        fun restoreIfNeeded() {
            deleteDialogShowing = false
            if (fromSwipe && position in 0 until adapter.itemCount) adapter.notifyItemChanged(position)
        }
        deleteDialogShowing = true
        MaterialAlertDialogBuilder(this)
            .setTitle(R.string.delete_dialog_title)
            .setMessage(getString(R.string.delete_dialog_message, card.name))
            .setNegativeButton(R.string.delete_dialog_negative) { dialog, _ ->
                dialog.dismiss()
                restoreIfNeeded()
            }
            .setOnCancelListener {
                restoreIfNeeded()
            }
            .setPositiveButton(R.string.delete_dialog_positive) { dialog, _ ->
                dialog.dismiss()
                deleteCard(card)
            }
            .show()
    }

    private fun deleteCard(card: CardInfo) {
        deleteDialogShowing = false
        CardDatabase.get(this).delete(card.number)
        AppPrefs.prefs(this).edit().remove(card.number).apply()
        if (card.type == CardInfo.TYPE_BSK) {
            BskAlarm.cancel(this, card)
        }
        try {
            NotificationManagerCompat.from(this).cancel(Formats.notificationIdForCard(card.number))
        } catch (_: Throwable) {
        }
        val prefs = AppPrefs.prefs(this)
        if (prefs.getString(PrefKeys.TIMER_CARD, "") == card.number) {
            TimerNotifier.cancel(this)
        }
        refreshCards()
        Snackbar.make(rvCards, R.string.delete_done, Snackbar.LENGTH_SHORT).show()
    }

    private fun addSampleCard() {
        val sample = CardInfo(
            number = "96433078361231231231230420",
            date = System.currentTimeMillis(),
            type = CardInfo.TYPE_PLANTAIN,
            name = "Sample Card",
            resource = 564L,
            metroCounter = 3,
            busCounter = 12,
            paymentDate = 0L,
            paymentResource = 400L,
            rideDate = 0L,
            rideResource = 44L,
        )
        val db = CardDatabase.get(this)
        val existing = db.getByNumber(sample.number)
        if (existing != null) sample.name = existing.name
        db.upsert(sample)
        refreshCards()
        openCard(sample)
    }

    private fun bindDonationCard() {
        btnTelegram.setOnClickListener {
            if (cbDonationDoNotAsk.isChecked) {
                AppPrefs.prefs(this).edit().putLong(PrefKeys.DONATION_HIDE, 1L).apply()
            }
            donationDismissedForSession = true
            hideDonationCard()
            Links.openChannel(this)
        }
        cbDonationDoNotAsk.setOnCheckedChangeListener { _, isChecked ->
            AppPrefs.prefs(this).edit()
                .putLong(PrefKeys.DONATION_HIDE, if (isChecked) 1L else 0L)
                .apply()
        }
    }

    private fun refreshDonationCard() {
        val prefs = AppPrefs.prefs(this)
        if (prefs.getLong(PrefKeys.DONATION_HIDE, 0L) != 0L || donationDismissedForSession) {
            if (cvDonation.visibility == View.VISIBLE) hideDonationCard() else cvDonation.visibility = View.GONE
            return
        }
        val firstTime = prefs.getLong(PrefKeys.FIRST_TIME, 0L)
        val now = System.currentTimeMillis()
        if (firstTime == 0L) {
            prefs.edit().putLong(PrefKeys.FIRST_TIME, now).apply()
            cvDonation.visibility = View.GONE
            return
        }
        val days = (now - firstTime) / 86_400_000L
        if (days > 7) {
            if (cvDonation.visibility != View.VISIBLE) {
                cvDonation.visibility = View.VISIBLE
                UiMotion.reveal(cvDonation, 18f, 190L)
            }
        } else {
            cvDonation.visibility = View.GONE
        }
    }

    private fun hideDonationCard() {
        if (cvDonation.visibility != View.VISIBLE) return
        cvDonation.animate()
            .alpha(0f)
            .translationY(24f * resources.displayMetrics.density)
            .setDuration(140L)
            .withEndAction {
                cvDonation.visibility = View.GONE
                cvDonation.alpha = 1f
                cvDonation.translationY = 0f
            }
            .start()
    }

    private fun showNfcDisabledWarningIfNeeded() {
        if (snackbarShown) return
        val nfc = NfcCompat.adapter(this) ?: return
        if (nfc.isEnabled) return
        snackbarShown = true
        Snackbar.make(
            findViewById(android.R.id.content),
            R.string.nfc_not_enabled,
            Snackbar.LENGTH_LONG,
        ).setAction(R.string.nfc_not_enabled_action) {
            try {
                startActivity(Intent(Settings.ACTION_NFC_SETTINGS))
            } catch (_: Throwable) {
            }
        }.show()
    }
}
