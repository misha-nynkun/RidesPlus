.class public final LF0/m;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:[LF0/u;

.field public final b:[Landroid/graphics/Matrix;

.field public final c:[Landroid/graphics/Matrix;

.field public final d:Landroid/graphics/PointF;

.field public final e:Landroid/graphics/Path;

.field public final f:Landroid/graphics/Path;

.field public final g:LF0/u;

.field public final h:[F

.field public final i:[F

.field public final j:Landroid/graphics/Path;

.field public final k:Landroid/graphics/Path;

.field public final l:Z


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x4

    .line 5
    new-array v1, v0, [LF0/u;

    .line 6
    .line 7
    iput-object v1, p0, LF0/m;->a:[LF0/u;

    .line 8
    .line 9
    new-array v1, v0, [Landroid/graphics/Matrix;

    .line 10
    .line 11
    iput-object v1, p0, LF0/m;->b:[Landroid/graphics/Matrix;

    .line 12
    .line 13
    new-array v1, v0, [Landroid/graphics/Matrix;

    .line 14
    .line 15
    iput-object v1, p0, LF0/m;->c:[Landroid/graphics/Matrix;

    .line 16
    .line 17
    new-instance v1, Landroid/graphics/PointF;

    .line 18
    .line 19
    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object v1, p0, LF0/m;->d:Landroid/graphics/PointF;

    .line 23
    .line 24
    new-instance v1, Landroid/graphics/Path;

    .line 25
    .line 26
    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-object v1, p0, LF0/m;->e:Landroid/graphics/Path;

    .line 30
    .line 31
    new-instance v1, Landroid/graphics/Path;

    .line 32
    .line 33
    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 34
    .line 35
    .line 36
    iput-object v1, p0, LF0/m;->f:Landroid/graphics/Path;

    .line 37
    .line 38
    new-instance v1, LF0/u;

    .line 39
    .line 40
    invoke-direct {v1}, LF0/u;-><init>()V

    .line 41
    .line 42
    .line 43
    iput-object v1, p0, LF0/m;->g:LF0/u;

    .line 44
    .line 45
    const/4 v1, 0x2

    .line 46
    new-array v2, v1, [F

    .line 47
    .line 48
    iput-object v2, p0, LF0/m;->h:[F

    .line 49
    .line 50
    new-array v1, v1, [F

    .line 51
    .line 52
    iput-object v1, p0, LF0/m;->i:[F

    .line 53
    .line 54
    new-instance v1, Landroid/graphics/Path;

    .line 55
    .line 56
    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 57
    .line 58
    .line 59
    iput-object v1, p0, LF0/m;->j:Landroid/graphics/Path;

    .line 60
    .line 61
    new-instance v1, Landroid/graphics/Path;

    .line 62
    .line 63
    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 64
    .line 65
    .line 66
    iput-object v1, p0, LF0/m;->k:Landroid/graphics/Path;

    .line 67
    .line 68
    const/4 v1, 0x1

    .line 69
    iput-boolean v1, p0, LF0/m;->l:Z

    .line 70
    .line 71
    const/4 v1, 0x0

    .line 72
    :goto_0
    if-ge v1, v0, :cond_0

    .line 73
    .line 74
    iget-object v2, p0, LF0/m;->a:[LF0/u;

    .line 75
    .line 76
    new-instance v3, LF0/u;

    .line 77
    .line 78
    invoke-direct {v3}, LF0/u;-><init>()V

    .line 79
    .line 80
    .line 81
    aput-object v3, v2, v1

    .line 82
    .line 83
    iget-object v2, p0, LF0/m;->b:[Landroid/graphics/Matrix;

    .line 84
    .line 85
    new-instance v3, Landroid/graphics/Matrix;

    .line 86
    .line 87
    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    .line 88
    .line 89
    .line 90
    aput-object v3, v2, v1

    .line 91
    .line 92
    iget-object v2, p0, LF0/m;->c:[Landroid/graphics/Matrix;

    .line 93
    .line 94
    new-instance v3, Landroid/graphics/Matrix;

    .line 95
    .line 96
    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    .line 97
    .line 98
    .line 99
    aput-object v3, v2, v1

    .line 100
    .line 101
    add-int/lit8 v1, v1, 0x1

    .line 102
    .line 103
    goto :goto_0

    .line 104
    :cond_0
    return-void
.end method


# virtual methods
.method public final a(LF0/k;FLandroid/graphics/RectF;LD/g;Landroid/graphics/Path;)V
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    move-object/from16 v3, p4

    .line 8
    .line 9
    move-object/from16 v4, p5

    .line 10
    .line 11
    invoke-virtual/range {p5 .. p5}, Landroid/graphics/Path;->rewind()V

    .line 12
    .line 13
    .line 14
    iget-object v5, v0, LF0/m;->e:Landroid/graphics/Path;

    .line 15
    .line 16
    invoke-virtual {v5}, Landroid/graphics/Path;->rewind()V

    .line 17
    .line 18
    .line 19
    iget-object v6, v0, LF0/m;->f:Landroid/graphics/Path;

    .line 20
    .line 21
    invoke-virtual {v6}, Landroid/graphics/Path;->rewind()V

    .line 22
    .line 23
    .line 24
    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    .line 25
    .line 26
    invoke-virtual {v6, v2, v7}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 27
    .line 28
    .line 29
    const/4 v8, 0x0

    .line 30
    :goto_0
    iget-object v9, v0, LF0/m;->c:[Landroid/graphics/Matrix;

    .line 31
    .line 32
    iget-object v10, v0, LF0/m;->b:[Landroid/graphics/Matrix;

    .line 33
    .line 34
    iget-object v11, v0, LF0/m;->a:[LF0/u;

    .line 35
    .line 36
    const/4 v12, 0x1

    .line 37
    const/4 v13, 0x4

    .line 38
    const/4 v14, 0x2

    .line 39
    const/4 v15, 0x3

    .line 40
    iget-object v7, v0, LF0/m;->h:[F

    .line 41
    .line 42
    if-ge v8, v13, :cond_9

    .line 43
    .line 44
    if-eq v8, v12, :cond_2

    .line 45
    .line 46
    if-eq v8, v14, :cond_1

    .line 47
    .line 48
    if-eq v8, v15, :cond_0

    .line 49
    .line 50
    iget-object v13, v1, LF0/k;->f:LF0/c;

    .line 51
    .line 52
    goto :goto_1

    .line 53
    :cond_0
    iget-object v13, v1, LF0/k;->e:LF0/c;

    .line 54
    .line 55
    goto :goto_1

    .line 56
    :cond_1
    iget-object v13, v1, LF0/k;->h:LF0/c;

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_2
    iget-object v13, v1, LF0/k;->g:LF0/c;

    .line 60
    .line 61
    :goto_1
    if-eq v8, v12, :cond_5

    .line 62
    .line 63
    if-eq v8, v14, :cond_4

    .line 64
    .line 65
    if-eq v8, v15, :cond_3

    .line 66
    .line 67
    iget-object v15, v1, LF0/k;->b:LA0/a;

    .line 68
    .line 69
    goto :goto_2

    .line 70
    :cond_3
    iget-object v15, v1, LF0/k;->a:LA0/a;

    .line 71
    .line 72
    goto :goto_2

    .line 73
    :cond_4
    iget-object v15, v1, LF0/k;->d:LA0/a;

    .line 74
    .line 75
    goto :goto_2

    .line 76
    :cond_5
    iget-object v15, v1, LF0/k;->c:LA0/a;

    .line 77
    .line 78
    :goto_2
    aget-object v14, v11, v8

    .line 79
    .line 80
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 81
    .line 82
    .line 83
    invoke-interface {v13, v2}, LF0/c;->a(Landroid/graphics/RectF;)F

    .line 84
    .line 85
    .line 86
    move-result v13

    .line 87
    move/from16 v12, p2

    .line 88
    .line 89
    invoke-virtual {v15, v14, v12, v13}, LA0/a;->z(LF0/u;FF)V

    .line 90
    .line 91
    .line 92
    add-int/lit8 v13, v8, 0x1

    .line 93
    .line 94
    rem-int/lit8 v14, v13, 0x4

    .line 95
    .line 96
    mul-int/lit8 v14, v14, 0x5a

    .line 97
    .line 98
    int-to-float v14, v14

    .line 99
    aget-object v15, v10, v8

    .line 100
    .line 101
    invoke-virtual {v15}, Landroid/graphics/Matrix;->reset()V

    .line 102
    .line 103
    .line 104
    iget-object v15, v0, LF0/m;->d:Landroid/graphics/PointF;

    .line 105
    .line 106
    const/4 v12, 0x1

    .line 107
    if-eq v8, v12, :cond_8

    .line 108
    .line 109
    const/4 v12, 0x2

    .line 110
    if-eq v8, v12, :cond_7

    .line 111
    .line 112
    const/4 v12, 0x3

    .line 113
    if-eq v8, v12, :cond_6

    .line 114
    .line 115
    iget v12, v2, Landroid/graphics/RectF;->right:F

    .line 116
    .line 117
    move/from16 v17, v13

    .line 118
    .line 119
    iget v13, v2, Landroid/graphics/RectF;->top:F

    .line 120
    .line 121
    invoke-virtual {v15, v12, v13}, Landroid/graphics/PointF;->set(FF)V

    .line 122
    .line 123
    .line 124
    goto :goto_3

    .line 125
    :cond_6
    move/from16 v17, v13

    .line 126
    .line 127
    iget v12, v2, Landroid/graphics/RectF;->left:F

    .line 128
    .line 129
    iget v13, v2, Landroid/graphics/RectF;->top:F

    .line 130
    .line 131
    invoke-virtual {v15, v12, v13}, Landroid/graphics/PointF;->set(FF)V

    .line 132
    .line 133
    .line 134
    goto :goto_3

    .line 135
    :cond_7
    move/from16 v17, v13

    .line 136
    .line 137
    iget v12, v2, Landroid/graphics/RectF;->left:F

    .line 138
    .line 139
    iget v13, v2, Landroid/graphics/RectF;->bottom:F

    .line 140
    .line 141
    invoke-virtual {v15, v12, v13}, Landroid/graphics/PointF;->set(FF)V

    .line 142
    .line 143
    .line 144
    goto :goto_3

    .line 145
    :cond_8
    move/from16 v17, v13

    .line 146
    .line 147
    iget v12, v2, Landroid/graphics/RectF;->right:F

    .line 148
    .line 149
    iget v13, v2, Landroid/graphics/RectF;->bottom:F

    .line 150
    .line 151
    invoke-virtual {v15, v12, v13}, Landroid/graphics/PointF;->set(FF)V

    .line 152
    .line 153
    .line 154
    :goto_3
    aget-object v12, v10, v8

    .line 155
    .line 156
    iget v13, v15, Landroid/graphics/PointF;->x:F

    .line 157
    .line 158
    iget v15, v15, Landroid/graphics/PointF;->y:F

    .line 159
    .line 160
    invoke-virtual {v12, v13, v15}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 161
    .line 162
    .line 163
    aget-object v12, v10, v8

    .line 164
    .line 165
    invoke-virtual {v12, v14}, Landroid/graphics/Matrix;->preRotate(F)Z

    .line 166
    .line 167
    .line 168
    aget-object v11, v11, v8

    .line 169
    .line 170
    iget v12, v11, LF0/u;->b:F

    .line 171
    .line 172
    const/4 v13, 0x0

    .line 173
    aput v12, v7, v13

    .line 174
    .line 175
    iget v11, v11, LF0/u;->c:F

    .line 176
    .line 177
    const/4 v12, 0x1

    .line 178
    aput v11, v7, v12

    .line 179
    .line 180
    aget-object v10, v10, v8

    .line 181
    .line 182
    invoke-virtual {v10, v7}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 183
    .line 184
    .line 185
    aget-object v10, v9, v8

    .line 186
    .line 187
    invoke-virtual {v10}, Landroid/graphics/Matrix;->reset()V

    .line 188
    .line 189
    .line 190
    aget-object v10, v9, v8

    .line 191
    .line 192
    aget v11, v7, v13

    .line 193
    .line 194
    aget v7, v7, v12

    .line 195
    .line 196
    invoke-virtual {v10, v11, v7}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 197
    .line 198
    .line 199
    aget-object v7, v9, v8

    .line 200
    .line 201
    invoke-virtual {v7, v14}, Landroid/graphics/Matrix;->preRotate(F)Z

    .line 202
    .line 203
    .line 204
    move/from16 v8, v17

    .line 205
    .line 206
    goto/16 :goto_0

    .line 207
    .line 208
    :cond_9
    const/4 v8, 0x0

    .line 209
    :goto_4
    if-ge v8, v13, :cond_13

    .line 210
    .line 211
    aget-object v14, v11, v8

    .line 212
    .line 213
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 214
    .line 215
    .line 216
    const/4 v15, 0x0

    .line 217
    const/16 v16, 0x0

    .line 218
    .line 219
    aput v15, v7, v16

    .line 220
    .line 221
    iget v14, v14, LF0/u;->a:F

    .line 222
    .line 223
    const/16 v18, 0x1

    .line 224
    .line 225
    aput v14, v7, v18

    .line 226
    .line 227
    aget-object v14, v10, v8

    .line 228
    .line 229
    invoke-virtual {v14, v7}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 230
    .line 231
    .line 232
    if-nez v8, :cond_a

    .line 233
    .line 234
    aget v14, v7, v16

    .line 235
    .line 236
    aget v13, v7, v18

    .line 237
    .line 238
    invoke-virtual {v4, v14, v13}, Landroid/graphics/Path;->moveTo(FF)V

    .line 239
    .line 240
    .line 241
    goto :goto_5

    .line 242
    :cond_a
    aget v13, v7, v16

    .line 243
    .line 244
    aget v14, v7, v18

    .line 245
    .line 246
    invoke-virtual {v4, v13, v14}, Landroid/graphics/Path;->lineTo(FF)V

    .line 247
    .line 248
    .line 249
    :goto_5
    aget-object v13, v11, v8

    .line 250
    .line 251
    aget-object v14, v10, v8

    .line 252
    .line 253
    invoke-virtual {v13, v14, v4}, LF0/u;->b(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 254
    .line 255
    .line 256
    if-eqz v3, :cond_b

    .line 257
    .line 258
    aget-object v13, v11, v8

    .line 259
    .line 260
    aget-object v14, v10, v8

    .line 261
    .line 262
    iget-object v12, v3, LD/g;->b:Ljava/lang/Object;

    .line 263
    .line 264
    check-cast v12, LF0/g;

    .line 265
    .line 266
    iget-object v15, v12, LF0/g;->d:Ljava/util/BitSet;

    .line 267
    .line 268
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 269
    .line 270
    .line 271
    const/4 v2, 0x0

    .line 272
    invoke-virtual {v15, v8, v2}, Ljava/util/BitSet;->set(IZ)V

    .line 273
    .line 274
    .line 275
    iget v2, v13, LF0/u;->e:F

    .line 276
    .line 277
    invoke-virtual {v13, v2}, LF0/u;->a(F)V

    .line 278
    .line 279
    .line 280
    new-instance v2, Landroid/graphics/Matrix;

    .line 281
    .line 282
    invoke-direct {v2, v14}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    .line 283
    .line 284
    .line 285
    new-instance v14, Ljava/util/ArrayList;

    .line 286
    .line 287
    iget-object v13, v13, LF0/u;->g:Ljava/util/ArrayList;

    .line 288
    .line 289
    invoke-direct {v14, v13}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 290
    .line 291
    .line 292
    new-instance v13, LF0/n;

    .line 293
    .line 294
    invoke-direct {v13, v14, v2}, LF0/n;-><init>(Ljava/util/ArrayList;Landroid/graphics/Matrix;)V

    .line 295
    .line 296
    .line 297
    iget-object v2, v12, LF0/g;->b:[LF0/t;

    .line 298
    .line 299
    aput-object v13, v2, v8

    .line 300
    .line 301
    :cond_b
    add-int/lit8 v13, v8, 0x1

    .line 302
    .line 303
    rem-int/lit8 v2, v13, 0x4

    .line 304
    .line 305
    aget-object v12, v11, v8

    .line 306
    .line 307
    iget v14, v12, LF0/u;->b:F

    .line 308
    .line 309
    const/4 v15, 0x0

    .line 310
    aput v14, v7, v15

    .line 311
    .line 312
    iget v12, v12, LF0/u;->c:F

    .line 313
    .line 314
    const/4 v14, 0x1

    .line 315
    aput v12, v7, v14

    .line 316
    .line 317
    aget-object v12, v10, v8

    .line 318
    .line 319
    invoke-virtual {v12, v7}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 320
    .line 321
    .line 322
    aget-object v12, v11, v2

    .line 323
    .line 324
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 325
    .line 326
    .line 327
    iget-object v14, v0, LF0/m;->i:[F

    .line 328
    .line 329
    const/4 v15, 0x0

    .line 330
    const/16 v16, 0x0

    .line 331
    .line 332
    aput v16, v14, v15

    .line 333
    .line 334
    iget v12, v12, LF0/u;->a:F

    .line 335
    .line 336
    const/16 v18, 0x1

    .line 337
    .line 338
    aput v12, v14, v18

    .line 339
    .line 340
    aget-object v12, v10, v2

    .line 341
    .line 342
    invoke-virtual {v12, v14}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 343
    .line 344
    .line 345
    aget v12, v7, v15

    .line 346
    .line 347
    aget v19, v14, v15

    .line 348
    .line 349
    sub-float v12, v12, v19

    .line 350
    .line 351
    move v15, v13

    .line 352
    float-to-double v12, v12

    .line 353
    aget v19, v7, v18

    .line 354
    .line 355
    aget v14, v14, v18

    .line 356
    .line 357
    sub-float v14, v19, v14

    .line 358
    .line 359
    move/from16 v19, v15

    .line 360
    .line 361
    float-to-double v14, v14

    .line 362
    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    .line 363
    .line 364
    .line 365
    move-result-wide v12

    .line 366
    double-to-float v12, v12

    .line 367
    const v13, 0x3a83126f    # 0.001f

    .line 368
    .line 369
    .line 370
    sub-float/2addr v12, v13

    .line 371
    const/4 v13, 0x0

    .line 372
    invoke-static {v12, v13}, Ljava/lang/Math;->max(FF)F

    .line 373
    .line 374
    .line 375
    move-result v12

    .line 376
    aget-object v13, v11, v8

    .line 377
    .line 378
    iget v14, v13, LF0/u;->b:F

    .line 379
    .line 380
    const/4 v15, 0x0

    .line 381
    aput v14, v7, v15

    .line 382
    .line 383
    iget v13, v13, LF0/u;->c:F

    .line 384
    .line 385
    const/4 v14, 0x1

    .line 386
    aput v13, v7, v14

    .line 387
    .line 388
    aget-object v13, v10, v8

    .line 389
    .line 390
    invoke-virtual {v13, v7}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 391
    .line 392
    .line 393
    if-eq v8, v14, :cond_c

    .line 394
    .line 395
    const/4 v13, 0x3

    .line 396
    if-eq v8, v13, :cond_c

    .line 397
    .line 398
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerY()F

    .line 399
    .line 400
    .line 401
    move-result v13

    .line 402
    aget v15, v7, v14

    .line 403
    .line 404
    sub-float/2addr v13, v15

    .line 405
    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    .line 406
    .line 407
    .line 408
    goto :goto_6

    .line 409
    :cond_c
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    .line 410
    .line 411
    .line 412
    move-result v13

    .line 413
    const/4 v14, 0x0

    .line 414
    aget v15, v7, v14

    .line 415
    .line 416
    sub-float/2addr v13, v15

    .line 417
    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    .line 418
    .line 419
    .line 420
    :goto_6
    const/high16 v13, 0x43870000    # 270.0f

    .line 421
    .line 422
    iget-object v14, v0, LF0/m;->g:LF0/u;

    .line 423
    .line 424
    const/4 v15, 0x0

    .line 425
    invoke-virtual {v14, v15, v13, v15}, LF0/u;->d(FFF)V

    .line 426
    .line 427
    .line 428
    const/4 v13, 0x1

    .line 429
    if-eq v8, v13, :cond_f

    .line 430
    .line 431
    const/4 v13, 0x2

    .line 432
    if-eq v8, v13, :cond_e

    .line 433
    .line 434
    const/4 v15, 0x3

    .line 435
    if-eq v8, v15, :cond_d

    .line 436
    .line 437
    iget-object v13, v1, LF0/k;->j:LF0/e;

    .line 438
    .line 439
    goto :goto_7

    .line 440
    :cond_d
    iget-object v13, v1, LF0/k;->i:LF0/e;

    .line 441
    .line 442
    goto :goto_7

    .line 443
    :cond_e
    const/4 v15, 0x3

    .line 444
    iget-object v13, v1, LF0/k;->l:LF0/e;

    .line 445
    .line 446
    goto :goto_7

    .line 447
    :cond_f
    const/4 v15, 0x3

    .line 448
    iget-object v13, v1, LF0/k;->k:LF0/e;

    .line 449
    .line 450
    :goto_7
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 451
    .line 452
    .line 453
    const/4 v13, 0x0

    .line 454
    invoke-virtual {v14, v12, v13}, LF0/u;->c(FF)V

    .line 455
    .line 456
    .line 457
    iget-object v12, v0, LF0/m;->j:Landroid/graphics/Path;

    .line 458
    .line 459
    invoke-virtual {v12}, Landroid/graphics/Path;->reset()V

    .line 460
    .line 461
    .line 462
    aget-object v13, v9, v8

    .line 463
    .line 464
    invoke-virtual {v14, v13, v12}, LF0/u;->b(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 465
    .line 466
    .line 467
    iget-boolean v13, v0, LF0/m;->l:Z

    .line 468
    .line 469
    if-eqz v13, :cond_10

    .line 470
    .line 471
    sget v13, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 472
    .line 473
    const/16 v15, 0x13

    .line 474
    .line 475
    if-lt v13, v15, :cond_10

    .line 476
    .line 477
    invoke-virtual {v0, v12, v8}, LF0/m;->b(Landroid/graphics/Path;I)Z

    .line 478
    .line 479
    .line 480
    move-result v13

    .line 481
    if-nez v13, :cond_11

    .line 482
    .line 483
    invoke-virtual {v0, v12, v2}, LF0/m;->b(Landroid/graphics/Path;I)Z

    .line 484
    .line 485
    .line 486
    move-result v2

    .line 487
    if-eqz v2, :cond_10

    .line 488
    .line 489
    goto :goto_8

    .line 490
    :cond_10
    const/4 v13, 0x1

    .line 491
    goto :goto_9

    .line 492
    :cond_11
    :goto_8
    invoke-static {}, LA/g;->A()Landroid/graphics/Path$Op;

    .line 493
    .line 494
    .line 495
    move-result-object v2

    .line 496
    invoke-static {v12, v12, v6, v2}, LA/g;->p(Landroid/graphics/Path;Landroid/graphics/Path;Landroid/graphics/Path;Landroid/graphics/Path$Op;)V

    .line 497
    .line 498
    .line 499
    const/4 v2, 0x0

    .line 500
    const/4 v12, 0x0

    .line 501
    aput v12, v7, v2

    .line 502
    .line 503
    iget v12, v14, LF0/u;->a:F

    .line 504
    .line 505
    const/4 v13, 0x1

    .line 506
    aput v12, v7, v13

    .line 507
    .line 508
    aget-object v12, v9, v8

    .line 509
    .line 510
    invoke-virtual {v12, v7}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 511
    .line 512
    .line 513
    aget v12, v7, v2

    .line 514
    .line 515
    aget v2, v7, v13

    .line 516
    .line 517
    invoke-virtual {v5, v12, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 518
    .line 519
    .line 520
    aget-object v2, v9, v8

    .line 521
    .line 522
    invoke-virtual {v14, v2, v5}, LF0/u;->b(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 523
    .line 524
    .line 525
    goto :goto_a

    .line 526
    :goto_9
    aget-object v2, v9, v8

    .line 527
    .line 528
    invoke-virtual {v14, v2, v4}, LF0/u;->b(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 529
    .line 530
    .line 531
    :goto_a
    if-eqz v3, :cond_12

    .line 532
    .line 533
    aget-object v2, v9, v8

    .line 534
    .line 535
    iget-object v12, v3, LD/g;->b:Ljava/lang/Object;

    .line 536
    .line 537
    check-cast v12, LF0/g;

    .line 538
    .line 539
    iget-object v15, v12, LF0/g;->d:Ljava/util/BitSet;

    .line 540
    .line 541
    add-int/lit8 v13, v8, 0x4

    .line 542
    .line 543
    const/4 v0, 0x0

    .line 544
    invoke-virtual {v15, v13, v0}, Ljava/util/BitSet;->set(IZ)V

    .line 545
    .line 546
    .line 547
    iget v13, v14, LF0/u;->e:F

    .line 548
    .line 549
    invoke-virtual {v14, v13}, LF0/u;->a(F)V

    .line 550
    .line 551
    .line 552
    new-instance v13, Landroid/graphics/Matrix;

    .line 553
    .line 554
    invoke-direct {v13, v2}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    .line 555
    .line 556
    .line 557
    new-instance v2, Ljava/util/ArrayList;

    .line 558
    .line 559
    iget-object v14, v14, LF0/u;->g:Ljava/util/ArrayList;

    .line 560
    .line 561
    invoke-direct {v2, v14}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 562
    .line 563
    .line 564
    new-instance v14, LF0/n;

    .line 565
    .line 566
    invoke-direct {v14, v2, v13}, LF0/n;-><init>(Ljava/util/ArrayList;Landroid/graphics/Matrix;)V

    .line 567
    .line 568
    .line 569
    iget-object v2, v12, LF0/g;->c:[LF0/t;

    .line 570
    .line 571
    aput-object v14, v2, v8

    .line 572
    .line 573
    goto :goto_b

    .line 574
    :cond_12
    const/4 v0, 0x0

    .line 575
    :goto_b
    const/4 v13, 0x4

    .line 576
    move-object/from16 v0, p0

    .line 577
    .line 578
    move-object/from16 v2, p3

    .line 579
    .line 580
    move/from16 v8, v19

    .line 581
    .line 582
    goto/16 :goto_4

    .line 583
    .line 584
    :cond_13
    invoke-virtual/range {p5 .. p5}, Landroid/graphics/Path;->close()V

    .line 585
    .line 586
    .line 587
    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    .line 588
    .line 589
    .line 590
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 591
    .line 592
    const/16 v1, 0x13

    .line 593
    .line 594
    if-lt v0, v1, :cond_14

    .line 595
    .line 596
    invoke-virtual {v5}, Landroid/graphics/Path;->isEmpty()Z

    .line 597
    .line 598
    .line 599
    move-result v0

    .line 600
    if-nez v0, :cond_14

    .line 601
    .line 602
    invoke-static {}, LA/g;->c()Landroid/graphics/Path$Op;

    .line 603
    .line 604
    .line 605
    move-result-object v0

    .line 606
    invoke-static {v4, v5, v0}, LA/g;->o(Landroid/graphics/Path;Landroid/graphics/Path;Landroid/graphics/Path$Op;)V

    .line 607
    .line 608
    .line 609
    :cond_14
    return-void
.end method

.method public final b(Landroid/graphics/Path;I)Z
    .locals 3

    .line 1
    iget-object v0, p0, LF0/m;->k:Landroid/graphics/Path;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, LF0/m;->a:[LF0/u;

    .line 7
    .line 8
    aget-object v1, v1, p2

    .line 9
    .line 10
    iget-object v2, p0, LF0/m;->b:[Landroid/graphics/Matrix;

    .line 11
    .line 12
    aget-object p2, v2, p2

    .line 13
    .line 14
    invoke-virtual {v1, p2, v0}, LF0/u;->b(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 15
    .line 16
    .line 17
    new-instance p2, Landroid/graphics/RectF;

    .line 18
    .line 19
    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    .line 20
    .line 21
    .line 22
    const/4 v1, 0x1

    .line 23
    invoke-virtual {p1, p2, v1}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, p2, v1}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 27
    .line 28
    .line 29
    invoke-static {}, LA/g;->D()Landroid/graphics/Path$Op;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    invoke-static {p1, v0, v2}, LA/g;->o(Landroid/graphics/Path;Landroid/graphics/Path;Landroid/graphics/Path$Op;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p1, p2, v1}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p2}, Landroid/graphics/RectF;->isEmpty()Z

    .line 40
    .line 41
    .line 42
    move-result p1

    .line 43
    if-eqz p1, :cond_1

    .line 44
    .line 45
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    .line 46
    .line 47
    .line 48
    move-result p1

    .line 49
    const/high16 v0, 0x3f800000    # 1.0f

    .line 50
    .line 51
    cmpl-float p1, p1, v0

    .line 52
    .line 53
    if-lez p1, :cond_0

    .line 54
    .line 55
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    .line 56
    .line 57
    .line 58
    move-result p1

    .line 59
    cmpl-float p1, p1, v0

    .line 60
    .line 61
    if-lez p1, :cond_0

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_0
    const/4 v1, 0x0

    .line 65
    :cond_1
    :goto_0
    return v1
.end method
