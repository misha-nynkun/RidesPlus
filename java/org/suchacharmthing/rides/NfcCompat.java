package org.suchacharmthing.rides;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.nfc.NfcAdapter;
import android.nfc.NfcManager;
import android.nfc.Tag;
import android.nfc.tech.MifareClassic;
import android.nfc.tech.NfcA;
import android.os.Build;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcel;
import android.os.SystemClock;
import android.util.Log;

import java.util.Arrays;
import java.util.Collections;
import java.util.Set;
import java.util.WeakHashMap;

/**
 * NFC-слой, который не зависит от того, объявляет ли прошивка NXP/MIFARE.
 *
 * На части ROM (в том числе cDroid/Android 17) Tag приходит только с NfcA:
 * MifareClassic.get(tag) возвращает null, и старое чтение молча ломается.
 * Здесь мы:
 *  1) включаем reader mode вместо хрупкого foreground dispatch;
 *  2) при необходимости добавляем MIFARE-технологию в копию Tag;
 *  3) отдаём исправленный Tag экрану чтения.
 */
public final class NfcCompat {
    private static final String TAG = "RidesNfc";
    private static final int TECH_NFC_A = 1;
    private static final int TECH_MIFARE_CLASSIC = 8;
    private static final int READER_FLAGS =
            NfcAdapter.FLAG_READER_NFC_A
                    | NfcAdapter.FLAG_READER_NFC_B
                    | NfcAdapter.FLAG_READER_NFC_F
                    | NfcAdapter.FLAG_READER_NFC_V
                    | NfcAdapter.FLAG_READER_NO_PLATFORM_SOUNDS
                    | NfcAdapter.FLAG_READER_SKIP_NDEF_CHECK;
    private static final long LAUNCH_DEBOUNCE_MS = 1200L;

    private static final Set<Activity> ACTIVE =
            Collections.newSetFromMap(new WeakHashMap<Activity, Boolean>());
    private static long lastLaunchAt;
    private static String lastTagId = "";

    private NfcCompat() {
    }

    public static NfcAdapter adapter(Activity activity) {
        if (activity == null) return null;
        try {
            NfcManager manager = (NfcManager) activity.getSystemService(Context.NFC_SERVICE);
            return manager == null ? null : manager.getDefaultAdapter();
        } catch (Throwable t) {
            Log.w(TAG, "NFC manager unavailable", t);
            return null;
        }
    }

    public static void enable(Activity activity) {
        NfcAdapter nfc = adapter(activity);
        if (activity == null || nfc == null || !nfc.isEnabled()) return;
        if (ACTIVE.contains(activity)) return;

        try {
            Bundle options = new Bundle();
            options.putInt(NfcAdapter.EXTRA_READER_PRESENCE_CHECK_DELAY, 250);
            // Только reader mode: он позволяет полностью отключить звук платформы.
            nfc.enableReaderMode(activity, tag -> onTag(activity, tag),
                    READER_FLAGS, options);
            ACTIVE.add(activity);
        } catch (Throwable t) {
            Log.w(TAG, "Reader mode failed", t);
        }
    }

    public static void disable(Activity activity) {
        NfcAdapter nfc = adapter(activity);
        if (activity == null) return;
        ACTIVE.remove(activity);
        if (nfc == null) return;
        if (Build.VERSION.SDK_INT >= 19) {
            try {
                nfc.disableReaderMode(activity);
            } catch (Throwable ignored) {
            }
        }
        try {
            nfc.disableForegroundDispatch(activity);
        } catch (Throwable ignored) {
        }
    }

    public interface TagListener {
        void onTag(Tag tag);
    }

    /**
     * Открывает экран чтения без передачи Tag из reader mode: пока MainActivity
     * уходит в pause, платформа отключает её reader mode и соединение с картой
     * может порваться. Экран чтения сам включает reader mode, остаётся в
     * foreground и получает свежий валидный Tag.
     */
    private static void onTag(Activity activity, Tag raw) {
        if (activity == null || raw == null || activity.isFinishing()) return;
        String id = bytesToHex(raw.getId());
        long now = SystemClock.elapsedRealtime();
        if (now - lastLaunchAt < LAUNCH_DEBOUNCE_MS && id.equals(lastTagId)) return;
        lastLaunchAt = now;
        lastTagId = id;
        activity.runOnUiThread(() -> {
            if (activity.isFinishing() || activity.isDestroyed()) return;
            try {
                Intent intent = new Intent(activity, ReadingActivity.class)
                        .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP);
                activity.startActivity(intent);
            } catch (Throwable t) {
                Log.w(TAG, "Cannot open reading screen", t);
            }
        });
    }

    /** Включает reader mode на экране чтения и отдаёт свежий Tag в UI-поток. */
    public static boolean listenForTag(final Activity activity, final TagListener listener) {
        if (activity == null || listener == null) return false;
        final NfcAdapter nfc = adapter(activity);
        if (nfc == null || !nfc.isEnabled()) return false;
        try {
            Bundle options = new Bundle();
            options.putInt(NfcAdapter.EXTRA_READER_PRESENCE_CHECK_DELAY, 250);
            nfc.enableReaderMode(activity, raw -> {
                if (raw == null || activity.isFinishing() || activity.isDestroyed()) return;
                final Tag tag = ensureMifare(raw);
                activity.runOnUiThread(() -> {
                    if (activity.isFinishing() || activity.isDestroyed()) return;
                    try {
                        listener.onTag(tag);
                    } catch (Throwable t) {
                        Log.w(TAG, "Tag listener failed", t);
                    }
                });
            }, READER_FLAGS, options);
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "Cannot listen for tag", t);
            return false;
        }
    }

    public static boolean hasTag(Intent intent) {
        if (intent == null) return false;
        try {
            return intent.hasExtra(NfcAdapter.EXTRA_TAG);
        } catch (Throwable t) {
            return false;
        }
    }

    /** Добавляет MIFARE-технологию, если прошивка скрыла её из Tag. */
    public static Tag ensureMifare(Tag source) {
        if (source == null) return null;
        try {
            if (MifareClassic.get(source) != null) return source;
        } catch (Throwable t) {
            Log.w(TAG, "MifareClassic.get failed", t);
        }
        try {
            NfcA nfcA = NfcA.get(source);
            if (nfcA == null) return source;

            // Android 12/12L кладёт в Parcel дополнительный long cookie,
            // а Android 13+ и старые версии — нет. Пробуем оба формата.
            ParsedTag parsed = null;
            // В Android 12/12L (API 31/32) в Parcel есть long cookie.
            // В 13+ и в старых версиях его нет; порядок проверки снижает
            // риск случайно принять один формат за другой.
            boolean cookieFirst = Build.VERSION.SDK_INT == 31
                    || Build.VERSION.SDK_INT == 32;
            try {
                parsed = parseTag(source, cookieFirst);
            } catch (Throwable ignored) {
            }
            if (parsed == null) {
                try {
                    parsed = parseTag(source, !cookieFirst);
                } catch (Throwable ignored) {
                }
            }
            if (parsed == null) {
                Log.w(TAG, "Unknown Tag parcel layout");
                return source;
            }

            int nfcAIndex = -1;
            int mifareIndex = -1;
            for (int i = 0; i < parsed.techList.length; i++) {
                if (parsed.techList[i] == TECH_NFC_A) nfcAIndex = i;
                if (parsed.techList[i] == TECH_MIFARE_CLASSIC) mifareIndex = i;
            }
            if (nfcAIndex < 0) return source;

            Bundle nfcAExtras = parsed.extras != null && nfcAIndex < parsed.extras.length
                    && parsed.extras[nfcAIndex] != null
                    ? new Bundle(parsed.extras[nfcAIndex]) : new Bundle();
            if (!nfcAExtras.containsKey("sak")) {
                nfcAExtras.putShort("sak", nfcA.getSak());
            }
            if (!nfcAExtras.containsKey("atqa")) {
                nfcAExtras.putByteArray("atqa", nfcA.getAtqa());
            }

            int[] newTech;
            Bundle[] newExtras;
            if (mifareIndex >= 0) {
                newTech = parsed.techList;
                newExtras = parsed.extras != null
                        ? Arrays.copyOf(parsed.extras, parsed.techList.length)
                        : new Bundle[parsed.techList.length];
                // Даже если extras формально есть, в нём могут отсутствовать
                // sak/atqa — без них MifareClassic.get() тоже возвращает null.
                newExtras[mifareIndex] = nfcAExtras;
            } else {
                newTech = Arrays.copyOf(parsed.techList, parsed.techList.length + 1);
                newTech[parsed.techList.length] = TECH_MIFARE_CLASSIC;
                newExtras = parsed.extras != null
                        ? Arrays.copyOf(parsed.extras, newTech.length)
                        : new Bundle[newTech.length];
                newExtras[parsed.techList.length] = nfcAExtras;
            }

            Parcel output = Parcel.obtain();
            try {
                writeBytes(output, parsed.id);
                output.writeInt(newTech.length);
                output.writeIntArray(newTech);
                output.writeTypedArray(newExtras, 0);
                output.writeInt(parsed.serviceHandle);
                if (parsed.hasCookie) output.writeLong(parsed.cookie);
                output.writeInt(parsed.isMock);
                if (parsed.isMock == 0 && parsed.binder != null) {
                    output.writeStrongBinder(parsed.binder);
                }
                output.setDataPosition(0);
                Tag patched = Tag.CREATOR.createFromParcel(output);
                if (MifareClassic.get(patched) != null) return patched;
                Log.w(TAG, "MIFARE tech was added, but MifareClassic still unavailable");
                return patched;
            } finally {
                output.recycle();
            }
        } catch (Throwable t) {
            Log.w(TAG, "Cannot add MIFARE tech", t);
            return source;
        }
    }

    private static ParsedTag parseTag(Tag source, boolean withCookie) throws Exception {
        Parcel input = Parcel.obtain();
        try {
            source.writeToParcel(input, 0);
            input.setDataPosition(0);
            return parseTagParcel(input, source.getId(), source.getTechList().length, withCookie);
        } finally {
            input.recycle();
        }
    }

    /** Отдельно от Tag, чтобы проверять оба формата Parcel в тестах. */
    static ParsedTag parseTagParcel(Parcel input, byte[] sourceId, int sourceTechCount,
                                    boolean withCookie) throws Exception {
        byte[] id = readBytes(input);
        int count = input.readInt();
        if (count < 0 || count > 64) throw new IllegalArgumentException("tech count");
        int[] techList = new int[count];
        input.readIntArray(techList);
        Bundle[] extras = input.createTypedArray(Bundle.CREATOR);
        int serviceHandle = input.readInt();
        long cookie = withCookie ? input.readLong() : 0L;
        int isMock = input.readInt();
        if (isMock != 0 && isMock != 1) throw new IllegalArgumentException("isMock");
        IBinder binder = isMock == 0 ? input.readStrongBinder() : null;
        if (isMock == 0 && binder == null) throw new IllegalArgumentException("binder");
        if (!Arrays.equals(id, sourceId)) throw new IllegalArgumentException("id");
        if (sourceTechCount != count) {
            throw new IllegalArgumentException("tech list");
        }
        ParsedTag parsed = new ParsedTag();
        parsed.id = id;
        parsed.techList = techList;
        parsed.extras = extras;
        parsed.serviceHandle = serviceHandle;
        parsed.cookie = cookie;
        parsed.isMock = isMock;
        parsed.binder = binder;
        parsed.hasCookie = withCookie;
        return parsed;
    }

    private static byte[] readBytes(Parcel input) {
        int length = input.readInt();
        if (length < 0) return null;
        byte[] value = new byte[length];
        input.readByteArray(value);
        return value;
    }

    static final class ParsedTag {
        byte[] id;
        int[] techList;
        Bundle[] extras;
        int serviceHandle;
        long cookie;
        int isMock;
        IBinder binder;
        boolean hasCookie;
    }

    /** Патчит Tag внутри Intent: используется и foreground/background dispatch. */
    public static Intent withMifare(Intent intent) {
        if (intent == null) return null;
        try {
            Tag tag;
            if (Build.VERSION.SDK_INT >= 33) {
                tag = intent.getParcelableExtra(NfcAdapter.EXTRA_TAG, Tag.class);
            } else {
                tag = intent.getParcelableExtra(NfcAdapter.EXTRA_TAG);
            }
            if (tag != null) {
                Tag fixed = ensureMifare(tag);
                if (fixed != tag) intent.putExtra(NfcAdapter.EXTRA_TAG, fixed);
            }
        } catch (Throwable t) {
            Log.w(TAG, "Cannot patch NFC intent", t);
        }
        return intent;
    }

    private static void writeBytes(Parcel parcel, byte[] value) {
        if (value == null) {
            parcel.writeInt(-1);
        } else {
            parcel.writeInt(value.length);
            parcel.writeByteArray(value);
        }
    }

    private static String bytesToHex(byte[] bytes) {
        if (bytes == null) return "";
        StringBuilder builder = new StringBuilder(bytes.length * 2);
        for (byte b : bytes) builder.append(String.format(java.util.Locale.US, "%02x", b & 0xff));
        return builder.toString();
    }
}
