package ru.ridesplusplus.app.data

import ru.ridesplusplus.app.core.Formats

/** Модель транспортной карты. Имена полей соответствуют колонкам SQLite. */
data class CardInfo(
    var number: String = "",
    var date: Long = 0L,
    var type: Int = TYPE_UNKNOWN,
    var name: String = "",
    var resource: Long = 0L,
    var metroCounter: Int = 0,
    var busCounter: Int = 0,
    var rideDate: Long = 0L,
    var rideResource: Long = 0L,
    var paymentDate: Long = 0L,
    var paymentResource: Long = 0L,
    var troykaResource: Long = 0L,
    var transferRide0Date: Long = 0L,
    var transferRide1Date: Long = 0L,
    var transferRide2Date: Long = 0L,
    var transferCount: Int = 0,
    var bskReminderEnabled: Int = 0,
    var bskDaysBefore: Int = 1,
    var bskNotifyHour: Int = 12,
    var bskNotifyMinute: Int = 0,
    var bskHolderSurname: String? = null,
    var bskHolderName: String? = null,
    var bskStart: Long = 0L,
    var bskEnd: Long = 0L,
    var bskNextStart: Long = 0L,
    var bskNextEnd: Long = 0L,
) {
    fun secondsLeft(now: Long = System.currentTimeMillis()): Int {
        if (transferRide0Date <= 0L) return 0
        val left = transferRide0Date + 3_600_000L - now
        if (left <= 0L) return 0
        return (left / 1000L).toInt().coerceAtMost(3600)
    }

    fun transferActive(now: Long = System.currentTimeMillis()): Boolean =
        transferRide0Date > 0L && secondsLeft(now) > 0

    /** После второй платной поездки третья и следующие — бесплатно. */
    fun nextTransferFare(): Int = if (transferCount >= 2) 0 else Formats.FARE_TRANSFER_SECOND

    fun matchesCurrentRide(): Boolean {
        if (rideDate <= 0L) return true
        val expected = when {
            transferCount <= 1 -> transferRide0Date
            transferCount == 2 -> transferRide1Date
            else -> transferRide2Date
        }
        return expected <= 0L || rideDate == expected
    }

    val isBsk: Boolean get() = type == TYPE_BSK

    companion object {
        const val TYPE_UNKNOWN = -1
        const val TYPE_PLANTAIN = 1
        const val TYPE_TWO_CITY = 2
        const val TYPE_BSK = 3
    }
}
