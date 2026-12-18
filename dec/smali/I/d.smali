.class public abstract LI/d;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LI/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, LI/b;

    .line 2
    .line 3
    invoke-direct {v0}, LI/b;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, LI/d;->a:LI/b;

    .line 7
    .line 8
    return-void
.end method

.method public static a(Landroid/content/Context;LI/e;)LI/j;
    .locals 25

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    const-string v1, "result_code"

    .line 4
    .line 5
    const-string v2, "font_italic"

    .line 6
    .line 7
    const-string v3, "font_weight"

    .line 8
    .line 9
    const-string v4, "font_ttc_index"

    .line 10
    .line 11
    const-string v5, "file_id"

    .line 12
    .line 13
    const-string v6, "_id"

    .line 14
    .line 15
    const/4 v7, 0x0

    .line 16
    const/4 v8, 0x1

    .line 17
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 18
    .line 19
    .line 20
    move-result-object v9

    .line 21
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 22
    .line 23
    .line 24
    move-result-object v10

    .line 25
    iget-object v11, v0, LI/e;->a:Ljava/lang/String;

    .line 26
    .line 27
    invoke-virtual {v9, v11, v7}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    .line 28
    .line 29
    .line 30
    move-result-object v12

    .line 31
    if-eqz v12, :cond_12

    .line 32
    .line 33
    iget-object v13, v12, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    .line 34
    .line 35
    iget-object v14, v0, LI/e;->b:Ljava/lang/String;

    .line 36
    .line 37
    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v13

    .line 41
    if-eqz v13, :cond_11

    .line 42
    .line 43
    iget-object v11, v12, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    .line 44
    .line 45
    const/16 v13, 0x40

    .line 46
    .line 47
    invoke-virtual {v9, v11, v13}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 48
    .line 49
    .line 50
    move-result-object v9

    .line 51
    iget-object v9, v9, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    .line 52
    .line 53
    new-instance v11, Ljava/util/ArrayList;

    .line 54
    .line 55
    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 56
    .line 57
    .line 58
    array-length v13, v9

    .line 59
    const/4 v14, 0x0

    .line 60
    :goto_0
    if-ge v14, v13, :cond_0

    .line 61
    .line 62
    aget-object v15, v9, v14

    .line 63
    .line 64
    invoke-virtual {v15}, Landroid/content/pm/Signature;->toByteArray()[B

    .line 65
    .line 66
    .line 67
    move-result-object v15

    .line 68
    invoke-virtual {v11, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    add-int/2addr v14, v8

    .line 72
    goto :goto_0

    .line 73
    :cond_0
    sget-object v9, LI/d;->a:LI/b;

    .line 74
    .line 75
    invoke-static {v11, v9}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 76
    .line 77
    .line 78
    iget-object v13, v0, LI/e;->d:Ljava/util/List;

    .line 79
    .line 80
    if-eqz v13, :cond_1

    .line 81
    .line 82
    goto :goto_1

    .line 83
    :cond_1
    invoke-static {v10, v7}, LC/b;->l(Landroid/content/res/Resources;I)Ljava/util/List;

    .line 84
    .line 85
    .line 86
    move-result-object v13

    .line 87
    :goto_1
    const/4 v10, 0x0

    .line 88
    :goto_2
    invoke-interface {v13}, Ljava/util/List;->size()I

    .line 89
    .line 90
    .line 91
    move-result v14

    .line 92
    if-ge v10, v14, :cond_4

    .line 93
    .line 94
    new-instance v14, Ljava/util/ArrayList;

    .line 95
    .line 96
    invoke-interface {v13, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v16

    .line 100
    move-object/from16 v7, v16

    .line 101
    .line 102
    check-cast v7, Ljava/util/Collection;

    .line 103
    .line 104
    invoke-direct {v14, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 105
    .line 106
    .line 107
    invoke-static {v14, v9}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 111
    .line 112
    .line 113
    move-result v7

    .line 114
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    .line 115
    .line 116
    .line 117
    move-result v15

    .line 118
    if-eq v7, v15, :cond_2

    .line 119
    .line 120
    goto :goto_4

    .line 121
    :cond_2
    const/4 v7, 0x0

    .line 122
    :goto_3
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 123
    .line 124
    .line 125
    move-result v15

    .line 126
    if-ge v7, v15, :cond_5

    .line 127
    .line 128
    invoke-virtual {v11, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object v15

    .line 132
    check-cast v15, [B

    .line 133
    .line 134
    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    move-result-object v17

    .line 138
    move-object/from16 v8, v17

    .line 139
    .line 140
    check-cast v8, [B

    .line 141
    .line 142
    invoke-static {v15, v8}, Ljava/util/Arrays;->equals([B[B)Z

    .line 143
    .line 144
    .line 145
    move-result v8

    .line 146
    if-nez v8, :cond_3

    .line 147
    .line 148
    const/4 v8, 0x1

    .line 149
    :goto_4
    add-int/2addr v10, v8

    .line 150
    const/4 v7, 0x0

    .line 151
    goto :goto_2

    .line 152
    :cond_3
    const/4 v8, 0x1

    .line 153
    add-int/2addr v7, v8

    .line 154
    goto :goto_3

    .line 155
    :cond_4
    const/4 v12, 0x0

    .line 156
    :cond_5
    if-nez v12, :cond_6

    .line 157
    .line 158
    new-instance v0, LI/j;

    .line 159
    .line 160
    const/4 v7, 0x0

    .line 161
    invoke-direct {v0, v8, v7}, LI/j;-><init>(I[LI/k;)V

    .line 162
    .line 163
    .line 164
    return-object v0

    .line 165
    :cond_6
    const/4 v7, 0x0

    .line 166
    iget-object v8, v12, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    .line 167
    .line 168
    new-instance v9, Ljava/util/ArrayList;

    .line 169
    .line 170
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 171
    .line 172
    .line 173
    new-instance v10, Landroid/net/Uri$Builder;

    .line 174
    .line 175
    invoke-direct {v10}, Landroid/net/Uri$Builder;-><init>()V

    .line 176
    .line 177
    .line 178
    const-string v11, "content"

    .line 179
    .line 180
    invoke-virtual {v10, v11}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 181
    .line 182
    .line 183
    move-result-object v10

    .line 184
    invoke-virtual {v10, v8}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 185
    .line 186
    .line 187
    move-result-object v10

    .line 188
    invoke-virtual {v10}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 189
    .line 190
    .line 191
    move-result-object v10

    .line 192
    new-instance v12, Landroid/net/Uri$Builder;

    .line 193
    .line 194
    invoke-direct {v12}, Landroid/net/Uri$Builder;-><init>()V

    .line 195
    .line 196
    .line 197
    invoke-virtual {v12, v11}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 198
    .line 199
    .line 200
    move-result-object v11

    .line 201
    invoke-virtual {v11, v8}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 202
    .line 203
    .line 204
    move-result-object v8

    .line 205
    const-string v11, "file"

    .line 206
    .line 207
    invoke-virtual {v8, v11}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 208
    .line 209
    .line 210
    move-result-object v8

    .line 211
    invoke-virtual {v8}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 212
    .line 213
    .line 214
    move-result-object v8

    .line 215
    const/4 v11, 0x7

    .line 216
    :try_start_0
    new-array v11, v11, [Ljava/lang/String;

    .line 217
    .line 218
    const/4 v12, 0x0

    .line 219
    aput-object v6, v11, v12

    .line 220
    .line 221
    const/4 v12, 0x1

    .line 222
    aput-object v5, v11, v12

    .line 223
    .line 224
    const/4 v12, 0x2

    .line 225
    aput-object v4, v11, v12

    .line 226
    .line 227
    const-string v12, "font_variation_settings"

    .line 228
    .line 229
    const/4 v13, 0x3

    .line 230
    aput-object v12, v11, v13

    .line 231
    .line 232
    const/4 v12, 0x4

    .line 233
    aput-object v3, v11, v12

    .line 234
    .line 235
    const/4 v12, 0x5

    .line 236
    aput-object v2, v11, v12

    .line 237
    .line 238
    const/4 v12, 0x6

    .line 239
    aput-object v1, v11, v12

    .line 240
    .line 241
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 242
    .line 243
    .line 244
    move-result-object v18

    .line 245
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 246
    .line 247
    iget-object v0, v0, LI/e;->c:Ljava/lang/String;

    .line 248
    .line 249
    const/16 v13, 0x10

    .line 250
    .line 251
    if-le v12, v13, :cond_7

    .line 252
    .line 253
    :try_start_1
    const-string v21, "query = ?"

    .line 254
    .line 255
    const/4 v12, 0x1

    .line 256
    new-array v13, v12, [Ljava/lang/String;

    .line 257
    .line 258
    const/4 v12, 0x0

    .line 259
    aput-object v0, v13, v12

    .line 260
    .line 261
    const/16 v23, 0x0

    .line 262
    .line 263
    const/16 v24, 0x0

    .line 264
    .line 265
    move-object/from16 v19, v10

    .line 266
    .line 267
    move-object/from16 v20, v11

    .line 268
    .line 269
    move-object/from16 v22, v13

    .line 270
    .line 271
    invoke-static/range {v18 .. v24}, LI/c;->a(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Landroid/database/Cursor;

    .line 272
    .line 273
    .line 274
    move-result-object v0

    .line 275
    :goto_5
    move-object v15, v0

    .line 276
    goto :goto_6

    .line 277
    :catchall_0
    move-exception v0

    .line 278
    move-object v15, v7

    .line 279
    goto/16 :goto_e

    .line 280
    .line 281
    :cond_7
    const-string v21, "query = ?"

    .line 282
    .line 283
    const/4 v12, 0x1

    .line 284
    new-array v13, v12, [Ljava/lang/String;

    .line 285
    .line 286
    const/4 v12, 0x0

    .line 287
    aput-object v0, v13, v12

    .line 288
    .line 289
    const/16 v23, 0x0

    .line 290
    .line 291
    move-object/from16 v19, v10

    .line 292
    .line 293
    move-object/from16 v20, v11

    .line 294
    .line 295
    move-object/from16 v22, v13

    .line 296
    .line 297
    invoke-virtual/range {v18 .. v23}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 298
    .line 299
    .line 300
    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 301
    goto :goto_5

    .line 302
    :goto_6
    if-eqz v15, :cond_e

    .line 303
    .line 304
    :try_start_2
    invoke-interface {v15}, Landroid/database/Cursor;->getCount()I

    .line 305
    .line 306
    .line 307
    move-result v0

    .line 308
    if-lez v0, :cond_e

    .line 309
    .line 310
    invoke-interface {v15, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 311
    .line 312
    .line 313
    move-result v0

    .line 314
    new-instance v9, Ljava/util/ArrayList;

    .line 315
    .line 316
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 317
    .line 318
    .line 319
    invoke-interface {v15, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 320
    .line 321
    .line 322
    move-result v1

    .line 323
    invoke-interface {v15, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 324
    .line 325
    .line 326
    move-result v5

    .line 327
    invoke-interface {v15, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 328
    .line 329
    .line 330
    move-result v4

    .line 331
    invoke-interface {v15, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 332
    .line 333
    .line 334
    move-result v3

    .line 335
    invoke-interface {v15, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 336
    .line 337
    .line 338
    move-result v2

    .line 339
    :goto_7
    invoke-interface {v15}, Landroid/database/Cursor;->moveToNext()Z

    .line 340
    .line 341
    .line 342
    move-result v6

    .line 343
    if-eqz v6, :cond_e

    .line 344
    .line 345
    const/4 v6, -0x1

    .line 346
    if-eq v0, v6, :cond_8

    .line 347
    .line 348
    invoke-interface {v15, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 349
    .line 350
    .line 351
    move-result v12

    .line 352
    move/from16 v23, v12

    .line 353
    .line 354
    goto :goto_8

    .line 355
    :catchall_1
    move-exception v0

    .line 356
    goto :goto_e

    .line 357
    :cond_8
    const/16 v23, 0x0

    .line 358
    .line 359
    :goto_8
    if-eq v4, v6, :cond_9

    .line 360
    .line 361
    invoke-interface {v15, v4}, Landroid/database/Cursor;->getInt(I)I

    .line 362
    .line 363
    .line 364
    move-result v12

    .line 365
    move/from16 v20, v12

    .line 366
    .line 367
    goto :goto_9

    .line 368
    :cond_9
    const/16 v20, 0x0

    .line 369
    .line 370
    :goto_9
    if-ne v5, v6, :cond_a

    .line 371
    .line 372
    invoke-interface {v15, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 373
    .line 374
    .line 375
    move-result-wide v11

    .line 376
    invoke-static {v10, v11, v12}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    .line 377
    .line 378
    .line 379
    move-result-object v7

    .line 380
    :goto_a
    move-object/from16 v19, v7

    .line 381
    .line 382
    goto :goto_b

    .line 383
    :cond_a
    invoke-interface {v15, v5}, Landroid/database/Cursor;->getLong(I)J

    .line 384
    .line 385
    .line 386
    move-result-wide v11

    .line 387
    invoke-static {v8, v11, v12}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    .line 388
    .line 389
    .line 390
    move-result-object v7

    .line 391
    goto :goto_a

    .line 392
    :goto_b
    if-eq v3, v6, :cond_b

    .line 393
    .line 394
    invoke-interface {v15, v3}, Landroid/database/Cursor;->getInt(I)I

    .line 395
    .line 396
    .line 397
    move-result v7

    .line 398
    move/from16 v21, v7

    .line 399
    .line 400
    goto :goto_c

    .line 401
    :cond_b
    const/16 v7, 0x190

    .line 402
    .line 403
    const/16 v21, 0x190

    .line 404
    .line 405
    :goto_c
    if-eq v2, v6, :cond_c

    .line 406
    .line 407
    invoke-interface {v15, v2}, Landroid/database/Cursor;->getInt(I)I

    .line 408
    .line 409
    .line 410
    move-result v6

    .line 411
    const/4 v7, 0x1

    .line 412
    if-ne v6, v7, :cond_d

    .line 413
    .line 414
    const/16 v22, 0x1

    .line 415
    .line 416
    goto :goto_d

    .line 417
    :cond_c
    const/4 v7, 0x1

    .line 418
    :cond_d
    const/16 v22, 0x0

    .line 419
    .line 420
    :goto_d
    new-instance v6, LI/k;

    .line 421
    .line 422
    move-object/from16 v18, v6

    .line 423
    .line 424
    invoke-direct/range {v18 .. v23}, LI/k;-><init>(Landroid/net/Uri;IIZI)V

    .line 425
    .line 426
    .line 427
    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 428
    .line 429
    .line 430
    goto :goto_7

    .line 431
    :cond_e
    if-eqz v15, :cond_f

    .line 432
    .line 433
    invoke-interface {v15}, Landroid/database/Cursor;->close()V

    .line 434
    .line 435
    .line 436
    :cond_f
    const/4 v0, 0x0

    .line 437
    new-array v1, v0, [LI/k;

    .line 438
    .line 439
    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 440
    .line 441
    .line 442
    move-result-object v1

    .line 443
    check-cast v1, [LI/k;

    .line 444
    .line 445
    new-instance v2, LI/j;

    .line 446
    .line 447
    invoke-direct {v2, v0, v1}, LI/j;-><init>(I[LI/k;)V

    .line 448
    .line 449
    .line 450
    return-object v2

    .line 451
    :goto_e
    if-eqz v15, :cond_10

    .line 452
    .line 453
    invoke-interface {v15}, Landroid/database/Cursor;->close()V

    .line 454
    .line 455
    .line 456
    :cond_10
    throw v0

    .line 457
    :cond_11
    new-instance v0, Landroid/content/pm/PackageManager$NameNotFoundException;

    .line 458
    .line 459
    new-instance v1, Ljava/lang/StringBuilder;

    .line 460
    .line 461
    const-string v2, "Found content provider "

    .line 462
    .line 463
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 464
    .line 465
    .line 466
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 467
    .line 468
    .line 469
    const-string v2, ", but package was not "

    .line 470
    .line 471
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 472
    .line 473
    .line 474
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 475
    .line 476
    .line 477
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 478
    .line 479
    .line 480
    move-result-object v1

    .line 481
    invoke-direct {v0, v1}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    .line 482
    .line 483
    .line 484
    throw v0

    .line 485
    :cond_12
    new-instance v0, Landroid/content/pm/PackageManager$NameNotFoundException;

    .line 486
    .line 487
    new-instance v1, Ljava/lang/StringBuilder;

    .line 488
    .line 489
    const-string v2, "No package found for authority: "

    .line 490
    .line 491
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 492
    .line 493
    .line 494
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 495
    .line 496
    .line 497
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 498
    .line 499
    .line 500
    move-result-object v1

    .line 501
    invoke-direct {v0, v1}, Landroid/content/pm/PackageManager$NameNotFoundException;-><init>(Ljava/lang/String;)V

    .line 502
    .line 503
    .line 504
    goto :goto_10

    .line 505
    :goto_f
    throw v0

    .line 506
    :goto_10
    goto :goto_f
.end method
