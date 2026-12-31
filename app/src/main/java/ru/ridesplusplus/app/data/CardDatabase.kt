package ru.ridesplusplus.app.data

import android.content.ContentValues
import android.content.Context
import android.database.sqlite.SQLiteDatabase
import android.database.sqlite.SQLiteOpenHelper

/** SQLite-хранилище карт. Схема совместима с Rides + 3.x. */
class CardDatabase private constructor(context: Context) :
    SQLiteOpenHelper(context.applicationContext, DB_NAME, null, DB_VERSION) {

    override fun onCreate(db: SQLiteDatabase) {
        db.execSQL(CREATE_CARDS)
    }

    override fun onUpgrade(db: SQLiteDatabase, oldVersion: Int, newVersion: Int) {
        if (oldVersion == newVersion) return
        // В новом пакете база создаётся заново, но миграции оставлены для совместимости
        // с более старыми версиями схемы Rides.
        try {
            if (oldVersion < 3) {
                db.execSQL("ALTER TABLE cards ADD COLUMN bskStart INTEGER DEFAULT 0")
                db.execSQL("ALTER TABLE cards ADD COLUMN bskEnd INTEGER DEFAULT 0")
                db.execSQL("UPDATE cards SET bskEnd = resource")
                db.execSQL("ALTER TABLE cards ADD COLUMN bskNextStart INTEGER DEFAULT 0")
                db.execSQL("ALTER TABLE cards ADD COLUMN bskNextEnd INTEGER DEFAULT 0")
            }
            if (oldVersion < 4) {
                db.execSQL("ALTER TABLE cards ADD COLUMN transferRide0Date INTEGER DEFAULT 0")
                db.execSQL("ALTER TABLE cards ADD COLUMN transferRide1Date INTEGER DEFAULT 0")
                db.execSQL("ALTER TABLE cards ADD COLUMN transferRide2Date INTEGER DEFAULT 0")
                db.execSQL("ALTER TABLE cards ADD COLUMN transferCount INTEGER DEFAULT 0")
            }
            @Suppress("UNUSED_VARIABLE")
            val ignored = newVersion
        } catch (_: Throwable) {
            // Если старая схема не поддалась аккуратной миграции — пересоздаём таблицу.
            try {
                db.execSQL("DROP TABLE IF EXISTS cards")
                db.execSQL(CREATE_CARDS)
            } catch (_: Throwable) {
            }
        }
    }

    fun upsert(card: CardInfo) {
        val db = writableDatabase
        db.beginTransaction()
        try {
            val values = ContentValues().apply {
                put("type", card.type)
                put("number", card.number)
                put("date", card.date)
                put("name", card.name)
                put("resource", card.resource)
                put("troykaResource", card.troykaResource)
                put("paymentDate", card.paymentDate)
                put("paymentResource", card.paymentResource)
                put("rideDate", card.rideDate)
                put("rideResource", card.rideResource)
                put("transferRide0Date", card.transferRide0Date)
                put("transferRide1Date", card.transferRide1Date)
                put("transferRide2Date", card.transferRide2Date)
                put("transferCount", card.transferCount)
                put("busCounter", card.busCounter)
                put("metroCounter", card.metroCounter)
                put("bskReminderEnabled", card.bskReminderEnabled)
                put("bskDaysBefore", card.bskDaysBefore)
                put("bskNotifyHour", card.bskNotifyHour)
                put("bskNotifyMinute", card.bskNotifyMinute)
                put("bskHolderSurname", card.bskHolderSurname)
                put("bskHolderName", card.bskHolderName)
                put("bskStart", card.bskStart)
                put("bskEnd", card.bskEnd)
                put("bskNextStart", card.bskNextStart)
                put("bskNextEnd", card.bskNextEnd)
            }
            val updated = db.update("cards", values, "number = ?", arrayOf(card.number))
            if (updated == 0) {
                db.insertOrThrow("cards", null, values)
            }
            db.setTransactionSuccessful()
        } finally {
            db.endTransaction()
        }
    }

    fun getAll(): ArrayList<CardInfo> {
        val result = ArrayList<CardInfo>()
        try {
            readableDatabase.query("cards", null, null, null, null, null, null).use { c ->
                while (c.moveToNext()) result.add(readCard(c))
            }
        } catch (_: Throwable) {
        }
        return result
    }

    fun getByNumber(number: String): CardInfo? {
        try {
            readableDatabase.query(
                "cards", null, "number = ?", arrayOf(number), null, null, null,
            ).use { c ->
                if (c.moveToFirst()) return readCard(c)
            }
        } catch (_: Throwable) {
        }
        return null
    }

    fun delete(number: String) {
        try {
            writableDatabase.delete("cards", "number = ?", arrayOf(number))
        } catch (_: Throwable) {
        }
    }

    private fun readCard(c: android.database.Cursor): CardInfo {
        return CardInfo(
            number = c.getString(c.getColumnIndexOrThrow("number")) ?: "",
            date = c.getLong(c.getColumnIndexOrThrow("date")),
            type = c.getInt(c.getColumnIndexOrThrow("type")),
            name = c.getString(c.getColumnIndexOrThrow("name")) ?: "",
            resource = c.getLong(c.getColumnIndexOrThrow("resource")),
            troykaResource = c.getLong(c.getColumnIndexOrThrow("troykaResource")),
            paymentDate = c.getLong(c.getColumnIndexOrThrow("paymentDate")),
            paymentResource = c.getLong(c.getColumnIndexOrThrow("paymentResource")),
            rideDate = c.getLong(c.getColumnIndexOrThrow("rideDate")),
            rideResource = c.getLong(c.getColumnIndexOrThrow("rideResource")),
            transferRide0Date = c.getLong(c.getColumnIndexOrThrow("transferRide0Date")),
            transferRide1Date = c.getLong(c.getColumnIndexOrThrow("transferRide1Date")),
            transferRide2Date = c.getLong(c.getColumnIndexOrThrow("transferRide2Date")),
            transferCount = c.getInt(c.getColumnIndexOrThrow("transferCount")),
            busCounter = c.getInt(c.getColumnIndexOrThrow("busCounter")),
            metroCounter = c.getInt(c.getColumnIndexOrThrow("metroCounter")),
            bskReminderEnabled = c.getInt(c.getColumnIndexOrThrow("bskReminderEnabled")),
            bskDaysBefore = c.getInt(c.getColumnIndexOrThrow("bskDaysBefore")),
            bskNotifyHour = c.getInt(c.getColumnIndexOrThrow("bskNotifyHour")),
            bskNotifyMinute = c.getInt(c.getColumnIndexOrThrow("bskNotifyMinute")),
            bskHolderSurname = c.getString(c.getColumnIndexOrThrow("bskHolderSurname")),
            bskHolderName = c.getString(c.getColumnIndexOrThrow("bskHolderName")),
            bskStart = c.getLong(c.getColumnIndexOrThrow("bskStart")),
            bskEnd = c.getLong(c.getColumnIndexOrThrow("bskEnd")),
            bskNextStart = c.getLong(c.getColumnIndexOrThrow("bskNextStart")),
            bskNextEnd = c.getLong(c.getColumnIndexOrThrow("bskNextEnd")),
        )
    }

    companion object {
        private const val DB_NAME = "myDB"
        private const val DB_VERSION = 4
        private const val CREATE_CARDS =
            "CREATE TABLE cards(id INTEGER PRIMARY KEY,date INTEGER, number TEXT, type INTEGER, name TEXT, resource INTEGER, metroCounter INTEGER, busCounter INTEGER, rideDate INTEGER, rideResource INTEGER, paymentDate INTEGER, paymentResource INTEGER, troykaResource INTEGER, transferRide0Date INTEGER, transferRide1Date INTEGER, transferRide2Date INTEGER, transferCount INTEGER, bskReminderEnabled INTEGER, bskDaysBefore INTEGER, bskNotifyHour INTEGER, bskNotifyMinute INTEGER, bskHolderSurname TEXT, bskHolderName TEXT, bskStart INTEGER, bskEnd INTEGER, bskNextStart INTEGER, bskNextEnd INTEGER )"

        @Volatile
        private var instance: CardDatabase? = null

        fun get(context: Context): CardDatabase {
            return instance ?: synchronized(this) {
                instance ?: CardDatabase(context).also { instance = it }
            }
        }
    }
}
