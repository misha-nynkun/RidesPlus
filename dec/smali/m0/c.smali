.class public final Lm0/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lm0/b;

.field public final b:Lm0/b;

.field public final c:F

.field public final d:F

.field public final e:F

.field public final f:F

.field public final g:F

.field public final h:F

.field public final i:F

.field public final j:I

.field public final k:I

.field public final l:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 17

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    new-instance v2, Lm0/b;

    .line 9
    .line 10
    invoke-direct {v2}, Lm0/b;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v2, v1, Lm0/c;->b:Lm0/b;

    .line 14
    .line 15
    new-instance v8, Lm0/b;

    .line 16
    .line 17
    invoke-direct {v8}, Lm0/b;-><init>()V

    .line 18
    .line 19
    .line 20
    iget v2, v8, Lm0/b;->a:I

    .line 21
    .line 22
    const/4 v9, 0x2

    .line 23
    const/4 v10, 0x1

    .line 24
    const/4 v11, 0x0

    .line 25
    if-eqz v2, :cond_4

    .line 26
    .line 27
    const-string v3, "badge"

    .line 28
    .line 29
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    :cond_0
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 38
    .line 39
    .line 40
    move-result v5

    .line 41
    if-eq v5, v9, :cond_1

    .line 42
    .line 43
    if-ne v5, v10, :cond_0

    .line 44
    .line 45
    :cond_1
    if-ne v5, v9, :cond_3

    .line 46
    .line 47
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v5

    .line 51
    invoke-static {v5, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 52
    .line 53
    .line 54
    move-result v5

    .line 55
    if-eqz v5, :cond_2

    .line 56
    .line 57
    invoke-static {v4}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    .line 58
    .line 59
    .line 60
    move-result-object v2
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    invoke-interface {v2}, Landroid/util/AttributeSet;->getStyleAttribute()I

    .line 62
    .line 63
    .line 64
    move-result v3

    .line 65
    move-object v4, v2

    .line 66
    goto :goto_1

    .line 67
    :catch_0
    move-exception v0

    .line 68
    goto :goto_0

    .line 69
    :catch_1
    move-exception v0

    .line 70
    goto :goto_0

    .line 71
    :cond_2
    :try_start_1
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    .line 72
    .line 73
    new-instance v4, Ljava/lang/StringBuilder;

    .line 74
    .line 75
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 76
    .line 77
    .line 78
    const-string v5, "Must have a <"

    .line 79
    .line 80
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    const-string v3, "> start tag"

    .line 87
    .line 88
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v3

    .line 95
    invoke-direct {v0, v3}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    throw v0

    .line 99
    :cond_3
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    .line 100
    .line 101
    const-string v3, "No start tag found"

    .line 102
    .line 103
    invoke-direct {v0, v3}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    throw v0
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 107
    :goto_0
    new-instance v3, Landroid/content/res/Resources$NotFoundException;

    .line 108
    .line 109
    new-instance v4, Ljava/lang/StringBuilder;

    .line 110
    .line 111
    const-string v5, "Can\'t load badge resource ID #0x"

    .line 112
    .line 113
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v2

    .line 120
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v2

    .line 127
    invoke-direct {v3, v2}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 131
    .line 132
    .line 133
    throw v3

    .line 134
    :cond_4
    const/4 v2, 0x0

    .line 135
    move-object v4, v2

    .line 136
    const/4 v3, 0x0

    .line 137
    :goto_1
    if-nez v3, :cond_5

    .line 138
    .line 139
    const v2, 0x7f1103ff

    .line 140
    .line 141
    .line 142
    const v6, 0x7f1103ff

    .line 143
    .line 144
    .line 145
    goto :goto_2

    .line 146
    :cond_5
    move v6, v3

    .line 147
    :goto_2
    sget-object v5, Lj0/a;->a:[I

    .line 148
    .line 149
    new-array v7, v11, [I

    .line 150
    .line 151
    const v12, 0x7f04005b

    .line 152
    .line 153
    .line 154
    move-object/from16 v2, p1

    .line 155
    .line 156
    move-object v3, v4

    .line 157
    move-object v4, v5

    .line 158
    move v5, v12

    .line 159
    invoke-static/range {v2 .. v7}, Lz0/k;->g(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;

    .line 160
    .line 161
    .line 162
    move-result-object v2

    .line 163
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 164
    .line 165
    .line 166
    move-result-object v3

    .line 167
    const/4 v4, 0x3

    .line 168
    const/4 v5, -0x1

    .line 169
    invoke-virtual {v2, v4, v5}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 170
    .line 171
    .line 172
    move-result v6

    .line 173
    int-to-float v6, v6

    .line 174
    iput v6, v1, Lm0/c;->c:F

    .line 175
    .line 176
    const v6, 0x7f070233

    .line 177
    .line 178
    .line 179
    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 180
    .line 181
    .line 182
    move-result v6

    .line 183
    const/16 v7, 0x8

    .line 184
    .line 185
    invoke-virtual {v2, v7, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 186
    .line 187
    .line 188
    move-result v6

    .line 189
    int-to-float v6, v6

    .line 190
    iput v6, v1, Lm0/c;->i:F

    .line 191
    .line 192
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 193
    .line 194
    .line 195
    move-result-object v6

    .line 196
    const v12, 0x7f070232

    .line 197
    .line 198
    .line 199
    invoke-virtual {v6, v12}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 200
    .line 201
    .line 202
    move-result v6

    .line 203
    iput v6, v1, Lm0/c;->j:I

    .line 204
    .line 205
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 206
    .line 207
    .line 208
    move-result-object v6

    .line 209
    const v12, 0x7f070235

    .line 210
    .line 211
    .line 212
    invoke-virtual {v6, v12}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 213
    .line 214
    .line 215
    move-result v6

    .line 216
    iput v6, v1, Lm0/c;->k:I

    .line 217
    .line 218
    const/16 v6, 0xb

    .line 219
    .line 220
    invoke-virtual {v2, v6, v5}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 221
    .line 222
    .line 223
    move-result v6

    .line 224
    int-to-float v6, v6

    .line 225
    iput v6, v1, Lm0/c;->d:F

    .line 226
    .line 227
    const v6, 0x7f0700af

    .line 228
    .line 229
    .line 230
    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getDimension(I)F

    .line 231
    .line 232
    .line 233
    move-result v12

    .line 234
    const/16 v13, 0x9

    .line 235
    .line 236
    invoke-virtual {v2, v13, v12}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 237
    .line 238
    .line 239
    move-result v12

    .line 240
    iput v12, v1, Lm0/c;->e:F

    .line 241
    .line 242
    const v12, 0x7f0700b3

    .line 243
    .line 244
    .line 245
    invoke-virtual {v3, v12}, Landroid/content/res/Resources;->getDimension(I)F

    .line 246
    .line 247
    .line 248
    move-result v14

    .line 249
    const/16 v15, 0xe

    .line 250
    .line 251
    invoke-virtual {v2, v15, v14}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 252
    .line 253
    .line 254
    move-result v14

    .line 255
    iput v14, v1, Lm0/c;->g:F

    .line 256
    .line 257
    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getDimension(I)F

    .line 258
    .line 259
    .line 260
    move-result v6

    .line 261
    invoke-virtual {v2, v9, v6}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 262
    .line 263
    .line 264
    move-result v6

    .line 265
    iput v6, v1, Lm0/c;->f:F

    .line 266
    .line 267
    invoke-virtual {v3, v12}, Landroid/content/res/Resources;->getDimension(I)F

    .line 268
    .line 269
    .line 270
    move-result v3

    .line 271
    const/16 v6, 0xa

    .line 272
    .line 273
    invoke-virtual {v2, v6, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 274
    .line 275
    .line 276
    move-result v3

    .line 277
    iput v3, v1, Lm0/c;->h:F

    .line 278
    .line 279
    const/16 v3, 0x13

    .line 280
    .line 281
    invoke-virtual {v2, v3, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 282
    .line 283
    .line 284
    move-result v3

    .line 285
    iput v3, v1, Lm0/c;->l:I

    .line 286
    .line 287
    iget-object v3, v1, Lm0/c;->b:Lm0/b;

    .line 288
    .line 289
    iget v12, v8, Lm0/b;->i:I

    .line 290
    .line 291
    const/4 v14, -0x2

    .line 292
    if-ne v12, v14, :cond_6

    .line 293
    .line 294
    const/16 v12, 0xff

    .line 295
    .line 296
    :cond_6
    iput v12, v3, Lm0/b;->i:I

    .line 297
    .line 298
    iget-object v12, v8, Lm0/b;->m:Ljava/lang/CharSequence;

    .line 299
    .line 300
    if-nez v12, :cond_7

    .line 301
    .line 302
    const v12, 0x7f100096

    .line 303
    .line 304
    .line 305
    invoke-virtual {v0, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 306
    .line 307
    .line 308
    move-result-object v12

    .line 309
    :cond_7
    iput-object v12, v3, Lm0/b;->m:Ljava/lang/CharSequence;

    .line 310
    .line 311
    iget-object v3, v1, Lm0/c;->b:Lm0/b;

    .line 312
    .line 313
    iget v12, v8, Lm0/b;->n:I

    .line 314
    .line 315
    if-nez v12, :cond_8

    .line 316
    .line 317
    const/high16 v12, 0x7f0f0000

    .line 318
    .line 319
    :cond_8
    iput v12, v3, Lm0/b;->n:I

    .line 320
    .line 321
    iget v12, v8, Lm0/b;->o:I

    .line 322
    .line 323
    if-nez v12, :cond_9

    .line 324
    .line 325
    const v12, 0x7f1000a3

    .line 326
    .line 327
    .line 328
    :cond_9
    iput v12, v3, Lm0/b;->o:I

    .line 329
    .line 330
    iget-object v12, v8, Lm0/b;->q:Ljava/lang/Boolean;

    .line 331
    .line 332
    if-eqz v12, :cond_b

    .line 333
    .line 334
    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    .line 335
    .line 336
    .line 337
    move-result v12

    .line 338
    if-eqz v12, :cond_a

    .line 339
    .line 340
    goto :goto_3

    .line 341
    :cond_a
    const/4 v12, 0x0

    .line 342
    goto :goto_4

    .line 343
    :cond_b
    :goto_3
    const/4 v12, 0x1

    .line 344
    :goto_4
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 345
    .line 346
    .line 347
    move-result-object v12

    .line 348
    iput-object v12, v3, Lm0/b;->q:Ljava/lang/Boolean;

    .line 349
    .line 350
    iget-object v3, v1, Lm0/c;->b:Lm0/b;

    .line 351
    .line 352
    iget v12, v8, Lm0/b;->k:I

    .line 353
    .line 354
    const/4 v6, 0x4

    .line 355
    if-ne v12, v14, :cond_c

    .line 356
    .line 357
    const/16 v12, 0x11

    .line 358
    .line 359
    invoke-virtual {v2, v12, v6}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 360
    .line 361
    .line 362
    move-result v12

    .line 363
    :cond_c
    iput v12, v3, Lm0/b;->k:I

    .line 364
    .line 365
    iget v3, v8, Lm0/b;->j:I

    .line 366
    .line 367
    if-eq v3, v14, :cond_d

    .line 368
    .line 369
    iget-object v5, v1, Lm0/c;->b:Lm0/b;

    .line 370
    .line 371
    iput v3, v5, Lm0/b;->j:I

    .line 372
    .line 373
    goto :goto_5

    .line 374
    :cond_d
    const/16 v3, 0x12

    .line 375
    .line 376
    invoke-virtual {v2, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 377
    .line 378
    .line 379
    move-result v12

    .line 380
    if-eqz v12, :cond_e

    .line 381
    .line 382
    iget-object v5, v1, Lm0/c;->b:Lm0/b;

    .line 383
    .line 384
    invoke-virtual {v2, v3, v11}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 385
    .line 386
    .line 387
    move-result v3

    .line 388
    iput v3, v5, Lm0/b;->j:I

    .line 389
    .line 390
    goto :goto_5

    .line 391
    :cond_e
    iget-object v3, v1, Lm0/c;->b:Lm0/b;

    .line 392
    .line 393
    iput v5, v3, Lm0/b;->j:I

    .line 394
    .line 395
    :goto_5
    iget-object v3, v1, Lm0/c;->b:Lm0/b;

    .line 396
    .line 397
    iget-object v5, v8, Lm0/b;->e:Ljava/lang/Integer;

    .line 398
    .line 399
    const v12, 0x7f110185

    .line 400
    .line 401
    .line 402
    if-nez v5, :cond_f

    .line 403
    .line 404
    invoke-virtual {v2, v6, v12}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 405
    .line 406
    .line 407
    move-result v5

    .line 408
    goto :goto_6

    .line 409
    :cond_f
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 410
    .line 411
    .line 412
    move-result v5

    .line 413
    :goto_6
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 414
    .line 415
    .line 416
    move-result-object v5

    .line 417
    iput-object v5, v3, Lm0/b;->e:Ljava/lang/Integer;

    .line 418
    .line 419
    iget-object v3, v1, Lm0/c;->b:Lm0/b;

    .line 420
    .line 421
    iget-object v5, v8, Lm0/b;->f:Ljava/lang/Integer;

    .line 422
    .line 423
    const/4 v14, 0x5

    .line 424
    if-nez v5, :cond_10

    .line 425
    .line 426
    invoke-virtual {v2, v14, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 427
    .line 428
    .line 429
    move-result v5

    .line 430
    goto :goto_7

    .line 431
    :cond_10
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 432
    .line 433
    .line 434
    move-result v5

    .line 435
    :goto_7
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 436
    .line 437
    .line 438
    move-result-object v5

    .line 439
    iput-object v5, v3, Lm0/b;->f:Ljava/lang/Integer;

    .line 440
    .line 441
    iget-object v3, v1, Lm0/c;->b:Lm0/b;

    .line 442
    .line 443
    iget-object v5, v8, Lm0/b;->g:Ljava/lang/Integer;

    .line 444
    .line 445
    const/16 v13, 0xc

    .line 446
    .line 447
    if-nez v5, :cond_11

    .line 448
    .line 449
    invoke-virtual {v2, v13, v12}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 450
    .line 451
    .line 452
    move-result v5

    .line 453
    goto :goto_8

    .line 454
    :cond_11
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 455
    .line 456
    .line 457
    move-result v5

    .line 458
    :goto_8
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 459
    .line 460
    .line 461
    move-result-object v5

    .line 462
    iput-object v5, v3, Lm0/b;->g:Ljava/lang/Integer;

    .line 463
    .line 464
    iget-object v3, v1, Lm0/c;->b:Lm0/b;

    .line 465
    .line 466
    iget-object v5, v8, Lm0/b;->h:Ljava/lang/Integer;

    .line 467
    .line 468
    if-nez v5, :cond_12

    .line 469
    .line 470
    const/16 v5, 0xd

    .line 471
    .line 472
    invoke-virtual {v2, v5, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 473
    .line 474
    .line 475
    move-result v5

    .line 476
    goto :goto_9

    .line 477
    :cond_12
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 478
    .line 479
    .line 480
    move-result v5

    .line 481
    :goto_9
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 482
    .line 483
    .line 484
    move-result-object v5

    .line 485
    iput-object v5, v3, Lm0/b;->h:Ljava/lang/Integer;

    .line 486
    .line 487
    iget-object v3, v1, Lm0/c;->b:Lm0/b;

    .line 488
    .line 489
    iget-object v5, v8, Lm0/b;->b:Ljava/lang/Integer;

    .line 490
    .line 491
    if-nez v5, :cond_13

    .line 492
    .line 493
    invoke-static {v0, v2, v11}, LA0/a;->y(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    .line 494
    .line 495
    .line 496
    move-result-object v5

    .line 497
    invoke-virtual {v5}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    .line 498
    .line 499
    .line 500
    move-result v5

    .line 501
    goto :goto_a

    .line 502
    :cond_13
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 503
    .line 504
    .line 505
    move-result v5

    .line 506
    :goto_a
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 507
    .line 508
    .line 509
    move-result-object v5

    .line 510
    iput-object v5, v3, Lm0/b;->b:Ljava/lang/Integer;

    .line 511
    .line 512
    iget-object v3, v1, Lm0/c;->b:Lm0/b;

    .line 513
    .line 514
    iget-object v5, v8, Lm0/b;->d:Ljava/lang/Integer;

    .line 515
    .line 516
    const/4 v12, 0x6

    .line 517
    if-nez v5, :cond_14

    .line 518
    .line 519
    const v5, 0x7f110213

    .line 520
    .line 521
    .line 522
    invoke-virtual {v2, v12, v5}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 523
    .line 524
    .line 525
    move-result v5

    .line 526
    goto :goto_b

    .line 527
    :cond_14
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 528
    .line 529
    .line 530
    move-result v5

    .line 531
    :goto_b
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 532
    .line 533
    .line 534
    move-result-object v5

    .line 535
    iput-object v5, v3, Lm0/b;->d:Ljava/lang/Integer;

    .line 536
    .line 537
    iget-object v3, v8, Lm0/b;->c:Ljava/lang/Integer;

    .line 538
    .line 539
    if-eqz v3, :cond_15

    .line 540
    .line 541
    iget-object v0, v1, Lm0/c;->b:Lm0/b;

    .line 542
    .line 543
    iput-object v3, v0, Lm0/b;->c:Ljava/lang/Integer;

    .line 544
    .line 545
    goto/16 :goto_d

    .line 546
    .line 547
    :cond_15
    const/4 v3, 0x7

    .line 548
    invoke-virtual {v2, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 549
    .line 550
    .line 551
    move-result v16

    .line 552
    if-eqz v16, :cond_16

    .line 553
    .line 554
    iget-object v4, v1, Lm0/c;->b:Lm0/b;

    .line 555
    .line 556
    invoke-static {v0, v2, v3}, LA0/a;->y(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    .line 557
    .line 558
    .line 559
    move-result-object v0

    .line 560
    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    .line 561
    .line 562
    .line 563
    move-result v0

    .line 564
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 565
    .line 566
    .line 567
    move-result-object v0

    .line 568
    iput-object v0, v4, Lm0/b;->c:Ljava/lang/Integer;

    .line 569
    .line 570
    goto :goto_d

    .line 571
    :cond_16
    iget-object v5, v1, Lm0/c;->b:Lm0/b;

    .line 572
    .line 573
    iget-object v5, v5, Lm0/b;->d:Ljava/lang/Integer;

    .line 574
    .line 575
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 576
    .line 577
    .line 578
    move-result v5

    .line 579
    sget-object v7, Lj0/a;->z:[I

    .line 580
    .line 581
    invoke-virtual {v0, v5, v7}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    .line 582
    .line 583
    .line 584
    move-result-object v7

    .line 585
    const/4 v3, 0x0

    .line 586
    invoke-virtual {v7, v11, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 587
    .line 588
    .line 589
    invoke-static {v0, v7, v4}, LA0/a;->y(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    .line 590
    .line 591
    .line 592
    move-result-object v4

    .line 593
    invoke-static {v0, v7, v6}, LA0/a;->y(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    .line 594
    .line 595
    .line 596
    invoke-static {v0, v7, v14}, LA0/a;->y(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    .line 597
    .line 598
    .line 599
    invoke-virtual {v7, v9, v11}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 600
    .line 601
    .line 602
    invoke-virtual {v7, v10, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 603
    .line 604
    .line 605
    invoke-virtual {v7, v13}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 606
    .line 607
    .line 608
    move-result v6

    .line 609
    if-eqz v6, :cond_17

    .line 610
    .line 611
    const/16 v6, 0xc

    .line 612
    .line 613
    goto :goto_c

    .line 614
    :cond_17
    const/16 v6, 0xa

    .line 615
    .line 616
    :goto_c
    invoke-virtual {v7, v6, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 617
    .line 618
    .line 619
    invoke-virtual {v7, v6}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 620
    .line 621
    .line 622
    invoke-virtual {v7, v15, v11}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 623
    .line 624
    .line 625
    invoke-static {v0, v7, v12}, LA0/a;->y(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    .line 626
    .line 627
    .line 628
    const/4 v6, 0x7

    .line 629
    invoke-virtual {v7, v6, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    .line 630
    .line 631
    .line 632
    const/16 v6, 0x8

    .line 633
    .line 634
    invoke-virtual {v7, v6, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    .line 635
    .line 636
    .line 637
    const/16 v6, 0x9

    .line 638
    .line 639
    invoke-virtual {v7, v6, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    .line 640
    .line 641
    .line 642
    invoke-virtual {v7}, Landroid/content/res/TypedArray;->recycle()V

    .line 643
    .line 644
    .line 645
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 646
    .line 647
    const/16 v7, 0x15

    .line 648
    .line 649
    if-lt v6, v7, :cond_18

    .line 650
    .line 651
    sget-object v6, Lj0/a;->q:[I

    .line 652
    .line 653
    invoke-virtual {v0, v5, v6}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    .line 654
    .line 655
    .line 656
    move-result-object v0

    .line 657
    invoke-virtual {v0, v11}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 658
    .line 659
    .line 660
    invoke-virtual {v0, v11, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    .line 661
    .line 662
    .line 663
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 664
    .line 665
    .line 666
    :cond_18
    iget-object v0, v1, Lm0/c;->b:Lm0/b;

    .line 667
    .line 668
    invoke-virtual {v4}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    .line 669
    .line 670
    .line 671
    move-result v3

    .line 672
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 673
    .line 674
    .line 675
    move-result-object v3

    .line 676
    iput-object v3, v0, Lm0/b;->c:Ljava/lang/Integer;

    .line 677
    .line 678
    :goto_d
    iget-object v0, v1, Lm0/c;->b:Lm0/b;

    .line 679
    .line 680
    iget-object v3, v8, Lm0/b;->p:Ljava/lang/Integer;

    .line 681
    .line 682
    if-nez v3, :cond_19

    .line 683
    .line 684
    const v3, 0x800035

    .line 685
    .line 686
    .line 687
    invoke-virtual {v2, v10, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 688
    .line 689
    .line 690
    move-result v3

    .line 691
    goto :goto_e

    .line 692
    :cond_19
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 693
    .line 694
    .line 695
    move-result v3

    .line 696
    :goto_e
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 697
    .line 698
    .line 699
    move-result-object v3

    .line 700
    iput-object v3, v0, Lm0/b;->p:Ljava/lang/Integer;

    .line 701
    .line 702
    iget-object v0, v1, Lm0/c;->b:Lm0/b;

    .line 703
    .line 704
    iget-object v3, v8, Lm0/b;->r:Ljava/lang/Integer;

    .line 705
    .line 706
    if-nez v3, :cond_1a

    .line 707
    .line 708
    const/16 v3, 0xf

    .line 709
    .line 710
    invoke-virtual {v2, v3, v11}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    .line 711
    .line 712
    .line 713
    move-result v3

    .line 714
    goto :goto_f

    .line 715
    :cond_1a
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 716
    .line 717
    .line 718
    move-result v3

    .line 719
    :goto_f
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 720
    .line 721
    .line 722
    move-result-object v3

    .line 723
    iput-object v3, v0, Lm0/b;->r:Ljava/lang/Integer;

    .line 724
    .line 725
    iget-object v0, v1, Lm0/c;->b:Lm0/b;

    .line 726
    .line 727
    iget-object v3, v8, Lm0/b;->s:Ljava/lang/Integer;

    .line 728
    .line 729
    if-nez v3, :cond_1b

    .line 730
    .line 731
    const/16 v3, 0x14

    .line 732
    .line 733
    invoke-virtual {v2, v3, v11}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    .line 734
    .line 735
    .line 736
    move-result v3

    .line 737
    goto :goto_10

    .line 738
    :cond_1b
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 739
    .line 740
    .line 741
    move-result v3

    .line 742
    :goto_10
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 743
    .line 744
    .line 745
    move-result-object v3

    .line 746
    iput-object v3, v0, Lm0/b;->s:Ljava/lang/Integer;

    .line 747
    .line 748
    iget-object v0, v1, Lm0/c;->b:Lm0/b;

    .line 749
    .line 750
    iget-object v3, v8, Lm0/b;->t:Ljava/lang/Integer;

    .line 751
    .line 752
    if-nez v3, :cond_1c

    .line 753
    .line 754
    iget-object v3, v0, Lm0/b;->r:Ljava/lang/Integer;

    .line 755
    .line 756
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 757
    .line 758
    .line 759
    move-result v3

    .line 760
    const/16 v4, 0x10

    .line 761
    .line 762
    invoke-virtual {v2, v4, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    .line 763
    .line 764
    .line 765
    move-result v3

    .line 766
    goto :goto_11

    .line 767
    :cond_1c
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 768
    .line 769
    .line 770
    move-result v3

    .line 771
    :goto_11
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 772
    .line 773
    .line 774
    move-result-object v3

    .line 775
    iput-object v3, v0, Lm0/b;->t:Ljava/lang/Integer;

    .line 776
    .line 777
    iget-object v0, v1, Lm0/c;->b:Lm0/b;

    .line 778
    .line 779
    iget-object v3, v8, Lm0/b;->u:Ljava/lang/Integer;

    .line 780
    .line 781
    if-nez v3, :cond_1d

    .line 782
    .line 783
    iget-object v3, v0, Lm0/b;->s:Ljava/lang/Integer;

    .line 784
    .line 785
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 786
    .line 787
    .line 788
    move-result v3

    .line 789
    const/16 v4, 0x15

    .line 790
    .line 791
    invoke-virtual {v2, v4, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    .line 792
    .line 793
    .line 794
    move-result v3

    .line 795
    goto :goto_12

    .line 796
    :cond_1d
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 797
    .line 798
    .line 799
    move-result v3

    .line 800
    :goto_12
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 801
    .line 802
    .line 803
    move-result-object v3

    .line 804
    iput-object v3, v0, Lm0/b;->u:Ljava/lang/Integer;

    .line 805
    .line 806
    iget-object v0, v1, Lm0/c;->b:Lm0/b;

    .line 807
    .line 808
    iget-object v3, v8, Lm0/b;->v:Ljava/lang/Integer;

    .line 809
    .line 810
    if-nez v3, :cond_1e

    .line 811
    .line 812
    const/4 v3, 0x0

    .line 813
    goto :goto_13

    .line 814
    :cond_1e
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 815
    .line 816
    .line 817
    move-result v3

    .line 818
    :goto_13
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 819
    .line 820
    .line 821
    move-result-object v3

    .line 822
    iput-object v3, v0, Lm0/b;->v:Ljava/lang/Integer;

    .line 823
    .line 824
    iget-object v0, v1, Lm0/c;->b:Lm0/b;

    .line 825
    .line 826
    iget-object v3, v8, Lm0/b;->w:Ljava/lang/Integer;

    .line 827
    .line 828
    if-nez v3, :cond_1f

    .line 829
    .line 830
    goto :goto_14

    .line 831
    :cond_1f
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 832
    .line 833
    .line 834
    move-result v11

    .line 835
    :goto_14
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 836
    .line 837
    .line 838
    move-result-object v3

    .line 839
    iput-object v3, v0, Lm0/b;->w:Ljava/lang/Integer;

    .line 840
    .line 841
    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    .line 842
    .line 843
    .line 844
    iget-object v0, v8, Lm0/b;->l:Ljava/util/Locale;

    .line 845
    .line 846
    if-nez v0, :cond_21

    .line 847
    .line 848
    iget-object v0, v1, Lm0/c;->b:Lm0/b;

    .line 849
    .line 850
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 851
    .line 852
    const/16 v3, 0x18

    .line 853
    .line 854
    if-lt v2, v3, :cond_20

    .line 855
    .line 856
    invoke-static {}, LA/q;->n()Ljava/util/Locale$Category;

    .line 857
    .line 858
    .line 859
    move-result-object v2

    .line 860
    invoke-static {v2}, LA/q;->p(Ljava/util/Locale$Category;)Ljava/util/Locale;

    .line 861
    .line 862
    .line 863
    move-result-object v2

    .line 864
    goto :goto_15

    .line 865
    :cond_20
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 866
    .line 867
    .line 868
    move-result-object v2

    .line 869
    :goto_15
    iput-object v2, v0, Lm0/b;->l:Ljava/util/Locale;

    .line 870
    .line 871
    goto :goto_16

    .line 872
    :cond_21
    iget-object v2, v1, Lm0/c;->b:Lm0/b;

    .line 873
    .line 874
    iput-object v0, v2, Lm0/b;->l:Ljava/util/Locale;

    .line 875
    .line 876
    :goto_16
    iput-object v8, v1, Lm0/c;->a:Lm0/b;

    .line 877
    .line 878
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 2

    .line 1
    iget-object v0, p0, Lm0/c;->b:Lm0/b;

    .line 2
    .line 3
    iget v0, v0, Lm0/b;->j:I

    .line 4
    .line 5
    const/4 v1, -0x1

    .line 6
    if-eq v0, v1, :cond_0

    .line 7
    .line 8
    const/4 v0, 0x1

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 v0, 0x0

    .line 11
    :goto_0
    return v0
.end method
