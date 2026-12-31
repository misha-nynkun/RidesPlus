package ru.ridesplusplus.app.ui

import android.animation.Animator
import android.animation.AnimatorListenerAdapter
import android.animation.ValueAnimator
import android.view.View
import android.view.ViewGroup
import android.view.animation.DecelerateInterpolator
import android.widget.TextView
import ru.ridesplusplus.app.R
import ru.ridesplusplus.app.core.Formats
import ru.ridesplusplus.app.data.CardInfo
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.TimeZone

/** Заполняет раскрывающиеся карточки пополнения, поездки и пересадок. */
object RideDetailsBinder {
    private val MSK = TimeZone.getTimeZone("GMT+3")
    private val RU = Locale("ru", "RU")

    fun bind(root: View, card: CardInfo) {
        if (card.type == CardInfo.TYPE_BSK) {
            root.findViewById<View>(R.id.ivPaymentChevron)?.visibility = View.GONE
            root.findViewById<View>(R.id.ivRideChevron)?.visibility = View.GONE
            root.findViewById<View>(R.id.cardTrips)?.visibility = View.GONE
            return
        }
        bindToggle(root, R.id.cardPayment, R.id.paymentDetails, R.id.ivPaymentChevron)
        bindToggle(root, R.id.cardRide, R.id.rideDetails, R.id.ivRideChevron)
        bindToggle(root, R.id.cardTrips, R.id.tripsDetails, R.id.ivTripsChevron)

        root.findViewById<TextView>(R.id.tvPaymentFull)?.text = when {
            card.paymentDate > 0L -> "Когда: " + date(card.paymentDate)
            card.paymentResource > 0L -> "Дата пополнения не прочитана"
            else -> "Пополнений по этой карте ещё не было."
        }
        root.findViewById<TextView>(R.id.tvPaymentAmount)?.text =
            "Сумма: ${Formats.money(card.paymentResource)} · Баланс: ${Formats.money(card.resource)}"
        root.findViewById<TextView>(R.id.tvPaymentCardNumber)?.text =
            "Карта: ${Formats.prettyNumber(card.number)}"

        root.findViewById<TextView>(R.id.tvRideFull)?.text = when {
            card.rideDate > 0L -> "Когда: " + date(card.rideDate)
            card.rideResource > 0L -> "Дата поездки не прочитана"
            else -> "Поездок по этой карте ещё не было."
        }
        root.findViewById<TextView>(R.id.tvRideAmount)?.text =
            "Списано: ${Formats.money(card.rideResource)}"
        root.findViewById<TextView>(R.id.tvRideHint)?.text =
            "Последняя операция по карте. Метро обнуляет таймер «60 минут»."

        val left = card.secondsLeft()
        root.findViewById<TextView>(R.id.tvTransferStatus)?.text = if (left > 0) {
            "Таймер «60 минут» активен · осталось ${Formats.clock(left)}"
        } else {
            "Таймер «60 минут» не активен"
        }
        root.findViewById<TextView>(R.id.tvTrip1)?.text = tripLine("1-я поездка", card.transferRide0Date)
        root.findViewById<TextView>(R.id.tvTrip2)?.text = tripLine("2-я поездка", card.transferRide1Date)
        root.findViewById<TextView>(R.id.tvTrip3)?.text = tripLine("3-я поездка", card.transferRide2Date)
        val next = if (left > 0) card.nextTransferFare() else Formats.FARE_SINGLE.toInt()
        root.findViewById<TextView>(R.id.tvTripNextFare)?.text = "Следующая поездка: $next ₽"
        root.findViewById<TextView>(R.id.tvTripsSummary)?.text = if (left > 0) {
            "Таймер активен · следующая $next ₽"
        } else {
            "Наземный транспорт · ${Formats.tripsWithWord(card.busCounter)}"
        }
    }

    private fun bindToggle(root: View, cardId: Int, detailsId: Int, chevronId: Int) {
        val card = root.findViewById<View>(cardId) ?: return
        val details = root.findViewById<View>(detailsId) ?: return
        val chevron = root.findViewById<View>(chevronId)
        details.visibility = View.GONE
        chevron?.rotation = 0f
        card.setOnClickListener {
            val show = details.visibility != View.VISIBLE
            animateToggle(details, show)
            if (chevron != null) {
                chevron.animate().cancel()
                chevron.animate().rotation(if (show) 180f else 0f)
                    .setDuration(170L)
                    .setInterpolator(DecelerateInterpolator())
                    .start()
            }
        }
    }

    private fun animateToggle(details: View, show: Boolean) {
        val running = details.tag
        if (running is Animator) {
            running.cancel()
            details.tag = null
        }
        val lp = details.layoutParams
        if (lp == null) {
            details.visibility = if (show) View.VISIBLE else View.GONE
            return
        }
        details.animate().cancel()
        if (show) {
            var width = details.width
            if (width <= 0 && details.parent is View) {
                val parent = details.parent as View
                width = parent.width - parent.paddingLeft - parent.paddingRight
            }
            details.visibility = View.VISIBLE
            if (width <= 0) {
                lp.height = ViewGroup.LayoutParams.WRAP_CONTENT
                details.requestLayout()
                details.alpha = 0f
                details.animate().alpha(1f).setDuration(150L).start()
                return
            }
            details.measure(
                View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED),
            )
            val targetHeight = details.measuredHeight
            if (targetHeight <= 0) {
                lp.height = ViewGroup.LayoutParams.WRAP_CONTENT
                details.requestLayout()
                details.alpha = 0f
                details.animate().alpha(1f).setDuration(150L).start()
                return
            }
            lp.height = 0
            details.requestLayout()
            details.alpha = 0.35f
            val animator = ValueAnimator.ofInt(0, targetHeight)
            animator.duration = 180L
            animator.interpolator = DecelerateInterpolator()
            animator.addUpdateListener { anim ->
                lp.height = anim.animatedValue as Int
                details.requestLayout()
            }
            animator.addListener(object : AnimatorListenerAdapter() {
                override fun onAnimationEnd(animation: Animator) {
                    lp.height = ViewGroup.LayoutParams.WRAP_CONTENT
                    details.requestLayout()
                    details.alpha = 1f
                    details.tag = null
                }
            })
            details.tag = animator
            animator.start()
            details.animate().alpha(1f).setDuration(170L).start()
        } else {
            val startHeight = details.height
            if (startHeight <= 0) {
                details.visibility = View.GONE
                lp.height = ViewGroup.LayoutParams.WRAP_CONTENT
                return
            }
            val animator = ValueAnimator.ofInt(startHeight, 0)
            animator.duration = 150L
            animator.interpolator = DecelerateInterpolator()
            animator.addUpdateListener { anim ->
                lp.height = anim.animatedValue as Int
                details.requestLayout()
            }
            animator.addListener(object : AnimatorListenerAdapter() {
                override fun onAnimationEnd(animation: Animator) {
                    details.visibility = View.GONE
                    lp.height = ViewGroup.LayoutParams.WRAP_CONTENT
                    details.alpha = 1f
                    details.tag = null
                    details.requestLayout()
                }
            })
            details.tag = animator
            animator.start()
        }
    }

    private fun tripLine(prefix: String, time: Long): String =
        if (time > 0L) "$prefix: ${date(time)}" else "$prefix: —"

    private fun date(millis: Long): String {
        return try {
            val fmt = SimpleDateFormat("d MMMM yyyy, HH:mm", RU)
            fmt.timeZone = MSK
            fmt.format(Date(millis))
        } catch (_: Throwable) {
            "—"
        }
    }
}
