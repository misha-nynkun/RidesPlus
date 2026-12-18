.class public Lorg/suchacharmthing/rides/ReadingActivity;
.super Le/j;
.source "SourceFile"


# instance fields
.field public final t:Landroid/util/SparseArray;

.field public final u:Landroid/util/SparseArray;

.field public final v:Landroid/util/SparseArray;

.field public final w:Landroid/util/SparseArray;

.field public final x:Landroid/util/SparseArray;

.field public final y:Landroid/util/SparseArray;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Le/j;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/util/SparseArray;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/suchacharmthing/rides/ReadingActivity;->t:Landroid/util/SparseArray;

    .line 10
    .line 11
    new-instance v0, Landroid/util/SparseArray;

    .line 12
    .line 13
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lorg/suchacharmthing/rides/ReadingActivity;->u:Landroid/util/SparseArray;

    .line 17
    .line 18
    new-instance v0, Landroid/util/SparseArray;

    .line 19
    .line 20
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lorg/suchacharmthing/rides/ReadingActivity;->v:Landroid/util/SparseArray;

    .line 24
    .line 25
    new-instance v0, Landroid/util/SparseArray;

    .line 26
    .line 27
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Lorg/suchacharmthing/rides/ReadingActivity;->w:Landroid/util/SparseArray;

    .line 31
    .line 32
    new-instance v0, Landroid/util/SparseArray;

    .line 33
    .line 34
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 35
    .line 36
    .line 37
    iput-object v0, p0, Lorg/suchacharmthing/rides/ReadingActivity;->x:Landroid/util/SparseArray;

    .line 38
    .line 39
    new-instance v0, Landroid/util/SparseArray;

    .line 40
    .line 41
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 42
    .line 43
    .line 44
    iput-object v0, p0, Lorg/suchacharmthing/rides/ReadingActivity;->y:Landroid/util/SparseArray;

    .line 45
    .line 46
    return-void
.end method

.method public static r(Landroid/nfc/tech/MifareClassic;Landroid/util/SparseArray;)Z
    .locals 5

    .line 1
    invoke-virtual {p0}, Landroid/nfc/tech/MifareClassic;->getSectorCount()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x0

    .line 7
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    if-ge v2, v3, :cond_2

    .line 12
    .line 13
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    if-lt v3, v0, :cond_0

    .line 18
    .line 19
    return v1

    .line 20
    :cond_0
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    check-cast v4, [B

    .line 25
    .line 26
    invoke-virtual {p0, v3, v4}, Landroid/nfc/tech/MifareClassic;->authenticateSectorWithKeyA(I[B)Z

    .line 27
    .line 28
    .line 29
    move-result v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    if-nez v3, :cond_1

    .line 31
    .line 32
    return v1

    .line 33
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_2
    const/4 p0, 0x1

    .line 37
    return p0

    .line 38
    :catch_0
    :catchall_0
    return v1
.end method

.method public static v(Landroid/nfc/Tag;Landroid/util/SparseArray;)Landroid/util/SparseArray;
    .locals 11

    .line 1
    new-instance v0, Landroid/util/SparseArray;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 4
    .line 5
    .line 6
    :try_start_0
    invoke-static {p0}, Landroid/nfc/tech/MifareClassic;->get(Landroid/nfc/Tag;)Landroid/nfc/tech/MifareClassic;

    .line 7
    .line 8
    .line 9
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 10
    goto :goto_0

    .line 11
    :catch_0
    invoke-static {p0}, LP/i;->Q(Landroid/nfc/Tag;)Landroid/nfc/Tag;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-static {p0}, Landroid/nfc/tech/MifareClassic;->get(Landroid/nfc/Tag;)Landroid/nfc/tech/MifareClassic;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    :goto_0
    const/4 v1, 0x0

    .line 20
    :try_start_1
    invoke-static {p0}, LA/g;->q(Landroid/nfc/tech/MifareClassic;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Landroid/nfc/tech/MifareClassic;->getSectorCount()I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    const/4 v3, 0x0

    .line 28
    const/4 v4, 0x0

    .line 29
    const/4 v5, 0x0

    .line 30
    :goto_1
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    .line 31
    .line 32
    .line 33
    move-result v6

    .line 34
    if-ge v4, v6, :cond_4

    .line 35
    .line 36
    invoke-virtual {p1, v4}, Landroid/util/SparseArray;->keyAt(I)I

    .line 37
    .line 38
    .line 39
    move-result v5
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    if-lt v5, v2, :cond_1

    .line 41
    .line 42
    invoke-static {p0}, LA/g;->w(Landroid/nfc/tech/MifareClassic;)Z

    .line 43
    .line 44
    .line 45
    move-result p1

    .line 46
    if-eqz p1, :cond_0

    .line 47
    .line 48
    :try_start_2
    invoke-static {p0}, LA/g;->B(Landroid/nfc/tech/MifareClassic;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 49
    .line 50
    .line 51
    :catch_1
    :cond_0
    return-object v1

    .line 52
    :cond_1
    :try_start_3
    invoke-virtual {p1, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v6

    .line 56
    check-cast v6, [B

    .line 57
    .line 58
    invoke-virtual {p0, v5, v6}, Landroid/nfc/tech/MifareClassic;->authenticateSectorWithKeyA(I[B)Z

    .line 59
    .line 60
    .line 61
    move-result v6

    .line 62
    if-nez v6, :cond_2

    .line 63
    .line 64
    goto :goto_3

    .line 65
    :cond_2
    invoke-virtual {p0, v5}, Landroid/nfc/tech/MifareClassic;->getBlockCountInSector(I)I

    .line 66
    .line 67
    .line 68
    move-result v7

    .line 69
    const/4 v8, 0x0

    .line 70
    :goto_2
    if-ge v8, v7, :cond_3

    .line 71
    .line 72
    invoke-virtual {p0, v5}, Landroid/nfc/tech/MifareClassic;->sectorToBlock(I)I

    .line 73
    .line 74
    .line 75
    move-result v9

    .line 76
    add-int/2addr v9, v8

    .line 77
    invoke-virtual {p0, v9}, Landroid/nfc/tech/MifareClassic;->readBlock(I)[B

    .line 78
    .line 79
    .line 80
    move-result-object v10

    .line 81
    invoke-virtual {v0, v9, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    add-int/lit8 v8, v8, 0x1

    .line 85
    .line 86
    goto :goto_2

    .line 87
    :catchall_0
    nop

    .line 88
    goto :goto_4

    .line 89
    :catch_2
    nop

    .line 90
    goto :goto_5

    .line 91
    :cond_3
    :goto_3
    add-int/lit8 v4, v4, 0x1

    .line 92
    .line 93
    move v5, v6

    .line 94
    goto :goto_1

    .line 95
    :cond_4
    if-nez v5, :cond_6

    .line 96
    .line 97
    sget-object p1, Landroid/nfc/tech/MifareClassic;->KEY_MIFARE_APPLICATION_DIRECTORY:[B

    .line 98
    .line 99
    invoke-virtual {p0, v3, p1}, Landroid/nfc/tech/MifareClassic;->authenticateSectorWithKeyA(I[B)Z

    .line 100
    .line 101
    .line 102
    move-result p1

    .line 103
    if-nez p1, :cond_5

    .line 104
    .line 105
    sget-object p1, Landroid/nfc/tech/MifareClassic;->KEY_DEFAULT:[B

    .line 106
    .line 107
    invoke-virtual {p0, v3, p1}, Landroid/nfc/tech/MifareClassic;->authenticateSectorWithKeyA(I[B)Z

    .line 108
    .line 109
    .line 110
    move-result p1

    .line 111
    :cond_5
    if-nez p1, :cond_6

    .line 112
    .line 113
    sget-object p1, Landroid/nfc/tech/MifareClassic;->KEY_NFC_FORUM:[B

    .line 114
    .line 115
    invoke-virtual {p0, v3, p1}, Landroid/nfc/tech/MifareClassic;->authenticateSectorWithKeyA(I[B)Z
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 116
    .line 117
    .line 118
    :cond_6
    invoke-static {p0}, LA/g;->w(Landroid/nfc/tech/MifareClassic;)Z

    .line 119
    .line 120
    .line 121
    move-result p1

    .line 122
    if-eqz p1, :cond_7

    .line 123
    .line 124
    :try_start_4
    invoke-static {p0}, LA/g;->B(Landroid/nfc/tech/MifareClassic;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 125
    .line 126
    .line 127
    :catch_3
    :cond_7
    return-object v0

    .line 128
    :goto_4
    if-eqz p0, :cond_8

    .line 129
    .line 130
    invoke-static {p0}, LA/g;->w(Landroid/nfc/tech/MifareClassic;)Z

    .line 131
    .line 132
    .line 133
    move-result p1

    .line 134
    if-eqz p1, :cond_8

    .line 135
    .line 136
    :try_start_5
    invoke-static {p0}, LA/g;->B(Landroid/nfc/tech/MifareClassic;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    .line 137
    .line 138
    .line 139
    :catch_4
    :cond_8
    return-object v1

    .line 140
    :goto_5
    if-eqz p0, :cond_9

    .line 141
    .line 142
    invoke-static {p0}, LA/g;->w(Landroid/nfc/tech/MifareClassic;)Z

    .line 143
    .line 144
    .line 145
    move-result p1

    .line 146
    if-eqz p1, :cond_9

    .line 147
    .line 148
    :try_start_6
    invoke-static {p0}, LA/g;->B(Landroid/nfc/tech/MifareClassic;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    .line 149
    .line 150
    .line 151
    :catch_5
    :cond_9
    return-object v1
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 1
    invoke-super {p0, p1}, Le/j;->onCreate(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lorg/suchacharmthing/rides/ReadingActivity;->t:Landroid/util/SparseArray;

    .line 5
    .line 6
    const/4 v0, 0x6

    .line 7
    new-array v1, v0, [B

    .line 8
    .line 9
    fill-array-data v1, :array_0

    .line 10
    .line 11
    .line 12
    const/4 v2, 0x4

    .line 13
    invoke-virtual {p1, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    new-array v1, v0, [B

    .line 17
    .line 18
    fill-array-data v1, :array_1

    .line 19
    .line 20
    .line 21
    const/4 v3, 0x5

    .line 22
    invoke-virtual {p1, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    new-array v1, v0, [B

    .line 26
    .line 27
    fill-array-data v1, :array_2

    .line 28
    .line 29
    .line 30
    const/16 v4, 0x8

    .line 31
    .line 32
    invoke-virtual {p1, v4, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    iget-object p1, p0, Lorg/suchacharmthing/rides/ReadingActivity;->v:Landroid/util/SparseArray;

    .line 36
    .line 37
    new-array v1, v0, [B

    .line 38
    .line 39
    fill-array-data v1, :array_3

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    new-array v1, v0, [B

    .line 46
    .line 47
    fill-array-data v1, :array_4

    .line 48
    .line 49
    .line 50
    invoke-virtual {p1, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    new-array v1, v0, [B

    .line 54
    .line 55
    fill-array-data v1, :array_5

    .line 56
    .line 57
    .line 58
    invoke-virtual {p1, v4, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    new-array v1, v0, [B

    .line 62
    .line 63
    fill-array-data v1, :array_6

    .line 64
    .line 65
    .line 66
    const/16 v5, 0xc

    .line 67
    .line 68
    invoke-virtual {p1, v5, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    iget-object p1, p0, Lorg/suchacharmthing/rides/ReadingActivity;->u:Landroid/util/SparseArray;

    .line 72
    .line 73
    new-array v1, v0, [B

    .line 74
    .line 75
    fill-array-data v1, :array_7

    .line 76
    .line 77
    .line 78
    invoke-virtual {p1, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 79
    .line 80
    .line 81
    new-array v1, v0, [B

    .line 82
    .line 83
    fill-array-data v1, :array_8

    .line 84
    .line 85
    .line 86
    invoke-virtual {p1, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    new-array v1, v0, [B

    .line 90
    .line 91
    fill-array-data v1, :array_9

    .line 92
    .line 93
    .line 94
    invoke-virtual {p1, v4, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 95
    .line 96
    .line 97
    iget-object p1, p0, Lorg/suchacharmthing/rides/ReadingActivity;->w:Landroid/util/SparseArray;

    .line 98
    .line 99
    new-array v1, v0, [B

    .line 100
    .line 101
    fill-array-data v1, :array_a

    .line 102
    .line 103
    .line 104
    invoke-virtual {p1, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    new-array v1, v0, [B

    .line 108
    .line 109
    fill-array-data v1, :array_b

    .line 110
    .line 111
    .line 112
    invoke-virtual {p1, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 113
    .line 114
    .line 115
    new-array v1, v0, [B

    .line 116
    .line 117
    fill-array-data v1, :array_c

    .line 118
    .line 119
    .line 120
    invoke-virtual {p1, v4, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 121
    .line 122
    .line 123
    iget-object p1, p0, Lorg/suchacharmthing/rides/ReadingActivity;->x:Landroid/util/SparseArray;

    .line 124
    .line 125
    new-array v1, v0, [B

    .line 126
    .line 127
    fill-array-data v1, :array_d

    .line 128
    .line 129
    .line 130
    invoke-virtual {p1, v4, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 131
    .line 132
    .line 133
    new-array v1, v0, [B

    .line 134
    .line 135
    fill-array-data v1, :array_e

    .line 136
    .line 137
    .line 138
    const/16 v2, 0x9

    .line 139
    .line 140
    invoke-virtual {p1, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 141
    .line 142
    .line 143
    new-array v1, v0, [B

    .line 144
    .line 145
    fill-array-data v1, :array_f

    .line 146
    .line 147
    .line 148
    const/16 v3, 0xd

    .line 149
    .line 150
    invoke-virtual {p1, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 151
    .line 152
    .line 153
    new-array v1, v0, [B

    .line 154
    .line 155
    fill-array-data v1, :array_10

    .line 156
    .line 157
    .line 158
    const/16 v5, 0xe

    .line 159
    .line 160
    invoke-virtual {p1, v5, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 161
    .line 162
    .line 163
    iget-object p1, p0, Lorg/suchacharmthing/rides/ReadingActivity;->y:Landroid/util/SparseArray;

    .line 164
    .line 165
    new-array v1, v0, [B

    .line 166
    .line 167
    fill-array-data v1, :array_11

    .line 168
    .line 169
    .line 170
    invoke-virtual {p1, v4, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 171
    .line 172
    .line 173
    new-array v1, v0, [B

    .line 174
    .line 175
    fill-array-data v1, :array_12

    .line 176
    .line 177
    .line 178
    invoke-virtual {p1, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 179
    .line 180
    .line 181
    new-array v1, v0, [B

    .line 182
    .line 183
    fill-array-data v1, :array_13

    .line 184
    .line 185
    .line 186
    const/16 v2, 0xa

    .line 187
    .line 188
    invoke-virtual {p1, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 189
    .line 190
    .line 191
    new-array v1, v0, [B

    .line 192
    .line 193
    fill-array-data v1, :array_14

    .line 194
    .line 195
    .line 196
    invoke-virtual {p1, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 197
    .line 198
    .line 199
    new-array v0, v0, [B

    .line 200
    .line 201
    fill-array-data v0, :array_15

    .line 202
    .line 203
    .line 204
    invoke-virtual {p1, v5, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 205
    .line 206
    .line 207
    invoke-static {p0}, Lorg/suchacharmthing/rides/ReadingUi;->start(Landroid/app/Activity;)V

    .line 215
    .line 216
    .line 217
    return-void

    .line 218
    nop

    .line 219
    :array_0
    .array-data 1
        -0x1bt
        0x6at
        -0x3ft
        0x27t
        -0x23t
        0x45t
    .end array-data

    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    nop

    .line 227
    :array_1
    .array-data 1
        0x77t
        -0x26t
        -0x44t
        -0x68t
        0x25t
        -0x1ft
    .end array-data

    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    nop

    .line 235
    :array_2
    .array-data 1
        0x26t
        -0x69t
        0x3et
        -0x59t
        0x43t
        0x21t
    .end array-data

    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    nop

    .line 243
    :array_3
    .array-data 1
        -0x1bt
        0x6at
        -0x3ft
        0x27t
        -0x23t
        0x45t
    .end array-data

    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    nop

    .line 251
    :array_4
    .array-data 1
        0x77t
        -0x26t
        -0x44t
        -0x68t
        0x25t
        -0x1ft
    .end array-data

    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    nop

    .line 259
    :array_5
    .array-data 1
        0x26t
        -0x69t
        0x3et
        -0x59t
        0x43t
        0x21t
    .end array-data

    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    nop

    .line 267
    :array_6
    .array-data 1
        -0x54t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
    .end array-data

    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    nop

    .line 275
    :array_7
    .array-data 1
        -0x1bt
        0x6at
        -0x3ft
        0x27t
        -0x23t
        0x45t
    .end array-data

    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    nop

    .line 283
    :array_8
    .array-data 1
        0x77t
        -0x26t
        -0x44t
        -0x68t
        0x25t
        -0x1ft
    .end array-data

    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    nop

    .line 291
    :array_9
    .array-data 1
        -0x59t
        0x3ft
        0x5dt
        -0x3ft
        -0x2dt
        0x33t
    .end array-data

    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    nop

    .line 299
    :array_a
    .array-data 1
        -0x1bt
        0x6at
        -0x3ft
        0x27t
        -0x23t
        0x45t
    .end array-data

    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    nop

    .line 307
    :array_b
    .array-data 1
        0x77t
        -0x26t
        -0x44t
        -0x68t
        0x25t
        -0x1ft
    .end array-data

    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    nop

    .line 315
    :array_c
    .array-data 1
        -0x59t
        0x3ft
        0x5dt
        -0x3ft
        -0x2dt
        0x33t
    .end array-data

    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    nop

    .line 323
    :array_d
    .array-data 1
        0x26t
        -0x69t
        0x3et
        -0x59t
        0x43t
        0x21t
    .end array-data

    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    nop

    .line 331
    :array_e
    .array-data 1
        -0x15t
        0xat
        -0x71t
        -0x8t
        -0x76t
        -0x22t
    .end array-data

    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    nop

    .line 339
    :array_f
    .array-data 1
        -0x54t
        0x70t
        -0x36t
        0x32t
        0x7at
        0x4t
    .end array-data

    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
    .line 346
    nop

    .line 347
    :array_10
    .array-data 1
        0x51t
        0x4t
        0x4et
        -0x5t
        0x5at
        -0x55t
    .end array-data

    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    nop

    .line 355
    :array_11
    .array-data 1
        0x26t
        -0x69t
        0x3et
        -0x59t
        0x43t
        0x21t
    .end array-data

    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    nop

    .line 363
    :array_12
    .array-data 1
        -0x15t
        0xat
        -0x71t
        -0x8t
        -0x76t
        -0x22t
    .end array-data

    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    nop

    .line 371
    :array_13
    .array-data 1
        -0x16t
        0xft
        -0x29t
        0x3ct
        -0x4ft
        0x49t
    .end array-data

    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    nop

    .line 379
    :array_14
    .array-data 1
        -0x54t
        0x70t
        -0x36t
        0x32t
        0x7at
        0x4t
    .end array-data

    .line 380
    .line 381
    .line 382
    .line 383
    .line 384
    .line 385
    .line 386
    nop

    .line 387
    :array_15
    .array-data 1
        0x51t
        0x4t
        0x4et
        -0x5t
        0x5at
        -0x55t
    .end array-data
.end method

.method public final onPause()V
    .locals 0

    invoke-super {p0}, Le/j;->onPause()V

    invoke-static {p0}, Lorg/suchacharmthing/rides/NfcCompat;->disable(Landroid/app/Activity;)V

    return-void
.end method

.method public final onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Le/j;->onNewIntent(Landroid/content/Intent;)V

    .line 2
    .line 3
    .line 4
    invoke-static {p0, p1}, Lorg/suchacharmthing/rides/ReadingUi;->start(Landroid/app/Activity;Landroid/content/Intent;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final s(Landroid/nfc/tech/MifareClassic;)Z
    .locals 5

    .line 1
    iget-object v0, p0, Lorg/suchacharmthing/rides/ReadingActivity;->t:Landroid/util/SparseArray;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, [B

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    return v2

    .line 14
    :cond_0
    invoke-virtual {p1}, Landroid/nfc/tech/MifareClassic;->getSectorCount()I

    .line 15
    .line 16
    .line 17
    move-result v3

    .line 18
    if-lt v1, v3, :cond_1

    .line 19
    .line 20
    return v2

    .line 21
    :cond_1
    :try_start_0
    invoke-virtual {p1, v1, v0}, Landroid/nfc/tech/MifareClassic;->authenticateSectorWithKeyA(I[B)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-eqz v0, :cond_2

    .line 26
    .line 27
    invoke-virtual {p1, v1}, Landroid/nfc/tech/MifareClassic;->getBlockCountInSector(I)I

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    const/4 v3, 0x2

    .line 32
    if-ge v3, v0, :cond_2

    .line 33
    .line 34
    invoke-virtual {p1, v1}, Landroid/nfc/tech/MifareClassic;->sectorToBlock(I)I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    add-int/2addr v0, v3

    .line 39
    invoke-virtual {p1, v0}, Landroid/nfc/tech/MifareClassic;->readBlock(I)[B

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    array-length v0, p1

    .line 44
    const/4 v1, 0x5

    .line 45
    if-ge v1, v0, :cond_2

    .line 46
    .line 47
    invoke-static {p1, v3, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    invoke-static {p1}, Le1/k;->a([B)J

    .line 52
    .line 53
    .line 54
    move-result-wide v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    const-wide/16 v3, 0x0

    .line 56
    .line 57
    cmp-long p1, v3, v0

    .line 58
    .line 59
    if-eqz p1, :cond_2

    .line 60
    .line 61
    const/4 v2, 0x1

    .line 62
    :catch_0
    :catchall_0
    :cond_2
    return v2
.end method

.method public final t(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lorg/suchacharmthing/rides/ReadingUi;->fail(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public final u(Landroid/content/Intent;)V
    .locals 29

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const/16 v1, 0xa

    .line 4
    .line 5
    const/4 v2, 0x3

    .line 6
    const/4 v3, -0x1

    .line 7
    const/4 v4, 0x0

    .line 8
    const/4 v5, 0x2

    .line 9
    const/4 v6, 0x1

    .line 10
    const-string v7, "android.nfc.extra.TAG"

    .line 11
    .line 12
    move-object/from16 v8, p1

    .line 13
    .line 14
    invoke-virtual {v8, v7}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 15
    .line 16
    .line 17
    move-result-object v7

    .line 18
    check-cast v7, Landroid/nfc/Tag;

    .line 19
    .line 20
    if-nez v7, :cond_0

    .line 21
    .line 22
    const v1, 0x7f10005f

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-virtual {v0, v1}, Lorg/suchacharmthing/rides/ReadingActivity;->t(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :cond_0
    new-instance v8, Le1/c;

    .line 34
    .line 35
    invoke-direct {v8}, Le1/c;-><init>()V

    .line 36
    .line 37
    .line 38
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 39
    .line 40
    .line 41
    move-result-wide v9

    .line 42
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 43
    .line 44
    .line 45
    move-result-object v9

    .line 46
    iput-object v9, v8, Le1/c;->b:Ljava/lang/Long;

    .line 47
    .line 48
    :try_start_0
    invoke-static {v7}, Landroid/nfc/tech/MifareClassic;->get(Landroid/nfc/Tag;)Landroid/nfc/tech/MifareClassic;

    .line 49
    .line 50
    .line 51
    move-result-object v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 52
    goto :goto_0

    .line 53
    :catch_0
    invoke-static {v7}, LP/i;->Q(Landroid/nfc/Tag;)Landroid/nfc/Tag;

    .line 54
    .line 55
    .line 56
    move-result-object v9

    .line 57
    invoke-static {v9}, Landroid/nfc/tech/MifareClassic;->get(Landroid/nfc/Tag;)Landroid/nfc/tech/MifareClassic;

    .line 58
    .line 59
    .line 60
    move-result-object v9

    .line 61
    :goto_0
    :try_start_1
    invoke-static {v9}, LA/g;->q(Landroid/nfc/tech/MifareClassic;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v9}, Landroid/nfc/tech/MifareClassic;->getType()I

    .line 65
    .line 66
    .line 67
    move-result v10

    .line 68
    if-nez v10, :cond_5

    .line 69
    .line 70
    iget-object v10, v0, Lorg/suchacharmthing/rides/ReadingActivity;->t:Landroid/util/SparseArray;

    .line 71
    .line 72
    invoke-static {v9, v10}, Lorg/suchacharmthing/rides/ReadingActivity;->r(Landroid/nfc/tech/MifareClassic;Landroid/util/SparseArray;)Z

    .line 73
    .line 74
    .line 75
    move-result v10

    .line 76
    if-eqz v10, :cond_1

    .line 77
    .line 78
    invoke-virtual {v0, v9}, Lorg/suchacharmthing/rides/ReadingActivity;->s(Landroid/nfc/tech/MifareClassic;)Z

    .line 79
    .line 80
    .line 81
    move-result v10

    .line 82
    if-eqz v10, :cond_1

    .line 83
    .line 84
    const/4 v10, 0x1

    .line 85
    goto :goto_1

    .line 86
    :catchall_0
    nop

    .line 87
    goto :goto_2

    .line 88
    :catch_1
    nop

    .line 89
    goto :goto_4

    .line 90
    :cond_1
    iget-object v10, v0, Lorg/suchacharmthing/rides/ReadingActivity;->x:Landroid/util/SparseArray;

    .line 91
    .line 92
    invoke-static {v9, v10}, Lorg/suchacharmthing/rides/ReadingActivity;->r(Landroid/nfc/tech/MifareClassic;Landroid/util/SparseArray;)Z

    .line 93
    .line 94
    .line 95
    move-result v10

    .line 96
    if-eqz v10, :cond_2

    .line 97
    .line 98
    const/4 v10, 0x3

    .line 99
    goto :goto_1

    .line 100
    :cond_2
    iget-object v10, v0, Lorg/suchacharmthing/rides/ReadingActivity;->u:Landroid/util/SparseArray;

    .line 101
    .line 102
    invoke-static {v9, v10}, Lorg/suchacharmthing/rides/ReadingActivity;->r(Landroid/nfc/tech/MifareClassic;Landroid/util/SparseArray;)Z

    .line 103
    .line 104
    .line 105
    move-result v10

    .line 106
    if-eqz v10, :cond_3

    .line 107
    .line 108
    const/4 v10, 0x2

    .line 109
    goto :goto_1

    .line 110
    :cond_3
    sget-object v10, Landroid/nfc/tech/MifareClassic;->KEY_MIFARE_APPLICATION_DIRECTORY:[B

    .line 111
    .line 112
    invoke-virtual {v9, v4, v10}, Landroid/nfc/tech/MifareClassic;->authenticateSectorWithKeyA(I[B)Z

    .line 113
    .line 114
    .line 115
    move-result v10

    .line 116
    if-nez v10, :cond_4

    .line 117
    .line 118
    sget-object v10, Landroid/nfc/tech/MifareClassic;->KEY_DEFAULT:[B

    .line 119
    .line 120
    invoke-virtual {v9, v4, v10}, Landroid/nfc/tech/MifareClassic;->authenticateSectorWithKeyA(I[B)Z

    .line 121
    .line 122
    .line 123
    move-result v10

    .line 124
    :cond_4
    if-nez v10, :cond_5

    .line 125
    .line 126
    sget-object v10, Landroid/nfc/tech/MifareClassic;->KEY_NFC_FORUM:[B

    .line 127
    .line 128
    invoke-virtual {v9, v4, v10}, Landroid/nfc/tech/MifareClassic;->authenticateSectorWithKeyA(I[B)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 129
    .line 130
    .line 131
    :cond_5
    const/4 v10, -0x1

    .line 132
    :goto_1
    invoke-static {v9}, LA/g;->w(Landroid/nfc/tech/MifareClassic;)Z

    .line 133
    .line 134
    .line 135
    move-result v11

    .line 136
    if-eqz v11, :cond_7

    .line 137
    .line 138
    :try_start_2
    invoke-static {v9}, LA/g;->B(Landroid/nfc/tech/MifareClassic;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    .line 139
    .line 140
    .line 141
    goto :goto_6

    .line 142
    :goto_2
    if-eqz v9, :cond_6

    .line 143
    .line 144
    invoke-static {v9}, LA/g;->w(Landroid/nfc/tech/MifareClassic;)Z

    .line 145
    .line 146
    .line 147
    move-result v10

    .line 148
    if-eqz v10, :cond_6

    .line 149
    .line 150
    :goto_3
    :try_start_3
    invoke-static {v9}, LA/g;->B(Landroid/nfc/tech/MifareClassic;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 151
    .line 152
    .line 153
    goto :goto_5

    .line 154
    :goto_4
    if-eqz v9, :cond_6

    .line 155
    .line 156
    invoke-static {v9}, LA/g;->w(Landroid/nfc/tech/MifareClassic;)Z

    .line 157
    .line 158
    .line 159
    move-result v10

    .line 160
    if-eqz v10, :cond_6

    .line 161
    .line 162
    goto :goto_3

    .line 163
    :catch_2
    :cond_6
    :goto_5
    const/4 v10, -0x1

    .line 164
    :catch_3
    :cond_7
    :goto_6
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 165
    .line 166
    .line 167
    move-result-object v9

    .line 168
    iput-object v9, v8, Le1/c;->c:Ljava/lang/Integer;

    .line 169
    .line 170
    invoke-virtual {v7}, Landroid/nfc/Tag;->getId()[B

    .line 171
    .line 172
    .line 173
    move-result-object v9

    .line 174
    iget-object v10, v8, Le1/c;->c:Ljava/lang/Integer;

    .line 175
    .line 176
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    .line 177
    .line 178
    .line 179
    move-result v10

    .line 180
    sget-object v11, Le1/k;->a:Ljava/util/TimeZone;

    .line 181
    .line 182
    if-ne v10, v2, :cond_8

    .line 183
    .line 184
    const-string v10, "96431078"

    .line 185
    .line 186
    goto :goto_7

    .line 187
    :cond_8
    const-string v10, "96433078"

    .line 188
    .line 189
    :goto_7
    invoke-static {v9}, Le1/k;->a([B)J

    .line 190
    .line 191
    .line 192
    move-result-wide v11

    .line 193
    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 194
    .line 195
    array-length v9, v9

    .line 196
    const/4 v14, 0x7

    .line 197
    if-ne v9, v14, :cond_9

    .line 198
    .line 199
    const-string v9, "%017d"

    .line 200
    .line 201
    goto :goto_8

    .line 202
    :cond_9
    const-string v9, "%010d"

    .line 203
    .line 204
    :goto_8
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 205
    .line 206
    .line 207
    move-result-object v11

    .line 208
    new-array v12, v6, [Ljava/lang/Object;

    .line 209
    .line 210
    aput-object v11, v12, v4

    .line 211
    .line 212
    invoke-static {v13, v9, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object v9

    .line 216
    invoke-virtual {v10, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 217
    .line 218
    .line 219
    move-result-object v9

    .line 220
    const-string v10, "0"

    .line 221
    .line 222
    invoke-static {v9, v10}, Lr/e;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 223
    .line 224
    .line 225
    move-result-object v10

    .line 226
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 227
    .line 228
    .line 229
    move-result v11

    .line 230
    add-int/lit8 v12, v11, -0x1

    .line 231
    .line 232
    rem-int/2addr v12, v5

    .line 233
    const/4 v13, 0x0

    .line 234
    :goto_9
    if-lez v11, :cond_b

    .line 235
    .line 236
    add-int/lit8 v15, v11, -0x1

    .line 237
    .line 238
    invoke-virtual {v10, v15}, Ljava/lang/String;->charAt(I)C

    .line 239
    .line 240
    .line 241
    move-result v15

    .line 242
    invoke-static {v15}, Ljava/lang/Character;->getNumericValue(C)I

    .line 243
    .line 244
    .line 245
    move-result v15

    .line 246
    rem-int/lit8 v14, v11, 0x2

    .line 247
    .line 248
    if-ne v12, v14, :cond_a

    .line 249
    .line 250
    mul-int/lit8 v15, v15, 0x2

    .line 251
    .line 252
    :cond_a
    div-int/lit8 v14, v15, 0xa

    .line 253
    .line 254
    add-int/2addr v14, v13

    .line 255
    rem-int/2addr v15, v1

    .line 256
    add-int v13, v15, v14

    .line 257
    .line 258
    add-int/2addr v11, v3

    .line 259
    const/4 v14, 0x7

    .line 260
    goto :goto_9

    .line 261
    :cond_b
    rem-int/2addr v13, v1

    .line 262
    rsub-int/lit8 v3, v13, 0xa

    .line 263
    .line 264
    rem-int/2addr v3, v1

    .line 265
    new-instance v10, Ljava/lang/StringBuilder;

    .line 266
    .line 267
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 268
    .line 269
    .line 270
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 271
    .line 272
    .line 273
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 274
    .line 275
    .line 276
    move-result-object v3

    .line 277
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 278
    .line 279
    .line 280
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 281
    .line 282
    .line 283
    move-result-object v3

    .line 284
    iput-object v3, v8, Le1/c;->a:Ljava/lang/String;

    .line 285
    .line 286
    iget-object v3, v8, Le1/c;->c:Ljava/lang/Integer;

    .line 287
    .line 288
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 289
    .line 290
    .line 291
    move-result v3

    .line 292
    const v9, 0x7f10010b

    .line 293
    .line 294
    .line 295
    if-eq v3, v6, :cond_e

    .line 296
    .line 297
    if-eq v3, v5, :cond_d

    .line 298
    .line 299
    if-eq v3, v2, :cond_c

    .line 300
    .line 301
    invoke-virtual {v0, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 302
    .line 303
    .line 304
    move-result-object v1

    .line 305
    invoke-virtual {v0, v1}, Lorg/suchacharmthing/rides/ReadingActivity;->t(Ljava/lang/String;)V

    .line 306
    .line 307
    .line 308
    return-void

    .line 309
    :cond_c
    iget-object v3, v0, Lorg/suchacharmthing/rides/ReadingActivity;->y:Landroid/util/SparseArray;

    .line 310
    .line 311
    invoke-static {v7, v3}, Lorg/suchacharmthing/rides/ReadingActivity;->v(Landroid/nfc/Tag;Landroid/util/SparseArray;)Landroid/util/SparseArray;

    .line 312
    .line 313
    .line 314
    move-result-object v3

    .line 315
    goto :goto_a

    .line 316
    :cond_d
    iget-object v3, v0, Lorg/suchacharmthing/rides/ReadingActivity;->w:Landroid/util/SparseArray;

    .line 317
    .line 318
    invoke-static {v7, v3}, Lorg/suchacharmthing/rides/ReadingActivity;->v(Landroid/nfc/Tag;Landroid/util/SparseArray;)Landroid/util/SparseArray;

    .line 319
    .line 320
    .line 321
    move-result-object v3

    .line 322
    goto :goto_a

    .line 323
    :cond_e
    iget-object v3, v0, Lorg/suchacharmthing/rides/ReadingActivity;->v:Landroid/util/SparseArray;

    .line 324
    .line 325
    invoke-static {v7, v3}, Lorg/suchacharmthing/rides/ReadingActivity;->v(Landroid/nfc/Tag;Landroid/util/SparseArray;)Landroid/util/SparseArray;

    .line 326
    .line 327
    .line 328
    move-result-object v3

    .line 329
    :goto_a
    if-nez v3, :cond_f

    .line 330
    .line 331
    const v1, 0x7f10005e

    .line 332
    .line 333
    .line 334
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    move-result-object v1

    .line 338
    invoke-virtual {v0, v1}, Lorg/suchacharmthing/rides/ReadingActivity;->t(Ljava/lang/String;)V

    .line 339
    .line 340
    .line 341
    return-void

    .line 342
    :cond_f
    iget-object v7, v8, Le1/c;->c:Ljava/lang/Integer;

    .line 343
    .line 344
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 345
    .line 346
    .line 347
    move-result v7

    .line 348
    const/16 v14, 0x8

    .line 349
    .line 350
    const/4 v15, 0x5

    .line 351
    if-eq v7, v6, :cond_34

    .line 352
    .line 353
    if-eq v7, v5, :cond_29

    .line 354
    .line 355
    if-eq v7, v2, :cond_10

    .line 356
    .line 357
    invoke-virtual {v0, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 358
    .line 359
    .line 360
    move-result-object v1

    .line 361
    invoke-virtual {v0, v1}, Lorg/suchacharmthing/rides/ReadingActivity;->t(Ljava/lang/String;)V

    .line 362
    .line 363
    .line 364
    return-void

    .line 365
    :cond_10
    const/16 v7, 0xd

    .line 366
    .line 367
    const/16 v9, 0x10

    .line 368
    .line 369
    invoke-static {v3, v7, v4, v4, v9}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 370
    .line 371
    .line 372
    move-result-object v12

    .line 373
    invoke-static {v3, v7, v6, v4, v9}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 374
    .line 375
    .line 376
    move-result-object v2

    .line 377
    invoke-static {v3, v7, v5, v4, v9}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 378
    .line 379
    .line 380
    move-result-object v7

    .line 381
    const-string v17, "Windows-1251"

    .line 382
    .line 383
    const-string v18, ""

    .line 384
    .line 385
    if-eqz v12, :cond_13

    .line 386
    .line 387
    if-eqz v2, :cond_11

    .line 388
    .line 389
    const/16 v19, 0x1

    .line 390
    .line 391
    goto :goto_b

    .line 392
    :cond_11
    const/16 v19, 0x0

    .line 393
    .line 394
    :goto_b
    if-eqz v7, :cond_12

    .line 395
    .line 396
    const/16 v21, 0x1

    .line 397
    .line 398
    goto :goto_c

    .line 399
    :cond_12
    const/16 v21, 0x0

    .line 400
    .line 401
    :goto_c
    and-int v19, v19, v21

    .line 402
    .line 403
    if-eqz v19, :cond_13

    .line 404
    .line 405
    :try_start_4
    array-length v13, v12

    .line 406
    if-nez v13, :cond_14

    .line 407
    .line 408
    :catchall_1
    :cond_13
    :goto_d
    move-object/from16 v2, v18

    .line 409
    .line 410
    goto :goto_f

    .line 411
    :cond_14
    aget-byte v13, v12, v4

    .line 412
    .line 413
    if-nez v13, :cond_15

    .line 414
    .line 415
    goto :goto_d

    .line 416
    :cond_15
    new-instance v10, Ljava/lang/String;

    .line 417
    .line 418
    invoke-static/range {v17 .. v17}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 419
    .line 420
    .line 421
    move-result-object v11

    .line 422
    invoke-direct {v10, v12, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 423
    .line 424
    .line 425
    new-instance v11, Ljava/lang/String;

    .line 426
    .line 427
    invoke-static/range {v17 .. v17}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 428
    .line 429
    .line 430
    move-result-object v12

    .line 431
    invoke-direct {v11, v2, v12}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 432
    .line 433
    .line 434
    invoke-virtual {v10, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 435
    .line 436
    .line 437
    move-result-object v2

    .line 438
    new-instance v10, Ljava/lang/StringBuilder;

    .line 439
    .line 440
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 441
    .line 442
    .line 443
    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 444
    .line 445
    .line 446
    new-instance v2, Ljava/lang/String;

    .line 447
    .line 448
    invoke-static/range {v17 .. v17}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 449
    .line 450
    .line 451
    move-result-object v11

    .line 452
    invoke-direct {v2, v7, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 453
    .line 454
    .line 455
    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 456
    .line 457
    .line 458
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 459
    .line 460
    .line 461
    move-result-object v2

    .line 462
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 463
    .line 464
    .line 465
    move-result v7

    .line 466
    if-le v7, v13, :cond_16

    .line 467
    .line 468
    invoke-virtual {v2, v6, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 469
    .line 470
    .line 471
    move-result-object v2

    .line 472
    goto :goto_e

    .line 473
    :cond_16
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 474
    .line 475
    .line 476
    move-result v7

    .line 477
    if-lez v7, :cond_13

    .line 478
    .line 479
    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 480
    .line 481
    .line 482
    move-result-object v2

    .line 483
    :goto_e
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 484
    .line 485
    .line 486
    move-result-object v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 487
    :goto_f
    iput-object v2, v8, Le1/c;->u:Ljava/lang/String;

    .line 488
    .line 489
    const/16 v2, 0xe

    .line 490
    .line 491
    invoke-static {v3, v2, v4, v4, v9}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 492
    .line 493
    .line 494
    move-result-object v7

    .line 495
    invoke-static {v3, v2, v6, v4, v9}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 496
    .line 497
    .line 498
    move-result-object v10

    .line 499
    invoke-static {v3, v2, v5, v4, v9}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 500
    .line 501
    .line 502
    move-result-object v9

    .line 503
    if-eqz v7, :cond_19

    .line 504
    .line 505
    if-eqz v10, :cond_17

    .line 506
    .line 507
    const/4 v11, 0x1

    .line 508
    goto :goto_10

    .line 509
    :cond_17
    const/4 v11, 0x0

    .line 510
    :goto_10
    if-eqz v9, :cond_18

    .line 511
    .line 512
    const/4 v12, 0x1

    .line 513
    goto :goto_11

    .line 514
    :cond_18
    const/4 v12, 0x0

    .line 515
    :goto_11
    and-int/2addr v11, v12

    .line 516
    if-eqz v11, :cond_19

    .line 517
    .line 518
    :try_start_5
    new-instance v11, Ljava/lang/String;

    .line 519
    .line 520
    invoke-static/range {v17 .. v17}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 521
    .line 522
    .line 523
    move-result-object v12

    .line 524
    invoke-direct {v11, v7, v12}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 525
    .line 526
    .line 527
    new-instance v7, Ljava/lang/String;

    .line 528
    .line 529
    invoke-static/range {v17 .. v17}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 530
    .line 531
    .line 532
    move-result-object v12

    .line 533
    invoke-direct {v7, v10, v12}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 534
    .line 535
    .line 536
    invoke-virtual {v11, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 537
    .line 538
    .line 539
    move-result-object v7

    .line 540
    new-instance v10, Ljava/lang/StringBuilder;

    .line 541
    .line 542
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 543
    .line 544
    .line 545
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 546
    .line 547
    .line 548
    new-instance v7, Ljava/lang/String;

    .line 549
    .line 550
    invoke-static/range {v17 .. v17}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 551
    .line 552
    .line 553
    move-result-object v11

    .line 554
    invoke-direct {v7, v9, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 555
    .line 556
    .line 557
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 558
    .line 559
    .line 560
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 561
    .line 562
    .line 563
    move-result-object v7

    .line 564
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 565
    .line 566
    .line 567
    move-result v9

    .line 568
    if-lez v9, :cond_19

    .line 569
    .line 570
    invoke-virtual {v7, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 571
    .line 572
    .line 573
    move-result-object v7

    .line 574
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 575
    .line 576
    .line 577
    move-result-object v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 578
    goto :goto_12

    .line 579
    :catchall_2
    :cond_19
    move-object/from16 v7, v18

    .line 580
    .line 581
    :goto_12
    iput-object v7, v8, Le1/c;->v:Ljava/lang/String;

    .line 582
    .line 583
    invoke-static {v3, v1, v4, v15, v14}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 584
    .line 585
    .line 586
    move-result-object v7

    .line 587
    new-instance v9, Ljava/lang/StringBuilder;

    .line 588
    .line 589
    const-string v10, "result = "

    .line 590
    .line 591
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 592
    .line 593
    .line 594
    if-nez v7, :cond_1a

    .line 595
    .line 596
    :goto_13
    move-object/from16 v2, v18

    .line 597
    .line 598
    goto :goto_15

    .line 599
    :cond_1a
    new-instance v10, Ljava/lang/StringBuilder;

    .line 600
    .line 601
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 602
    .line 603
    .line 604
    array-length v11, v7

    .line 605
    const/4 v12, 0x0

    .line 606
    :goto_14
    if-ge v12, v11, :cond_1b

    .line 607
    .line 608
    aget-byte v13, v7, v12

    .line 609
    .line 610
    and-int/lit16 v13, v13, 0xff

    .line 611
    .line 612
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 613
    .line 614
    .line 615
    move-result-object v13

    .line 616
    new-array v2, v6, [Ljava/lang/Object;

    .line 617
    .line 618
    aput-object v13, v2, v4

    .line 619
    .line 620
    const-string v13, "%02x"

    .line 621
    .line 622
    invoke-static {v13, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 623
    .line 624
    .line 625
    move-result-object v2

    .line 626
    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 627
    .line 628
    .line 629
    add-int/2addr v12, v6

    .line 630
    const/16 v2, 0xe

    .line 631
    .line 632
    goto :goto_14

    .line 633
    :cond_1b
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 634
    .line 635
    .line 636
    move-result-object v18

    .line 637
    goto :goto_13

    .line 638
    :goto_15
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 639
    .line 640
    .line 641
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 642
    .line 643
    .line 644
    move-result-object v2

    .line 645
    const-string v9, "bskCheckNgpt"

    .line 646
    .line 647
    invoke-static {v9, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    .line 649
    .line 650
    if-eqz v7, :cond_1c

    .line 651
    .line 652
    new-instance v2, Ljava/lang/StringBuilder;

    .line 653
    .line 654
    const-string v10, "bytesToLong(result) = "

    .line 655
    .line 656
    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 657
    .line 658
    .line 659
    invoke-static {v7}, Le1/k;->a([B)J

    .line 660
    .line 661
    .line 662
    move-result-wide v10

    .line 663
    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 664
    .line 665
    .line 666
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 667
    .line 668
    .line 669
    move-result-object v2

    .line 670
    invoke-static {v9, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 671
    .line 672
    .line 673
    invoke-static {v7}, Le1/k;->a([B)J

    .line 674
    .line 675
    .line 676
    move-result-wide v9

    .line 677
    const-wide/16 v11, 0x0

    .line 678
    .line 679
    cmp-long v2, v9, v11

    .line 680
    .line 681
    if-eqz v2, :cond_1c

    .line 682
    .line 683
    const/4 v2, 0x1

    .line 684
    goto :goto_16

    .line 685
    :cond_1c
    const/4 v2, 0x0

    .line 686
    :goto_16
    const-string v7, " "

    .line 687
    .line 688
    if-eqz v2, :cond_24

    .line 689
    .line 690
    const v2, 0x7f10002d

    .line 691
    .line 692
    .line 693
    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 694
    .line 695
    .line 696
    move-result-object v2

    .line 697
    iget-object v9, v8, Le1/c;->u:Ljava/lang/String;

    .line 698
    .line 699
    new-instance v10, Ljava/lang/StringBuilder;

    .line 700
    .line 701
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 702
    .line 703
    .line 704
    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 705
    .line 706
    .line 707
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 708
    .line 709
    .line 710
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 711
    .line 712
    .line 713
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 714
    .line 715
    .line 716
    move-result-object v2

    .line 717
    iput-object v2, v8, Le1/c;->d:Ljava/lang/String;

    .line 718
    .line 719
    invoke-static {v3}, Le1/k;->j(Landroid/util/SparseArray;)Ljava/lang/Long;

    .line 720
    .line 721
    .line 722
    move-result-object v2

    .line 723
    iput-object v2, v8, Le1/c;->e:Ljava/lang/Long;

    .line 724
    .line 725
    invoke-static {v3, v1, v4, v5, v15}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 726
    .line 727
    .line 728
    move-result-object v2

    .line 729
    const-wide/16 v9, 0x0

    .line 730
    .line 731
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 732
    .line 733
    .line 734
    move-result-object v7

    .line 735
    if-eqz v2, :cond_1e

    .line 736
    .line 737
    aget-byte v11, v2, v4

    .line 738
    .line 739
    int-to-long v11, v11

    .line 740
    cmp-long v13, v11, v9

    .line 741
    .line 742
    if-nez v13, :cond_1d

    .line 743
    .line 744
    aget-byte v11, v2, v6

    .line 745
    .line 746
    int-to-long v11, v11

    .line 747
    cmp-long v13, v11, v9

    .line 748
    .line 749
    if-nez v13, :cond_1d

    .line 750
    .line 751
    aget-byte v11, v2, v5

    .line 752
    .line 753
    int-to-long v11, v11

    .line 754
    cmp-long v13, v11, v9

    .line 755
    .line 756
    if-nez v13, :cond_1d

    .line 757
    .line 758
    goto :goto_17

    .line 759
    :cond_1d
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 760
    .line 761
    .line 762
    move-result-object v7

    .line 763
    aget-byte v9, v2, v4

    .line 764
    .line 765
    add-int/lit16 v9, v9, 0x7d0

    .line 766
    .line 767
    aget-byte v10, v2, v6

    .line 768
    .line 769
    add-int/lit8 v24, v10, -0x1

    .line 770
    .line 771
    aget-byte v25, v2, v5

    .line 772
    .line 773
    const/16 v26, 0x0

    .line 774
    .line 775
    const/16 v27, 0x0

    .line 776
    .line 777
    const/16 v28, 0x0

    .line 778
    .line 779
    move-object/from16 v22, v7

    .line 780
    .line 781
    move/from16 v23, v9

    .line 782
    .line 783
    invoke-virtual/range {v22 .. v28}, Ljava/util/Calendar;->set(IIIIII)V

    .line 784
    .line 785
    .line 786
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    .line 787
    .line 788
    .line 789
    move-result-wide v9

    .line 790
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 791
    .line 792
    .line 793
    move-result-object v7

    .line 794
    :cond_1e
    :goto_17
    iput-object v7, v8, Le1/c;->w:Ljava/lang/Long;

    .line 795
    .line 796
    invoke-static {v3}, Le1/k;->j(Landroid/util/SparseArray;)Ljava/lang/Long;

    .line 797
    .line 798
    .line 799
    move-result-object v2

    .line 800
    iput-object v2, v8, Le1/c;->x:Ljava/lang/Long;

    .line 801
    .line 802
    const/16 v2, 0xb

    .line 803
    .line 804
    invoke-static {v3, v1, v4, v14, v2}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 805
    .line 806
    .line 807
    move-result-object v7

    .line 808
    const-wide/16 v9, 0x0

    .line 809
    .line 810
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 811
    .line 812
    .line 813
    move-result-object v2

    .line 814
    if-eqz v7, :cond_20

    .line 815
    .line 816
    aget-byte v11, v7, v4

    .line 817
    .line 818
    int-to-long v11, v11

    .line 819
    cmp-long v13, v11, v9

    .line 820
    .line 821
    if-nez v13, :cond_1f

    .line 822
    .line 823
    aget-byte v11, v7, v6

    .line 824
    .line 825
    int-to-long v11, v11

    .line 826
    cmp-long v13, v11, v9

    .line 827
    .line 828
    if-nez v13, :cond_1f

    .line 829
    .line 830
    aget-byte v11, v7, v5

    .line 831
    .line 832
    int-to-long v11, v11

    .line 833
    cmp-long v13, v11, v9

    .line 834
    .line 835
    if-nez v13, :cond_1f

    .line 836
    .line 837
    goto :goto_18

    .line 838
    :cond_1f
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 839
    .line 840
    .line 841
    move-result-object v2

    .line 842
    aget-byte v9, v7, v4

    .line 843
    .line 844
    add-int/lit16 v9, v9, 0x7d0

    .line 845
    .line 846
    aget-byte v10, v7, v6

    .line 847
    .line 848
    add-int/lit8 v24, v10, -0x1

    .line 849
    .line 850
    aget-byte v25, v7, v5

    .line 851
    .line 852
    const/16 v26, 0x0

    .line 853
    .line 854
    const/16 v27, 0x0

    .line 855
    .line 856
    const/16 v28, 0x0

    .line 857
    .line 858
    move-object/from16 v22, v2

    .line 859
    .line 860
    move/from16 v23, v9

    .line 861
    .line 862
    invoke-virtual/range {v22 .. v28}, Ljava/util/Calendar;->set(IIIIII)V

    .line 863
    .line 864
    .line 865
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    .line 866
    .line 867
    .line 868
    move-result-wide v9

    .line 869
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 870
    .line 871
    .line 872
    move-result-object v2

    .line 873
    :cond_20
    :goto_18
    iput-object v2, v8, Le1/c;->y:Ljava/lang/Long;

    .line 874
    .line 875
    const/16 v2, 0xb

    .line 876
    .line 877
    const/16 v7, 0xe

    .line 878
    .line 879
    invoke-static {v3, v1, v4, v2, v7}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 880
    .line 881
    .line 882
    move-result-object v2

    .line 883
    const-wide/16 v9, 0x0

    .line 884
    .line 885
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 886
    .line 887
    .line 888
    move-result-object v7

    .line 889
    if-eqz v2, :cond_22

    .line 890
    .line 891
    aget-byte v11, v2, v4

    .line 892
    .line 893
    int-to-long v11, v11

    .line 894
    cmp-long v13, v11, v9

    .line 895
    .line 896
    if-nez v13, :cond_21

    .line 897
    .line 898
    aget-byte v11, v2, v6

    .line 899
    .line 900
    int-to-long v11, v11

    .line 901
    cmp-long v13, v11, v9

    .line 902
    .line 903
    if-nez v13, :cond_21

    .line 904
    .line 905
    aget-byte v11, v2, v5

    .line 906
    .line 907
    int-to-long v11, v11

    .line 908
    cmp-long v13, v11, v9

    .line 909
    .line 910
    if-nez v13, :cond_21

    .line 911
    .line 912
    goto :goto_19

    .line 913
    :cond_21
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 914
    .line 915
    .line 916
    move-result-object v7

    .line 917
    aget-byte v9, v2, v4

    .line 918
    .line 919
    add-int/lit16 v15, v9, 0x7d0

    .line 920
    .line 921
    aget-byte v9, v2, v6

    .line 922
    .line 923
    add-int/lit8 v16, v9, -0x1

    .line 924
    .line 925
    aget-byte v17, v2, v5

    .line 926
    .line 927
    const/16 v18, 0x0

    .line 928
    .line 929
    const/16 v19, 0x0

    .line 930
    .line 931
    const/16 v20, 0x0

    .line 932
    .line 933
    move-object v14, v7

    .line 934
    invoke-virtual/range {v14 .. v20}, Ljava/util/Calendar;->set(IIIIII)V

    .line 935
    .line 936
    .line 937
    invoke-virtual {v7}, Ljava/util/Calendar;->getTimeInMillis()J

    .line 938
    .line 939
    .line 940
    move-result-wide v9

    .line 941
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 942
    .line 943
    .line 944
    move-result-object v7

    .line 945
    :cond_22
    :goto_19
    iput-object v7, v8, Le1/c;->z:Ljava/lang/Long;

    .line 946
    .line 947
    const/4 v2, 0x3

    .line 948
    invoke-static {v3, v1, v6, v4, v2}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 949
    .line 950
    .line 951
    move-result-object v1

    .line 952
    if-eqz v1, :cond_23

    .line 953
    .line 954
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 955
    .line 956
    .line 957
    move-result-object v2

    .line 958
    aget-byte v3, v1, v4

    .line 959
    .line 960
    add-int/lit16 v10, v3, 0x7d0

    .line 961
    .line 962
    aget-byte v3, v1, v6

    .line 963
    .line 964
    add-int/lit8 v11, v3, -0x1

    .line 965
    .line 966
    aget-byte v12, v1, v5

    .line 967
    .line 968
    const/4 v13, 0x0

    .line 969
    const/4 v14, 0x0

    .line 970
    const/4 v15, 0x0

    .line 971
    move-object v9, v2

    .line 972
    invoke-virtual/range {v9 .. v15}, Ljava/util/Calendar;->set(IIIIII)V

    .line 973
    .line 974
    .line 975
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    .line 976
    .line 977
    .line 978
    move-result-wide v1

    .line 979
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 980
    .line 981
    .line 982
    move-result-object v1

    .line 983
    move-object v3, v1

    .line 984
    const-wide/16 v1, 0x0

    .line 985
    .line 986
    goto :goto_1a

    .line 987
    :cond_23
    const-wide/16 v1, 0x0

    .line 988
    .line 989
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 990
    .line 991
    .line 992
    move-result-object v3

    .line 993
    :goto_1a
    iput-object v3, v8, Le1/c;->j:Ljava/lang/Long;

    .line 994
    .line 995
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 996
    .line 997
    .line 998
    move-result-object v1

    .line 999
    iput-object v1, v8, Le1/c;->h:Ljava/lang/Long;

    .line 1000
    .line 1001
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1002
    .line 1003
    .line 1004
    move-result-object v1

    .line 1005
    iput-object v1, v8, Le1/c;->f:Ljava/lang/Integer;

    .line 1006
    .line 1007
    goto/16 :goto_31

    .line 1008
    .line 1009
    :cond_24
    const v2, 0x7f10002f

    .line 1010
    .line 1011
    .line 1012
    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1013
    .line 1014
    .line 1015
    move-result-object v2

    .line 1016
    iget-object v9, v8, Le1/c;->u:Ljava/lang/String;

    .line 1017
    .line 1018
    new-instance v10, Ljava/lang/StringBuilder;

    .line 1019
    .line 1020
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 1021
    .line 1022
    .line 1023
    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1024
    .line 1025
    .line 1026
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1027
    .line 1028
    .line 1029
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1030
    .line 1031
    .line 1032
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1033
    .line 1034
    .line 1035
    move-result-object v2

    .line 1036
    iput-object v2, v8, Le1/c;->d:Ljava/lang/String;

    .line 1037
    .line 1038
    invoke-static {v3}, Le1/k;->i(Landroid/util/SparseArray;)Ljava/lang/Long;

    .line 1039
    .line 1040
    .line 1041
    move-result-object v2

    .line 1042
    iput-object v2, v8, Le1/c;->e:Ljava/lang/Long;

    .line 1043
    .line 1044
    invoke-static {v3}, Le1/k;->i(Landroid/util/SparseArray;)Ljava/lang/Long;

    .line 1045
    .line 1046
    .line 1047
    move-result-object v2

    .line 1048
    iput-object v2, v8, Le1/c;->x:Ljava/lang/Long;

    .line 1049
    .line 1050
    const/4 v2, 0x7

    .line 1051
    invoke-static {v3, v14, v4, v2, v1}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1052
    .line 1053
    .line 1054
    move-result-object v1

    .line 1055
    if-eqz v1, :cond_25

    .line 1056
    .line 1057
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 1058
    .line 1059
    .line 1060
    move-result-object v2

    .line 1061
    aget-byte v7, v1, v4

    .line 1062
    .line 1063
    add-int/lit16 v7, v7, 0x7d0

    .line 1064
    .line 1065
    aget-byte v9, v1, v6

    .line 1066
    .line 1067
    add-int/lit8 v24, v9, -0x1

    .line 1068
    .line 1069
    aget-byte v25, v1, v5

    .line 1070
    .line 1071
    const/16 v26, 0x0

    .line 1072
    .line 1073
    const/16 v27, 0x0

    .line 1074
    .line 1075
    const/16 v28, 0x0

    .line 1076
    .line 1077
    move-object/from16 v22, v2

    .line 1078
    .line 1079
    move/from16 v23, v7

    .line 1080
    .line 1081
    invoke-virtual/range {v22 .. v28}, Ljava/util/Calendar;->set(IIIIII)V

    .line 1082
    .line 1083
    .line 1084
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    .line 1085
    .line 1086
    .line 1087
    move-result-wide v1

    .line 1088
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1089
    .line 1090
    .line 1091
    move-result-object v1

    .line 1092
    goto :goto_1b

    .line 1093
    :cond_25
    const-wide/16 v1, 0x0

    .line 1094
    .line 1095
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1096
    .line 1097
    .line 1098
    move-result-object v7

    .line 1099
    move-object v1, v7

    .line 1100
    :goto_1b
    iput-object v1, v8, Le1/c;->j:Ljava/lang/Long;

    .line 1101
    .line 1102
    const/4 v1, 0x6

    .line 1103
    invoke-static {v3, v14, v5, v6, v1}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1104
    .line 1105
    .line 1106
    move-result-object v1

    .line 1107
    if-eqz v1, :cond_27

    .line 1108
    .line 1109
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 1110
    .line 1111
    .line 1112
    move-result-object v2

    .line 1113
    array-length v7, v1

    .line 1114
    if-ne v7, v15, :cond_26

    .line 1115
    .line 1116
    aget-byte v7, v1, v4

    .line 1117
    .line 1118
    add-int/lit16 v10, v7, 0x7d0

    .line 1119
    .line 1120
    aget-byte v7, v1, v6

    .line 1121
    .line 1122
    add-int/lit8 v11, v7, -0x1

    .line 1123
    .line 1124
    aget-byte v12, v1, v5

    .line 1125
    .line 1126
    const/4 v5, 0x3

    .line 1127
    aget-byte v7, v1, v5

    .line 1128
    .line 1129
    add-int/lit8 v13, v7, 0x3

    .line 1130
    .line 1131
    const/4 v5, 0x4

    .line 1132
    aget-byte v1, v1, v5

    .line 1133
    .line 1134
    add-int/lit8 v14, v1, 0x1

    .line 1135
    .line 1136
    move-object v9, v2

    .line 1137
    invoke-virtual/range {v9 .. v14}, Ljava/util/Calendar;->set(IIIII)V

    .line 1138
    .line 1139
    .line 1140
    goto :goto_1c

    .line 1141
    :cond_26
    const-wide/16 v9, 0x0

    .line 1142
    .line 1143
    invoke-virtual {v2, v9, v10}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1144
    .line 1145
    .line 1146
    :goto_1c
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    .line 1147
    .line 1148
    .line 1149
    move-result-wide v1

    .line 1150
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1151
    .line 1152
    .line 1153
    move-result-object v1

    .line 1154
    goto :goto_1d

    .line 1155
    :cond_27
    const-wide/16 v9, 0x0

    .line 1156
    .line 1157
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1158
    .line 1159
    .line 1160
    move-result-object v1

    .line 1161
    :goto_1d
    iput-object v1, v8, Le1/c;->h:Ljava/lang/Long;

    .line 1162
    .line 1163
    const/16 v1, 0x9

    .line 1164
    .line 1165
    invoke-static {v3, v1, v4, v4, v6}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1166
    .line 1167
    .line 1168
    move-result-object v1

    .line 1169
    if-eqz v1, :cond_28

    .line 1170
    .line 1171
    invoke-static {v1}, Le1/k;->a([B)J

    .line 1172
    .line 1173
    .line 1174
    move-result-wide v1

    .line 1175
    long-to-int v2, v1

    .line 1176
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1177
    .line 1178
    .line 1179
    move-result-object v1

    .line 1180
    goto :goto_1e

    .line 1181
    :cond_28
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1182
    .line 1183
    .line 1184
    move-result-object v1

    .line 1185
    :goto_1e
    iput-object v1, v8, Le1/c;->f:Ljava/lang/Integer;

    .line 1186
    .line 1187
    goto/16 :goto_31

    .line 1188
    .line 1189
    :cond_29
    const v2, 0x7f10010a

    .line 1190
    .line 1191
    .line 1192
    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1193
    .line 1194
    .line 1195
    move-result-object v2

    .line 1196
    iget-object v7, v8, Le1/c;->a:Ljava/lang/String;

    .line 1197
    .line 1198
    invoke-static {v2, v7}, Le1/k;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1199
    .line 1200
    .line 1201
    move-result-object v2

    .line 1202
    iput-object v2, v8, Le1/c;->d:Ljava/lang/String;

    .line 1203
    .line 1204
    const/4 v2, 0x4

    .line 1205
    invoke-static {v3, v2, v4, v4, v2}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1206
    .line 1207
    .line 1208
    move-result-object v7

    .line 1209
    if-eqz v7, :cond_2a

    .line 1210
    .line 1211
    invoke-static {v7}, Le1/k;->a([B)J

    .line 1212
    .line 1213
    .line 1214
    move-result-wide v9

    .line 1215
    const-wide/16 v11, 0x64

    .line 1216
    .line 1217
    div-long/2addr v9, v11

    .line 1218
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1219
    .line 1220
    .line 1221
    move-result-object v2

    .line 1222
    goto :goto_1f

    .line 1223
    :cond_2a
    const-wide/16 v9, 0x0

    .line 1224
    .line 1225
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1226
    .line 1227
    .line 1228
    move-result-object v2

    .line 1229
    :goto_1f
    iput-object v2, v8, Le1/c;->e:Ljava/lang/Long;

    .line 1230
    .line 1231
    invoke-static {v3, v15, v6, v6, v5}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1232
    .line 1233
    .line 1234
    move-result-object v2

    .line 1235
    if-eqz v2, :cond_2b

    .line 1236
    .line 1237
    invoke-static {v2}, Le1/k;->a([B)J

    .line 1238
    .line 1239
    .line 1240
    move-result-wide v9

    .line 1241
    long-to-int v2, v9

    .line 1242
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1243
    .line 1244
    .line 1245
    move-result-object v2

    .line 1246
    goto :goto_20

    .line 1247
    :cond_2b
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1248
    .line 1249
    .line 1250
    move-result-object v2

    .line 1251
    :goto_20
    iput-object v2, v8, Le1/c;->g:Ljava/lang/Integer;

    .line 1252
    .line 1253
    invoke-static {v3, v15, v6, v4, v6}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1254
    .line 1255
    .line 1256
    move-result-object v2

    .line 1257
    if-eqz v2, :cond_2c

    .line 1258
    .line 1259
    invoke-static {v2}, Le1/k;->a([B)J

    .line 1260
    .line 1261
    .line 1262
    move-result-wide v9

    .line 1263
    long-to-int v2, v9

    .line 1264
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1265
    .line 1266
    .line 1267
    move-result-object v2

    .line 1268
    goto :goto_21

    .line 1269
    :cond_2c
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1270
    .line 1271
    .line 1272
    move-result-object v2

    .line 1273
    :goto_21
    iput-object v2, v8, Le1/c;->f:Ljava/lang/Integer;

    .line 1274
    .line 1275
    const/4 v2, 0x4

    .line 1276
    invoke-static {v3, v2, v5, v5, v15}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1277
    .line 1278
    .line 1279
    move-result-object v7

    .line 1280
    if-eqz v7, :cond_2d

    .line 1281
    .line 1282
    invoke-static {v7}, Le1/k;->m([B)Ljava/lang/Long;

    .line 1283
    .line 1284
    .line 1285
    move-result-object v7

    .line 1286
    const-wide/16 v9, 0x0

    .line 1287
    .line 1288
    goto :goto_22

    .line 1289
    :cond_2d
    const-wide/16 v9, 0x0

    .line 1290
    .line 1291
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1292
    .line 1293
    .line 1294
    move-result-object v7

    .line 1295
    :goto_22
    iput-object v7, v8, Le1/c;->j:Ljava/lang/Long;

    .line 1296
    .line 1297
    const/16 v7, 0xb

    .line 1298
    .line 1299
    invoke-static {v3, v2, v5, v14, v7}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1300
    .line 1301
    .line 1302
    move-result-object v2

    .line 1303
    if-eqz v2, :cond_2e

    .line 1304
    .line 1305
    invoke-static {v2}, Le1/k;->a([B)J

    .line 1306
    .line 1307
    .line 1308
    move-result-wide v11

    .line 1309
    const-wide/16 v18, 0x64

    .line 1310
    .line 1311
    div-long v11, v11, v18

    .line 1312
    .line 1313
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1314
    .line 1315
    .line 1316
    move-result-object v2

    .line 1317
    goto :goto_23

    .line 1318
    :cond_2e
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1319
    .line 1320
    .line 1321
    move-result-object v2

    .line 1322
    :goto_23
    iput-object v2, v8, Le1/c;->k:Ljava/lang/Long;

    .line 1323
    .line 1324
    const/4 v2, 0x3

    .line 1325
    invoke-static {v3, v15, v4, v4, v2}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1326
    .line 1327
    .line 1328
    move-result-object v7

    .line 1329
    if-eqz v7, :cond_2f

    .line 1330
    .line 1331
    invoke-static {v7}, Le1/k;->m([B)Ljava/lang/Long;

    .line 1332
    .line 1333
    .line 1334
    move-result-object v2

    .line 1335
    goto :goto_24

    .line 1336
    :cond_2f
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1337
    .line 1338
    .line 1339
    move-result-object v2

    .line 1340
    :goto_24
    iput-object v2, v8, Le1/c;->h:Ljava/lang/Long;

    .line 1341
    .line 1342
    const/4 v2, 0x6

    .line 1343
    invoke-static {v3, v15, v4, v2, v14}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1344
    .line 1345
    .line 1346
    move-result-object v2

    .line 1347
    if-eqz v2, :cond_30

    .line 1348
    .line 1349
    invoke-static {v2}, Le1/k;->a([B)J

    .line 1350
    .line 1351
    .line 1352
    move-result-wide v11

    .line 1353
    const-wide/16 v18, 0x64

    .line 1354
    .line 1355
    div-long v11, v11, v18

    .line 1356
    .line 1357
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1358
    .line 1359
    .line 1360
    move-result-object v2

    .line 1361
    goto :goto_25

    .line 1362
    :cond_30
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1363
    .line 1364
    .line 1365
    move-result-object v2

    .line 1366
    :goto_25
    iput-object v2, v8, Le1/c;->i:Ljava/lang/Long;

    .line 1367
    .line 1368
    const/16 v2, 0xb

    .line 1369
    .line 1370
    invoke-static {v3, v14, v6, v14, v2}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1371
    .line 1372
    .line 1373
    move-result-object v2

    .line 1374
    if-eqz v2, :cond_32

    .line 1375
    .line 1376
    aget-byte v7, v2, v4

    .line 1377
    .line 1378
    and-int/lit8 v7, v7, 0xf

    .line 1379
    .line 1380
    int-to-byte v7, v7

    .line 1381
    aput-byte v7, v2, v4

    .line 1382
    .line 1383
    array-length v7, v2

    .line 1384
    sub-int/2addr v7, v6

    .line 1385
    aget-byte v9, v2, v7

    .line 1386
    .line 1387
    and-int/lit8 v9, v9, -0x20

    .line 1388
    .line 1389
    int-to-byte v9, v9

    .line 1390
    aput-byte v9, v2, v7

    .line 1391
    .line 1392
    const/4 v7, 0x0

    .line 1393
    const-wide/16 v10, 0x0

    .line 1394
    .line 1395
    :goto_26
    array-length v9, v2

    .line 1396
    if-ge v7, v9, :cond_31

    .line 1397
    .line 1398
    array-length v9, v2

    .line 1399
    sub-int/2addr v9, v6

    .line 1400
    sub-int/2addr v9, v7

    .line 1401
    aget-byte v9, v2, v9

    .line 1402
    .line 1403
    and-int/lit16 v9, v9, 0xff

    .line 1404
    .line 1405
    int-to-long v12, v9

    .line 1406
    const/4 v9, 0x3

    .line 1407
    shl-int/lit8 v14, v7, 0x3

    .line 1408
    .line 1409
    shl-long/2addr v12, v14

    .line 1410
    add-long/2addr v10, v12

    .line 1411
    add-int/2addr v7, v6

    .line 1412
    goto :goto_26

    .line 1413
    :cond_31
    const-wide/16 v12, 0x10

    .line 1414
    .line 1415
    div-long/2addr v10, v12

    .line 1416
    const-wide/16 v12, 0x190

    .line 1417
    .line 1418
    div-long/2addr v10, v12

    .line 1419
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1420
    .line 1421
    .line 1422
    move-result-object v2

    .line 1423
    goto :goto_27

    .line 1424
    :cond_32
    const-wide/16 v9, 0x0

    .line 1425
    .line 1426
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1427
    .line 1428
    .line 1429
    move-result-object v2

    .line 1430
    :goto_27
    iput-object v2, v8, Le1/c;->l:Ljava/lang/Long;

    .line 1431
    .line 1432
    invoke-static {v3, v4}, Le1/k;->r(Landroid/util/SparseArray;I)Ljava/lang/Long;

    .line 1433
    .line 1434
    .line 1435
    move-result-object v2

    .line 1436
    iput-object v2, v8, Le1/c;->m:Ljava/lang/Long;

    .line 1437
    .line 1438
    invoke-static {v3, v6}, Le1/k;->r(Landroid/util/SparseArray;I)Ljava/lang/Long;

    .line 1439
    .line 1440
    .line 1441
    move-result-object v2

    .line 1442
    iput-object v2, v8, Le1/c;->n:Ljava/lang/Long;

    .line 1443
    .line 1444
    invoke-static {v3, v5}, Le1/k;->r(Landroid/util/SparseArray;I)Ljava/lang/Long;

    .line 1445
    .line 1446
    .line 1447
    move-result-object v2

    .line 1448
    iput-object v2, v8, Le1/c;->o:Ljava/lang/Long;

    .line 1449
    .line 1450
    const/16 v2, 0xc

    .line 1451
    .line 1452
    const/16 v7, 0x9

    .line 1453
    .line 1454
    invoke-static {v3, v2, v5, v7, v1}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1455
    .line 1456
    .line 1457
    move-result-object v1

    .line 1458
    if-eqz v1, :cond_33

    .line 1459
    .line 1460
    aget-byte v1, v1, v4

    .line 1461
    .line 1462
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1463
    .line 1464
    .line 1465
    move-result-object v1

    .line 1466
    goto :goto_28

    .line 1467
    :cond_33
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1468
    .line 1469
    .line 1470
    move-result-object v1

    .line 1471
    :goto_28
    iput-object v1, v8, Le1/c;->p:Ljava/lang/Integer;

    .line 1472
    .line 1473
    goto/16 :goto_31

    .line 1474
    .line 1475
    :cond_34
    const v2, 0x7f1000ec

    .line 1476
    .line 1477
    .line 1478
    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1479
    .line 1480
    .line 1481
    move-result-object v2

    .line 1482
    iget-object v7, v8, Le1/c;->a:Ljava/lang/String;

    .line 1483
    .line 1484
    invoke-static {v2, v7}, Le1/k;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1485
    .line 1486
    .line 1487
    move-result-object v2

    .line 1488
    iput-object v2, v8, Le1/c;->d:Ljava/lang/String;

    .line 1489
    .line 1490
    const/4 v2, 0x4

    .line 1491
    invoke-static {v3, v2, v4, v4, v2}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1492
    .line 1493
    .line 1494
    move-result-object v7

    .line 1495
    if-eqz v7, :cond_35

    .line 1496
    .line 1497
    invoke-static {v7}, Le1/k;->a([B)J

    .line 1498
    .line 1499
    .line 1500
    move-result-wide v9

    .line 1501
    const-wide/16 v11, 0x64

    .line 1502
    .line 1503
    div-long/2addr v9, v11

    .line 1504
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1505
    .line 1506
    .line 1507
    move-result-object v2

    .line 1508
    goto :goto_29

    .line 1509
    :cond_35
    const-wide/16 v9, 0x0

    .line 1510
    .line 1511
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1512
    .line 1513
    .line 1514
    move-result-object v2

    .line 1515
    :goto_29
    iput-object v2, v8, Le1/c;->e:Ljava/lang/Long;

    .line 1516
    .line 1517
    invoke-static {v3, v15, v6, v6, v5}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1518
    .line 1519
    .line 1520
    move-result-object v2

    .line 1521
    if-eqz v2, :cond_36

    .line 1522
    .line 1523
    invoke-static {v2}, Le1/k;->a([B)J

    .line 1524
    .line 1525
    .line 1526
    move-result-wide v9

    .line 1527
    long-to-int v2, v9

    .line 1528
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1529
    .line 1530
    .line 1531
    move-result-object v2

    .line 1532
    goto :goto_2a

    .line 1533
    :cond_36
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1534
    .line 1535
    .line 1536
    move-result-object v2

    .line 1537
    :goto_2a
    iput-object v2, v8, Le1/c;->g:Ljava/lang/Integer;

    .line 1538
    .line 1539
    invoke-static {v3, v15, v6, v4, v6}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1540
    .line 1541
    .line 1542
    move-result-object v2

    .line 1543
    if-eqz v2, :cond_37

    .line 1544
    .line 1545
    invoke-static {v2}, Le1/k;->a([B)J

    .line 1546
    .line 1547
    .line 1548
    move-result-wide v9

    .line 1549
    long-to-int v2, v9

    .line 1550
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1551
    .line 1552
    .line 1553
    move-result-object v2

    .line 1554
    goto :goto_2b

    .line 1555
    :cond_37
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1556
    .line 1557
    .line 1558
    move-result-object v2

    .line 1559
    :goto_2b
    iput-object v2, v8, Le1/c;->f:Ljava/lang/Integer;

    .line 1560
    .line 1561
    const/4 v2, 0x4

    .line 1562
    invoke-static {v3, v2, v5, v5, v15}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1563
    .line 1564
    .line 1565
    move-result-object v7

    .line 1566
    if-eqz v7, :cond_38

    .line 1567
    .line 1568
    invoke-static {v7}, Le1/k;->m([B)Ljava/lang/Long;

    .line 1569
    .line 1570
    .line 1571
    move-result-object v7

    .line 1572
    const-wide/16 v9, 0x0

    .line 1573
    .line 1574
    goto :goto_2c

    .line 1575
    :cond_38
    const-wide/16 v9, 0x0

    .line 1576
    .line 1577
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1578
    .line 1579
    .line 1580
    move-result-object v7

    .line 1581
    :goto_2c
    iput-object v7, v8, Le1/c;->j:Ljava/lang/Long;

    .line 1582
    .line 1583
    const/16 v7, 0xb

    .line 1584
    .line 1585
    invoke-static {v3, v2, v5, v14, v7}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1586
    .line 1587
    .line 1588
    move-result-object v2

    .line 1589
    if-eqz v2, :cond_39

    .line 1590
    .line 1591
    invoke-static {v2}, Le1/k;->a([B)J

    .line 1592
    .line 1593
    .line 1594
    move-result-wide v11

    .line 1595
    const-wide/16 v18, 0x64

    .line 1596
    .line 1597
    div-long v11, v11, v18

    .line 1598
    .line 1599
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1600
    .line 1601
    .line 1602
    move-result-object v2

    .line 1603
    goto :goto_2d

    .line 1604
    :cond_39
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1605
    .line 1606
    .line 1607
    move-result-object v2

    .line 1608
    :goto_2d
    iput-object v2, v8, Le1/c;->k:Ljava/lang/Long;

    .line 1609
    .line 1610
    const/4 v2, 0x3

    .line 1611
    invoke-static {v3, v15, v4, v4, v2}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1612
    .line 1613
    .line 1614
    move-result-object v7

    .line 1615
    if-eqz v7, :cond_3a

    .line 1616
    .line 1617
    invoke-static {v7}, Le1/k;->m([B)Ljava/lang/Long;

    .line 1618
    .line 1619
    .line 1620
    move-result-object v2

    .line 1621
    goto :goto_2e

    .line 1622
    :cond_3a
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1623
    .line 1624
    .line 1625
    move-result-object v2

    .line 1626
    :goto_2e
    iput-object v2, v8, Le1/c;->h:Ljava/lang/Long;

    .line 1627
    .line 1628
    const/4 v2, 0x6

    .line 1629
    invoke-static {v3, v15, v4, v2, v14}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1630
    .line 1631
    .line 1632
    move-result-object v2

    .line 1633
    if-eqz v2, :cond_3b

    .line 1634
    .line 1635
    invoke-static {v2}, Le1/k;->a([B)J

    .line 1636
    .line 1637
    .line 1638
    move-result-wide v9

    .line 1639
    const-wide/16 v11, 0x64

    .line 1640
    .line 1641
    div-long/2addr v9, v11

    .line 1642
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1643
    .line 1644
    .line 1645
    move-result-object v2

    .line 1646
    goto :goto_2f

    .line 1647
    :cond_3b
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 1648
    .line 1649
    .line 1650
    move-result-object v2

    .line 1651
    :goto_2f
    iput-object v2, v8, Le1/c;->i:Ljava/lang/Long;

    .line 1652
    .line 1653
    invoke-static {v3, v4}, Le1/k;->r(Landroid/util/SparseArray;I)Ljava/lang/Long;

    .line 1654
    .line 1655
    .line 1656
    move-result-object v2

    .line 1657
    iput-object v2, v8, Le1/c;->m:Ljava/lang/Long;

    .line 1658
    .line 1659
    invoke-static {v3, v6}, Le1/k;->r(Landroid/util/SparseArray;I)Ljava/lang/Long;

    .line 1660
    .line 1661
    .line 1662
    move-result-object v2

    .line 1663
    iput-object v2, v8, Le1/c;->n:Ljava/lang/Long;

    .line 1664
    .line 1665
    invoke-static {v3, v5}, Le1/k;->r(Landroid/util/SparseArray;I)Ljava/lang/Long;

    .line 1666
    .line 1667
    .line 1668
    move-result-object v2

    .line 1669
    iput-object v2, v8, Le1/c;->o:Ljava/lang/Long;

    .line 1670
    .line 1671
    const/16 v2, 0xc

    .line 1672
    .line 1673
    const/16 v7, 0x9

    .line 1674
    .line 1675
    invoke-static {v3, v2, v5, v7, v1}, Le1/k;->l(Landroid/util/SparseArray;IIII)[B

    .line 1676
    .line 1677
    .line 1678
    move-result-object v1

    .line 1679
    if-eqz v1, :cond_3c

    .line 1680
    .line 1681
    aget-byte v1, v1, v4

    .line 1682
    .line 1683
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1684
    .line 1685
    .line 1686
    move-result-object v1

    .line 1687
    goto :goto_30

    .line 1688
    :cond_3c
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1689
    .line 1690
    .line 1691
    move-result-object v1

    .line 1692
    :goto_30
    iput-object v1, v8, Le1/c;->p:Ljava/lang/Integer;

    .line 1693
    .line 1694
    :goto_31
    invoke-static/range {p0 .. p0}, Le1/i;->d(Landroid/content/Context;)Le1/i;

    .line 1695
    .line 1696
    .line 1697
    move-result-object v1

    .line 1698
    iget-object v2, v8, Le1/c;->a:Ljava/lang/String;

    .line 1699
    .line 1700
    invoke-virtual {v1, v2}, Le1/i;->c(Ljava/lang/String;)Le1/c;

    .line 1701
    .line 1702
    .line 1703
    move-result-object v2

    .line 1704
    if-eqz v2, :cond_3d

    .line 1705
    .line 1706
    iget-object v3, v2, Le1/c;->d:Ljava/lang/String;

    .line 1707
    .line 1708
    iput-object v3, v8, Le1/c;->d:Ljava/lang/String;

    .line 1709
    .line 1710
    iget-object v3, v2, Le1/c;->q:Ljava/lang/Integer;

    .line 1711
    .line 1712
    iput-object v3, v8, Le1/c;->q:Ljava/lang/Integer;

    .line 1713
    .line 1714
    iget-object v3, v2, Le1/c;->r:Ljava/lang/Integer;

    .line 1715
    .line 1716
    iput-object v3, v8, Le1/c;->r:Ljava/lang/Integer;

    .line 1717
    .line 1718
    iget-object v3, v2, Le1/c;->s:Ljava/lang/Integer;

    .line 1719
    .line 1720
    iput-object v3, v8, Le1/c;->s:Ljava/lang/Integer;

    .line 1721
    .line 1722
    iget-object v2, v2, Le1/c;->t:Ljava/lang/Integer;

    .line 1723
    .line 1724
    iput-object v2, v8, Le1/c;->t:Ljava/lang/Integer;

    .line 1725
    .line 1726
    :cond_3d
    iget-object v2, v8, Le1/c;->c:Ljava/lang/Integer;

    .line 1727
    .line 1728
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 1729
    .line 1730
    .line 1731
    move-result v2

    .line 1732
    const-string v3, "cardNumber"

    .line 1733
    .line 1734
    const/4 v5, 0x3

    .line 1735
    if-ne v2, v5, :cond_3f

    .line 1736
    .line 1737
    invoke-static/range {p0 .. p0}, LZ/z;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 1738
    .line 1739
    .line 1740
    move-result-object v2

    .line 1741
    invoke-virtual {v0, v2, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 1742
    .line 1743
    .line 1744
    move-result-object v2

    .line 1745
    const-string v5, "autoNotification"

    .line 1746
    .line 1747
    invoke-interface {v2, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1748
    .line 1749
    .line 1750
    move-result v2

    .line 1751
    if-eqz v2, :cond_3f

    .line 1752
    .line 1753
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1754
    .line 1755
    .line 1756
    move-result-object v2

    .line 1757
    iput-object v2, v8, Le1/c;->q:Ljava/lang/Integer;

    .line 1758
    .line 1759
    const-string v2, "alarm"

    .line 1760
    .line 1761
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 1762
    .line 1763
    .line 1764
    move-result-object v2

    .line 1765
    check-cast v2, Landroid/app/AlarmManager;

    .line 1766
    .line 1767
    new-instance v5, Landroid/content/Intent;

    .line 1768
    .line 1769
    const-class v6, Lorg/suchacharmthing/rides/AlarmReceiver;

    .line 1770
    .line 1771
    invoke-direct {v5, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1772
    .line 1773
    .line 1774
    const-string v6, "action 1"

    .line 1775
    .line 1776
    invoke-virtual {v5, v6}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1777
    .line 1778
    .line 1779
    iget-object v6, v8, Le1/c;->a:Ljava/lang/String;

    .line 1780
    .line 1781
    invoke-virtual {v5, v3, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1782
    .line 1783
    .line 1784
    iget-object v6, v8, Le1/c;->a:Ljava/lang/String;

    .line 1785
    .line 1786
    invoke-static {v6}, Le1/k;->o(Ljava/lang/String;)I

    .line 1787
    .line 1788
    .line 1789
    move-result v6

    .line 1790
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1791
    .line 1792
    const/16 v9, 0x17

    .line 1793
    .line 1794
    if-lt v7, v9, :cond_3e

    .line 1795
    .line 1796
    const/high16 v7, 0xa000000

    .line 1797
    .line 1798
    goto :goto_32

    .line 1799
    :cond_3e
    const/high16 v7, 0x8000000

    .line 1800
    .line 1801
    :goto_32
    invoke-static {v0, v6, v5, v7}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 1802
    .line 1803
    .line 1804
    move-result-object v5

    .line 1805
    if-eqz v2, :cond_3f

    .line 1806
    .line 1807
    iget-object v6, v8, Le1/c;->e:Ljava/lang/Long;

    .line 1808
    .line 1809
    iget-object v7, v8, Le1/c;->r:Ljava/lang/Integer;

    .line 1810
    .line 1811
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 1812
    .line 1813
    .line 1814
    move-result v7

    .line 1815
    iget-object v9, v8, Le1/c;->s:Ljava/lang/Integer;

    .line 1816
    .line 1817
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    .line 1818
    .line 1819
    .line 1820
    move-result v9

    .line 1821
    iget-object v10, v8, Le1/c;->t:Ljava/lang/Integer;

    .line 1822
    .line 1823
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    .line 1824
    .line 1825
    .line 1826
    move-result v10

    .line 1827
    invoke-static {v6, v7, v9, v10}, Le1/k;->h(Ljava/lang/Long;III)Ljava/lang/Long;

    .line 1828
    .line 1829
    .line 1830
    move-result-object v6

    .line 1831
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 1832
    .line 1833
    .line 1834
    move-result-wide v6

    .line 1835
    invoke-virtual {v2, v4, v6, v7, v5}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    .line 1836
    .line 1837
    .line 1838
    :cond_3f
    invoke-virtual {v1, v8}, Le1/i;->a(Le1/c;)V

    invoke-static {v0, v8}, Lorg/suchacharmthing/rides/TimerNotifier;->onCardRead(Landroid/content/Context;Ljava/lang/Object;)V

    .line 1839
    .line 1840
    .line 1841
    new-instance v1, Landroid/content/Intent;

    .line 1842
    .line 1843
    const-class v2, Lorg/suchacharmthing/rides/CardActivity;

    .line 1844
    .line 1845
    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1846
    .line 1847
    .line 1848
    iget-object v2, v8, Le1/c;->a:Ljava/lang/String;

    .line 1849
    .line 1850
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1851
    .line 1852
    .line 1853
    invoke-static {v0, v1}, Lorg/suchacharmthing/rides/ReadingUi;->launchCard(Landroid/app/Activity;Landroid/content/Intent;)V

    .line 1854
    .line 1855
    .line 1856
    return-void
.end method
