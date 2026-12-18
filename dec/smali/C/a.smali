.class public final LC/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:F

.field public final b:F

.field public final c:F

.field public final d:F

.field public final e:F

.field public final f:F


# direct methods
.method public constructor <init>(FFFFFF)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, LC/a;->a:F

    .line 5
    .line 6
    iput p2, p0, LC/a;->b:F

    .line 7
    .line 8
    iput p3, p0, LC/a;->c:F

    .line 9
    .line 10
    iput p4, p0, LC/a;->d:F

    .line 11
    .line 12
    iput p5, p0, LC/a;->e:F

    .line 13
    .line 14
    iput p6, p0, LC/a;->f:F

    .line 15
    .line 16
    return-void
.end method

.method public static a(I)LC/a;
    .locals 21

    .line 1
    const/4 v0, 0x2

    .line 2
    const/4 v1, 0x1

    .line 3
    const/4 v2, 0x0

    .line 4
    sget-object v3, LC/s;->k:LC/s;

    .line 5
    .line 6
    invoke-static/range {p0 .. p0}, Landroid/graphics/Color;->red(I)I

    .line 7
    .line 8
    .line 9
    move-result v4

    .line 10
    invoke-static {v4}, LC/b;->g(I)F

    .line 11
    .line 12
    .line 13
    move-result v4

    .line 14
    invoke-static/range {p0 .. p0}, Landroid/graphics/Color;->green(I)I

    .line 15
    .line 16
    .line 17
    move-result v5

    .line 18
    invoke-static {v5}, LC/b;->g(I)F

    .line 19
    .line 20
    .line 21
    move-result v5

    .line 22
    invoke-static/range {p0 .. p0}, Landroid/graphics/Color;->blue(I)I

    .line 23
    .line 24
    .line 25
    move-result v6

    .line 26
    invoke-static {v6}, LC/b;->g(I)F

    .line 27
    .line 28
    .line 29
    move-result v6

    .line 30
    sget-object v7, LC/b;->d:[[F

    .line 31
    .line 32
    aget-object v8, v7, v2

    .line 33
    .line 34
    aget v9, v8, v2

    .line 35
    .line 36
    mul-float v9, v9, v4

    .line 37
    .line 38
    aget v10, v8, v1

    .line 39
    .line 40
    mul-float v10, v10, v5

    .line 41
    .line 42
    add-float/2addr v10, v9

    .line 43
    aget v8, v8, v0

    .line 44
    .line 45
    mul-float v8, v8, v6

    .line 46
    .line 47
    add-float/2addr v8, v10

    .line 48
    aget-object v9, v7, v1

    .line 49
    .line 50
    aget v10, v9, v2

    .line 51
    .line 52
    mul-float v10, v10, v4

    .line 53
    .line 54
    aget v11, v9, v1

    .line 55
    .line 56
    mul-float v11, v11, v5

    .line 57
    .line 58
    add-float/2addr v11, v10

    .line 59
    aget v9, v9, v0

    .line 60
    .line 61
    mul-float v9, v9, v6

    .line 62
    .line 63
    add-float/2addr v9, v11

    .line 64
    aget-object v7, v7, v0

    .line 65
    .line 66
    aget v10, v7, v2

    .line 67
    .line 68
    mul-float v4, v4, v10

    .line 69
    .line 70
    aget v10, v7, v1

    .line 71
    .line 72
    mul-float v5, v5, v10

    .line 73
    .line 74
    add-float/2addr v5, v4

    .line 75
    aget v4, v7, v0

    .line 76
    .line 77
    mul-float v6, v6, v4

    .line 78
    .line 79
    add-float/2addr v6, v5

    .line 80
    const/4 v4, 0x3

    .line 81
    new-array v4, v4, [F

    .line 82
    .line 83
    aput v8, v4, v2

    .line 84
    .line 85
    aput v9, v4, v1

    .line 86
    .line 87
    aput v6, v4, v0

    .line 88
    .line 89
    sget-object v5, LC/b;->a:[[F

    .line 90
    .line 91
    aget v6, v4, v2

    .line 92
    .line 93
    aget-object v7, v5, v2

    .line 94
    .line 95
    aget v8, v7, v2

    .line 96
    .line 97
    mul-float v8, v8, v6

    .line 98
    .line 99
    aget v9, v4, v1

    .line 100
    .line 101
    aget v10, v7, v1

    .line 102
    .line 103
    mul-float v10, v10, v9

    .line 104
    .line 105
    add-float/2addr v10, v8

    .line 106
    aget v4, v4, v0

    .line 107
    .line 108
    aget v7, v7, v0

    .line 109
    .line 110
    mul-float v7, v7, v4

    .line 111
    .line 112
    add-float/2addr v7, v10

    .line 113
    aget-object v8, v5, v1

    .line 114
    .line 115
    aget v10, v8, v2

    .line 116
    .line 117
    mul-float v10, v10, v6

    .line 118
    .line 119
    aget v11, v8, v1

    .line 120
    .line 121
    mul-float v11, v11, v9

    .line 122
    .line 123
    add-float/2addr v11, v10

    .line 124
    aget v8, v8, v0

    .line 125
    .line 126
    mul-float v8, v8, v4

    .line 127
    .line 128
    add-float/2addr v8, v11

    .line 129
    aget-object v5, v5, v0

    .line 130
    .line 131
    aget v10, v5, v2

    .line 132
    .line 133
    mul-float v6, v6, v10

    .line 134
    .line 135
    aget v10, v5, v1

    .line 136
    .line 137
    mul-float v9, v9, v10

    .line 138
    .line 139
    add-float/2addr v9, v6

    .line 140
    aget v5, v5, v0

    .line 141
    .line 142
    mul-float v4, v4, v5

    .line 143
    .line 144
    add-float/2addr v4, v9

    .line 145
    iget-object v5, v3, LC/s;->g:[F

    .line 146
    .line 147
    aget v2, v5, v2

    .line 148
    .line 149
    mul-float v2, v2, v7

    .line 150
    .line 151
    aget v1, v5, v1

    .line 152
    .line 153
    mul-float v1, v1, v8

    .line 154
    .line 155
    aget v0, v5, v0

    .line 156
    .line 157
    mul-float v0, v0, v4

    .line 158
    .line 159
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    .line 160
    .line 161
    .line 162
    move-result v4

    .line 163
    iget v5, v3, LC/s;->h:F

    .line 164
    .line 165
    mul-float v4, v4, v5

    .line 166
    .line 167
    float-to-double v6, v4

    .line 168
    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    .line 169
    .line 170
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    .line 171
    .line 172
    .line 173
    div-double/2addr v6, v8

    .line 174
    const-wide v10, 0x3fdae147ae147ae1L    # 0.42

    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->pow(DD)D

    .line 180
    .line 181
    .line 182
    move-result-wide v6

    .line 183
    double-to-float v4, v6

    .line 184
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    .line 185
    .line 186
    .line 187
    move-result v6

    .line 188
    mul-float v6, v6, v5

    .line 189
    .line 190
    float-to-double v6, v6

    .line 191
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    .line 192
    .line 193
    .line 194
    div-double/2addr v6, v8

    .line 195
    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->pow(DD)D

    .line 196
    .line 197
    .line 198
    move-result-wide v6

    .line 199
    double-to-float v6, v6

    .line 200
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    .line 201
    .line 202
    .line 203
    move-result v7

    .line 204
    mul-float v7, v7, v5

    .line 205
    .line 206
    float-to-double v12, v7

    .line 207
    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    .line 208
    .line 209
    .line 210
    div-double/2addr v12, v8

    .line 211
    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->pow(DD)D

    .line 212
    .line 213
    .line 214
    move-result-wide v10

    .line 215
    double-to-float v5, v10

    .line 216
    invoke-static {v2}, Ljava/lang/Math;->signum(F)F

    .line 217
    .line 218
    .line 219
    move-result v2

    .line 220
    const/high16 v7, 0x43c80000    # 400.0f

    .line 221
    .line 222
    mul-float v2, v2, v7

    .line 223
    .line 224
    mul-float v2, v2, v4

    .line 225
    .line 226
    const v10, 0x41d90a3d    # 27.13f

    .line 227
    .line 228
    .line 229
    add-float/2addr v4, v10

    .line 230
    div-float/2addr v2, v4

    .line 231
    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    .line 232
    .line 233
    .line 234
    move-result v1

    .line 235
    mul-float v1, v1, v7

    .line 236
    .line 237
    mul-float v1, v1, v6

    .line 238
    .line 239
    add-float/2addr v6, v10

    .line 240
    div-float/2addr v1, v6

    .line 241
    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    .line 242
    .line 243
    .line 244
    move-result v0

    .line 245
    mul-float v0, v0, v7

    .line 246
    .line 247
    mul-float v0, v0, v5

    .line 248
    .line 249
    add-float/2addr v5, v10

    .line 250
    div-float/2addr v0, v5

    .line 251
    const-wide/high16 v4, 0x4026000000000000L    # 11.0

    .line 252
    .line 253
    float-to-double v6, v2

    .line 254
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    .line 255
    .line 256
    .line 257
    mul-double v6, v6, v4

    .line 258
    .line 259
    const-wide/high16 v4, -0x3fd8000000000000L    # -12.0

    .line 260
    .line 261
    float-to-double v10, v1

    .line 262
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    .line 263
    .line 264
    .line 265
    mul-double v10, v10, v4

    .line 266
    .line 267
    add-double/2addr v10, v6

    .line 268
    float-to-double v4, v0

    .line 269
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    .line 270
    .line 271
    .line 272
    add-double/2addr v10, v4

    .line 273
    double-to-float v6, v10

    .line 274
    const/high16 v7, 0x41300000    # 11.0f

    .line 275
    .line 276
    div-float/2addr v6, v7

    .line 277
    add-float v7, v2, v1

    .line 278
    .line 279
    float-to-double v10, v7

    .line 280
    const-wide/high16 v12, 0x4000000000000000L    # 2.0

    .line 281
    .line 282
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    .line 283
    .line 284
    .line 285
    mul-double v4, v4, v12

    .line 286
    .line 287
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    .line 288
    .line 289
    .line 290
    sub-double/2addr v10, v4

    .line 291
    double-to-float v4, v10

    .line 292
    const/high16 v5, 0x41100000    # 9.0f

    .line 293
    .line 294
    div-float/2addr v4, v5

    .line 295
    const/high16 v5, 0x41a00000    # 20.0f

    .line 296
    .line 297
    mul-float v7, v2, v5

    .line 298
    .line 299
    mul-float v1, v1, v5

    .line 300
    .line 301
    add-float/2addr v7, v1

    .line 302
    const/high16 v10, 0x41a80000    # 21.0f

    .line 303
    .line 304
    mul-float v10, v10, v0

    .line 305
    .line 306
    add-float/2addr v10, v7

    .line 307
    div-float/2addr v10, v5

    .line 308
    const/high16 v7, 0x42200000    # 40.0f

    .line 309
    .line 310
    mul-float v2, v2, v7

    .line 311
    .line 312
    add-float/2addr v2, v1

    .line 313
    add-float/2addr v2, v0

    .line 314
    div-float/2addr v2, v5

    .line 315
    float-to-double v0, v4

    .line 316
    float-to-double v14, v6

    .line 317
    invoke-static {v0, v1, v14, v15}, Ljava/lang/Math;->atan2(DD)D

    .line 318
    .line 319
    .line 320
    move-result-wide v0

    .line 321
    double-to-float v0, v0

    .line 322
    const/high16 v1, 0x43340000    # 180.0f

    .line 323
    .line 324
    mul-float v0, v0, v1

    .line 325
    .line 326
    const v5, 0x40490fdb    # (float)Math.PI

    .line 327
    .line 328
    .line 329
    div-float/2addr v0, v5

    .line 330
    const/4 v7, 0x0

    .line 331
    const/high16 v11, 0x43b40000    # 360.0f

    .line 332
    .line 333
    cmpg-float v7, v0, v7

    .line 334
    .line 335
    if-gez v7, :cond_1

    .line 336
    .line 337
    add-float/2addr v0, v11

    .line 338
    :cond_0
    :goto_0
    move v15, v0

    .line 339
    goto :goto_1

    .line 340
    :cond_1
    cmpl-float v7, v0, v11

    .line 341
    .line 342
    if-ltz v7, :cond_0

    .line 343
    .line 344
    sub-float/2addr v0, v11

    .line 345
    goto :goto_0

    .line 346
    :goto_1
    mul-float v5, v5, v15

    .line 347
    .line 348
    div-float/2addr v5, v1

    .line 349
    iget v0, v3, LC/s;->b:F

    .line 350
    .line 351
    mul-float v2, v2, v0

    .line 352
    .line 353
    iget v0, v3, LC/s;->a:F

    .line 354
    .line 355
    div-float/2addr v2, v0

    .line 356
    float-to-double v1, v2

    .line 357
    iget v7, v3, LC/s;->d:F

    .line 358
    .line 359
    iget v14, v3, LC/s;->j:F

    .line 360
    .line 361
    mul-float v14, v14, v7

    .line 362
    .line 363
    float-to-double v8, v14

    .line 364
    invoke-static {v1, v2, v8, v9}, Ljava/lang/Math;->pow(DD)D

    .line 365
    .line 366
    .line 367
    move-result-wide v1

    .line 368
    double-to-float v1, v1

    .line 369
    const/high16 v2, 0x42c80000    # 100.0f

    .line 370
    .line 371
    mul-float v1, v1, v2

    .line 372
    .line 373
    div-float v2, v1, v2

    .line 374
    .line 375
    float-to-double v8, v2

    .line 376
    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    .line 377
    .line 378
    .line 379
    const/high16 v2, 0x40800000    # 4.0f

    .line 380
    .line 381
    add-float/2addr v0, v2

    .line 382
    float-to-double v8, v15

    .line 383
    const-wide v18, 0x403423d70a3d70a4L    # 20.14

    .line 384
    .line 385
    .line 386
    .line 387
    .line 388
    cmpg-double v2, v8, v18

    .line 389
    .line 390
    if-gez v2, :cond_2

    .line 391
    .line 392
    add-float/2addr v11, v15

    .line 393
    goto :goto_2

    .line 394
    :cond_2
    move v11, v15

    .line 395
    :goto_2
    float-to-double v8, v11

    .line 396
    const-wide v18, 0x400921fb54442d18L    # Math.PI

    .line 397
    .line 398
    .line 399
    .line 400
    .line 401
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    .line 402
    .line 403
    .line 404
    mul-double v8, v8, v18

    .line 405
    .line 406
    const-wide v18, 0x4066800000000000L    # 180.0

    .line 407
    .line 408
    .line 409
    .line 410
    .line 411
    div-double v8, v8, v18

    .line 412
    .line 413
    add-double/2addr v8, v12

    .line 414
    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    .line 415
    .line 416
    .line 417
    move-result-wide v8

    .line 418
    const-wide v11, 0x400e666666666666L    # 3.8

    .line 419
    .line 420
    .line 421
    .line 422
    .line 423
    add-double/2addr v8, v11

    .line 424
    double-to-float v2, v8

    .line 425
    const/high16 v8, 0x3e800000    # 0.25f

    .line 426
    .line 427
    mul-float v2, v2, v8

    .line 428
    .line 429
    const v8, 0x45706276

    .line 430
    .line 431
    .line 432
    mul-float v2, v2, v8

    .line 433
    .line 434
    iget v8, v3, LC/s;->e:F

    .line 435
    .line 436
    mul-float v2, v2, v8

    .line 437
    .line 438
    iget v8, v3, LC/s;->c:F

    .line 439
    .line 440
    mul-float v2, v2, v8

    .line 441
    .line 442
    mul-float v6, v6, v6

    .line 443
    .line 444
    mul-float v4, v4, v4

    .line 445
    .line 446
    add-float/2addr v4, v6

    .line 447
    float-to-double v8, v4

    .line 448
    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    .line 449
    .line 450
    .line 451
    move-result-wide v8

    .line 452
    double-to-float v4, v8

    .line 453
    mul-float v2, v2, v4

    .line 454
    .line 455
    const v4, 0x3e9c28f6    # 0.305f

    .line 456
    .line 457
    .line 458
    add-float/2addr v10, v4

    .line 459
    div-float/2addr v2, v10

    .line 460
    iget v4, v3, LC/s;->f:F

    .line 461
    .line 462
    float-to-double v8, v4

    .line 463
    const-wide v10, 0x3fd28f5c28f5c28fL    # 0.29

    .line 464
    .line 465
    .line 466
    .line 467
    .line 468
    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->pow(DD)D

    .line 469
    .line 470
    .line 471
    move-result-wide v8

    .line 472
    const-wide v10, 0x3ffa3d70a3d70a3dL    # 1.64

    .line 473
    .line 474
    .line 475
    .line 476
    .line 477
    sub-double/2addr v10, v8

    .line 478
    const-wide v8, 0x3fe75c28f5c28f5cL    # 0.73

    .line 479
    .line 480
    .line 481
    .line 482
    .line 483
    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->pow(DD)D

    .line 484
    .line 485
    .line 486
    move-result-wide v8

    .line 487
    double-to-float v4, v8

    .line 488
    float-to-double v8, v2

    .line 489
    const-wide v10, 0x3feccccccccccccdL    # 0.9

    .line 490
    .line 491
    .line 492
    .line 493
    .line 494
    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->pow(DD)D

    .line 495
    .line 496
    .line 497
    move-result-wide v8

    .line 498
    double-to-float v2, v8

    .line 499
    mul-float v4, v4, v2

    .line 500
    .line 501
    float-to-double v8, v1

    .line 502
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    .line 503
    .line 504
    .line 505
    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    .line 506
    .line 507
    div-double/2addr v8, v10

    .line 508
    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    .line 509
    .line 510
    .line 511
    move-result-wide v8

    .line 512
    double-to-float v2, v8

    .line 513
    mul-float v16, v4, v2

    .line 514
    .line 515
    iget v2, v3, LC/s;->i:F

    .line 516
    .line 517
    mul-float v2, v2, v16

    .line 518
    .line 519
    mul-float v4, v4, v7

    .line 520
    .line 521
    div-float/2addr v4, v0

    .line 522
    float-to-double v3, v4

    .line 523
    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    .line 524
    .line 525
    .line 526
    const v0, 0x3fd9999a    # 1.7f

    .line 527
    .line 528
    .line 529
    mul-float v0, v0, v1

    .line 530
    .line 531
    const v3, 0x3be56042    # 0.007f

    .line 532
    .line 533
    .line 534
    mul-float v3, v3, v1

    .line 535
    .line 536
    const/high16 v4, 0x3f800000    # 1.0f

    .line 537
    .line 538
    add-float/2addr v3, v4

    .line 539
    div-float v18, v0, v3

    .line 540
    .line 541
    const v0, 0x3cbac711    # 0.0228f

    .line 542
    .line 543
    .line 544
    mul-float v2, v2, v0

    .line 545
    .line 546
    add-float/2addr v2, v4

    .line 547
    float-to-double v2, v2

    .line 548
    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    .line 549
    .line 550
    .line 551
    move-result-wide v2

    .line 552
    double-to-float v0, v2

    .line 553
    const v2, 0x422f7048

    .line 554
    .line 555
    .line 556
    mul-float v0, v0, v2

    .line 557
    .line 558
    float-to-double v2, v5

    .line 559
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    .line 560
    .line 561
    .line 562
    move-result-wide v4

    .line 563
    double-to-float v4, v4

    .line 564
    mul-float v19, v0, v4

    .line 565
    .line 566
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    .line 567
    .line 568
    .line 569
    move-result-wide v2

    .line 570
    double-to-float v2, v2

    .line 571
    mul-float v20, v0, v2

    .line 572
    .line 573
    new-instance v0, LC/a;

    .line 574
    .line 575
    move-object v14, v0

    .line 576
    move/from16 v17, v1

    .line 577
    .line 578
    invoke-direct/range {v14 .. v20}, LC/a;-><init>(FFFFFF)V

    .line 579
    .line 580
    .line 581
    return-object v0
.end method

.method public static b(FFF)LC/a;
    .locals 12

    .line 1
    sget-object v0, LC/s;->k:LC/s;

    .line 2
    .line 3
    iget v1, v0, LC/s;->d:F

    .line 4
    .line 5
    float-to-double v1, p0

    .line 6
    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    .line 7
    .line 8
    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    .line 9
    .line 10
    .line 11
    div-double/2addr v1, v3

    .line 12
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    .line 13
    .line 14
    .line 15
    iget v3, v0, LC/s;->a:F

    .line 16
    .line 17
    const/high16 v4, 0x40800000    # 4.0f

    .line 18
    .line 19
    add-float/2addr v3, v4

    .line 20
    iget v4, v0, LC/s;->i:F

    .line 21
    .line 22
    mul-float v4, v4, p1

    .line 23
    .line 24
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    .line 25
    .line 26
    .line 27
    move-result-wide v1

    .line 28
    double-to-float v1, v1

    .line 29
    div-float v1, p1, v1

    .line 30
    .line 31
    iget v0, v0, LC/s;->d:F

    .line 32
    .line 33
    mul-float v1, v1, v0

    .line 34
    .line 35
    div-float/2addr v1, v3

    .line 36
    float-to-double v0, v1

    .line 37
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    .line 38
    .line 39
    .line 40
    const v0, 0x40490fdb    # (float)Math.PI

    .line 41
    .line 42
    .line 43
    mul-float v0, v0, p2

    .line 44
    .line 45
    const/high16 v1, 0x43340000    # 180.0f

    .line 46
    .line 47
    div-float/2addr v0, v1

    .line 48
    const v1, 0x3fd9999a    # 1.7f

    .line 49
    .line 50
    .line 51
    mul-float v1, v1, p0

    .line 52
    .line 53
    const v2, 0x3be56042    # 0.007f

    .line 54
    .line 55
    .line 56
    mul-float v2, v2, p0

    .line 57
    .line 58
    const/high16 v3, 0x3f800000    # 1.0f

    .line 59
    .line 60
    add-float/2addr v2, v3

    .line 61
    div-float v9, v1, v2

    .line 62
    .line 63
    const-wide v1, 0x3f9758e219652bd4L    # 0.0228

    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    float-to-double v3, v4

    .line 69
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    .line 70
    .line 71
    .line 72
    mul-double v3, v3, v1

    .line 73
    .line 74
    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 75
    .line 76
    add-double/2addr v3, v1

    .line 77
    invoke-static {v3, v4}, Ljava/lang/Math;->log(D)D

    .line 78
    .line 79
    .line 80
    move-result-wide v1

    .line 81
    double-to-float v1, v1

    .line 82
    const v2, 0x422f7048

    .line 83
    .line 84
    .line 85
    mul-float v1, v1, v2

    .line 86
    .line 87
    float-to-double v2, v0

    .line 88
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    .line 89
    .line 90
    .line 91
    move-result-wide v4

    .line 92
    double-to-float v0, v4

    .line 93
    mul-float v10, v1, v0

    .line 94
    .line 95
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    .line 96
    .line 97
    .line 98
    move-result-wide v2

    .line 99
    double-to-float v0, v2

    .line 100
    mul-float v11, v1, v0

    .line 101
    .line 102
    new-instance v0, LC/a;

    .line 103
    .line 104
    move-object v5, v0

    .line 105
    move v6, p2

    .line 106
    move v7, p1

    .line 107
    move v8, p0

    .line 108
    invoke-direct/range {v5 .. v11}, LC/a;-><init>(FFFFFF)V

    .line 109
    .line 110
    .line 111
    return-object v0
.end method


# virtual methods
.method public final c(LC/s;)I
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget v2, v0, LC/a;->b:F

    .line 6
    .line 7
    float-to-double v3, v2

    .line 8
    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    .line 9
    .line 10
    iget v7, v0, LC/a;->c:F

    .line 11
    .line 12
    const-wide/16 v8, 0x0

    .line 13
    .line 14
    cmpl-double v10, v3, v8

    .line 15
    .line 16
    if-eqz v10, :cond_1

    .line 17
    .line 18
    float-to-double v3, v7

    .line 19
    cmpl-double v10, v3, v8

    .line 20
    .line 21
    if-nez v10, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    .line 25
    .line 26
    .line 27
    div-double/2addr v3, v5

    .line 28
    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    .line 29
    .line 30
    .line 31
    move-result-wide v3

    .line 32
    double-to-float v3, v3

    .line 33
    div-float/2addr v2, v3

    .line 34
    goto :goto_1

    .line 35
    :cond_1
    :goto_0
    const/4 v2, 0x0

    .line 36
    :goto_1
    float-to-double v2, v2

    .line 37
    iget v4, v1, LC/s;->f:F

    .line 38
    .line 39
    float-to-double v10, v4

    .line 40
    const-wide v12, 0x3fd28f5c28f5c28fL    # 0.29

    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->pow(DD)D

    .line 46
    .line 47
    .line 48
    move-result-wide v10

    .line 49
    const-wide v12, 0x3ffa3d70a3d70a3dL    # 1.64

    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    sub-double/2addr v12, v10

    .line 55
    const-wide v10, 0x3fe75c28f5c28f5cL    # 0.73

    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->pow(DD)D

    .line 61
    .line 62
    .line 63
    move-result-wide v10

    .line 64
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    .line 65
    .line 66
    .line 67
    div-double/2addr v2, v10

    .line 68
    const-wide v10, 0x3ff1c71c71c71c72L    # 1.1111111111111112

    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    invoke-static {v2, v3, v10, v11}, Ljava/lang/Math;->pow(DD)D

    .line 74
    .line 75
    .line 76
    move-result-wide v2

    .line 77
    double-to-float v2, v2

    .line 78
    const v3, 0x40490fdb    # (float)Math.PI

    .line 79
    .line 80
    .line 81
    iget v4, v0, LC/a;->a:F

    .line 82
    .line 83
    mul-float v4, v4, v3

    .line 84
    .line 85
    const/high16 v3, 0x43340000    # 180.0f

    .line 86
    .line 87
    div-float/2addr v4, v3

    .line 88
    float-to-double v3, v4

    .line 89
    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    .line 90
    .line 91
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    .line 92
    .line 93
    .line 94
    add-double/2addr v10, v3

    .line 95
    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    .line 96
    .line 97
    .line 98
    move-result-wide v10

    .line 99
    const-wide v12, 0x400e666666666666L    # 3.8

    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    add-double/2addr v10, v12

    .line 105
    double-to-float v10, v10

    .line 106
    const/high16 v11, 0x3e800000    # 0.25f

    .line 107
    .line 108
    mul-float v10, v10, v11

    .line 109
    .line 110
    float-to-double v11, v7

    .line 111
    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    .line 112
    .line 113
    .line 114
    div-double/2addr v11, v5

    .line 115
    iget v5, v1, LC/s;->d:F

    .line 116
    .line 117
    float-to-double v5, v5

    .line 118
    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    .line 119
    .line 120
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    .line 121
    .line 122
    .line 123
    div-double/2addr v13, v5

    .line 124
    iget v5, v1, LC/s;->j:F

    .line 125
    .line 126
    float-to-double v5, v5

    .line 127
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    .line 128
    .line 129
    .line 130
    div-double/2addr v13, v5

    .line 131
    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->pow(DD)D

    .line 132
    .line 133
    .line 134
    move-result-wide v5

    .line 135
    double-to-float v5, v5

    .line 136
    iget v6, v1, LC/s;->a:F

    .line 137
    .line 138
    mul-float v6, v6, v5

    .line 139
    .line 140
    const v5, 0x45706276

    .line 141
    .line 142
    .line 143
    mul-float v10, v10, v5

    .line 144
    .line 145
    iget v5, v1, LC/s;->e:F

    .line 146
    .line 147
    mul-float v10, v10, v5

    .line 148
    .line 149
    iget v5, v1, LC/s;->c:F

    .line 150
    .line 151
    mul-float v10, v10, v5

    .line 152
    .line 153
    iget v5, v1, LC/s;->b:F

    .line 154
    .line 155
    div-float/2addr v6, v5

    .line 156
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    .line 157
    .line 158
    .line 159
    move-result-wide v11

    .line 160
    double-to-float v5, v11

    .line 161
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    .line 162
    .line 163
    .line 164
    move-result-wide v3

    .line 165
    double-to-float v3, v3

    .line 166
    const v4, 0x3e9c28f6    # 0.305f

    .line 167
    .line 168
    .line 169
    add-float/2addr v4, v6

    .line 170
    const/high16 v7, 0x41b80000    # 23.0f

    .line 171
    .line 172
    mul-float v4, v4, v7

    .line 173
    .line 174
    mul-float v4, v4, v2

    .line 175
    .line 176
    mul-float v10, v10, v7

    .line 177
    .line 178
    const/high16 v7, 0x41300000    # 11.0f

    .line 179
    .line 180
    mul-float v7, v7, v2

    .line 181
    .line 182
    mul-float v7, v7, v3

    .line 183
    .line 184
    add-float/2addr v7, v10

    .line 185
    const/high16 v10, 0x42d80000    # 108.0f

    .line 186
    .line 187
    mul-float v2, v2, v10

    .line 188
    .line 189
    mul-float v2, v2, v5

    .line 190
    .line 191
    add-float/2addr v2, v7

    .line 192
    div-float/2addr v4, v2

    .line 193
    mul-float v3, v3, v4

    .line 194
    .line 195
    mul-float v4, v4, v5

    .line 196
    .line 197
    const/high16 v2, 0x43e60000    # 460.0f

    .line 198
    .line 199
    mul-float v6, v6, v2

    .line 200
    .line 201
    const v2, 0x43e18000    # 451.0f

    .line 202
    .line 203
    .line 204
    mul-float v2, v2, v3

    .line 205
    .line 206
    add-float/2addr v2, v6

    .line 207
    const/high16 v5, 0x43900000    # 288.0f

    .line 208
    .line 209
    mul-float v5, v5, v4

    .line 210
    .line 211
    add-float/2addr v5, v2

    .line 212
    const v2, 0x44af6000    # 1403.0f

    .line 213
    .line 214
    .line 215
    div-float/2addr v5, v2

    .line 216
    const v7, 0x445ec000    # 891.0f

    .line 217
    .line 218
    .line 219
    mul-float v7, v7, v3

    .line 220
    .line 221
    sub-float v7, v6, v7

    .line 222
    .line 223
    const v10, 0x43828000    # 261.0f

    .line 224
    .line 225
    .line 226
    mul-float v10, v10, v4

    .line 227
    .line 228
    sub-float/2addr v7, v10

    .line 229
    div-float/2addr v7, v2

    .line 230
    const/high16 v10, 0x435c0000    # 220.0f

    .line 231
    .line 232
    mul-float v3, v3, v10

    .line 233
    .line 234
    sub-float/2addr v6, v3

    .line 235
    const v3, 0x45c4e000    # 6300.0f

    .line 236
    .line 237
    .line 238
    mul-float v4, v4, v3

    .line 239
    .line 240
    sub-float/2addr v6, v4

    .line 241
    div-float/2addr v6, v2

    .line 242
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    .line 243
    .line 244
    .line 245
    move-result v2

    .line 246
    float-to-double v2, v2

    .line 247
    const-wide v10, 0x403b2147ae147ae1L    # 27.13

    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    .line 253
    .line 254
    .line 255
    mul-double v2, v2, v10

    .line 256
    .line 257
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    .line 258
    .line 259
    .line 260
    move-result v4

    .line 261
    float-to-double v12, v4

    .line 262
    const-wide/high16 v14, 0x4079000000000000L    # 400.0

    .line 263
    .line 264
    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    .line 265
    .line 266
    .line 267
    sub-double v12, v14, v12

    .line 268
    .line 269
    div-double/2addr v2, v12

    .line 270
    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->max(DD)D

    .line 271
    .line 272
    .line 273
    move-result-wide v2

    .line 274
    double-to-float v2, v2

    .line 275
    invoke-static {v5}, Ljava/lang/Math;->signum(F)F

    .line 276
    .line 277
    .line 278
    move-result v3

    .line 279
    const/high16 v4, 0x42c80000    # 100.0f

    .line 280
    .line 281
    iget v5, v1, LC/s;->h:F

    .line 282
    .line 283
    div-float/2addr v4, v5

    .line 284
    mul-float v3, v3, v4

    .line 285
    .line 286
    float-to-double v12, v2

    .line 287
    const-wide v8, 0x40030c30c30c30c3L    # 2.380952380952381

    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    invoke-static {v12, v13, v8, v9}, Ljava/lang/Math;->pow(DD)D

    .line 293
    .line 294
    .line 295
    move-result-wide v12

    .line 296
    double-to-float v2, v12

    .line 297
    mul-float v3, v3, v2

    .line 298
    .line 299
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    .line 300
    .line 301
    .line 302
    move-result v2

    .line 303
    float-to-double v12, v2

    .line 304
    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    .line 305
    .line 306
    .line 307
    mul-double v12, v12, v10

    .line 308
    .line 309
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    .line 310
    .line 311
    .line 312
    move-result v2

    .line 313
    float-to-double v10, v2

    .line 314
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    .line 315
    .line 316
    .line 317
    sub-double v10, v14, v10

    .line 318
    .line 319
    div-double/2addr v12, v10

    .line 320
    const-wide/16 v10, 0x0

    .line 321
    .line 322
    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(DD)D

    .line 323
    .line 324
    .line 325
    move-result-wide v12

    .line 326
    double-to-float v2, v12

    .line 327
    invoke-static {v7}, Ljava/lang/Math;->signum(F)F

    .line 328
    .line 329
    .line 330
    move-result v5

    .line 331
    mul-float v5, v5, v4

    .line 332
    .line 333
    float-to-double v10, v2

    .line 334
    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->pow(DD)D

    .line 335
    .line 336
    .line 337
    move-result-wide v10

    .line 338
    double-to-float v2, v10

    .line 339
    mul-float v5, v5, v2

    .line 340
    .line 341
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    .line 342
    .line 343
    .line 344
    move-result v2

    .line 345
    float-to-double v10, v2

    .line 346
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    .line 347
    .line 348
    .line 349
    const-wide v12, 0x403b2147ae147ae1L    # 27.13

    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    mul-double v10, v10, v12

    .line 355
    .line 356
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    .line 357
    .line 358
    .line 359
    move-result v2

    .line 360
    float-to-double v12, v2

    .line 361
    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    .line 362
    .line 363
    .line 364
    sub-double/2addr v14, v12

    .line 365
    div-double/2addr v10, v14

    .line 366
    const-wide/16 v12, 0x0

    .line 367
    .line 368
    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->max(DD)D

    .line 369
    .line 370
    .line 371
    move-result-wide v10

    .line 372
    double-to-float v2, v10

    .line 373
    invoke-static {v6}, Ljava/lang/Math;->signum(F)F

    .line 374
    .line 375
    .line 376
    move-result v6

    .line 377
    mul-float v6, v6, v4

    .line 378
    .line 379
    float-to-double v10, v2

    .line 380
    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->pow(DD)D

    .line 381
    .line 382
    .line 383
    move-result-wide v7

    .line 384
    double-to-float v2, v7

    .line 385
    mul-float v6, v6, v2

    .line 386
    .line 387
    iget-object v1, v1, LC/s;->g:[F

    .line 388
    .line 389
    const/4 v2, 0x0

    .line 390
    aget v4, v1, v2

    .line 391
    .line 392
    div-float/2addr v3, v4

    .line 393
    const/4 v4, 0x1

    .line 394
    aget v7, v1, v4

    .line 395
    .line 396
    div-float/2addr v5, v7

    .line 397
    const/4 v7, 0x2

    .line 398
    aget v1, v1, v7

    .line 399
    .line 400
    div-float/2addr v6, v1

    .line 401
    sget-object v1, LC/b;->b:[[F

    .line 402
    .line 403
    aget-object v8, v1, v2

    .line 404
    .line 405
    aget v9, v8, v2

    .line 406
    .line 407
    mul-float v9, v9, v3

    .line 408
    .line 409
    aget v10, v8, v4

    .line 410
    .line 411
    mul-float v10, v10, v5

    .line 412
    .line 413
    add-float/2addr v10, v9

    .line 414
    aget v8, v8, v7

    .line 415
    .line 416
    mul-float v8, v8, v6

    .line 417
    .line 418
    add-float/2addr v8, v10

    .line 419
    aget-object v9, v1, v4

    .line 420
    .line 421
    aget v10, v9, v2

    .line 422
    .line 423
    mul-float v10, v10, v3

    .line 424
    .line 425
    aget v11, v9, v4

    .line 426
    .line 427
    mul-float v11, v11, v5

    .line 428
    .line 429
    add-float/2addr v11, v10

    .line 430
    aget v9, v9, v7

    .line 431
    .line 432
    mul-float v9, v9, v6

    .line 433
    .line 434
    add-float/2addr v9, v11

    .line 435
    aget-object v1, v1, v7

    .line 436
    .line 437
    aget v2, v1, v2

    .line 438
    .line 439
    mul-float v3, v3, v2

    .line 440
    .line 441
    aget v2, v1, v4

    .line 442
    .line 443
    mul-float v5, v5, v2

    .line 444
    .line 445
    add-float/2addr v5, v3

    .line 446
    aget v1, v1, v7

    .line 447
    .line 448
    mul-float v6, v6, v1

    .line 449
    .line 450
    add-float/2addr v6, v5

    .line 451
    float-to-double v10, v8

    .line 452
    float-to-double v12, v9

    .line 453
    float-to-double v14, v6

    .line 454
    invoke-static/range {v10 .. v15}, LD/a;->a(DDD)I

    .line 455
    .line 456
    .line 457
    move-result v1

    .line 458
    return v1
.end method
