package ru.ridesplusplus.app

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test
import ru.ridesplusplus.app.core.Formats
import ru.ridesplusplus.app.data.CardInfo
import ru.ridesplusplus.app.data.CardParser
import java.nio.charset.Charset
import java.util.Calendar
import java.util.TimeZone

class CardParserTest {
    private val msk = TimeZone.getTimeZone("GMT+3")

    private fun block(bytes: ByteArray = ByteArray(16)): ByteArray = bytes.copyOf(16)

    private fun putLe(bytes: ByteArray, offset: Int, value: Long, count: Int) {
        var v = value
        for (i in 0 until count) {
            bytes[offset + i] = (v and 0xFF).toByte()
            v = v shr 8
        }
    }

    @Test
    fun cardNumberPassesLuhnForAllCardTypes() {
        val shortId = byteArrayOf(1, 2, 3, 4)
        val longId = byteArrayOf(1, 2, 3, 4, 5, 6, 7)
        for (type in listOf(1, 2, 3)) {
            for (id in listOf(shortId, longId)) {
                val number = CardParser.cardNumber(type, id)
                assertTrue("Luhn for $number", luhnValid(number))
                assertTrue(number.startsWith(if (type == 3) "96431078" else "96433078"))
            }
        }
    }

    private fun luhnValid(number: String): Boolean {
        var sum = 0
        var double = false
        for (i in number.indices.reversed()) {
            var n = number[i] - '0'
            if (double) {
                n *= 2
                if (n > 9) n -= 9
            }
            sum += n
            double = !double
        }
        return sum % 10 == 0
    }

    @Test
    fun plantainParsesBalanceOperationsAndTransfers() {
        val blocks = HashMap<Int, ByteArray>()
        val s4b0 = ByteArray(16); putLe(s4b0, 0, 56400, 4); blocks[16] = s4b0
        val s5b1 = ByteArray(16); putLe(s5b1, 0, 3, 1); putLe(s5b1, 1, 12, 2); blocks[21] = s5b1
        val s4b2 = ByteArray(16)
        putLe(s4b2, 2, 1000, 3) // payment date, minutes from 2010-01-01
        putLe(s4b2, 8, 40000, 3) // 400.00 rub
        blocks[18] = s4b2
        val s5b0 = ByteArray(16)
        putLe(s5b0, 0, 2000, 3)
        putLe(s5b0, 6, 4400, 2) // 44.00 rub
        blocks[20] = s5b0
        val s12b2 = ByteArray(16)
        putLe(s12b2, 0, 100, 3)
        putLe(s12b2, 3, 200, 3)
        putLe(s12b2, 6, 300, 3)
        putLe(s12b2, 9, 2, 1)
        blocks[50] = s12b2

        val card = CardParser.parse(1, blocks, "96433078000673059855")
        assertEquals("Подорожник ****9855", card.name)
        assertEquals(564L, card.resource)
        assertEquals(3, card.metroCounter)
        assertEquals(12, card.busCounter)
        assertEquals(400L, card.paymentResource)
        assertEquals(44L, card.rideResource)
        assertEquals(6_000_000L, card.transferRide1Date - card.transferRide0Date)
        assertEquals(6_000_000L, card.transferRide2Date - card.transferRide1Date)
        assertEquals(2, card.transferCount)
        assertEquals(0, card.nextTransferFare())
        assertTrue(card.paymentDate > 0)
        assertTrue(card.rideDate > 0)
    }

    @Test
    fun twoCityParsesTroikaBalance() {
        val blocks = HashMap<Int, ByteArray>()
        val s8b1 = ByteArray(16)
        // value = ((0xAF & 0x0F) << 16) | (0 << 8) | (0 & 0xE0) = 0xF0000
        // (0xF0000 / 16) / 400 = 153
        s8b1[8] = 0xAF.toByte()
        s8b1[9] = 0x00
        s8b1[10] = 0x00
        blocks[33] = s8b1
        blocks[16] = ByteArray(16)
        val card = CardParser.parse(2, blocks, "96433078000673059855")
        assertEquals("Два города ****9855", card.name)
        assertEquals(153L, card.troykaResource)
    }

    @Test
    fun bskParsesHolderDatesAndMetroTrips() {
        val blocks = HashMap<Int, ByteArray>()
        val cp1251 = Charset.forName("windows-1251")
        val surname = "ИВАНОВ".toByteArray(cp1251)
        val name = "ИВАН".toByteArray(cp1251)
        val all = ByteArray(48)
        all[0] = (surname.size + 1).toByte() // длина + 1, как в оригинале
        System.arraycopy(surname, 0, all, 1, surname.size)
        blocks[52] = all.copyOfRange(0, 16)
        blocks[53] = all.copyOfRange(16, 32)
        blocks[54] = all.copyOfRange(32, 48)
        val nameAll = ByteArray(48)
        nameAll[0] = 0x05
        System.arraycopy(name, 0, nameAll, 1, name.size)
        blocks[56] = nameAll.copyOfRange(0, 16)
        blocks[57] = nameAll.copyOfRange(16, 32)
        blocks[58] = nameAll.copyOfRange(32, 48)

        val s8b0 = ByteArray(16)
        s8b0[7] = 26; s8b0[8] = 12; s8b0[9] = 1  // payment date 2026-12-01
        s8b0[10] = 26; s8b0[11] = 12; s8b0[12] = 31 // end date 2026-12-31
        blocks[32] = s8b0
        val s8b2 = ByteArray(16)
        s8b2[1] = 26; s8b2[2] = 12; s8b2[3] = 1; s8b2[4] = 10; s8b2[5] = 20
        blocks[34] = s8b2
        val s9b0 = ByteArray(16).also { it[0] = 5 }
        blocks[36] = s9b0
        blocks[40] = ByteArray(16) // sector 10, block 0 -> не НГПТ

        val card = CardParser.parse(3, blocks, "96431078000673059855")
        assertEquals("БСК ИВАНОВ", card.name)
        assertEquals("ИВАНОВ", card.bskHolderSurname)
        assertEquals("ИВАН", card.bskHolderName)
        assertEquals(5, card.metroCounter)
        assertEquals(calendar(2026, 12, 31, 0, 0), card.bskEnd)
        assertEquals(card.bskEnd, card.resource)
        assertEquals(calendar(2026, 12, 1, 0, 0), card.paymentDate)
        // В оригинале к часу прибавляется 3, к минуте — 1.
        assertEquals(calendar(2026, 12, 1, 13, 21), card.rideDate)
    }

    @Test
    fun bskNgptParsesStartNextDatesAndPayment() {
        val blocks = HashMap<Int, ByteArray>()
        val cp1251 = Charset.forName("windows-1251")
        val surname = "ПЕТРОВ".toByteArray(cp1251)
        val all = ByteArray(48)
        all[0] = (surname.size + 1).toByte()
        System.arraycopy(surname, 0, all, 1, surname.size)
        blocks[52] = all.copyOfRange(0, 16)
        blocks[53] = all.copyOfRange(16, 32)
        blocks[54] = all.copyOfRange(32, 48)
        blocks[56] = ByteArray(16).also { it[0] = 1 }
        blocks[57] = ByteArray(16)
        blocks[58] = ByteArray(16)

        val s10b0 = ByteArray(16)
        s10b0[2] = 27; s10b0[3] = 1; s10b0[4] = 1   // bskStart 2027-01-01
        s10b0[5] = 27; s10b0[6] = 1; s10b0[7] = 10  // end / ngpt marker 2027-01-10
        s10b0[8] = 27; s10b0[9] = 1; s10b0[10] = 11 // nextStart
        s10b0[11] = 27; s10b0[12] = 2; s10b0[13] = 10 // nextEnd
        blocks[40] = s10b0
        val s10b1 = ByteArray(16)
        s10b1[0] = 27; s10b1[1] = 1; s10b1[2] = 2 // paymentDate
        blocks[41] = s10b1

        val card = CardParser.parse(3, blocks, "96431078000673059855")
        assertEquals("БСК НГПТ ПЕТРОВ", card.name)
        assertEquals(calendar(2027, 1, 10, 0, 0), card.resource)
        assertEquals(calendar(2027, 1, 10, 0, 0), card.bskEnd)
        assertEquals(calendar(2027, 1, 1, 0, 0), card.bskStart)
        assertEquals(calendar(2027, 1, 11, 0, 0), card.bskNextStart)
        assertEquals(calendar(2027, 2, 10, 0, 0), card.bskNextEnd)
        assertEquals(calendar(2027, 1, 2, 0, 0), card.paymentDate)
        assertEquals(0L, card.rideDate)
        assertEquals(0, card.metroCounter)
    }

    @Test
    fun formatsUse2027FaresAndRussianPlurals() {
        assertEquals(75L, Formats.FARE_SINGLE)
        assertEquals(16, Formats.FARE_TRANSFER_SECOND)
        assertEquals(122L, Formats.FARE_90_MIN)
        assertEquals("1 день", Formats.daysWithWord(1))
        assertEquals("2 дня", Formats.daysWithWord(2))
        assertEquals("5 дней", Formats.daysWithWord(5))
        assertEquals("11 дней", Formats.daysWithWord(11))
        assertEquals("21 день", Formats.daysWithWord(21))
        assertEquals("1 поездка", Formats.tripsWithWord(1))
        assertEquals("2 поездки", Formats.tripsWithWord(2))
        assertEquals("5 поездок", Formats.tripsWithWord(5))
        assertEquals("564 ₽", Formats.money(564))
        assertEquals("9643 3078 0006", Formats.prettyNumber("964330780006"))
        assertFalse(Formats.clock(59).isEmpty())
        assertEquals("0:59", Formats.clock(59))
        assertEquals("1:00", Formats.clock(60))
    }

    @Test
    fun transferTimerAndFareLogic() {
        val now = System.currentTimeMillis()
        val first = now - 5 * 60_000L
        val card = CardInfo(
            type = CardInfo.TYPE_PLANTAIN,
            transferRide0Date = first,
            rideDate = first,
            transferCount = 0,
        )
        assertTrue(card.transferActive(now))
        assertEquals(3300, card.secondsLeft(now))
        assertTrue(card.matchesCurrentRide())
        assertEquals(16, card.nextTransferFare())
        card.transferCount = 1
        assertTrue(card.matchesCurrentRide())
        assertEquals(16, card.nextTransferFare())
        card.transferCount = 2
        card.transferRide1Date = first
        assertTrue(card.matchesCurrentRide())
        assertEquals(0, card.nextTransferFare())
        card.rideDate = first + 1
        assertFalse(card.matchesCurrentRide())
        card.transferRide0Date = now - 3_600_001L
        assertEquals(0, card.secondsLeft(now))
        assertFalse(card.transferActive(now))
    }

    private fun calendar(year: Int, month: Int, day: Int, hour: Int, minute: Int): Long {
        val cal = Calendar.getInstance(msk)
        cal.clear()
        cal.set(year, month - 1, day, hour, minute, 0)
        return cal.timeInMillis
    }
}
