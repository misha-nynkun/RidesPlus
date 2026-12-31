package ru.ridesplusplus.app.core

import android.content.Context
import android.text.format.DateUtils
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale
import java.util.TimeZone
import kotlin.math.ceil

/** Форматирование дат, денег и тарифные константы 2027 года. */
object Formats {
    /** Стоимость одной поездки по «Подорожнику» и ЕКП с 2027 года. */
    const val FARE_SINGLE = 75L
    /** Вторая поездка по тарифу «60 минут» с 2027 года. */
    const val FARE_TRANSFER_SECOND = 16
    /** Билет «90 минут» с 2027 года. */
    const val FARE_90_MIN = 122L

    private const val DAY_MS = 86_400_000L
    private val MSK: TimeZone = TimeZone.getTimeZone("GMT+3")
    private val RU: Locale = Locale("ru", "RU")

    fun bytesToLong(bytes: ByteArray?): Long {
        if (bytes == null) return 0L
        var value = 0L
        for (i in bytes.indices) {
            value += (bytes[i].toLong() and 0xFFL) shl (i * 8)
        }
        return value
    }

    fun money(rubles: Long): String = "${maxOf(0L, rubles)} ₽"

    fun pluralDays(days: Int): String {
        if ((days % 100) / 10 == 1) return "дней"
        return when (days % 10) {
            1 -> "день"
            2, 3, 4 -> "дня"
            else -> "дней"
        }
    }

    fun daysWithWord(days: Int): String = "$days ${pluralDays(days)}"

    fun tripsWithWord(count: Int): String {
        val word = if ((count % 100) / 10 == 1) {
            "поездок"
        } else {
            when (count % 10) {
                1 -> "поездка"
                2, 3, 4 -> "поездки"
                else -> "поездок"
            }
        }
        return "$count $word"
    }

    fun maskedName(prefix: String, number: String): String {
        if (number.length < 4) return prefix
        return "$prefix ****${number.takeLast(4)}"
    }

    fun prettyNumber(number: String?): String {
        if (number.isNullOrEmpty()) return ""
        val sb = StringBuilder(number.length + number.length / 4)
        for (i in number.indices) {
            if (i > 0 && i % 4 == 0) sb.append(' ')
            sb.append(number[i])
        }
        return sb.toString()
    }

    private fun isSameDay(time: Long, now: Long = System.currentTimeMillis()): Boolean {
        val a = Calendar.getInstance(MSK).apply { timeInMillis = time }
        val b = Calendar.getInstance(MSK).apply { timeInMillis = now }
        return a.get(Calendar.YEAR) == b.get(Calendar.YEAR) &&
            a.get(Calendar.DAY_OF_YEAR) == b.get(Calendar.DAY_OF_YEAR)
    }

    /** Дата и время последней операции: «Сегодня в 12:30», «Вчера в 8:05» и т.п. */
    fun dateTime(millis: Long): String {
        if (millis == 0L) return "нет данных"
        val tz = MSK
        val now = Calendar.getInstance(tz)
        val target = Calendar.getInstance(tz).apply { timeInMillis = millis }
        val pattern = when {
            now.get(Calendar.YEAR) != target.get(Calendar.YEAR) -> "d MMMM yyyy 'в' H:mm"
            isSameDay(millis) -> "'Сегодня в' H:mm"
            isSameDay(millis + DAY_MS) -> "'Вчера в' H:mm"
            else -> "d MMMM 'в' H:mm"
        }
        return SimpleDateFormat(pattern, RU).format(Date(millis)).lowercase(RU)
    }

    /** Дата без времени для БСК: «сегодня», «вчера», «5 января». */
    fun dateOnlyLower(millis: Long): String {
        if (millis == 0L) return "нет данных"
        val tz = MSK
        val now = Calendar.getInstance(tz)
        val target = Calendar.getInstance(tz).apply { timeInMillis = millis }
        val pattern = when {
            now.get(Calendar.YEAR) != target.get(Calendar.YEAR) -> "d MMMM yyyy"
            isSameDay(millis) -> "'Сегодня'"
            isSameDay(millis + DAY_MS) -> "'Вчера'"
            else -> "d MMMM"
        }
        return SimpleDateFormat(pattern, RU).format(Date(millis)).lowercase(RU)
    }

    /** Срок действия БСК: «До 5 января», «Сегодня последний день», «Закончился …». */
    fun expiry(millis: Long): String {
        if (millis == 0L) return "нет данных"
        val tz = MSK
        val now = Calendar.getInstance(tz)
        val target = Calendar.getInstance(tz).apply { timeInMillis = millis }
        val prefix = if ((millis - System.currentTimeMillis()) + DAY_MS < 0) "Закончился " else "До "
        if (now.get(Calendar.YEAR) != target.get(Calendar.YEAR)) {
            return prefix + SimpleDateFormat("d MMMM yyyy", RU).format(Date(millis))
        }
        if (isSameDay(millis)) return "Сегодня последний день"
        if (isSameDay(millis + DAY_MS)) return "Закончился вчера"
        return prefix + SimpleDateFormat("d MMMM", RU).format(Date(millis))
    }

    /** Сколько дней осталось (округление как в оригинальном Rides, максимум 30). */
    fun daysLeft(start: Long, end: Long): Int {
        val now = System.currentTimeMillis()
        val raw = if (now < start) (end - start) + DAY_MS else (end - now) + DAY_MS
        if (raw < 0) return 0
        val days = raw / DAY_MS
        val result = ceil(days.toDouble() + 0.5).toLong()
        return if (result > 30) 30 else result.toInt()
    }

    fun relative(context: Context, millis: Long): String {
        if (millis <= 0L) return "нет данных"
        return try {
            DateUtils.getRelativeTimeSpanString(context, millis, false).toString()
        } catch (_: Throwable) {
            dateTime(millis)
        }
    }

    fun clock(seconds: Int): String = String.format(Locale.US, "%d:%02d", seconds / 60, seconds % 60)

    /** Время срабатывания напоминания БСК. */
    fun alarmTime(endMillis: Long, daysBefore: Int, hour: Int, minute: Int): Long {
        val cal = Calendar.getInstance()
        cal.timeInMillis = endMillis + DAY_MS
        cal.add(Calendar.DAY_OF_MONTH, -daysBefore)
        cal.set(Calendar.HOUR_OF_DAY, hour)
        cal.set(Calendar.MINUTE, minute)
        cal.set(Calendar.SECOND, 0)
        cal.set(Calendar.MILLISECOND, 0)
        return cal.timeInMillis
    }

    fun notificationIdForCard(number: String): Int =
        number.takeLast(6).toIntOrNull() ?: 0
}
