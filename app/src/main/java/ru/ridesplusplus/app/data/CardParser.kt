package ru.ridesplusplus.app.data

import ru.ridesplusplus.app.core.Formats
import java.nio.charset.Charset
import java.util.Calendar
import java.util.Locale
import java.util.TimeZone
import java.util.Arrays

/**
 * Чистый разбор считанных блоков MIFARE Classic в модель карты.
 * Не зависит от Android NFC — покрывается JVM-тестами.
 */
object CardParser {
    const val PREFIX_PLANTAIN = "Подорожник"
    const val PREFIX_TWO_CITY = "Два города"
    const val PREFIX_BSK = "БСК"
    const val PREFIX_BSK_NGPT = "БСК НГПТ"

    private val MSK: TimeZone = TimeZone.getTimeZone("GMT+3")
    private val CP1251: Charset = Charset.forName("windows-1251")

    /** Номер карты: префикс + десятичный UID + контрольная цифра (алгоритм Луна). */
    fun cardNumber(type: Int, tagId: ByteArray): String {
        val prefix = if (type == CardInfo.TYPE_BSK) "96431078" else "96433078"
        val format = if (tagId.size == 7) "%017d" else "%010d"
        val uid = Formats.bytesToLong(tagId)
        val base = prefix + String.format(Locale.US, format, uid)
        return base + checkDigit(base)
    }

    private fun checkDigit(base: String): Int {
        val digits = base + "0"
        val parity = (digits.length - 1) % 2
        var sum = 0
        for (i in digits.indices.reversed()) {
            var n = Character.getNumericValue(digits[i])
            if (parity == (i + 1) % 2) n *= 2
            sum += n / 10 + n % 10
        }
        return (10 - (sum % 10)) % 10
    }

    /**
     * @param type 1 — «Подорожник», 2 — «Два города», 3 — БСК/БСК НГПТ
     * @param blocks блоки, ключ — номер блока (sector * 4 + blockInSector)
     * @param number уже рассчитанный номер карты
     */
    fun parse(type: Int, blocks: Map<Int, ByteArray>, number: String): CardInfo {
        val store = BlockStore(blocks)
        val card = CardInfo(number = number, type = type)
        when (type) {
            CardInfo.TYPE_PLANTAIN, CardInfo.TYPE_TWO_CITY -> parsePlantainOrTwoCity(card, store)
            CardInfo.TYPE_BSK -> parseBsk(card, store)
            else -> throw IllegalArgumentException("Unsupported card type: $type")
        }
        return card
    }

    private fun parsePlantainOrTwoCity(card: CardInfo, store: BlockStore) {
        val prefix = if (card.type == CardInfo.TYPE_TWO_CITY) PREFIX_TWO_CITY else PREFIX_PLANTAIN
        card.name = Formats.maskedName(prefix, card.number)
        card.resource = store.money(4, 0, 0, 4)
        card.busCounter = store.leInt(5, 1, 1, 2)
        card.metroCounter = store.leInt(5, 1, 0, 1)
        card.paymentDate = store.decodeMinutes(4, 2, 2, 5)
        card.paymentResource = store.money(4, 2, 8, 11)
        card.rideDate = store.decodeMinutes(5, 0, 0, 3)
        card.rideResource = store.money(5, 0, 6, 8)

        if (card.type == CardInfo.TYPE_TWO_CITY) {
            card.troykaResource = parseTroika(store.get(8, 1, 8, 11))
        }

        card.transferRide0Date = store.decodeMinutes(12, 2, 0, 3)
        card.transferRide1Date = store.decodeMinutes(12, 2, 3, 6)
        card.transferRide2Date = store.decodeMinutes(12, 2, 6, 9)
        card.transferCount = store.get(12, 2, 9, 10)?.let { it[0].toInt() and 0xFF } ?: 0
    }

    private fun parseTroika(raw: ByteArray?): Long {
        if (raw == null || raw.isEmpty()) return 0L
        val data = raw.copyOf()
        data[0] = (data[0].toInt() and 0x0F).toByte()
        data[data.lastIndex] = (data[data.lastIndex].toInt() and 0xE0).toByte()
        var value = 0L
        for (i in data.indices) {
            value += (data[data.lastIndex - i].toLong() and 0xFFL) shl (i * 8)
        }
        return (value / 16L) / 400L
    }

    private fun parseBsk(card: CardInfo, store: BlockStore) {
        val surnameRaw = store.concatenate(13, listOf(0, 1, 2), 0, 16)
        card.bskHolderSurname = decodeSurname(surnameRaw)
        val nameRaw = store.concatenate(14, listOf(0, 1, 2), 0, 16)
        card.bskHolderName = decodeHolderName(nameRaw)

        val ngptResult = store.get(10, 0, 5, 8)
        val isNgpt = ngptResult != null && Formats.bytesToLong(ngptResult) != 0L
        val surname = card.bskHolderSurname.orEmpty()
        if (isNgpt) {
            card.name = "$PREFIX_BSK_NGPT $surname"
            val end = store.dateFromBytesZeroAware(10, 0, 5, 8)
            card.resource = end
            card.bskEnd = end
            card.bskStart = store.dateFromBytesZeroAware(10, 0, 2, 5)
            card.bskNextStart = store.dateFromBytesZeroAware(10, 0, 8, 11)
            card.bskNextEnd = store.dateFromBytesZeroAware(10, 0, 11, 14)
            card.paymentDate = store.dateFromBytes(10, 1, 0, 3)
            card.rideDate = 0L
            card.metroCounter = 0
        } else {
            card.name = "$PREFIX_BSK $surname"
            val end = store.dateFromBytes(8, 0, 10, 13)
            card.resource = end
            card.bskEnd = end
            card.paymentDate = store.dateFromBytes(8, 0, 7, 10)
            card.rideDate = store.dateTimeFromFive(8, 2, 1, 6)
            card.metroCounter = store.leInt(9, 0, 0, 1)
        }
    }

    private fun decodeSurname(raw: String?): String {
        if (raw.isNullOrEmpty()) return ""
        return try {
            val lenByte = raw[0].code
            if (lenByte == 0) return ""
            val end = if (raw.length > lenByte && lenByte >= 1) lenByte else raw.length
            raw.substring(1, end).trim { it <= ' ' }
        } catch (_: Throwable) {
            ""
        }
    }

    private fun decodeHolderName(raw: String?): String {
        if (raw.isNullOrEmpty()) return ""
        return try {
            raw.substring(1).trim { it <= ' ' }
        } catch (_: Throwable) {
            ""
        }
    }

    private class BlockStore(private val blocks: Map<Int, ByteArray>) {
        fun get(sector: Int, block: Int, from: Int, to: Int): ByteArray? {
            return try {
                val data = blocks[sector * 4 + block] ?: return null
                Arrays.copyOfRange(data, from, to)
            } catch (_: Throwable) {
                null
            }
        }

        fun bytes(sector: Int, block: Int, from: Int, to: Int): ByteArray? =
            get(sector, block, from, to)

        fun leInt(sector: Int, block: Int, from: Int, to: Int): Int =
            Formats.bytesToLong(bytes(sector, block, from, to)).toInt()

        fun money(sector: Int, block: Int, from: Int, to: Int): Long =
            Formats.bytesToLong(bytes(sector, block, from, to)) / 100L

        fun decodeMinutes(sector: Int, block: Int, from: Int, to: Int): Long {
            val data = bytes(sector, block, from, to) ?: return 0L
            val minutes = Formats.bytesToLong(data)
            val cal = Calendar.getInstance(MSK)
            cal.clear()
            cal.set(2010, Calendar.JANUARY, 1, 0, 0, 0)
            cal.add(Calendar.MINUTE, minutes.toInt())
            return cal.timeInMillis
        }

        fun dateFromBytes(sector: Int, block: Int, from: Int, to: Int): Long {
            val data = bytes(sector, block, from, to) ?: return 0L
            if (data.size < 3) return 0L
            val cal = Calendar.getInstance(MSK)
            cal.clear()
            cal.set(
                (data[0].toInt() and 0xFF) + 2000,
                (data[1].toInt() and 0xFF) - 1,
                data[2].toInt() and 0xFF,
                0, 0, 0,
            )
            return cal.timeInMillis
        }

        fun dateFromBytesZeroAware(sector: Int, block: Int, from: Int, to: Int): Long {
            val data = bytes(sector, block, from, to) ?: return 0L
            if (data.size < 3) return 0L
            if (data[0].toInt() == 0 && data[1].toInt() == 0 && data[2].toInt() == 0) return 0L
            return dateFromBytes(sector, block, from, to)
        }

        fun dateTimeFromFive(sector: Int, block: Int, from: Int, to: Int): Long {
            val data = bytes(sector, block, from, to) ?: return 0L
            if (data.size != 5) return 0L
            val cal = Calendar.getInstance(MSK)
            cal.clear()
            cal.set(
                (data[0].toInt() and 0xFF) + 2000,
                (data[1].toInt() and 0xFF) - 1,
                data[2].toInt() and 0xFF,
                (data[3].toInt() and 0xFF) + 3,
                (data[4].toInt() and 0xFF) + 1,
                0,
            )
            return cal.timeInMillis
        }

        fun concatenate(sector: Int, blockIndexes: List<Int>, from: Int, to: Int): String? {
            val parts = ArrayList<ByteArray>(blockIndexes.size)
            for (block in blockIndexes) {
                val part = get(sector, block, from, to) ?: return null
                parts.add(part)
            }
            val total = parts.sumOf { it.size }
            val out = ByteArray(total)
            var offset = 0
            for (part in parts) {
                System.arraycopy(part, 0, out, offset, part.size)
                offset += part.size
            }
            return String(out, CP1251)
        }
    }
}
