package ru.ridesplusplus.app.ui

import android.app.TimePickerDialog
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.graphics.Typeface
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.text.TextUtils
import android.util.TypedValue
import android.view.Gravity
import android.view.LayoutInflater
import android.view.MotionEvent
import android.view.View
import android.view.ViewConfiguration
import android.view.ViewGroup
import android.view.WindowManager
import android.widget.EditText
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.NumberPicker
import android.widget.ProgressBar
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.widget.SwitchCompat
import androidx.core.app.NotificationManagerCompat
import androidx.core.widget.TextViewCompat
import androidx.viewpager.widget.PagerAdapter
import androidx.viewpager.widget.ViewPager
import com.google.android.material.button.MaterialButton
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.google.android.material.tabs.TabLayout
import ru.ridesplusplus.app.R
import ru.ridesplusplus.app.core.AppPrefs
import ru.ridesplusplus.app.core.CardTint
import ru.ridesplusplus.app.core.Formats
import ru.ridesplusplus.app.core.NfcCompat
import ru.ridesplusplus.app.core.PrefKeys
import ru.ridesplusplus.app.core.ThemeManager
import ru.ridesplusplus.app.core.UiMotion
import ru.ridesplusplus.app.data.CardDatabase
import ru.ridesplusplus.app.data.CardInfo
import ru.ridesplusplus.app.notifications.BskAlarm
import ru.ridesplusplus.app.notifications.TimerNotifier

class CardActivity : BaseActivity() {
    private var card: CardInfo? = null
    private lateinit var pager: WrapContentHeightViewPager
    private lateinit var tabLayout: TabLayout
    private var tabSelectedColor: Int = 0
    private var tabUnselectedColor: Int = 0
    private val handler = Handler(Looper.getMainLooper())
    private var timerRunnable: Runnable? = null

    private var swipeDownX = 0f
    private var swipeDownY = 0f
    private var swipeInsidePager = false
    private var swipeStarted = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_card_info)
        pager = findViewById(R.id.pagerInfo)
        tabLayout = findViewById(R.id.tabLayout)

        val number = intent.getStringExtra("cardNumber")
        val loaded = if (number != null) CardDatabase.get(this).getByNumber(number) else null
        if (loaded == null) {
            Toast.makeText(this, R.string.card_not_found, Toast.LENGTH_SHORT).show()
            finish()
            return
        }
        card = loaded
        bindHeader(loaded)
        setupPager(loaded)
        setupActions(loaded)
        UiMotion.enterScreen(this)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        recreate()
    }

    override fun onResume() {
        super.onResume()
        NfcCompat.enable(this)
    }

    override fun onPause() {
        NfcCompat.disable(this)
        super.onPause()
    }

    override fun onDestroy() {
        timerRunnable?.let { handler.removeCallbacks(it) }
        timerRunnable = null
        super.onDestroy()
    }

    private fun setupActions(loaded: CardInfo) {
        findViewById<MaterialButton>(R.id.ibBack).setOnClickListener { goBack() }
        findViewById<MaterialButton>(R.id.ibDelete).setOnClickListener { confirmDelete(loaded) }
        findViewById<View>(R.id.rowCardName).setOnClickListener { showRenameDialog(loaded) }
    }

    private fun bindHeader(card: CardInfo) {
        val container = findViewById<FrameLayout>(R.id.fragmentResource)
        container.removeAllViews()
        val layoutRes = when (card.type) {
            CardInfo.TYPE_TWO_CITY -> R.layout.fragment_resource_twocity
            CardInfo.TYPE_BSK -> R.layout.fragment_resource_bsk
            else -> R.layout.fragment_resource_plantain
        }
        val view = layoutInflater.inflate(layoutRes, container, false)
        container.addView(view)
        when (card.type) {
            CardInfo.TYPE_PLANTAIN -> {
                view.findViewById<TextView>(R.id.tvResource)?.text = Formats.money(card.resource)
                view.findViewById<TextView>(R.id.tvDate)?.text = Formats.relative(this, card.date)
                CardTint.applyBalance(view.findViewById(R.id.llPlantainResource), card.resource)
            }
            CardInfo.TYPE_TWO_CITY -> {
                view.findViewById<TextView>(R.id.tvResource)?.text = Formats.money(card.resource)
                view.findViewById<TextView>(R.id.tvTroykaResource)?.text = Formats.money(card.troykaResource)
                view.findViewById<TextView>(R.id.tvDate)?.text = Formats.relative(this, card.date)
                CardTint.applyBalance(view.findViewById(R.id.llPlantainResource), card.resource)
            }
            CardInfo.TYPE_BSK -> {
                val days = Formats.daysLeft(card.bskStart, card.bskEnd)
                val nextDays = Formats.daysLeft(card.bskNextStart, card.bskNextEnd)
                view.findViewById<ProgressBar>(R.id.progressBar)?.progress = days
                view.findViewById<ProgressBar>(R.id.progressBarNext)?.let { next ->
                    if (nextDays != 0) {
                        next.visibility = View.VISIBLE
                        next.progress = nextDays
                    } else {
                        next.visibility = View.GONE
                    }
                }
                val text = if (days == 0 || nextDays == 0) {
                    Formats.daysWithWord(if (days != 0) days else nextDays)
                } else {
                    "${Formats.daysWithWord(days)}\n+ $nextDays"
                }
                view.findViewById<TextView>(R.id.tvResource)?.text = text
                view.findViewById<TextView>(R.id.tvDate)?.text = Formats.relative(this, card.date)
            }
        }
        findViewById<TextView>(R.id.tvCardName)?.text = card.name
    }

    private fun setupPager(card: CardInfo) {
        val adapter = CardPagerAdapter(this, card) { position, page -> bindPage(position, page, card) }
        pager.adapter = adapter
        pager.offscreenPageLimit = 2
        tabLayout.removeAllTabs()
        tabSelectedColor = ThemeManager.color(
            this, com.google.android.material.R.attr.colorOnPrimaryContainer, 0xFF002204.toInt(),
        )
        tabUnselectedColor = ThemeManager.color(
            this, com.google.android.material.R.attr.colorOnSurfaceVariant, 0xFF43483F.toInt(),
        )
        val titles = listOf(R.string.category_rides, R.string.category_changes, R.string.category_info)
        for (titleRes in titles) {
            val tab = tabLayout.newTab()
            val tabText = TextView(this).apply {
                text = getString(titleRes)
                gravity = Gravity.CENTER
                isSingleLine = true
                ellipsize = TextUtils.TruncateAt.END
                typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
                setTextColor(tabUnselectedColor)
                setPadding(0, 0, 0, 0)
            }
            tabText.layoutParams = ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT,
            )
            TextViewCompat.setAutoSizeTextTypeUniformWithConfiguration(
                tabText, 10, 14, 1, TypedValue.COMPLEX_UNIT_SP,
            )
            tab.customView = tabText
            tabLayout.addTab(tab)
        }
        tabLayout.addOnTabSelectedListener(object : TabLayout.OnTabSelectedListener {
            override fun onTabSelected(tab: TabLayout.Tab) {
                val position = tab.position.coerceIn(0, 2)
                updateTabColors(position)
                if (pager.currentItem != position) pager.setCurrentItem(position, true)
            }

            override fun onTabUnselected(tab: TabLayout.Tab) {}
            override fun onTabReselected(tab: TabLayout.Tab) {}
        })
        pager.addOnPageChangeListener(object : ViewPager.SimpleOnPageChangeListener() {
            override fun onPageSelected(position: Int) {
                tabLayout.getTabAt(position)?.select()
                updateTabColors(position)
                pager.requestLayout()
            }
        })
        pager.setPageTransformer(false) { page, position ->
            val distance = kotlin.math.abs(position).coerceIn(0f, 1f)
            page.alpha = 1f - 0.18f * distance
            page.scaleY = 1f - 0.018f * distance
        }
        tabLayout.getTabAt(0)?.select()
        updateTabColors(0)
        pager.requestLayout()
    }

    private fun updateTabColors(selectedPosition: Int) {
        for (i in 0 until tabLayout.tabCount) {
            val text = tabLayout.getTabAt(i)?.customView as? TextView ?: continue
            text.setTextColor(if (i == selectedPosition) tabSelectedColor else tabUnselectedColor)
        }
    }

    private fun bindPage(position: Int, view: View, card: CardInfo) {
        when (position) {
            0 -> bindPageZero(view, card)
            1 -> bindChanges(view, card)
            else -> bindInfo(view, card)
        }
    }

    private fun bindPageZero(view: View, card: CardInfo) {
        if (card.type == CardInfo.TYPE_BSK) {
            bindBskReminder(view, card)
            return
        }
        view.findViewById<TextView>(R.id.tvRemainingBusTrips)?.text =
            (card.resource / Formats.FARE_SINGLE).toString()
        view.findViewById<TextView>(R.id.tvRemainingMetroTrips)?.text =
            (card.resource / Formats.FARE_SINGLE).toString()
        val fare = getString(R.string.rides_detales_string, Formats.money(Formats.FARE_SINGLE))
        view.findViewById<TextView>(R.id.tvBusDetales)?.text = fare
        view.findViewById<TextView>(R.id.tvMetroDetales)?.text = fare
        view.findViewById<TextView>(R.id.tvTransferNextRideCost)?.text =
            Formats.money(card.nextTransferFare().toLong())

        val llTransfer = view.findViewById<LinearLayout>(R.id.llTransfer)
        val tvCountdown = view.findViewById<TextView>(R.id.tvTransferCountdown)
        val progress = view.findViewById<ProgressBar>(R.id.progressTransfer)
        val runnable = object : Runnable {
            override fun run() {
                val left = card.secondsLeft()
                val active = left > 0 && (card.rideDate <= 0L || card.matchesCurrentRide())
                llTransfer?.visibility = if (active) View.VISIBLE else View.GONE
                tvCountdown?.text = Formats.clock(left)
                progress?.progress = left
                handler.postDelayed(this, 1000L)
            }
        }
        timerRunnable?.let { handler.removeCallbacks(it) }
        timerRunnable = runnable
        handler.postDelayed(runnable, 10L)
    }

    private fun bindBskReminder(view: View, card: CardInfo) {
        view.findViewById<TextView>(R.id.tvExpireDate)?.text = Formats.expiry(card.bskEnd)
        val nextDate = view.findViewById<LinearLayout>(R.id.llBskNextDate)
        if (card.bskNextStart != 0L && card.bskNextEnd != 0L) {
            nextDate?.visibility = View.VISIBLE
            view.findViewById<TextView>(R.id.tvNextDate)?.text = Formats.expiry(card.bskNextEnd)
        } else {
            nextDate?.visibility = View.GONE
        }
        val switch = view.findViewById<SwitchCompat>(R.id.switchNotify)
        switch?.setOnCheckedChangeListener(null)
        switch?.isChecked = card.bskReminderEnabled == 1
        switch?.setOnCheckedChangeListener { _, checked ->
            card.bskReminderEnabled = if (checked) 1 else 0
            CardDatabase.get(this).upsert(card)
            if (checked) BskAlarm.schedule(this, card) else BskAlarm.cancel(this, card)
        }

        val tvTime = view.findViewById<TextView>(R.id.tvNotifyTime)
        tvTime?.text = getString(R.string.notify_time_string, card.bskNotifyHour, card.bskNotifyMinute)
        tvTime?.setOnClickListener {
            TimePickerDialog(
                this,
                { _, hour, minute ->
                    card.bskNotifyHour = hour
                    card.bskNotifyMinute = minute
                    CardDatabase.get(this).upsert(card)
                    tvTime.text = getString(R.string.notify_time_string, hour, minute)
                    if (card.bskReminderEnabled == 1) BskAlarm.schedule(this, card)
                },
                card.bskNotifyHour,
                card.bskNotifyMinute,
                true,
            ).apply {
                setTitle(R.string.select_notify_time_title)
            }.show()
        }

        val tvDay = view.findViewById<TextView>(R.id.tvNotifyDay)
        tvDay?.text = getString(
            R.string.notify_day_string,
            card.bskDaysBefore,
            Formats.pluralDays(card.bskDaysBefore),
        )
        tvDay?.setOnClickListener {
            val dialogView = LayoutInflater.from(this).inflate(R.layout.number_picker_dialog, null)
            val picker = dialogView.findViewById<NumberPicker>(R.id.dialog_number_picker)
            val tvUnit = dialogView.findViewById<TextView>(R.id.tvNumberPickerDay)
            picker.minValue = 1
            picker.maxValue = 30
            picker.value = card.bskDaysBefore.coerceIn(1, 30)
            picker.wrapSelectorWheel = true
            tvUnit.text = Formats.pluralDays(picker.value)
            picker.setOnValueChangedListener { _, _, newVal ->
                tvUnit.text = Formats.pluralDays(newVal)
            }
            MaterialAlertDialogBuilder(this)
                .setTitle(R.string.day_befor_dialog_title)
                .setView(dialogView)
                .setPositiveButton(R.string.dialog_positive_button_text) { _, _ ->
                    val day = picker.value
                    card.bskDaysBefore = day
                    CardDatabase.get(this).upsert(card)
                    tvDay.text = getString(
                        R.string.notify_day_string,
                        day,
                        Formats.pluralDays(day),
                    )
                    if (card.bskReminderEnabled == 1) BskAlarm.schedule(this, card)
                }
                .setNegativeButton(R.string.dialog_negative_button_text, null)
                .show()
        }
    }

    private fun bindChanges(view: View, card: CardInfo) {
        if (card.type == CardInfo.TYPE_BSK) {
            view.findViewById<TextView>(R.id.tvPaymentDate)?.text = Formats.dateOnlyLower(card.paymentDate)
            view.findViewById<TextView>(R.id.tvRideDate)?.text = Formats.dateTime(card.rideDate)
        } else {
            view.findViewById<TextView>(R.id.tvPaymentValue)?.text = Formats.money(card.paymentResource)
            view.findViewById<TextView>(R.id.tvRideValue)?.text = Formats.money(card.rideResource)
            view.findViewById<TextView>(R.id.tvPaymentDate)?.text = Formats.dateTime(card.paymentDate)
            view.findViewById<TextView>(R.id.tvRideDate)?.text = Formats.dateTime(card.rideDate)
        }
        RideDetailsBinder.bind(view, card)
    }

    private fun bindInfo(view: View, card: CardInfo) {
        if (card.type == CardInfo.TYPE_BSK) {
            val holder = listOfNotNull(card.bskHolderSurname, card.bskHolderName)
                .filter { it.isNotBlank() }
                .joinToString(" ")
            view.findViewById<TextView>(R.id.tvHolderName)?.text = holder
            view.findViewById<TextView>(R.id.tvBskMetroTrips)?.text = card.metroCounter.toString()
            view.findViewById<TextView>(R.id.tvCardNumber)?.text = card.number
        } else {
            view.findViewById<TextView>(R.id.tvBusCost)?.text = Formats.money(Formats.FARE_SINGLE)
            view.findViewById<TextView>(R.id.tvBusCounter)?.text = Formats.tripsWithWord(card.busCounter)
            view.findViewById<TextView>(R.id.tvMetroCost)?.text = Formats.money(Formats.FARE_SINGLE)
            view.findViewById<TextView>(R.id.tvMetroCounter)?.text = Formats.tripsWithWord(card.metroCounter)
            view.findViewById<TextView>(R.id.tvCardNumber)?.text = card.number
            view.findViewById<View>(R.id.rowCardNumber)?.setOnClickListener { copyNumber(card) }
            BankLauncher.bindInfoTab(view, card)
        }
    }

    private fun copyNumber(card: CardInfo) {
        try {
            val cm = getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
            cm?.setPrimaryClip(ClipData.newPlainText("", card.number))
            Toast.makeText(this, R.string.copy_number_done, Toast.LENGTH_SHORT).show()
        } catch (_: Throwable) {
            Toast.makeText(this, R.string.error_no_card, Toast.LENGTH_SHORT).show()
        }
    }

    private fun showRenameDialog(card: CardInfo) {
        val view = LayoutInflater.from(this).inflate(R.layout.rename_dialog, null)
        val edit = view.findViewById<EditText>(R.id.input_text)
        edit.setText(card.name)
        edit.hint = getString(R.string.rename_input_hint)
        edit.requestFocus()
        val dialog = MaterialAlertDialogBuilder(this)
            .setTitle(R.string.rename_dialog_title)
            .setView(view)
            .setPositiveButton(R.string.dialog_positive_button_text) { _, _ ->
                val newName = edit.text.toString().trim()
                if (newName.isNotEmpty()) {
                    card.name = newName
                    CardDatabase.get(this).upsert(card)
                    findViewById<TextView>(R.id.tvCardName)?.text = newName
                    if (card.type == CardInfo.TYPE_BSK && card.bskReminderEnabled == 1) {
                        BskAlarm.schedule(this, card)
                    }
                }
            }
            .setNegativeButton(R.string.dialog_negative_button_text, null)
            .create()
        dialog.window?.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_VISIBLE)
        dialog.show()
    }

    private fun confirmDelete(card: CardInfo) {
        MaterialAlertDialogBuilder(this)
            .setTitle(R.string.delete_dialog_title)
            .setMessage(getString(R.string.delete_dialog_message, card.name))
            .setNegativeButton(R.string.delete_dialog_negative, null)
            .setPositiveButton(R.string.delete_dialog_positive) { _, _ ->
                CardDatabase.get(this).delete(card.number)
                AppPrefs.prefs(this).edit().remove(card.number).apply()
                if (card.type == CardInfo.TYPE_BSK) BskAlarm.cancel(this, card)
                try {
                    NotificationManagerCompat.from(this).cancel(Formats.notificationIdForCard(card.number))
                } catch (_: Throwable) {
                }
                if (AppPrefs.prefs(this).getString(PrefKeys.TIMER_CARD, "") == card.number) {
                    TimerNotifier.cancel(this)
                }
                Toast.makeText(this, R.string.delete_done, Toast.LENGTH_SHORT).show()
                finish()
            }
            .show()
    }

    override fun dispatchTouchEvent(ev: MotionEvent): Boolean {
        when (ev.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                swipeStarted = false
                swipeDownX = ev.rawX
                swipeDownY = ev.rawY
                swipeInsidePager = isInsidePager(ev.rawX, ev.rawY)
                return super.dispatchTouchEvent(ev)
            }
            MotionEvent.ACTION_MOVE -> {
                if (swipeInsidePager) return super.dispatchTouchEvent(ev)
                val dx = ev.rawX - swipeDownX
                val dy = ev.rawY - swipeDownY
                if (!swipeStarted) {
                    val slop = ViewConfiguration.get(this).scaledTouchSlop * 2f
                    if (Math.abs(dx) > slop && Math.abs(dx) > Math.abs(dy) * 1.4f) {
                        swipeStarted = true
                        return true
                    }
                    return super.dispatchTouchEvent(ev)
                }
                return true
            }
            MotionEvent.ACTION_UP -> {
                if (swipeInsidePager) return super.dispatchTouchEvent(ev)
                if (!swipeStarted) return super.dispatchTouchEvent(ev)
                val dx = ev.rawX - swipeDownX
                val min = 48f * resources.displayMetrics.density
                if (Math.abs(dx) >= min) {
                    val direction = if (dx < 0f) 1 else -1
                    val target = (pager.currentItem + direction).coerceIn(0, 2)
                    pager.setCurrentItem(target, true)
                }
                swipeStarted = false
                return true
            }
            MotionEvent.ACTION_CANCEL -> {
                if (swipeStarted) {
                    swipeStarted = false
                    return true
                }
            }
        }
        return super.dispatchTouchEvent(ev)
    }

    private fun isInsidePager(rawX: Float, rawY: Float): Boolean {
        if (!::pager.isInitialized) return false
        val loc = IntArray(2)
        pager.getLocationOnScreen(loc)
        val w = pager.width
        val h = pager.height
        return w > 0 && h > 0 &&
            rawX >= loc[0] && rawX <= loc[0] + w &&
            rawY >= loc[1] && rawY <= loc[1] + h
    }
}

class CardPagerAdapter(
    private val context: Context,
    private val card: CardInfo,
    private val binder: (position: Int, view: View) -> Unit,
) : PagerAdapter() {
    private val views = arrayOfNulls<View>(3)

    override fun getCount(): Int = 3

    override fun isViewFromObject(view: View, obj: Any): Boolean = view === obj

    override fun instantiateItem(container: ViewGroup, position: Int): Any {
        val layoutRes = when (position) {
            0 -> if (card.type == CardInfo.TYPE_BSK) {
                R.layout.fragment_bsk_notify
            } else {
                R.layout.fragment_plantain_rides
            }
            1 -> R.layout.fragment_last_changes
            else -> if (card.type == CardInfo.TYPE_BSK) {
                R.layout.fragment_bsk_info
            } else {
                R.layout.fragment_plantain_info
            }
        }
        val view = LayoutInflater.from(context).inflate(layoutRes, container, false)
        binder(position, view)
        container.addView(view)
        views[position] = view
        return view
    }

    override fun destroyItem(container: ViewGroup, position: Int, obj: Any) {
        container.removeView(obj as View)
        views[position] = null
    }

    fun viewAt(position: Int): View? = views.getOrNull(position)
}
