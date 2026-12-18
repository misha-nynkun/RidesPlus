.class public final Le1/i;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "SourceFile"


# static fields
.field public static a:Le1/i;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x4

    .line 3
    const-string v2, "myDB"

    .line 4
    .line 5
    invoke-direct {p0, p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public static declared-synchronized d(Landroid/content/Context;)Le1/i;
    .locals 2

    .line 1
    const-class v0, Le1/i;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Le1/i;->a:Le1/i;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    new-instance v1, Le1/i;

    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-direct {v1, p0}, Le1/i;-><init>(Landroid/content/Context;)V

    .line 15
    .line 16
    .line 17
    sput-object v1, Le1/i;->a:Le1/i;

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :catchall_0
    move-exception p0

    .line 21
    goto :goto_1

    .line 22
    :cond_0
    :goto_0
    sget-object p0, Le1/i;->a:Le1/i;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    .line 24
    monitor-exit v0

    .line 25
    return-object p0

    .line 26
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 27
    throw p0
.end method


# virtual methods
.method public final a(Le1/c;)V
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    const-string v2, "cards"

    .line 4
    .line 5
    const-string v3, "DatabaseHelper"

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 8
    .line 9
    .line 10
    move-result-object v4

    .line 11
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 12
    .line 13
    .line 14
    :try_start_0
    new-instance v5, Landroid/content/ContentValues;

    .line 15
    .line 16
    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 17
    .line 18
    .line 19
    const-string v6, "type"

    .line 20
    .line 21
    iget-object v7, p1, Le1/c;->c:Ljava/lang/Integer;

    .line 22
    .line 23
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 24
    .line 25
    .line 26
    const-string v6, "number"

    .line 27
    .line 28
    iget-object v7, p1, Le1/c;->a:Ljava/lang/String;

    .line 29
    .line 30
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    const-string v6, "date"

    .line 34
    .line 35
    iget-object v7, p1, Le1/c;->b:Ljava/lang/Long;

    .line 36
    .line 37
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 38
    .line 39
    .line 40
    const-string v6, "name"

    .line 41
    .line 42
    iget-object v7, p1, Le1/c;->d:Ljava/lang/String;

    .line 43
    .line 44
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const-string v6, "resource"

    .line 48
    .line 49
    iget-object v7, p1, Le1/c;->e:Ljava/lang/Long;

    .line 50
    .line 51
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 52
    .line 53
    .line 54
    const-string v6, "troykaResource"

    .line 55
    .line 56
    iget-object v7, p1, Le1/c;->l:Ljava/lang/Long;

    .line 57
    .line 58
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 59
    .line 60
    .line 61
    const-string v6, "paymentDate"

    .line 62
    .line 63
    iget-object v7, p1, Le1/c;->j:Ljava/lang/Long;

    .line 64
    .line 65
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 66
    .line 67
    .line 68
    const-string v6, "paymentResource"

    .line 69
    .line 70
    iget-object v7, p1, Le1/c;->k:Ljava/lang/Long;

    .line 71
    .line 72
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 73
    .line 74
    .line 75
    const-string v6, "rideDate"

    .line 76
    .line 77
    iget-object v7, p1, Le1/c;->h:Ljava/lang/Long;

    .line 78
    .line 79
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 80
    .line 81
    .line 82
    const-string v6, "rideResource"

    .line 83
    .line 84
    iget-object v7, p1, Le1/c;->i:Ljava/lang/Long;

    .line 85
    .line 86
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 87
    .line 88
    .line 89
    const-string v6, "transferRide0Date"

    .line 90
    .line 91
    iget-object v7, p1, Le1/c;->m:Ljava/lang/Long;

    .line 92
    .line 93
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 94
    .line 95
    .line 96
    const-string v6, "transferRide1Date"

    .line 97
    .line 98
    iget-object v7, p1, Le1/c;->n:Ljava/lang/Long;

    .line 99
    .line 100
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 101
    .line 102
    .line 103
    const-string v6, "transferRide2Date"

    .line 104
    .line 105
    iget-object v7, p1, Le1/c;->o:Ljava/lang/Long;

    .line 106
    .line 107
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 108
    .line 109
    .line 110
    const-string v6, "transferCount"

    .line 111
    .line 112
    iget-object v7, p1, Le1/c;->p:Ljava/lang/Integer;

    .line 113
    .line 114
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 115
    .line 116
    .line 117
    const-string v6, "busCounter"

    .line 118
    .line 119
    iget-object v7, p1, Le1/c;->g:Ljava/lang/Integer;

    .line 120
    .line 121
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 122
    .line 123
    .line 124
    const-string v6, "metroCounter"

    .line 125
    .line 126
    iget-object v7, p1, Le1/c;->f:Ljava/lang/Integer;

    .line 127
    .line 128
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 129
    .line 130
    .line 131
    const-string v6, "bskReminderEnabled"

    .line 132
    .line 133
    iget-object v7, p1, Le1/c;->q:Ljava/lang/Integer;

    .line 134
    .line 135
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 136
    .line 137
    .line 138
    const-string v6, "bskDaysBefore"

    .line 139
    .line 140
    iget-object v7, p1, Le1/c;->r:Ljava/lang/Integer;

    .line 141
    .line 142
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 143
    .line 144
    .line 145
    const-string v6, "bskNotifyHour"

    .line 146
    .line 147
    iget-object v7, p1, Le1/c;->s:Ljava/lang/Integer;

    .line 148
    .line 149
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 150
    .line 151
    .line 152
    const-string v6, "bskNotifyMinute"

    .line 153
    .line 154
    iget-object v7, p1, Le1/c;->t:Ljava/lang/Integer;

    .line 155
    .line 156
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 157
    .line 158
    .line 159
    const-string v6, "bskHolderSurname"

    .line 160
    .line 161
    iget-object v7, p1, Le1/c;->u:Ljava/lang/String;

    .line 162
    .line 163
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    const-string v6, "bskHolderName"

    .line 167
    .line 168
    iget-object v7, p1, Le1/c;->v:Ljava/lang/String;

    .line 169
    .line 170
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    const-string v6, "bskStart"

    .line 174
    .line 175
    iget-object v7, p1, Le1/c;->w:Ljava/lang/Long;

    .line 176
    .line 177
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 178
    .line 179
    .line 180
    const-string v6, "bskEnd"

    .line 181
    .line 182
    iget-object v7, p1, Le1/c;->x:Ljava/lang/Long;

    .line 183
    .line 184
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 185
    .line 186
    .line 187
    const-string v6, "bskNextStart"

    .line 188
    .line 189
    iget-object v7, p1, Le1/c;->y:Ljava/lang/Long;

    .line 190
    .line 191
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 192
    .line 193
    .line 194
    const-string v6, "bskNextEnd"

    .line 195
    .line 196
    iget-object v7, p1, Le1/c;->z:Ljava/lang/Long;

    .line 197
    .line 198
    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 199
    .line 200
    .line 201
    const-string v6, "number= ?"

    .line 202
    .line 203
    iget-object v7, p1, Le1/c;->a:Ljava/lang/String;

    .line 204
    .line 205
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v7

    .line 209
    new-array v8, v1, [Ljava/lang/String;

    .line 210
    .line 211
    aput-object v7, v8, v0

    .line 212
    .line 213
    invoke-virtual {v4, v2, v5, v6, v8}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 214
    .line 215
    .line 216
    move-result v6

    .line 217
    if-ne v6, v1, :cond_3

    .line 218
    .line 219
    const-string v2, "SELECT id FROM cards WHERE number = ?"

    .line 220
    .line 221
    iget-object p1, p1, Le1/c;->a:Ljava/lang/String;

    .line 222
    .line 223
    new-array v1, v1, [Ljava/lang/String;

    .line 224
    .line 225
    aput-object p1, v1, v0

    .line 226
    .line 227
    invoke-virtual {v4, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 228
    .line 229
    .line 230
    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 231
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 232
    .line 233
    .line 234
    move-result v1

    .line 235
    if-eqz v1, :cond_0

    .line 236
    .line 237
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 238
    .line 239
    .line 240
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 241
    .line 242
    .line 243
    goto :goto_0

    .line 244
    :catchall_0
    move-exception v0

    .line 245
    goto :goto_2

    .line 246
    :cond_0
    :goto_0
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->isClosed()Z

    .line 247
    .line 248
    .line 249
    move-result v0

    .line 250
    if-nez v0, :cond_1

    .line 251
    .line 252
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 253
    .line 254
    .line 255
    goto :goto_1

    .line 256
    :catchall_1
    move-exception p1

    .line 257
    goto :goto_5

    .line 258
    :cond_1
    :goto_1
    const-string p1, "Card updated"

    .line 259
    .line 260
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    .line 262
    .line 263
    goto :goto_3

    .line 264
    :goto_2
    if-eqz p1, :cond_2

    .line 265
    .line 266
    invoke-interface {p1}, Landroid/database/Cursor;->isClosed()Z

    .line 267
    .line 268
    .line 269
    move-result v1

    .line 270
    if-nez v1, :cond_2

    .line 271
    .line 272
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 273
    .line 274
    .line 275
    :cond_2
    throw v0

    .line 276
    :cond_3
    const/4 p1, 0x0

    .line 277
    invoke-virtual {v4, v2, p1, v5}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 278
    .line 279
    .line 280
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    .line 281
    .line 282
    .line 283
    const-string p1, "Card inserted"

    .line 284
    .line 285
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 286
    .line 287
    .line 288
    :goto_3
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 289
    .line 290
    .line 291
    goto :goto_4

    .line 292
    :catch_0
    :try_start_3
    const-string p1, "Error while trying to add or update card"

    .line 293
    .line 294
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 295
    .line 296
    .line 297
    goto :goto_3

    .line 298
    :goto_4
    return-void

    .line 299
    :goto_5
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 300
    .line 301
    .line 302
    goto :goto_7

    .line 303
    :goto_6
    throw p1

    .line 304
    :goto_7
    goto :goto_6
.end method

.method public final b()Ljava/util/ArrayList;
    .locals 6

    .line 1
    const-string v0, "DatabaseHelper"

    .line 2
    .line 3
    new-instance v1, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    const/4 v3, 0x0

    .line 13
    const-string v4, "SELECT * FROM cards"

    .line 14
    .line 15
    invoke-virtual {v2, v4, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    if-eqz v3, :cond_1

    .line 24
    .line 25
    :cond_0
    new-instance v3, Le1/c;

    .line 26
    .line 27
    invoke-direct {v3}, Le1/c;-><init>()V

    .line 28
    .line 29
    .line 30
    const-string v4, "id"

    .line 31
    .line 32
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 33
    .line 34
    .line 35
    move-result v4

    .line 36
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 37
    .line 38
    .line 39
    const-string v4, "type"

    .line 40
    .line 41
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 42
    .line 43
    .line 44
    move-result v4

    .line 45
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 46
    .line 47
    .line 48
    move-result v4

    .line 49
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    iput-object v4, v3, Le1/c;->c:Ljava/lang/Integer;

    .line 54
    .line 55
    const-string v4, "number"

    .line 56
    .line 57
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 58
    .line 59
    .line 60
    move-result v4

    .line 61
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    iput-object v4, v3, Le1/c;->a:Ljava/lang/String;

    .line 66
    .line 67
    const-string v4, "date"

    .line 68
    .line 69
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 70
    .line 71
    .line 72
    move-result v4

    .line 73
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 74
    .line 75
    .line 76
    move-result-wide v4

    .line 77
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 78
    .line 79
    .line 80
    move-result-object v4

    .line 81
    iput-object v4, v3, Le1/c;->b:Ljava/lang/Long;

    .line 82
    .line 83
    const-string v4, "name"

    .line 84
    .line 85
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 86
    .line 87
    .line 88
    move-result v4

    .line 89
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v4

    .line 93
    iput-object v4, v3, Le1/c;->d:Ljava/lang/String;

    .line 94
    .line 95
    const-string v4, "resource"

    .line 96
    .line 97
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 98
    .line 99
    .line 100
    move-result v4

    .line 101
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 102
    .line 103
    .line 104
    move-result-wide v4

    .line 105
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 106
    .line 107
    .line 108
    move-result-object v4

    .line 109
    iput-object v4, v3, Le1/c;->e:Ljava/lang/Long;

    .line 110
    .line 111
    const-string v4, "troykaResource"

    .line 112
    .line 113
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 114
    .line 115
    .line 116
    move-result v4

    .line 117
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 118
    .line 119
    .line 120
    move-result-wide v4

    .line 121
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 122
    .line 123
    .line 124
    move-result-object v4

    .line 125
    iput-object v4, v3, Le1/c;->l:Ljava/lang/Long;

    .line 126
    .line 127
    const-string v4, "paymentDate"

    .line 128
    .line 129
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 130
    .line 131
    .line 132
    move-result v4

    .line 133
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 134
    .line 135
    .line 136
    move-result-wide v4

    .line 137
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 138
    .line 139
    .line 140
    move-result-object v4

    .line 141
    iput-object v4, v3, Le1/c;->j:Ljava/lang/Long;

    .line 142
    .line 143
    const-string v4, "paymentResource"

    .line 144
    .line 145
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 146
    .line 147
    .line 148
    move-result v4

    .line 149
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 150
    .line 151
    .line 152
    move-result-wide v4

    .line 153
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 154
    .line 155
    .line 156
    move-result-object v4

    .line 157
    iput-object v4, v3, Le1/c;->k:Ljava/lang/Long;

    .line 158
    .line 159
    const-string v4, "rideDate"

    .line 160
    .line 161
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 162
    .line 163
    .line 164
    move-result v4

    .line 165
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 166
    .line 167
    .line 168
    move-result-wide v4

    .line 169
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 170
    .line 171
    .line 172
    move-result-object v4

    .line 173
    iput-object v4, v3, Le1/c;->h:Ljava/lang/Long;

    .line 174
    .line 175
    const-string v4, "rideResource"

    .line 176
    .line 177
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 178
    .line 179
    .line 180
    move-result v4

    .line 181
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 182
    .line 183
    .line 184
    move-result-wide v4

    .line 185
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 186
    .line 187
    .line 188
    move-result-object v4

    .line 189
    iput-object v4, v3, Le1/c;->i:Ljava/lang/Long;

    .line 190
    .line 191
    const-string v4, "busCounter"

    .line 192
    .line 193
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 194
    .line 195
    .line 196
    move-result v4

    .line 197
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 198
    .line 199
    .line 200
    move-result v4

    .line 201
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 202
    .line 203
    .line 204
    move-result-object v4

    .line 205
    iput-object v4, v3, Le1/c;->g:Ljava/lang/Integer;

    .line 206
    .line 207
    const-string v4, "metroCounter"

    .line 208
    .line 209
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 210
    .line 211
    .line 212
    move-result v4

    .line 213
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 214
    .line 215
    .line 216
    move-result v4

    .line 217
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 218
    .line 219
    .line 220
    move-result-object v4

    .line 221
    iput-object v4, v3, Le1/c;->f:Ljava/lang/Integer;

    .line 222
    .line 223
    const-string v4, "transferRide0Date"

    .line 224
    .line 225
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 226
    .line 227
    .line 228
    move-result v4

    .line 229
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 230
    .line 231
    .line 232
    move-result-wide v4

    .line 233
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 234
    .line 235
    .line 236
    move-result-object v4

    .line 237
    iput-object v4, v3, Le1/c;->m:Ljava/lang/Long;

    .line 238
    .line 239
    const-string v4, "transferRide1Date"

    .line 240
    .line 241
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 242
    .line 243
    .line 244
    move-result v4

    .line 245
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 246
    .line 247
    .line 248
    move-result-wide v4

    .line 249
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 250
    .line 251
    .line 252
    move-result-object v4

    .line 253
    iput-object v4, v3, Le1/c;->n:Ljava/lang/Long;

    .line 254
    .line 255
    const-string v4, "transferRide2Date"

    .line 256
    .line 257
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 258
    .line 259
    .line 260
    move-result v4

    .line 261
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 262
    .line 263
    .line 264
    move-result-wide v4

    .line 265
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 266
    .line 267
    .line 268
    move-result-object v4

    .line 269
    iput-object v4, v3, Le1/c;->o:Ljava/lang/Long;

    .line 270
    .line 271
    const-string v4, "transferCount"

    .line 272
    .line 273
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 274
    .line 275
    .line 276
    move-result v4

    .line 277
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 278
    .line 279
    .line 280
    move-result v4

    .line 281
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 282
    .line 283
    .line 284
    move-result-object v4

    .line 285
    iput-object v4, v3, Le1/c;->p:Ljava/lang/Integer;

    .line 286
    .line 287
    const-string v4, "bskReminderEnabled"

    .line 288
    .line 289
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 290
    .line 291
    .line 292
    move-result v4

    .line 293
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 294
    .line 295
    .line 296
    move-result v4

    .line 297
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 298
    .line 299
    .line 300
    move-result-object v4

    .line 301
    iput-object v4, v3, Le1/c;->q:Ljava/lang/Integer;

    .line 302
    .line 303
    const-string v4, "bskDaysBefore"

    .line 304
    .line 305
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 306
    .line 307
    .line 308
    move-result v4

    .line 309
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 310
    .line 311
    .line 312
    move-result v4

    .line 313
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 314
    .line 315
    .line 316
    move-result-object v4

    .line 317
    iput-object v4, v3, Le1/c;->r:Ljava/lang/Integer;

    .line 318
    .line 319
    const-string v4, "bskNotifyHour"

    .line 320
    .line 321
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 322
    .line 323
    .line 324
    move-result v4

    .line 325
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 326
    .line 327
    .line 328
    move-result v4

    .line 329
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 330
    .line 331
    .line 332
    move-result-object v4

    .line 333
    iput-object v4, v3, Le1/c;->s:Ljava/lang/Integer;

    .line 334
    .line 335
    const-string v4, "bskNotifyMinute"

    .line 336
    .line 337
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 338
    .line 339
    .line 340
    move-result v4

    .line 341
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 342
    .line 343
    .line 344
    move-result v4

    .line 345
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 346
    .line 347
    .line 348
    move-result-object v4

    .line 349
    iput-object v4, v3, Le1/c;->t:Ljava/lang/Integer;

    .line 350
    .line 351
    const-string v4, "bskHolderSurname"

    .line 352
    .line 353
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 354
    .line 355
    .line 356
    move-result v4

    .line 357
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 358
    .line 359
    .line 360
    move-result-object v4

    .line 361
    iput-object v4, v3, Le1/c;->u:Ljava/lang/String;

    .line 362
    .line 363
    const-string v4, "bskHolderName"

    .line 364
    .line 365
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 366
    .line 367
    .line 368
    move-result v4

    .line 369
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 370
    .line 371
    .line 372
    move-result-object v4

    .line 373
    iput-object v4, v3, Le1/c;->v:Ljava/lang/String;

    .line 374
    .line 375
    const-string v4, "bskStart"

    .line 376
    .line 377
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 378
    .line 379
    .line 380
    move-result v4

    .line 381
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 382
    .line 383
    .line 384
    move-result-wide v4

    .line 385
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 386
    .line 387
    .line 388
    move-result-object v4

    .line 389
    iput-object v4, v3, Le1/c;->w:Ljava/lang/Long;

    .line 390
    .line 391
    const-string v4, "bskEnd"

    .line 392
    .line 393
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 394
    .line 395
    .line 396
    move-result v4

    .line 397
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 398
    .line 399
    .line 400
    move-result-wide v4

    .line 401
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 402
    .line 403
    .line 404
    move-result-object v4

    .line 405
    iput-object v4, v3, Le1/c;->x:Ljava/lang/Long;

    .line 406
    .line 407
    const-string v4, "bskNextStart"

    .line 408
    .line 409
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 410
    .line 411
    .line 412
    move-result v4

    .line 413
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 414
    .line 415
    .line 416
    move-result-wide v4

    .line 417
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 418
    .line 419
    .line 420
    move-result-object v4

    .line 421
    iput-object v4, v3, Le1/c;->y:Ljava/lang/Long;

    .line 422
    .line 423
    const-string v4, "bskNextEnd"

    .line 424
    .line 425
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 426
    .line 427
    .line 428
    move-result v4

    .line 429
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getLong(I)J

    .line 430
    .line 431
    .line 432
    move-result-wide v4

    .line 433
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 434
    .line 435
    .line 436
    move-result-object v4

    .line 437
    iput-object v4, v3, Le1/c;->z:Ljava/lang/Long;

    .line 438
    .line 439
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 440
    .line 441
    .line 442
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    .line 443
    .line 444
    .line 445
    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 446
    if-nez v3, :cond_0

    .line 447
    .line 448
    goto :goto_0

    .line 449
    :catchall_0
    move-exception v0

    .line 450
    goto :goto_3

    .line 451
    :cond_1
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->isClosed()Z

    .line 452
    .line 453
    .line 454
    move-result v3

    .line 455
    if-nez v3, :cond_2

    .line 456
    .line 457
    :goto_1
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 458
    .line 459
    .line 460
    goto :goto_2

    .line 461
    :catch_0
    :try_start_1
    const-string v3, "Error while trying to get cards from database"

    .line 462
    .line 463
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 464
    .line 465
    .line 466
    if-eqz v2, :cond_2

    .line 467
    .line 468
    invoke-interface {v2}, Landroid/database/Cursor;->isClosed()Z

    .line 469
    .line 470
    .line 471
    move-result v3

    .line 472
    if-nez v3, :cond_2

    .line 473
    .line 474
    goto :goto_1

    .line 475
    :cond_2
    :goto_2
    const-string v2, "Get all cards"

    .line 476
    .line 477
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    .line 479
    .line 480
    return-object v1

    .line 481
    :goto_3
    if-eqz v2, :cond_3

    .line 482
    .line 483
    invoke-interface {v2}, Landroid/database/Cursor;->isClosed()Z

    .line 484
    .line 485
    .line 486
    move-result v1

    .line 487
    if-nez v1, :cond_3

    .line 488
    .line 489
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 490
    .line 491
    .line 492
    :cond_3
    goto :goto_5

    .line 493
    :goto_4
    throw v0

    .line 494
    :goto_5
    goto :goto_4
.end method

.method public final c(Ljava/lang/String;)Le1/c;
    .locals 5

    .line 1
    const-string v0, "DatabaseHelper"

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    const-string v2, "SELECT * FROM cards WHERE number = ?"

    .line 8
    .line 9
    const/4 v3, 0x1

    .line 10
    new-array v3, v3, [Ljava/lang/String;

    .line 11
    .line 12
    const/4 v4, 0x0

    .line 13
    aput-object p1, v3, v4

    .line 14
    .line 15
    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    const/4 v1, 0x0

    .line 20
    :try_start_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    if-eqz v2, :cond_0

    .line 25
    .line 26
    new-instance v2, Le1/c;

    .line 27
    .line 28
    invoke-direct {v2}, Le1/c;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    .line 30
    .line 31
    :try_start_1
    const-string v1, "id"

    .line 32
    .line 33
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 38
    .line 39
    .line 40
    const-string v1, "type"

    .line 41
    .line 42
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    iput-object v1, v2, Le1/c;->c:Ljava/lang/Integer;

    .line 55
    .line 56
    const-string v1, "number"

    .line 57
    .line 58
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 59
    .line 60
    .line 61
    move-result v1

    .line 62
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    iput-object v1, v2, Le1/c;->a:Ljava/lang/String;

    .line 67
    .line 68
    const-string v1, "date"

    .line 69
    .line 70
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 75
    .line 76
    .line 77
    move-result-wide v3

    .line 78
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    iput-object v1, v2, Le1/c;->b:Ljava/lang/Long;

    .line 83
    .line 84
    const-string v1, "name"

    .line 85
    .line 86
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 87
    .line 88
    .line 89
    move-result v1

    .line 90
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    iput-object v1, v2, Le1/c;->d:Ljava/lang/String;

    .line 95
    .line 96
    const-string v1, "resource"

    .line 97
    .line 98
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 99
    .line 100
    .line 101
    move-result v1

    .line 102
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 103
    .line 104
    .line 105
    move-result-wide v3

    .line 106
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 107
    .line 108
    .line 109
    move-result-object v1

    .line 110
    iput-object v1, v2, Le1/c;->e:Ljava/lang/Long;

    .line 111
    .line 112
    const-string v1, "troykaResource"

    .line 113
    .line 114
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 115
    .line 116
    .line 117
    move-result v1

    .line 118
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 119
    .line 120
    .line 121
    move-result-wide v3

    .line 122
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    iput-object v1, v2, Le1/c;->l:Ljava/lang/Long;

    .line 127
    .line 128
    const-string v1, "paymentDate"

    .line 129
    .line 130
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 131
    .line 132
    .line 133
    move-result v1

    .line 134
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 135
    .line 136
    .line 137
    move-result-wide v3

    .line 138
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 139
    .line 140
    .line 141
    move-result-object v1

    .line 142
    iput-object v1, v2, Le1/c;->j:Ljava/lang/Long;

    .line 143
    .line 144
    const-string v1, "paymentResource"

    .line 145
    .line 146
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 147
    .line 148
    .line 149
    move-result v1

    .line 150
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 151
    .line 152
    .line 153
    move-result-wide v3

    .line 154
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 155
    .line 156
    .line 157
    move-result-object v1

    .line 158
    iput-object v1, v2, Le1/c;->k:Ljava/lang/Long;

    .line 159
    .line 160
    const-string v1, "rideDate"

    .line 161
    .line 162
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 163
    .line 164
    .line 165
    move-result v1

    .line 166
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 167
    .line 168
    .line 169
    move-result-wide v3

    .line 170
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 171
    .line 172
    .line 173
    move-result-object v1

    .line 174
    iput-object v1, v2, Le1/c;->h:Ljava/lang/Long;

    .line 175
    .line 176
    const-string v1, "rideResource"

    .line 177
    .line 178
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 179
    .line 180
    .line 181
    move-result v1

    .line 182
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 183
    .line 184
    .line 185
    move-result-wide v3

    .line 186
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 187
    .line 188
    .line 189
    move-result-object v1

    .line 190
    iput-object v1, v2, Le1/c;->i:Ljava/lang/Long;

    .line 191
    .line 192
    const-string v1, "busCounter"

    .line 193
    .line 194
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 195
    .line 196
    .line 197
    move-result v1

    .line 198
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 199
    .line 200
    .line 201
    move-result v1

    .line 202
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 203
    .line 204
    .line 205
    move-result-object v1

    .line 206
    iput-object v1, v2, Le1/c;->g:Ljava/lang/Integer;

    .line 207
    .line 208
    const-string v1, "metroCounter"

    .line 209
    .line 210
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 211
    .line 212
    .line 213
    move-result v1

    .line 214
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 215
    .line 216
    .line 217
    move-result v1

    .line 218
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 219
    .line 220
    .line 221
    move-result-object v1

    .line 222
    iput-object v1, v2, Le1/c;->f:Ljava/lang/Integer;

    .line 223
    .line 224
    const-string v1, "transferRide0Date"

    .line 225
    .line 226
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 227
    .line 228
    .line 229
    move-result v1

    .line 230
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 231
    .line 232
    .line 233
    move-result-wide v3

    .line 234
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 235
    .line 236
    .line 237
    move-result-object v1

    .line 238
    iput-object v1, v2, Le1/c;->m:Ljava/lang/Long;

    .line 239
    .line 240
    const-string v1, "transferRide1Date"

    .line 241
    .line 242
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 243
    .line 244
    .line 245
    move-result v1

    .line 246
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 247
    .line 248
    .line 249
    move-result-wide v3

    .line 250
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 251
    .line 252
    .line 253
    move-result-object v1

    .line 254
    iput-object v1, v2, Le1/c;->n:Ljava/lang/Long;

    .line 255
    .line 256
    const-string v1, "transferRide2Date"

    .line 257
    .line 258
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 259
    .line 260
    .line 261
    move-result v1

    .line 262
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 263
    .line 264
    .line 265
    move-result-wide v3

    .line 266
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 267
    .line 268
    .line 269
    move-result-object v1

    .line 270
    iput-object v1, v2, Le1/c;->o:Ljava/lang/Long;

    .line 271
    .line 272
    const-string v1, "transferCount"

    .line 273
    .line 274
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 275
    .line 276
    .line 277
    move-result v1

    .line 278
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 279
    .line 280
    .line 281
    move-result v1

    .line 282
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 283
    .line 284
    .line 285
    move-result-object v1

    .line 286
    iput-object v1, v2, Le1/c;->p:Ljava/lang/Integer;

    .line 287
    .line 288
    const-string v1, "bskReminderEnabled"

    .line 289
    .line 290
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 291
    .line 292
    .line 293
    move-result v1

    .line 294
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 295
    .line 296
    .line 297
    move-result v1

    .line 298
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 299
    .line 300
    .line 301
    move-result-object v1

    .line 302
    iput-object v1, v2, Le1/c;->q:Ljava/lang/Integer;

    .line 303
    .line 304
    const-string v1, "bskDaysBefore"

    .line 305
    .line 306
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 307
    .line 308
    .line 309
    move-result v1

    .line 310
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 311
    .line 312
    .line 313
    move-result v1

    .line 314
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 315
    .line 316
    .line 317
    move-result-object v1

    .line 318
    iput-object v1, v2, Le1/c;->r:Ljava/lang/Integer;

    .line 319
    .line 320
    const-string v1, "bskNotifyHour"

    .line 321
    .line 322
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 323
    .line 324
    .line 325
    move-result v1

    .line 326
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 327
    .line 328
    .line 329
    move-result v1

    .line 330
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 331
    .line 332
    .line 333
    move-result-object v1

    .line 334
    iput-object v1, v2, Le1/c;->s:Ljava/lang/Integer;

    .line 335
    .line 336
    const-string v1, "bskNotifyMinute"

    .line 337
    .line 338
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 339
    .line 340
    .line 341
    move-result v1

    .line 342
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 343
    .line 344
    .line 345
    move-result v1

    .line 346
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 347
    .line 348
    .line 349
    move-result-object v1

    .line 350
    iput-object v1, v2, Le1/c;->t:Ljava/lang/Integer;

    .line 351
    .line 352
    const-string v1, "bskHolderSurname"

    .line 353
    .line 354
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 355
    .line 356
    .line 357
    move-result v1

    .line 358
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 359
    .line 360
    .line 361
    move-result-object v1

    .line 362
    iput-object v1, v2, Le1/c;->u:Ljava/lang/String;

    .line 363
    .line 364
    const-string v1, "bskHolderName"

    .line 365
    .line 366
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 367
    .line 368
    .line 369
    move-result v1

    .line 370
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 371
    .line 372
    .line 373
    move-result-object v1

    .line 374
    iput-object v1, v2, Le1/c;->v:Ljava/lang/String;

    .line 375
    .line 376
    const-string v1, "bskStart"

    .line 377
    .line 378
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 379
    .line 380
    .line 381
    move-result v1

    .line 382
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 383
    .line 384
    .line 385
    move-result-wide v3

    .line 386
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 387
    .line 388
    .line 389
    move-result-object v1

    .line 390
    iput-object v1, v2, Le1/c;->w:Ljava/lang/Long;

    .line 391
    .line 392
    const-string v1, "bskEnd"

    .line 393
    .line 394
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 395
    .line 396
    .line 397
    move-result v1

    .line 398
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 399
    .line 400
    .line 401
    move-result-wide v3

    .line 402
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 403
    .line 404
    .line 405
    move-result-object v1

    .line 406
    iput-object v1, v2, Le1/c;->x:Ljava/lang/Long;

    .line 407
    .line 408
    const-string v1, "bskNextStart"

    .line 409
    .line 410
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 411
    .line 412
    .line 413
    move-result v1

    .line 414
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 415
    .line 416
    .line 417
    move-result-wide v3

    .line 418
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 419
    .line 420
    .line 421
    move-result-object v1

    .line 422
    iput-object v1, v2, Le1/c;->y:Ljava/lang/Long;

    .line 423
    .line 424
    const-string v1, "bskNextEnd"

    .line 425
    .line 426
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 427
    .line 428
    .line 429
    move-result v1

    .line 430
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 431
    .line 432
    .line 433
    move-result-wide v3

    .line 434
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 435
    .line 436
    .line 437
    move-result-object v1

    .line 438
    iput-object v1, v2, Le1/c;->z:Ljava/lang/Long;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 439
    .line 440
    move-object v1, v2

    .line 441
    goto :goto_0

    .line 442
    :catchall_0
    move-exception v0

    .line 443
    goto :goto_4

    .line 444
    :catch_0
    move-object v1, v2

    .line 445
    goto :goto_2

    .line 446
    :cond_0
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->isClosed()Z

    .line 447
    .line 448
    .line 449
    move-result v2

    .line 450
    if-nez v2, :cond_1

    .line 451
    .line 452
    :goto_1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 453
    .line 454
    .line 455
    goto :goto_3

    .line 456
    :catch_1
    :goto_2
    :try_start_2
    const-string v2, "Error while trying to get cards from database"

    .line 457
    .line 458
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 459
    .line 460
    .line 461
    if-eqz p1, :cond_1

    .line 462
    .line 463
    invoke-interface {p1}, Landroid/database/Cursor;->isClosed()Z

    .line 464
    .line 465
    .line 466
    move-result v2

    .line 467
    if-nez v2, :cond_1

    .line 468
    .line 469
    goto :goto_1

    .line 470
    :cond_1
    :goto_3
    const-string p1, "Get all cards"

    .line 471
    .line 472
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    .line 474
    .line 475
    return-object v1

    .line 476
    :goto_4
    if-eqz p1, :cond_2

    .line 477
    .line 478
    invoke-interface {p1}, Landroid/database/Cursor;->isClosed()Z

    .line 479
    .line 480
    .line 481
    move-result v1

    .line 482
    if-nez v1, :cond_2

    .line 483
    .line 484
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 485
    .line 486
    .line 487
    :cond_2
    goto :goto_6

    .line 488
    :goto_5
    throw v0

    .line 489
    :goto_6
    goto :goto_5
.end method

.method public final onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 1
    const-string v0, "CREATE TABLE cards(id INTEGER PRIMARY KEY,date INTEGER, number TEXT, type INTEGER, name TEXT, resource INTEGER, metroCounter INTEGER, busCounter INTEGER, rideDate INTEGER, rideResource INTEGER, paymentDate INTEGER, paymentResource INTEGER, troykaResource INTEGER, transferRide0Date INTEGER, transferRide1Date INTEGER, transferRide2Date INTEGER, transferCount INTEGER, bskReminderEnabled INTEGER, bskDaysBefore INTEGER, bskNotifyHour INTEGER, bskNotifyMinute INTEGER, bskHolderSurname TEXT, bskHolderName TEXT, bskStart INTEGER, bskEnd INTEGER, bskNextStart INTEGER, bskNextEnd INTEGER )"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 27

    .line 1
    move-object/from16 v9, p1

    .line 2
    .line 3
    move/from16 v0, p2

    .line 4
    .line 5
    move/from16 v1, p3

    .line 6
    .line 7
    if-eq v0, v1, :cond_e

    .line 8
    .line 9
    const/4 v10, 0x4

    .line 10
    const/4 v11, 0x2

    .line 11
    const/4 v12, 0x1

    .line 12
    const/4 v13, 0x3

    .line 13
    if-eq v0, v12, :cond_3

    .line 14
    .line 15
    if-eq v0, v11, :cond_0

    .line 16
    .line 17
    if-eq v0, v13, :cond_1

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const-string v0, "ALTER TABLE cards ADD COLUMN bskStart INTEGER DEFAULT 0"

    .line 21
    .line 22
    invoke-virtual {v9, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    const-string v0, "ALTER TABLE cards ADD COLUMN bskEnd INTEGER DEFAULT 0"

    .line 26
    .line 27
    invoke-virtual {v9, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    const-string v0, "UPDATE cards SET bskEnd = resource"

    .line 31
    .line 32
    invoke-virtual {v9, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    const-string v0, "ALTER TABLE cards ADD COLUMN bskNextStart INTEGER DEFAULT 0"

    .line 36
    .line 37
    invoke-virtual {v9, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    const-string v0, "ALTER TABLE cards ADD COLUMN bskNextEnd INTEGER DEFAULT 0"

    .line 41
    .line 42
    invoke-virtual {v9, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    if-ne v1, v13, :cond_1

    .line 46
    .line 47
    goto/16 :goto_11

    .line 48
    .line 49
    :cond_1
    const-string v0, "ALTER TABLE cards ADD COLUMN transferRide0Date INTEGER DEFAULT 0"

    .line 50
    .line 51
    invoke-virtual {v9, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    const-string v0, "ALTER TABLE cards ADD COLUMN transferRide1Date INTEGER DEFAULT 0"

    .line 55
    .line 56
    invoke-virtual {v9, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    const-string v0, "ALTER TABLE cards ADD COLUMN transferRide2Date INTEGER DEFAULT 0"

    .line 60
    .line 61
    invoke-virtual {v9, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    const-string v0, "ALTER TABLE cards ADD COLUMN transferCount INTEGER DEFAULT 0"

    .line 65
    .line 66
    invoke-virtual {v9, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    if-ne v1, v10, :cond_2

    .line 70
    .line 71
    goto/16 :goto_11

    .line 72
    .line 73
    :cond_2
    :goto_0
    const-string v0, "DROP TABLE IF EXISTS cards"

    .line 74
    .line 75
    invoke-virtual {v9, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    const-string v0, "CREATE TABLE cards(id INTEGER PRIMARY KEY,date INTEGER, number TEXT, type INTEGER, name TEXT, resource INTEGER, metroCounter INTEGER, busCounter INTEGER, rideDate INTEGER, rideResource INTEGER, paymentDate INTEGER, paymentResource INTEGER, troykaResource INTEGER, transferRide0Date INTEGER, transferRide1Date INTEGER, transferRide2Date INTEGER, transferCount INTEGER, bskReminderEnabled INTEGER, bskDaysBefore INTEGER, bskNotifyHour INTEGER, bskNotifyMinute INTEGER, bskHolderSurname TEXT, bskHolderName TEXT, bskStart INTEGER, bskEnd INTEGER, bskNextStart INTEGER, bskNextEnd INTEGER )"

    .line 79
    .line 80
    invoke-virtual {v9, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    goto/16 :goto_11

    .line 84
    .line 85
    :cond_3
    invoke-virtual/range {p0 .. p1}, Le1/i;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 86
    .line 87
    .line 88
    new-instance v0, Ljava/util/ArrayList;

    .line 89
    .line 90
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 91
    .line 92
    .line 93
    const/4 v5, 0x0

    .line 94
    const/4 v6, 0x0

    .line 95
    const-string v2, "mytable"

    .line 96
    .line 97
    const/4 v3, 0x0

    .line 98
    const/4 v4, 0x0

    .line 99
    const/4 v7, 0x0

    .line 100
    const/4 v8, 0x0

    .line 101
    move-object/from16 v1, p1

    .line 102
    .line 103
    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 108
    .line 109
    .line 110
    move-result v1

    .line 111
    if-eqz v1, :cond_d

    .line 112
    .line 113
    :goto_1
    const-wide/16 v1, 0x0

    .line 114
    .line 115
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 116
    .line 117
    .line 118
    move-result-object v1

    .line 119
    const/4 v2, 0x0

    .line 120
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 121
    .line 122
    .line 123
    move-result-object v3

    .line 124
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 125
    .line 126
    .line 127
    move-result-object v4

    .line 128
    const/16 v5, 0xc

    .line 129
    .line 130
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 131
    .line 132
    .line 133
    move-result-object v5

    .line 134
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 135
    .line 136
    .line 137
    move-result-object v6

    .line 138
    const-string v7, "name"

    .line 139
    .line 140
    invoke-interface {v0, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 141
    .line 142
    .line 143
    move-result v8

    .line 144
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object v8

    .line 148
    const-string v14, "number"

    .line 149
    .line 150
    invoke-interface {v0, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 151
    .line 152
    .line 153
    move-result v15

    .line 154
    invoke-interface {v0, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v15

    .line 158
    const-string v13, "date"

    .line 159
    .line 160
    invoke-interface {v0, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 161
    .line 162
    .line 163
    move-result v11

    .line 164
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v11

    .line 168
    if-eqz v11, :cond_4

    .line 169
    .line 170
    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 171
    .line 172
    .line 173
    move-result-wide v17

    .line 174
    const-wide/16 v19, 0x3e8

    .line 175
    .line 176
    mul-long v17, v17, v19

    .line 177
    .line 178
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 179
    .line 180
    .line 181
    move-result-object v11

    .line 182
    goto :goto_2

    .line 183
    :cond_4
    move-object v11, v1

    .line 184
    :goto_2
    const-string v12, "dump"

    .line 185
    .line 186
    invoke-interface {v0, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 187
    .line 188
    .line 189
    move-result v12

    .line 190
    invoke-interface {v0, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object v12

    .line 194
    invoke-static {v12, v10, v2, v2, v10}, Le1/k;->k(Ljava/lang/String;IIII)[B

    .line 195
    .line 196
    .line 197
    move-result-object v18

    .line 198
    const-wide/16 v19, 0x64

    .line 199
    .line 200
    if-eqz v18, :cond_5

    .line 201
    .line 202
    invoke-static/range {v18 .. v18}, Le1/k;->a([B)J

    .line 203
    .line 204
    .line 205
    move-result-wide v21

    .line 206
    div-long v21, v21, v19

    .line 207
    .line 208
    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 209
    .line 210
    .line 211
    move-result-object v18

    .line 212
    move-object/from16 v23, v18

    .line 213
    .line 214
    goto :goto_3

    .line 215
    :cond_5
    move-object/from16 v23, v1

    .line 216
    .line 217
    :goto_3
    const/4 v10, 0x5

    .line 218
    move-object/from16 p3, v0

    .line 219
    .line 220
    const/4 v0, 0x1

    .line 221
    const/4 v2, 0x2

    .line 222
    invoke-static {v12, v10, v0, v0, v2}, Le1/k;->k(Ljava/lang/String;IIII)[B

    .line 223
    .line 224
    .line 225
    move-result-object v17

    .line 226
    move-object v2, v1

    .line 227
    if-eqz v17, :cond_6

    .line 228
    .line 229
    invoke-static/range {v17 .. v17}, Le1/k;->a([B)J

    .line 230
    .line 231
    .line 232
    move-result-wide v0

    .line 233
    long-to-int v1, v0

    .line 234
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 235
    .line 236
    .line 237
    move-result-object v0

    .line 238
    :goto_4
    const/4 v1, 0x1

    .line 239
    const/4 v9, 0x0

    .line 240
    goto :goto_5

    .line 241
    :cond_6
    move-object v0, v3

    .line 242
    goto :goto_4

    .line 243
    :goto_5
    invoke-static {v12, v10, v1, v9, v1}, Le1/k;->k(Ljava/lang/String;IIII)[B

    .line 244
    .line 245
    .line 246
    move-result-object v17

    .line 247
    move-object v9, v2

    .line 248
    if-eqz v17, :cond_7

    .line 249
    .line 250
    invoke-static/range {v17 .. v17}, Le1/k;->a([B)J

    .line 251
    .line 252
    .line 253
    move-result-wide v1

    .line 254
    long-to-int v2, v1

    .line 255
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 256
    .line 257
    .line 258
    move-result-object v1

    .line 259
    :goto_6
    move-object/from16 v16, v5

    .line 260
    .line 261
    const/4 v2, 0x4

    .line 262
    const/4 v5, 0x2

    .line 263
    goto :goto_7

    .line 264
    :cond_7
    move-object v1, v3

    .line 265
    goto :goto_6

    .line 266
    :goto_7
    invoke-static {v12, v2, v5, v5, v10}, Le1/k;->k(Ljava/lang/String;IIII)[B

    .line 267
    .line 268
    .line 269
    move-result-object v17

    .line 270
    if-eqz v17, :cond_8

    .line 271
    .line 272
    invoke-static/range {v17 .. v17}, Le1/k;->m([B)Ljava/lang/Long;

    .line 273
    .line 274
    .line 275
    move-result-object v17

    .line 276
    move-object/from16 v24, v17

    .line 277
    .line 278
    goto :goto_8

    .line 279
    :cond_8
    move-object/from16 v24, v9

    .line 280
    .line 281
    :goto_8
    const/16 v10, 0x8

    .line 282
    .line 283
    move-object/from16 v18, v4

    .line 284
    .line 285
    const/16 v4, 0xb

    .line 286
    .line 287
    invoke-static {v12, v2, v5, v10, v4}, Le1/k;->k(Ljava/lang/String;IIII)[B

    .line 288
    .line 289
    .line 290
    move-result-object v4

    .line 291
    if-eqz v4, :cond_9

    .line 292
    .line 293
    invoke-static {v4}, Le1/k;->a([B)J

    .line 294
    .line 295
    .line 296
    move-result-wide v25

    .line 297
    div-long v25, v25, v19

    .line 298
    .line 299
    invoke-static/range {v25 .. v26}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 300
    .line 301
    .line 302
    move-result-object v4

    .line 303
    :goto_9
    const/4 v2, 0x3

    .line 304
    const/4 v5, 0x0

    .line 305
    const/4 v10, 0x5

    .line 306
    goto :goto_a

    .line 307
    :cond_9
    move-object v4, v9

    .line 308
    goto :goto_9

    .line 309
    :goto_a
    invoke-static {v12, v10, v5, v5, v2}, Le1/k;->k(Ljava/lang/String;IIII)[B

    .line 310
    .line 311
    .line 312
    move-result-object v22

    .line 313
    if-eqz v22, :cond_a

    .line 314
    .line 315
    invoke-static/range {v22 .. v22}, Le1/k;->m([B)Ljava/lang/Long;

    .line 316
    .line 317
    .line 318
    move-result-object v22

    .line 319
    move-object/from16 v25, v1

    .line 320
    .line 321
    move-object/from16 v2, v22

    .line 322
    .line 323
    goto :goto_b

    .line 324
    :cond_a
    move-object/from16 v25, v1

    .line 325
    .line 326
    move-object v2, v9

    .line 327
    :goto_b
    const/4 v1, 0x6

    .line 328
    move-object/from16 v26, v0

    .line 329
    .line 330
    const/16 v0, 0x8

    .line 331
    .line 332
    invoke-static {v12, v10, v5, v1, v0}, Le1/k;->k(Ljava/lang/String;IIII)[B

    .line 333
    .line 334
    .line 335
    move-result-object v0

    .line 336
    if-eqz v0, :cond_b

    .line 337
    .line 338
    invoke-static {v0}, Le1/k;->a([B)J

    .line 339
    .line 340
    .line 341
    move-result-wide v0

    .line 342
    div-long v0, v0, v19

    .line 343
    .line 344
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 345
    .line 346
    .line 347
    move-result-object v0

    .line 348
    goto :goto_c

    .line 349
    :cond_b
    move-object v0, v9

    .line 350
    :goto_c
    invoke-virtual/range {p1 .. p1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 351
    .line 352
    .line 353
    :try_start_0
    new-instance v1, Landroid/content/ContentValues;

    .line 354
    .line 355
    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 356
    .line 357
    .line 358
    const-string v5, "type"

    .line 359
    .line 360
    invoke-virtual {v1, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 361
    .line 362
    .line 363
    invoke-virtual {v1, v14, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 364
    .line 365
    .line 366
    invoke-virtual {v1, v13, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 367
    .line 368
    .line 369
    invoke-virtual {v1, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    .line 371
    .line 372
    const-string v5, "resource"

    .line 373
    .line 374
    move-object/from16 v6, v23

    .line 375
    .line 376
    invoke-virtual {v1, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 377
    .line 378
    .line 379
    const-string v5, "troykaResource"

    .line 380
    .line 381
    invoke-virtual {v1, v5, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 382
    .line 383
    .line 384
    const-string v5, "paymentDate"

    .line 385
    .line 386
    move-object/from16 v6, v24

    .line 387
    .line 388
    invoke-virtual {v1, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 389
    .line 390
    .line 391
    const-string v5, "paymentResource"

    .line 392
    .line 393
    invoke-virtual {v1, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 394
    .line 395
    .line 396
    const-string v4, "rideDate"

    .line 397
    .line 398
    invoke-virtual {v1, v4, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 399
    .line 400
    .line 401
    const-string v2, "rideResource"

    .line 402
    .line 403
    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 404
    .line 405
    .line 406
    const-string v0, "transferRide0Date"

    .line 407
    .line 408
    invoke-virtual {v1, v0, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 409
    .line 410
    .line 411
    const-string v0, "transferRide1Date"

    .line 412
    .line 413
    invoke-virtual {v1, v0, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 414
    .line 415
    .line 416
    const-string v0, "transferRide2Date"

    .line 417
    .line 418
    invoke-virtual {v1, v0, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 419
    .line 420
    .line 421
    const-string v0, "transferCount"

    .line 422
    .line 423
    invoke-virtual {v1, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 424
    .line 425
    .line 426
    const-string v0, "busCounter"

    .line 427
    .line 428
    move-object/from16 v2, v26

    .line 429
    .line 430
    invoke-virtual {v1, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 431
    .line 432
    .line 433
    const-string v0, "metroCounter"

    .line 434
    .line 435
    move-object/from16 v2, v25

    .line 436
    .line 437
    invoke-virtual {v1, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 438
    .line 439
    .line 440
    const-string v0, "bskReminderEnabled"

    .line 441
    .line 442
    invoke-virtual {v1, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 443
    .line 444
    .line 445
    const-string v0, "bskDaysBefore"

    .line 446
    .line 447
    move-object/from16 v2, v18

    .line 448
    .line 449
    invoke-virtual {v1, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 450
    .line 451
    .line 452
    const-string v0, "bskNotifyHour"

    .line 453
    .line 454
    move-object/from16 v2, v16

    .line 455
    .line 456
    invoke-virtual {v1, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 457
    .line 458
    .line 459
    const-string v0, "bskNotifyMinute"

    .line 460
    .line 461
    invoke-virtual {v1, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 462
    .line 463
    .line 464
    const-string v0, "bskHolderSurname"

    .line 465
    .line 466
    const/4 v2, 0x0

    .line 467
    invoke-virtual {v1, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    .line 469
    .line 470
    const-string v0, "bskHolderName"

    .line 471
    .line 472
    invoke-virtual {v1, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 473
    .line 474
    .line 475
    const-string v0, "bskStart"

    .line 476
    .line 477
    invoke-virtual {v1, v0, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 478
    .line 479
    .line 480
    const-string v0, "bskEnd"

    .line 481
    .line 482
    invoke-virtual {v1, v0, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 483
    .line 484
    .line 485
    const-string v0, "bskNextStart"

    .line 486
    .line 487
    invoke-virtual {v1, v0, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 488
    .line 489
    .line 490
    const-string v0, "bskNextEnd"

    .line 491
    .line 492
    invoke-virtual {v1, v0, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 493
    .line 494
    .line 495
    const-string v0, "cards"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 496
    .line 497
    move-object/from16 v3, p1

    .line 498
    .line 499
    :try_start_1
    invoke-virtual {v3, v0, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 500
    .line 501
    .line 502
    invoke-virtual/range {p1 .. p1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 503
    .line 504
    .line 505
    :goto_d
    invoke-virtual/range {p1 .. p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 506
    .line 507
    .line 508
    goto :goto_e

    .line 509
    :catchall_0
    move-exception v0

    .line 510
    goto :goto_f

    .line 511
    :catchall_1
    move-exception v0

    .line 512
    move-object/from16 v3, p1

    .line 513
    .line 514
    goto :goto_f

    .line 515
    :catch_0
    move-object/from16 v3, p1

    .line 516
    .line 517
    :catch_1
    :try_start_2
    const-string v0, "DatabaseHelper"

    .line 518
    .line 519
    const-string v1, "Error while trying to add card"

    .line 520
    .line 521
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 522
    .line 523
    .line 524
    goto :goto_d

    .line 525
    :goto_e
    invoke-interface/range {p3 .. p3}, Landroid/database/Cursor;->moveToNext()Z

    .line 526
    .line 527
    .line 528
    move-result v0

    .line 529
    if-nez v0, :cond_c

    .line 530
    .line 531
    goto :goto_10

    .line 532
    :cond_c
    move-object/from16 v0, p3

    .line 533
    .line 534
    move-object v9, v3

    .line 535
    const/4 v10, 0x4

    .line 536
    const/4 v11, 0x2

    .line 537
    const/4 v12, 0x1

    .line 538
    const/4 v13, 0x3

    .line 539
    goto/16 :goto_1

    .line 540
    .line 541
    :goto_f
    invoke-virtual/range {p1 .. p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 542
    .line 543
    .line 544
    throw v0

    .line 545
    :cond_d
    move-object/from16 p3, v0

    .line 546
    .line 547
    move-object v3, v9

    .line 548
    :goto_10
    invoke-interface/range {p3 .. p3}, Landroid/database/Cursor;->close()V

    .line 549
    .line 550
    .line 551
    const-string v0, "DROP TABLE IF EXISTS mytable"

    .line 552
    .line 553
    invoke-virtual {v3, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 554
    .line 555
    .line 556
    :cond_e
    :goto_11
    return-void
.end method
