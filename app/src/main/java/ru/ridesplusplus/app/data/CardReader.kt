package ru.ridesplusplus.app.data

import android.nfc.Tag
import android.nfc.tech.MifareClassic
import ru.ridesplusplus.app.core.NfcCompat

/** Чтение MIFARE Classic-карт «Подорожник», «Два города» и БСК. */
object CardReader {
    enum class Error { TAG_NULL, UNSUPPORTED, READ_ERROR }

    class CardReadException(val error: Error) : Exception(error.name)

    private val K4 = hex("E56AC127DD45")
    private val K5 = hex("77DABC9825E1")
    private val K8_PLANTAIN = hex("26973EA74321")
    private val K12_PLANTAIN = hex("ACFFFFFFFFFF")
    private val K8_TWO_CITY = hex("A73F5DC1D333")
    private val K9_BSK = hex("EB0A8FF88ADE")
    private val K10_BSK = hex("EA0FD73CB149")
    private val K13_BSK = hex("AC70CA327A04")
    private val K14_BSK = hex("51044EFB5AAB")

    private val PLANTAIN_DETECT = listOf(4 to K4, 5 to K5, 8 to K8_PLANTAIN)
    private val PLANTAIN_READ = listOf(4 to K4, 5 to K5, 8 to K8_PLANTAIN, 12 to K12_PLANTAIN)
    private val TWO_CITY_DETECT = listOf(4 to K4, 5 to K5, 8 to K8_TWO_CITY)
    private val TWO_CITY_READ = listOf(4 to K4, 5 to K5, 8 to K8_TWO_CITY)
    private val BSK_DETECT = listOf(8 to K8_PLANTAIN, 9 to K9_BSK, 13 to K13_BSK, 14 to K14_BSK)
    private val BSK_READ =
        listOf(8 to K8_PLANTAIN, 9 to K9_BSK, 10 to K10_BSK, 13 to K13_BSK, 14 to K14_BSK)

    private fun hex(value: String): ByteArray {
        require(value.length % 2 == 0)
        return ByteArray(value.length / 2) { i ->
            value.substring(i * 2, i * 2 + 2).toInt(16).toByte()
        }
    }

    private fun mifare(tag: Tag?): MifareClassic? {
        if (tag == null) return null
        return try {
            MifareClassic.get(tag) ?: MifareClassic.get(NfcCompat.ensureMifare(tag))
        } catch (_: Throwable) {
            try {
                MifareClassic.get(NfcCompat.ensureMifare(tag))
            } catch (_: Throwable) {
                null
            }
        }
    }

    fun read(tag: Tag?): CardInfo {
        if (tag == null) throw CardReadException(Error.TAG_NULL)
        val mifare = mifare(tag) ?: throw CardReadException(Error.READ_ERROR)
        val type = try {
            determineType(mifare)
        } catch (_: Throwable) {
            throw CardReadException(Error.READ_ERROR)
        }
        if (type == CardInfo.TYPE_UNKNOWN) throw CardReadException(Error.UNSUPPORTED)

        val keys = when (type) {
            CardInfo.TYPE_PLANTAIN -> PLANTAIN_READ
            CardInfo.TYPE_TWO_CITY -> TWO_CITY_READ
            else -> BSK_READ
        }
        val blocks = readBlocks(tag, keys) ?: throw CardReadException(Error.READ_ERROR)
        val number = CardParser.cardNumber(type, tag.id ?: ByteArray(0))
        return try {
            CardParser.parse(type, blocks, number)
        } catch (_: Throwable) {
            throw CardReadException(Error.READ_ERROR)
        }
    }

    private fun determineType(mifare: MifareClassic): Int {
        mifare.connect()
        try {
            if (mifare.type != MifareClassic.TYPE_CLASSIC) return CardInfo.TYPE_UNKNOWN
            if (authenticateAll(mifare, PLANTAIN_DETECT) && isPlantain(mifare)) {
                return CardInfo.TYPE_PLANTAIN
            }
            if (authenticateAll(mifare, BSK_DETECT)) {
                return CardInfo.TYPE_BSK
            }
            if (authenticateAll(mifare, TWO_CITY_DETECT)) {
                return CardInfo.TYPE_TWO_CITY
            }
            // Как в оригинале: пробуем стандартные ключи нулевого сектора.
            try {
                if (!mifare.authenticateSectorWithKeyA(0, MifareClassic.KEY_MIFARE_APPLICATION_DIRECTORY) &&
                    !mifare.authenticateSectorWithKeyA(0, MifareClassic.KEY_DEFAULT)
                ) {
                    mifare.authenticateSectorWithKeyA(0, MifareClassic.KEY_NFC_FORUM)
                }
            } catch (_: Throwable) {
            }
            return CardInfo.TYPE_UNKNOWN
        } finally {
            closeQuietly(mifare)
        }
    }

    private fun authenticateAll(mifare: MifareClassic, keys: List<Pair<Int, ByteArray>>): Boolean {
        return try {
            val sectors = mifare.sectorCount
            for ((sector, key) in keys) {
                if (sector >= sectors) return false
                if (!mifare.authenticateSectorWithKeyA(sector, key)) return false
            }
            true
        } catch (_: Throwable) {
            false
        }
    }

    private fun isPlantain(mifare: MifareClassic): Boolean {
        return try {
            if (4 >= mifare.sectorCount) return false
            if (!mifare.authenticateSectorWithKeyA(4, K4)) return false
            if (2 >= mifare.getBlockCountInSector(4)) return false
            val block = mifare.readBlock(mifare.sectorToBlock(4) + 2)
            if (block.size < 6) return false
            val value = block.copyOfRange(2, 5)
            ru.ridesplusplus.app.core.Formats.bytesToLong(value) != 0L
        } catch (_: Throwable) {
            false
        }
    }

    private fun readBlocks(tag: Tag, keys: List<Pair<Int, ByteArray>>): Map<Int, ByteArray>? {
        val mifare = mifare(tag) ?: return null
        try {
            mifare.connect()
            val sectorCount = mifare.sectorCount
            val result = LinkedHashMap<Int, ByteArray>()
            var anyAuthenticated = false
            for ((sector, key) in keys) {
                if (sector >= sectorCount) return null
                val authenticated = try {
                    mifare.authenticateSectorWithKeyA(sector, key)
                } catch (_: Throwable) {
                    false
                }
                if (authenticated) {
                    anyAuthenticated = true
                    val blocksInSector = mifare.getBlockCountInSector(sector)
                    val firstBlock = mifare.sectorToBlock(sector)
                    for (i in 0 until blocksInSector) {
                        val blockIndex = firstBlock + i
                        result[blockIndex] = mifare.readBlock(blockIndex)
                    }
                }
            }
            if (!anyAuthenticated) {
                try {
                    if (!mifare.authenticateSectorWithKeyA(0, MifareClassic.KEY_MIFARE_APPLICATION_DIRECTORY) &&
                        !mifare.authenticateSectorWithKeyA(0, MifareClassic.KEY_DEFAULT)
                    ) {
                        mifare.authenticateSectorWithKeyA(0, MifareClassic.KEY_NFC_FORUM)
                    }
                } catch (_: Throwable) {
                }
            }
            return result
        } catch (_: Throwable) {
            return null
        } finally {
            closeQuietly(mifare)
        }
    }

    private fun closeQuietly(mifare: MifareClassic?) {
        if (mifare == null) return
        try {
            if (mifare.isConnected) mifare.close()
        } catch (_: Throwable) {
        }
    }
}
