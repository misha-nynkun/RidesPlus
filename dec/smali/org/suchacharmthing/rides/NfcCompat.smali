.class public final Lorg/suchacharmthing/rides/NfcCompat;
.super Ljava/lang/Object;
.source "NfcCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/suchacharmthing/rides/NfcCompat$TagListener;,
        Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;
    }
.end annotation


# static fields
.field private static final ACTIVE:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static final LAUNCH_DEBOUNCE_MS:J = 0x4b0L

.field private static final READER_FLAGS:I = 0x18f

.field private static final TAG:Ljava/lang/String; = "RidesNfc"

.field private static final TECH_MIFARE_CLASSIC:I = 0x8

.field private static final TECH_NFC_A:I = 0x1

.field private static lastLaunchAt:J

.field private static lastTagId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 47
    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lorg/suchacharmthing/rides/NfcCompat;->ACTIVE:Ljava/util/Set;

    .line 49
    const-string v0, ""

    sput-object v0, Lorg/suchacharmthing/rides/NfcCompat;->lastTagId:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    return-void
.end method

.method public static adapter(Landroid/app/Activity;)Landroid/nfc/NfcAdapter;
    .registers 4

    .line 55
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 57
    :cond_4
    :try_start_4
    const-string v1, "nfc"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/nfc/NfcManager;

    .line 58
    if-nez p0, :cond_f

    goto :goto_13

    :cond_f
    invoke-virtual {p0}, Landroid/nfc/NfcManager;->getDefaultAdapter()Landroid/nfc/NfcAdapter;

    move-result-object v0
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_14

    :goto_13
    return-object v0

    .line 59
    :catchall_14
    move-exception p0

    .line 60
    const-string v1, "RidesNfc"

    const-string v2, "NFC manager unavailable"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 61
    return-object v0
.end method

.method private static bytesToHex([B)Ljava/lang/String;
    .registers 8

    .line 353
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 354
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 355
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_10
    if-ge v3, v1, :cond_2d

    aget-byte v4, p0, v3

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v2

    const-string v4, "%02x"

    invoke-static {v5, v4, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 356
    :cond_2d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static disable(Landroid/app/Activity;)V
    .registers 3

    .line 83
    invoke-static {p0}, Lorg/suchacharmthing/rides/NfcCompat;->adapter(Landroid/app/Activity;)Landroid/nfc/NfcAdapter;

    move-result-object v0

    .line 84
    if-nez p0, :cond_7

    return-void

    .line 85
    :cond_7
    sget-object v1, Lorg/suchacharmthing/rides/NfcCompat;->ACTIVE:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 86
    if-nez v0, :cond_f

    return-void

    .line 87
    :cond_f
    nop

    .line 89
    :try_start_10
    invoke-virtual {v0, p0}, Landroid/nfc/NfcAdapter;->disableReaderMode(Landroid/app/Activity;)V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_14

    .line 91
    goto :goto_15

    .line 90
    :catchall_14
    move-exception v1

    .line 94
    :goto_15
    :try_start_15
    invoke-virtual {v0, p0}, Landroid/nfc/NfcAdapter;->disableForegroundDispatch(Landroid/app/Activity;)V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_19

    .line 96
    goto :goto_1a

    .line 95
    :catchall_19
    move-exception p0

    .line 97
    :goto_1a
    return-void
.end method

.method public static enable(Landroid/app/Activity;)V
    .registers 5

    .line 66
    invoke-static {p0}, Lorg/suchacharmthing/rides/NfcCompat;->adapter(Landroid/app/Activity;)Landroid/nfc/NfcAdapter;

    move-result-object v0

    .line 67
    if-eqz p0, :cond_3d

    if-eqz v0, :cond_3d

    invoke-virtual {v0}, Landroid/nfc/NfcAdapter;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_3d

    .line 68
    :cond_f
    sget-object v1, Lorg/suchacharmthing/rides/NfcCompat;->ACTIVE:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    return-void

    .line 71
    :cond_18
    :try_start_18
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 72
    const-string v2, "presence"

    const/16 v3, 0xfa

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 74
    new-instance v2, Lorg/suchacharmthing/rides/NfcCompat$3;

    invoke-direct {v2, p0}, Lorg/suchacharmthing/rides/NfcCompat$3;-><init>(Landroid/app/Activity;)V

    const/16 v3, 0x18f

    invoke-virtual {v0, p0, v2, v3, v1}, Landroid/nfc/NfcAdapter;->enableReaderMode(Landroid/app/Activity;Landroid/nfc/NfcAdapter$ReaderCallback;ILandroid/os/Bundle;)V

    .line 76
    sget-object v0, Lorg/suchacharmthing/rides/NfcCompat;->ACTIVE:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_33
    .catchall {:try_start_18 .. :try_end_33} :catchall_34

    .line 79
    goto :goto_3c

    .line 77
    :catchall_34
    move-exception p0

    .line 78
    const-string v0, "RidesNfc"

    const-string v1, "Reader mode failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 80
    :goto_3c
    return-void

    .line 67
    :cond_3d
    :goto_3d
    return-void
.end method

.method public static ensureMifare(Landroid/nfc/Tag;)Landroid/nfc/Tag;
    .registers 13

    .line 166
    const-string v0, "atqa"

    const-string v1, "sak"

    const-string v2, "RidesNfc"

    const/4 v3, 0x0

    if-nez p0, :cond_a

    return-object v3

    .line 168
    :cond_a
    :try_start_a
    invoke-static {p0}, Landroid/nfc/tech/MifareClassic;->get(Landroid/nfc/Tag;)Landroid/nfc/tech/MifareClassic;

    move-result-object v4
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_12

    if-eqz v4, :cond_11

    return-object p0

    .line 171
    :cond_11
    goto :goto_18

    .line 169
    :catchall_12
    move-exception v4

    .line 170
    const-string v5, "MifareClassic.get failed"

    invoke-static {v2, v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 173
    :goto_18
    :try_start_18
    invoke-static {p0}, Landroid/nfc/tech/NfcA;->get(Landroid/nfc/Tag;)Landroid/nfc/tech/NfcA;

    move-result-object v4

    .line 174
    if-nez v4, :cond_1f

    return-object p0

    .line 178
    :cond_1f
    nop

    .line 182
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1f

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eq v5, v6, :cond_31

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_2a
    .catchall {:try_start_18 .. :try_end_2a} :catchall_13d

    const/16 v6, 0x20

    if-ne v5, v6, :cond_2f

    goto :goto_31

    :cond_2f
    move v5, v7

    goto :goto_32

    :cond_31
    :goto_31
    move v5, v8

    .line 185
    :goto_32
    :try_start_32
    invoke-static {p0, v5}, Lorg/suchacharmthing/rides/NfcCompat;->parseTag(Landroid/nfc/Tag;Z)Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;

    move-result-object v3
    :try_end_36
    .catchall {:try_start_32 .. :try_end_36} :catchall_37

    .line 187
    goto :goto_38

    .line 186
    :catchall_37
    move-exception v6

    .line 188
    :goto_38
    if-nez v3, :cond_45

    .line 190
    if-nez v5, :cond_3e

    move v5, v8

    goto :goto_3f

    :cond_3e
    move v5, v7

    :goto_3f
    :try_start_3f
    invoke-static {p0, v5}, Lorg/suchacharmthing/rides/NfcCompat;->parseTag(Landroid/nfc/Tag;Z)Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;

    move-result-object v3
    :try_end_43
    .catchall {:try_start_3f .. :try_end_43} :catchall_44

    .line 192
    goto :goto_45

    .line 191
    :catchall_44
    move-exception v5

    .line 194
    :cond_45
    :goto_45
    if-nez v3, :cond_4d

    .line 195
    :try_start_47
    const-string v0, "Unknown Tag parcel layout"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    return-object p0

    .line 199
    :cond_4d
    nop

    .line 200
    nop

    .line 201
    const/4 v5, -0x1

    move v6, v5

    move v9, v7

    :goto_52
    iget-object v10, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->techList:[I

    array-length v10, v10

    const/16 v11, 0x8

    if-ge v9, v10, :cond_6a

    .line 202
    iget-object v10, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->techList:[I

    aget v10, v10, v9

    if-ne v10, v8, :cond_60

    move v5, v9

    .line 203
    :cond_60
    iget-object v10, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->techList:[I

    aget v10, v10, v9

    if-ne v10, v11, :cond_67

    move v6, v9

    .line 201
    :cond_67
    add-int/lit8 v9, v9, 0x1

    goto :goto_52

    .line 205
    :cond_6a
    if-gez v5, :cond_6d

    return-object p0

    .line 208
    :cond_6d
    iget-object v9, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->extras:[Landroid/os/Bundle;

    if-eqz v9, :cond_86

    iget-object v9, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->extras:[Landroid/os/Bundle;

    array-length v9, v9

    if-ge v5, v9, :cond_86

    iget-object v9, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->extras:[Landroid/os/Bundle;

    aget-object v9, v9, v5

    if-eqz v9, :cond_86

    .line 209
    new-instance v9, Landroid/os/Bundle;

    iget-object v10, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->extras:[Landroid/os/Bundle;

    aget-object v5, v10, v5

    invoke-direct {v9, v5}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    goto :goto_8b

    :cond_86
    new-instance v9, Landroid/os/Bundle;

    invoke-direct {v9}, Landroid/os/Bundle;-><init>()V

    .line 210
    :goto_8b
    invoke-virtual {v9, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_98

    .line 211
    invoke-virtual {v4}, Landroid/nfc/tech/NfcA;->getSak()S

    move-result v5

    invoke-virtual {v9, v1, v5}, Landroid/os/Bundle;->putShort(Ljava/lang/String;S)V

    .line 213
    :cond_98
    invoke-virtual {v9, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_a5

    .line 214
    invoke-virtual {v4}, Landroid/nfc/tech/NfcA;->getAtqa()[B

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 219
    :cond_a5
    if-ltz v6, :cond_c1

    .line 220
    iget-object v0, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->techList:[I

    .line 221
    iget-object v1, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->extras:[Landroid/os/Bundle;

    if-eqz v1, :cond_b9

    .line 222
    iget-object v1, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->extras:[Landroid/os/Bundle;

    iget-object v4, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->techList:[I

    array-length v4, v4

    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/os/Bundle;

    goto :goto_be

    .line 223
    :cond_b9
    iget-object v1, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->techList:[I

    array-length v1, v1

    new-array v1, v1, [Landroid/os/Bundle;

    .line 226
    :goto_be
    aput-object v9, v1, v6

    goto :goto_e6

    .line 228
    :cond_c1
    iget-object v0, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->techList:[I

    iget-object v1, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->techList:[I

    array-length v1, v1

    add-int/2addr v1, v8

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    .line 229
    iget-object v1, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->techList:[I

    array-length v1, v1

    aput v11, v0, v1

    .line 230
    iget-object v1, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->extras:[Landroid/os/Bundle;

    if-eqz v1, :cond_de

    .line 231
    iget-object v1, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->extras:[Landroid/os/Bundle;

    array-length v4, v0

    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/os/Bundle;

    goto :goto_e1

    .line 232
    :cond_de
    array-length v1, v0

    new-array v1, v1, [Landroid/os/Bundle;

    .line 233
    :goto_e1
    iget-object v4, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->techList:[I

    array-length v4, v4

    aput-object v9, v1, v4

    .line 236
    :goto_e6
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4
    :try_end_ea
    .catchall {:try_start_47 .. :try_end_ea} :catchall_13d

    .line 238
    :try_start_ea
    iget-object v5, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->id:[B

    invoke-static {v4, v5}, Lorg/suchacharmthing/rides/NfcCompat;->writeBytes(Landroid/os/Parcel;[B)V

    .line 239
    array-length v5, v0

    invoke-virtual {v4, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 240
    invoke-virtual {v4, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 241
    invoke-virtual {v4, v1, v7}, Landroid/os/Parcel;->writeTypedArray([Landroid/os/Parcelable;I)V

    .line 242
    iget v0, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->serviceHandle:I

    invoke-virtual {v4, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 243
    iget-boolean v0, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->hasCookie:Z

    if-eqz v0, :cond_107

    iget-wide v0, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->cookie:J

    invoke-virtual {v4, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 244
    :cond_107
    iget v0, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->isMock:I

    invoke-virtual {v4, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 245
    iget v0, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->isMock:I

    if-nez v0, :cond_119

    iget-object v0, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->binder:Landroid/os/IBinder;

    if-eqz v0, :cond_119

    .line 246
    iget-object v0, v3, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->binder:Landroid/os/IBinder;

    invoke-virtual {v4, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 248
    :cond_119
    invoke-virtual {v4, v7}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 249
    sget-object v0, Landroid/nfc/Tag;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, v4}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/nfc/Tag;

    .line 250
    invoke-static {v0}, Landroid/nfc/tech/MifareClassic;->get(Landroid/nfc/Tag;)Landroid/nfc/tech/MifareClassic;

    move-result-object v1
    :try_end_128
    .catchall {:try_start_ea .. :try_end_128} :catchall_138

    if-eqz v1, :cond_12e

    .line 254
    :try_start_12a
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V
    :try_end_12d
    .catchall {:try_start_12a .. :try_end_12d} :catchall_13d

    .line 250
    return-object v0

    .line 251
    :cond_12e
    :try_start_12e
    const-string v1, "MIFARE tech was added, but MifareClassic still unavailable"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_133
    .catchall {:try_start_12e .. :try_end_133} :catchall_138

    .line 252
    nop

    .line 254
    :try_start_134
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 252
    return-object v0

    .line 254
    :catchall_138
    move-exception v0

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 255
    throw v0
    :try_end_13d
    .catchall {:try_start_134 .. :try_end_13d} :catchall_13d

    .line 256
    :catchall_13d
    move-exception v0

    .line 257
    const-string v1, "Cannot add MIFARE tech"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 258
    return-object p0
.end method

.method public static hasTag(Landroid/content/Intent;)Z
    .registers 3

    .line 156
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 158
    :cond_4
    :try_start_4
    const-string v1, "android.nfc.extra.TAG"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_b

    return p0

    .line 159
    :catchall_b
    move-exception p0

    .line 160
    return v0
.end method

.method static synthetic lambda$enable$0(Landroid/app/Activity;Landroid/nfc/Tag;)V
    .registers 2

    .line 74
    invoke-static {p0, p1}, Lorg/suchacharmthing/rides/NfcCompat;->onTag(Landroid/app/Activity;Landroid/nfc/Tag;)V

    return-void
.end method

.method static synthetic lambda$listenForTag$2(Landroid/app/Activity;Lorg/suchacharmthing/rides/NfcCompat$TagListener;Landroid/nfc/Tag;)V
    .registers 4

    .line 140
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_1a

    .line 142
    :cond_d
    :try_start_d
    invoke-interface {p1, p2}, Lorg/suchacharmthing/rides/NfcCompat$TagListener;->onTag(Landroid/nfc/Tag;)V
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_11

    .line 145
    goto :goto_19

    .line 143
    :catchall_11
    move-exception p0

    .line 144
    const-string p1, "RidesNfc"

    const-string p2, "Tag listener failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 146
    :goto_19
    return-void

    .line 140
    :cond_1a
    :goto_1a
    return-void
.end method

.method static synthetic lambda$listenForTag$3(Landroid/app/Activity;Lorg/suchacharmthing/rides/NfcCompat$TagListener;Landroid/nfc/Tag;)V
    .registers 4

    .line 137
    if-eqz p2, :cond_1c

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_1c

    .line 138
    :cond_f
    invoke-static {p2}, Lorg/suchacharmthing/rides/NfcCompat;->ensureMifare(Landroid/nfc/Tag;)Landroid/nfc/Tag;

    move-result-object p2

    .line 139
    new-instance v0, Lorg/suchacharmthing/rides/NfcCompat$0;

    invoke-direct {v0, p0, p1, p2}, Lorg/suchacharmthing/rides/NfcCompat$0;-><init>(Landroid/app/Activity;Lorg/suchacharmthing/rides/NfcCompat$TagListener;Landroid/nfc/Tag;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 147
    return-void

    .line 137
    :cond_1c
    :goto_1c
    return-void
.end method

.method static synthetic lambda$onTag$1(Landroid/app/Activity;)V
    .registers 3

    .line 117
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_27

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_27

    .line 119
    :cond_d
    :try_start_d
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lorg/suchacharmthing/rides/ReadingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 120
    const/high16 v1, 0x20000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 121
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1d
    .catchall {:try_start_d .. :try_end_1d} :catchall_1e

    .line 124
    goto :goto_26

    .line 122
    :catchall_1e
    move-exception p0

    .line 123
    const-string v0, "RidesNfc"

    const-string v1, "Cannot open reading screen"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 125
    :goto_26
    return-void

    .line 117
    :cond_27
    :goto_27
    return-void
.end method

.method public static listenForTag(Landroid/app/Activity;Lorg/suchacharmthing/rides/NfcCompat$TagListener;)Z
    .registers 7

    .line 130
    const/4 v0, 0x0

    if-eqz p0, :cond_35

    if-nez p1, :cond_6

    goto :goto_35

    .line 131
    :cond_6
    invoke-static {p0}, Lorg/suchacharmthing/rides/NfcCompat;->adapter(Landroid/app/Activity;)Landroid/nfc/NfcAdapter;

    move-result-object v1

    .line 132
    if-eqz v1, :cond_34

    invoke-virtual {v1}, Landroid/nfc/NfcAdapter;->isEnabled()Z

    move-result v2

    if-nez v2, :cond_13

    goto :goto_34

    .line 134
    :cond_13
    :try_start_13
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 135
    const-string v3, "presence"

    const/16 v4, 0xfa

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 136
    new-instance v3, Lorg/suchacharmthing/rides/NfcCompat$1;

    invoke-direct {v3, p0, p1}, Lorg/suchacharmthing/rides/NfcCompat$1;-><init>(Landroid/app/Activity;Lorg/suchacharmthing/rides/NfcCompat$TagListener;)V

    const/16 p1, 0x18f

    invoke-virtual {v1, p0, v3, p1, v2}, Landroid/nfc/NfcAdapter;->enableReaderMode(Landroid/app/Activity;Landroid/nfc/NfcAdapter$ReaderCallback;ILandroid/os/Bundle;)V
    :try_end_29
    .catchall {:try_start_13 .. :try_end_29} :catchall_2b

    .line 148
    const/4 p0, 0x1

    return p0

    .line 149
    :catchall_2b
    move-exception p0

    .line 150
    const-string p1, "RidesNfc"

    const-string v1, "Cannot listen for tag"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 151
    return v0

    .line 132
    :cond_34
    :goto_34
    return v0

    .line 130
    :cond_35
    :goto_35
    return v0
.end method

.method private static onTag(Landroid/app/Activity;Landroid/nfc/Tag;)V
    .registers 8

    .line 110
    if-eqz p0, :cond_37

    if-eqz p1, :cond_37

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_37

    .line 111
    :cond_b
    invoke-virtual {p1}, Landroid/nfc/Tag;->getId()[B

    move-result-object p1

    invoke-static {p1}, Lorg/suchacharmthing/rides/NfcCompat;->bytesToHex([B)Ljava/lang/String;

    move-result-object p1

    .line 112
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 113
    sget-wide v2, Lorg/suchacharmthing/rides/NfcCompat;->lastLaunchAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x4b0

    cmp-long v2, v2, v4

    if-gez v2, :cond_2a

    sget-object v2, Lorg/suchacharmthing/rides/NfcCompat;->lastTagId:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    return-void

    .line 114
    :cond_2a
    sput-wide v0, Lorg/suchacharmthing/rides/NfcCompat;->lastLaunchAt:J

    .line 115
    sput-object p1, Lorg/suchacharmthing/rides/NfcCompat;->lastTagId:Ljava/lang/String;

    .line 116
    new-instance p1, Lorg/suchacharmthing/rides/NfcCompat$2;

    invoke-direct {p1, p0}, Lorg/suchacharmthing/rides/NfcCompat$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 126
    return-void

    .line 110
    :cond_37
    :goto_37
    return-void
.end method

.method private static parseTag(Landroid/nfc/Tag;Z)Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 263
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 265
    const/4 v1, 0x0

    :try_start_5
    invoke-virtual {p0, v0, v1}, Landroid/nfc/Tag;->writeToParcel(Landroid/os/Parcel;I)V

    .line 266
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 267
    invoke-virtual {p0}, Landroid/nfc/Tag;->getId()[B

    move-result-object v1

    invoke-virtual {p0}, Landroid/nfc/Tag;->getTechList()[Ljava/lang/String;

    move-result-object p0

    array-length p0, p0

    invoke-static {v0, v1, p0, p1}, Lorg/suchacharmthing/rides/NfcCompat;->parseTagParcel(Landroid/os/Parcel;[BIZ)Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_5 .. :try_end_18} :catchall_1c

    .line 269
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 267
    return-object p0

    .line 269
    :catchall_1c
    move-exception p0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 270
    throw p0
.end method

.method static parseTagParcel(Landroid/os/Parcel;[BIZ)Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 276
    invoke-static {p0}, Lorg/suchacharmthing/rides/NfcCompat;->readBytes(Landroid/os/Parcel;)[B

    move-result-object v0

    .line 277
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 278
    if-ltz v1, :cond_7d

    const/16 v2, 0x40

    if-gt v1, v2, :cond_7d

    .line 279
    new-array v2, v1, [I

    .line 280
    invoke-virtual {p0, v2}, Landroid/os/Parcel;->readIntArray([I)V

    .line 281
    sget-object v3, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p0, v3}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/os/Bundle;

    .line 282
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 283
    if-eqz p3, :cond_26

    invoke-virtual {p0}, Landroid/os/Parcel;->readLong()J

    move-result-wide v5

    goto :goto_28

    :cond_26
    const-wide/16 v5, 0x0

    .line 284
    :goto_28
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 285
    if-eqz v7, :cond_3a

    const/4 v8, 0x1

    if-ne v7, v8, :cond_32

    goto :goto_3a

    :cond_32
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "isMock"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 286
    :cond_3a
    :goto_3a
    if-nez v7, :cond_41

    invoke-virtual {p0}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    goto :goto_42

    :cond_41
    const/4 p0, 0x0

    .line 287
    :goto_42
    if-nez v7, :cond_4f

    if-eqz p0, :cond_47

    goto :goto_4f

    :cond_47
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "binder"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 288
    :cond_4f
    :goto_4f
    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_75

    .line 289
    if-ne p2, v1, :cond_6d

    .line 292
    new-instance p1, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;

    invoke-direct {p1}, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;-><init>()V

    .line 293
    iput-object v0, p1, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->id:[B

    .line 294
    iput-object v2, p1, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->techList:[I

    .line 295
    iput-object v3, p1, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->extras:[Landroid/os/Bundle;

    .line 296
    iput v4, p1, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->serviceHandle:I

    .line 297
    iput-wide v5, p1, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->cookie:J

    .line 298
    iput v7, p1, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->isMock:I

    .line 299
    iput-object p0, p1, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->binder:Landroid/os/IBinder;

    .line 300
    iput-boolean p3, p1, Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;->hasCookie:Z

    .line 301
    return-object p1

    .line 290
    :cond_6d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "tech list"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 288
    :cond_75
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "id"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 278
    :cond_7d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "tech count"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readBytes(Landroid/os/Parcel;)[B
    .registers 2

    .line 305
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 306
    if-gez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 307
    :cond_8
    new-array v0, v0, [B

    .line 308
    invoke-virtual {p0, v0}, Landroid/os/Parcel;->readByteArray([B)V

    .line 309
    return-object v0
.end method

.method public static withMifare(Landroid/content/Intent;)Landroid/content/Intent;
    .registers 4

    .line 325
    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 328
    :cond_4
    :try_start_4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_6
    .catchall {:try_start_4 .. :try_end_6} :catchall_27

    const/16 v1, 0x21

    const-string v2, "android.nfc.extra.TAG"

    if-lt v0, v1, :cond_15

    .line 329
    :try_start_c
    const-class v0, Landroid/nfc/Tag;

    invoke-virtual {p0, v2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/nfc/Tag;

    goto :goto_1b

    .line 331
    :cond_15
    invoke-virtual {p0, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/nfc/Tag;

    .line 333
    :goto_1b
    if-eqz v0, :cond_26

    .line 334
    invoke-static {v0}, Lorg/suchacharmthing/rides/NfcCompat;->ensureMifare(Landroid/nfc/Tag;)Landroid/nfc/Tag;

    move-result-object v1

    .line 335
    if-eq v1, v0, :cond_26

    invoke-virtual {p0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_27

    .line 339
    :cond_26
    goto :goto_2f

    .line 337
    :catchall_27
    move-exception v0

    .line 338
    const-string v1, "RidesNfc"

    const-string v2, "Cannot patch NFC intent"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 340
    :goto_2f
    return-object p0
.end method

.method private static writeBytes(Landroid/os/Parcel;[B)V
    .registers 3

    .line 344
    if-nez p1, :cond_7

    .line 345
    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_e

    .line 347
    :cond_7
    array-length v0, p1

    invoke-virtual {p0, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 348
    invoke-virtual {p0, p1}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 350
    :goto_e
    return-void
.end method
