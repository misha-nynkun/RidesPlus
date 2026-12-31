package ru.ridesplusplus.app.core

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.nfc.NfcAdapter
import android.nfc.NfcManager
import android.nfc.Tag
import android.nfc.tech.MifareClassic
import android.nfc.tech.NfcA
import android.os.Build
import android.os.Bundle
import android.os.IBinder
import android.os.Parcel
import android.os.Parcelable
import android.os.SystemClock
import android.util.Log
import ru.ridesplusplus.app.ui.ReadingActivity
import java.util.Arrays
import java.util.Collections
import java.util.WeakHashMap

/**
 * NFC-слой, не зависящий от того, объявляет ли прошивка технологию MIFARE.
 * На части ROM (включая Android 17) Tag приходит только с NfcA — тогда
 * MifareClassic.get(tag) возвращает null. Здесь мы включаем reader mode и при
 * необходимости добавляем MIFARE-технологию в копию Tag.
 */
object NfcCompat {
    private const val TAG = "RidesNfc"
    private const val TECH_NFC_A = 1
    private const val TECH_MIFARE_CLASSIC = 8
    private const val READER_FLAGS =
        NfcAdapter.FLAG_READER_NFC_A or
            NfcAdapter.FLAG_READER_NFC_B or
            NfcAdapter.FLAG_READER_NFC_F or
            NfcAdapter.FLAG_READER_NFC_V or
            NfcAdapter.FLAG_READER_NO_PLATFORM_SOUNDS or
            NfcAdapter.FLAG_READER_SKIP_NDEF_CHECK
    private const val LAUNCH_DEBOUNCE_MS = 1200L

    private val active: MutableSet<Activity> =
        Collections.newSetFromMap(WeakHashMap<Activity, Boolean>())
    private var lastLaunchAt = 0L
    private var lastTagId = ""

    fun adapter(activity: Activity?): NfcAdapter? {
        if (activity == null) return null
        return try {
            val manager = activity.getSystemService(Context.NFC_SERVICE) as? NfcManager
            manager?.defaultAdapter
        } catch (t: Throwable) {
            Log.w(TAG, "NFC manager unavailable", t)
            null
        }
    }

    fun enable(activity: Activity?) {
        val nfc = adapter(activity) ?: return
        if (activity == null || !nfc.isEnabled || active.contains(activity)) return
        try {
            val options = Bundle().apply {
                putInt(NfcAdapter.EXTRA_READER_PRESENCE_CHECK_DELAY, 250)
            }
            nfc.enableReaderMode(activity, { tag -> onTag(activity, tag) }, READER_FLAGS, options)
            active.add(activity)
        } catch (t: Throwable) {
            Log.w(TAG, "Reader mode failed", t)
        }
    }

    fun disable(activity: Activity?) {
        val nfc = adapter(activity)
        if (activity == null) return
        active.remove(activity)
        if (nfc == null) return
        try {
            nfc.disableReaderMode(activity)
        } catch (_: Throwable) {
        }
        try {
            nfc.disableForegroundDispatch(activity)
        } catch (_: Throwable) {
        }
    }

    fun interface TagListener {
        fun onTag(tag: Tag)
    }

    private fun onTag(activity: Activity, raw: Tag?) {
        if (raw == null || activity.isFinishing) return
        val id = bytesToHex(raw.id)
        val now = SystemClock.elapsedRealtime()
        if (now - lastLaunchAt < LAUNCH_DEBOUNCE_MS && id == lastTagId) return
        lastLaunchAt = now
        lastTagId = id
        activity.runOnUiThread {
            if (activity.isFinishing || activity.isDestroyed) return@runOnUiThread
            try {
                val intent = Intent(activity, ReadingActivity::class.java)
                    .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP)
                activity.startActivity(intent)
            } catch (t: Throwable) {
                Log.w(TAG, "Cannot open reading screen", t)
            }
        }
    }

    /** Включает reader mode на экране чтения и отдаёт свежий Tag в UI-поток. */
    fun listenForTag(activity: Activity?, listener: TagListener?): Boolean {
        if (activity == null || listener == null) return false
        val nfc = adapter(activity) ?: return false
        if (!nfc.isEnabled) return false
        return try {
            val options = Bundle().apply {
                putInt(NfcAdapter.EXTRA_READER_PRESENCE_CHECK_DELAY, 250)
            }
            nfc.enableReaderMode(activity, { raw ->
                if (raw == null || activity.isFinishing || activity.isDestroyed) return@enableReaderMode
                val tag = ensureMifare(raw) ?: raw
                activity.runOnUiThread {
                    if (activity.isFinishing || activity.isDestroyed) return@runOnUiThread
                    try {
                        listener.onTag(tag)
                    } catch (t: Throwable) {
                        Log.w(TAG, "Tag listener failed", t)
                    }
                }
            }, READER_FLAGS, options)
            true
        } catch (t: Throwable) {
            Log.w(TAG, "Cannot listen for tag", t)
            false
        }
    }

    fun hasTag(intent: Intent?): Boolean {
        if (intent == null) return false
        return try {
            intent.hasExtra(NfcAdapter.EXTRA_TAG)
        } catch (_: Throwable) {
            false
        }
    }

    /** Добавляет MIFARE-технологию, если прошивка скрыла её из Tag. */
    fun ensureMifare(source: Tag?): Tag? {
        if (source == null) return null
        try {
            if (MifareClassic.get(source) != null) return source
        } catch (t: Throwable) {
            Log.w(TAG, "MifareClassic.get failed", t)
        }
        return try {
            val nfcA = NfcA.get(source) ?: return source
            val cookieFirst = Build.VERSION.SDK_INT == 31 || Build.VERSION.SDK_INT == 32
            var parsed: ParsedTag? = null
            try {
                parsed = parseTag(source, cookieFirst)
            } catch (_: Throwable) {
            }
            if (parsed == null) {
                try {
                    parsed = parseTag(source, !cookieFirst)
                } catch (_: Throwable) {
                }
            }
            if (parsed == null) {
                Log.w(TAG, "Unknown Tag parcel layout")
                return source
            }

            var nfcAIndex = -1
            var mifareIndex = -1
            for (i in parsed.techList.indices) {
                if (parsed.techList[i] == TECH_NFC_A) nfcAIndex = i
                if (parsed.techList[i] == TECH_MIFARE_CLASSIC) mifareIndex = i
            }
            if (nfcAIndex < 0) return source

            val nfcAExtras = if (parsed.extras != null && nfcAIndex < parsed.extras.size && parsed.extras[nfcAIndex] != null) {
                Bundle(parsed.extras[nfcAIndex])
            } else {
                Bundle()
            }
            if (!nfcAExtras.containsKey("sak")) nfcAExtras.putShort("sak", nfcA.sak)
            if (!nfcAExtras.containsKey("atqa")) nfcAExtras.putByteArray("atqa", nfcA.atqa)

            val newTech: IntArray
            val newExtras: Array<Bundle?>
            if (mifareIndex >= 0) {
                newTech = parsed.techList
                newExtras = if (parsed.extras != null) {
                    Arrays.copyOf(parsed.extras, parsed.techList.size)
                } else {
                    arrayOfNulls(parsed.techList.size)
                }
                newExtras[mifareIndex] = nfcAExtras
            } else {
                newTech = Arrays.copyOf(parsed.techList, parsed.techList.size + 1)
                newTech[parsed.techList.size] = TECH_MIFARE_CLASSIC
                newExtras = if (parsed.extras != null) {
                    Arrays.copyOf(parsed.extras, newTech.size)
                } else {
                    arrayOfNulls(newTech.size)
                }
                newExtras[parsed.techList.size] = nfcAExtras
            }

            val output = Parcel.obtain()
            try {
                writeBytes(output, parsed.id)
                output.writeInt(newTech.size)
                output.writeIntArray(newTech)
                @Suppress("UNCHECKED_CAST", "PLATFORM_CLASS_MAPPED_TO_KOTLIN")
                output.writeTypedArray(newExtras as Array<Parcelable?>, 0)
                output.writeInt(parsed.serviceHandle)
                if (parsed.hasCookie) output.writeLong(parsed.cookie)
                output.writeInt(parsed.isMock)
                if (parsed.isMock == 0 && parsed.binder != null) {
                    output.writeStrongBinder(parsed.binder)
                }
                output.setDataPosition(0)
                val patched = Tag.CREATOR.createFromParcel(output)
                if (MifareClassic.get(patched) != null) {
                    patched
                } else {
                    Log.w(TAG, "MIFARE tech was added, but MifareClassic still unavailable")
                    patched
                }
            } finally {
                output.recycle()
            }
        } catch (t: Throwable) {
            Log.w(TAG, "Cannot add MIFARE tech", t)
            source
        }
    }

    private fun parseTag(source: Tag, withCookie: Boolean): ParsedTag? {
        val input = Parcel.obtain()
        return try {
            source.writeToParcel(input, 0)
            input.setDataPosition(0)
            parseTagParcel(input, source.id, source.techList.size, withCookie)
        } finally {
            input.recycle()
        }
    }

    private fun parseTagParcel(
        input: Parcel,
        sourceId: ByteArray,
        sourceTechCount: Int,
        withCookie: Boolean,
    ): ParsedTag? {
        val id = readBytes(input)
        val count = input.readInt()
        if (count < 0 || count > 64) throw IllegalArgumentException("tech count")
        val techList = IntArray(count)
        input.readIntArray(techList)
        val extras = input.createTypedArray(Bundle.CREATOR)
        val serviceHandle = input.readInt()
        val cookie = if (withCookie) input.readLong() else 0L
        val isMock = input.readInt()
        if (isMock != 0 && isMock != 1) throw IllegalArgumentException("isMock")
        val binder: IBinder? = if (isMock == 0) input.readStrongBinder() else null
        if (isMock == 0 && binder == null) throw IllegalArgumentException("binder")
        if (id == null || !Arrays.equals(id, sourceId)) throw IllegalArgumentException("id")
        if (sourceTechCount != count) throw IllegalArgumentException("tech list")
        return ParsedTag(
            id = id,
            techList = techList,
            extras = extras,
            serviceHandle = serviceHandle,
            cookie = cookie,
            isMock = isMock,
            binder = binder,
            hasCookie = withCookie,
        )
    }

    private fun readBytes(input: Parcel): ByteArray? {
        val length = input.readInt()
        if (length < 0) return null
        val value = ByteArray(length)
        input.readByteArray(value)
        return value
    }

    private data class ParsedTag(
        val id: ByteArray,
        val techList: IntArray,
        val extras: Array<Bundle?>?,
        val serviceHandle: Int,
        val cookie: Long,
        val isMock: Int,
        val binder: IBinder?,
        val hasCookie: Boolean,
    )

    @Suppress("DEPRECATION")
    fun tagFromIntent(intent: Intent?): Tag? {
        if (intent == null) return null
        return try {
            if (Build.VERSION.SDK_INT >= 33) {
                intent.getParcelableExtra(NfcAdapter.EXTRA_TAG, Tag::class.java)
            } else {
                intent.getParcelableExtra(NfcAdapter.EXTRA_TAG)
            }
        } catch (_: Throwable) {
            null
        }
    }

    /** Патчит Tag внутри Intent: используется и foreground/background dispatch. */
    fun withMifare(intent: Intent?): Intent? {
        if (intent == null) return null
        try {
            val tag = tagFromIntent(intent)
            if (tag != null) {
                val fixed = ensureMifare(tag)
                if (fixed != null && fixed !== tag) intent.putExtra(NfcAdapter.EXTRA_TAG, fixed)
            }
        } catch (t: Throwable) {
            Log.w(TAG, "Cannot patch NFC intent", t)
        }
        return intent
    }

    private fun writeBytes(parcel: Parcel, value: ByteArray?) {
        if (value == null) {
            parcel.writeInt(-1)
        } else {
            parcel.writeInt(value.size)
            parcel.writeByteArray(value)
        }
    }

    private fun bytesToHex(bytes: ByteArray?): String {
        if (bytes == null) return ""
        val sb = StringBuilder(bytes.size * 2)
        for (b in bytes) sb.append(String.format(java.util.Locale.US, "%02x", b.toInt() and 0xff))
        return sb.toString()
    }
}
