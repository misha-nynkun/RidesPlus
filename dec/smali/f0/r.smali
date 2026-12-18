.class public final Lf0/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field public final a:Lf0/o;

.field public final b:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Lf0/o;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lf0/r;->a:Lf0/o;

    .line 5
    .line 6
    iput-object p1, p0, Lf0/r;->b:Landroid/view/ViewGroup;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onPreDraw()Z
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    iget-object v2, v0, Lf0/r;->b:Landroid/view/ViewGroup;

    .line 5
    .line 6
    invoke-virtual {v2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 7
    .line 8
    .line 9
    move-result-object v3

    .line 10
    invoke-virtual {v3, v0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v2, v0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 14
    .line 15
    .line 16
    sget-object v2, Lf0/s;->c:Ljava/util/ArrayList;

    .line 17
    .line 18
    iget-object v4, v0, Lf0/r;->b:Landroid/view/ViewGroup;

    .line 19
    .line 20
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    if-nez v2, :cond_0

    .line 25
    .line 26
    return v1

    .line 27
    :cond_0
    invoke-static {}, Lf0/s;->b()Lq/b;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    const/4 v3, 0x0

    .line 32
    invoke-virtual {v2, v4, v3}, Lq/k;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    check-cast v5, Ljava/util/ArrayList;

    .line 37
    .line 38
    if-nez v5, :cond_2

    .line 39
    .line 40
    new-instance v5, Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v2, v4, v5}, Lq/k;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    :cond_1
    move-object v6, v3

    .line 49
    goto :goto_0

    .line 50
    :cond_2
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 51
    .line 52
    .line 53
    move-result v6

    .line 54
    if-lez v6, :cond_1

    .line 55
    .line 56
    new-instance v6, Ljava/util/ArrayList;

    .line 57
    .line 58
    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 59
    .line 60
    .line 61
    :goto_0
    iget-object v9, v0, Lf0/r;->a:Lf0/o;

    .line 62
    .line 63
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    new-instance v5, Lf0/q;

    .line 67
    .line 68
    invoke-direct {v5, v0, v2}, Lf0/q;-><init>(Lf0/r;Lq/b;)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {v9, v5}, Lf0/o;->a(Lf0/n;)V

    .line 72
    .line 73
    .line 74
    const/4 v2, 0x0

    .line 75
    invoke-virtual {v9, v4, v2}, Lf0/o;->h(Landroid/view/ViewGroup;Z)V

    .line 76
    .line 77
    .line 78
    if-eqz v6, :cond_3

    .line 79
    .line 80
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 81
    .line 82
    .line 83
    move-result-object v5

    .line 84
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 85
    .line 86
    .line 87
    move-result v6

    .line 88
    if-eqz v6, :cond_3

    .line 89
    .line 90
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object v6

    .line 94
    check-cast v6, Lf0/o;

    .line 95
    .line 96
    invoke-virtual {v6, v4}, Lf0/o;->w(Landroid/view/View;)V

    .line 97
    .line 98
    .line 99
    goto :goto_1

    .line 100
    :cond_3
    new-instance v5, Ljava/util/ArrayList;

    .line 101
    .line 102
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 103
    .line 104
    .line 105
    iput-object v5, v9, Lf0/o;->k:Ljava/util/ArrayList;

    .line 106
    .line 107
    new-instance v5, Ljava/util/ArrayList;

    .line 108
    .line 109
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 110
    .line 111
    .line 112
    iput-object v5, v9, Lf0/o;->l:Ljava/util/ArrayList;

    .line 113
    .line 114
    iget-object v5, v9, Lf0/o;->g:LH0/q;

    .line 115
    .line 116
    iget-object v6, v9, Lf0/o;->h:LH0/q;

    .line 117
    .line 118
    new-instance v7, Lq/b;

    .line 119
    .line 120
    iget-object v8, v5, LH0/q;->a:Ljava/lang/Object;

    .line 121
    .line 122
    check-cast v8, Lq/b;

    .line 123
    .line 124
    invoke-direct {v7, v8}, Lq/b;-><init>(Lq/k;)V

    .line 125
    .line 126
    .line 127
    new-instance v8, Lq/b;

    .line 128
    .line 129
    iget-object v10, v6, LH0/q;->a:Ljava/lang/Object;

    .line 130
    .line 131
    check-cast v10, Lq/b;

    .line 132
    .line 133
    invoke-direct {v8, v10}, Lq/b;-><init>(Lq/k;)V

    .line 134
    .line 135
    .line 136
    const/4 v10, 0x0

    .line 137
    :goto_2
    iget-object v11, v9, Lf0/o;->j:[I

    .line 138
    .line 139
    array-length v12, v11

    .line 140
    if-ge v10, v12, :cond_f

    .line 141
    .line 142
    aget v11, v11, v10

    .line 143
    .line 144
    if-eq v11, v1, :cond_d

    .line 145
    .line 146
    const/4 v12, 0x2

    .line 147
    if-eq v11, v12, :cond_b

    .line 148
    .line 149
    const/4 v12, 0x3

    .line 150
    if-eq v11, v12, :cond_9

    .line 151
    .line 152
    const/4 v12, 0x4

    .line 153
    if-eq v11, v12, :cond_5

    .line 154
    .line 155
    :cond_4
    const/4 v0, 0x1

    .line 156
    goto/16 :goto_7

    .line 157
    .line 158
    :cond_5
    iget-object v11, v5, LH0/q;->c:Ljava/lang/Object;

    .line 159
    .line 160
    check-cast v11, Lq/e;

    .line 161
    .line 162
    invoke-virtual {v11}, Lq/e;->g()I

    .line 163
    .line 164
    .line 165
    move-result v12

    .line 166
    const/4 v13, 0x0

    .line 167
    :goto_3
    if-ge v13, v12, :cond_4

    .line 168
    .line 169
    invoke-virtual {v11, v13}, Lq/e;->h(I)Ljava/lang/Object;

    .line 170
    .line 171
    .line 172
    move-result-object v14

    .line 173
    check-cast v14, Landroid/view/View;

    .line 174
    .line 175
    if-eqz v14, :cond_8

    .line 176
    .line 177
    invoke-virtual {v9, v14}, Lf0/o;->s(Landroid/view/View;)Z

    .line 178
    .line 179
    .line 180
    move-result v15

    .line 181
    if-eqz v15, :cond_8

    .line 182
    .line 183
    iget-boolean v15, v11, Lq/e;->a:Z

    .line 184
    .line 185
    if-eqz v15, :cond_6

    .line 186
    .line 187
    invoke-virtual {v11}, Lq/e;->d()V

    .line 188
    .line 189
    .line 190
    :cond_6
    iget-object v15, v11, Lq/e;->b:[J

    .line 191
    .line 192
    aget-wide v1, v15, v13

    .line 193
    .line 194
    iget-object v15, v6, LH0/q;->c:Ljava/lang/Object;

    .line 195
    .line 196
    check-cast v15, Lq/e;

    .line 197
    .line 198
    invoke-virtual {v15, v1, v2, v3}, Lq/e;->e(JLjava/lang/Long;)Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    move-result-object v1

    .line 202
    check-cast v1, Landroid/view/View;

    .line 203
    .line 204
    if-eqz v1, :cond_7

    .line 205
    .line 206
    invoke-virtual {v9, v1}, Lf0/o;->s(Landroid/view/View;)Z

    .line 207
    .line 208
    .line 209
    move-result v2

    .line 210
    if-eqz v2, :cond_7

    .line 211
    .line 212
    invoke-virtual {v7, v14, v3}, Lq/k;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    .line 214
    .line 215
    move-result-object v2

    .line 216
    check-cast v2, Lf0/u;

    .line 217
    .line 218
    invoke-virtual {v8, v1, v3}, Lq/k;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    .line 220
    .line 221
    move-result-object v15

    .line 222
    check-cast v15, Lf0/u;

    .line 223
    .line 224
    if-eqz v2, :cond_7

    .line 225
    .line 226
    if-eqz v15, :cond_7

    .line 227
    .line 228
    iget-object v3, v9, Lf0/o;->k:Ljava/util/ArrayList;

    .line 229
    .line 230
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 231
    .line 232
    .line 233
    iget-object v2, v9, Lf0/o;->l:Ljava/util/ArrayList;

    .line 234
    .line 235
    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 236
    .line 237
    .line 238
    invoke-virtual {v7, v14}, Lq/k;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    .line 240
    .line 241
    invoke-virtual {v8, v1}, Lq/k;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    .line 243
    .line 244
    :cond_7
    const/4 v1, 0x1

    .line 245
    :cond_8
    add-int/2addr v13, v1

    .line 246
    const/4 v2, 0x0

    .line 247
    const/4 v3, 0x0

    .line 248
    goto :goto_3

    .line 249
    :cond_9
    iget-object v1, v5, LH0/q;->b:Ljava/lang/Object;

    .line 250
    .line 251
    check-cast v1, Landroid/util/SparseArray;

    .line 252
    .line 253
    iget-object v2, v6, LH0/q;->b:Ljava/lang/Object;

    .line 254
    .line 255
    check-cast v2, Landroid/util/SparseArray;

    .line 256
    .line 257
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    .line 258
    .line 259
    .line 260
    move-result v3

    .line 261
    const/4 v11, 0x0

    .line 262
    :goto_4
    if-ge v11, v3, :cond_4

    .line 263
    .line 264
    invoke-virtual {v1, v11}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    move-result-object v12

    .line 268
    check-cast v12, Landroid/view/View;

    .line 269
    .line 270
    if-eqz v12, :cond_a

    .line 271
    .line 272
    invoke-virtual {v9, v12}, Lf0/o;->s(Landroid/view/View;)Z

    .line 273
    .line 274
    .line 275
    move-result v13

    .line 276
    if-eqz v13, :cond_a

    .line 277
    .line 278
    invoke-virtual {v1, v11}, Landroid/util/SparseArray;->keyAt(I)I

    .line 279
    .line 280
    .line 281
    move-result v13

    .line 282
    invoke-virtual {v2, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    move-result-object v13

    .line 286
    check-cast v13, Landroid/view/View;

    .line 287
    .line 288
    if-eqz v13, :cond_a

    .line 289
    .line 290
    invoke-virtual {v9, v13}, Lf0/o;->s(Landroid/view/View;)Z

    .line 291
    .line 292
    .line 293
    move-result v14

    .line 294
    if-eqz v14, :cond_a

    .line 295
    .line 296
    const/4 v14, 0x0

    .line 297
    invoke-virtual {v7, v12, v14}, Lq/k;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    .line 299
    .line 300
    move-result-object v15

    .line 301
    check-cast v15, Lf0/u;

    .line 302
    .line 303
    invoke-virtual {v8, v13, v14}, Lq/k;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    .line 305
    .line 306
    move-result-object v16

    .line 307
    move-object/from16 v14, v16

    .line 308
    .line 309
    check-cast v14, Lf0/u;

    .line 310
    .line 311
    if-eqz v15, :cond_a

    .line 312
    .line 313
    if-eqz v14, :cond_a

    .line 314
    .line 315
    iget-object v0, v9, Lf0/o;->k:Ljava/util/ArrayList;

    .line 316
    .line 317
    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 318
    .line 319
    .line 320
    iget-object v0, v9, Lf0/o;->l:Ljava/util/ArrayList;

    .line 321
    .line 322
    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 323
    .line 324
    .line 325
    invoke-virtual {v7, v12}, Lq/k;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    .line 327
    .line 328
    invoke-virtual {v8, v13}, Lq/k;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    .line 330
    .line 331
    :cond_a
    const/4 v0, 0x1

    .line 332
    add-int/2addr v11, v0

    .line 333
    move-object/from16 v0, p0

    .line 334
    .line 335
    goto :goto_4

    .line 336
    :cond_b
    iget-object v0, v5, LH0/q;->d:Ljava/lang/Object;

    .line 337
    .line 338
    check-cast v0, Lq/b;

    .line 339
    .line 340
    iget v1, v0, Lq/k;->c:I

    .line 341
    .line 342
    const/4 v2, 0x0

    .line 343
    :goto_5
    if-ge v2, v1, :cond_4

    .line 344
    .line 345
    invoke-virtual {v0, v2}, Lq/k;->j(I)Ljava/lang/Object;

    .line 346
    .line 347
    .line 348
    move-result-object v3

    .line 349
    check-cast v3, Landroid/view/View;

    .line 350
    .line 351
    if-eqz v3, :cond_c

    .line 352
    .line 353
    invoke-virtual {v9, v3}, Lf0/o;->s(Landroid/view/View;)Z

    .line 354
    .line 355
    .line 356
    move-result v11

    .line 357
    if-eqz v11, :cond_c

    .line 358
    .line 359
    invoke-virtual {v0, v2}, Lq/k;->h(I)Ljava/lang/Object;

    .line 360
    .line 361
    .line 362
    move-result-object v11

    .line 363
    iget-object v12, v6, LH0/q;->d:Ljava/lang/Object;

    .line 364
    .line 365
    check-cast v12, Lq/b;

    .line 366
    .line 367
    const/4 v13, 0x0

    .line 368
    invoke-virtual {v12, v11, v13}, Lq/k;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    .line 370
    .line 371
    move-result-object v11

    .line 372
    check-cast v11, Landroid/view/View;

    .line 373
    .line 374
    if-eqz v11, :cond_c

    .line 375
    .line 376
    invoke-virtual {v9, v11}, Lf0/o;->s(Landroid/view/View;)Z

    .line 377
    .line 378
    .line 379
    move-result v12

    .line 380
    if-eqz v12, :cond_c

    .line 381
    .line 382
    invoke-virtual {v7, v3, v13}, Lq/k;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    .line 384
    .line 385
    move-result-object v12

    .line 386
    check-cast v12, Lf0/u;

    .line 387
    .line 388
    invoke-virtual {v8, v11, v13}, Lq/k;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 389
    .line 390
    .line 391
    move-result-object v14

    .line 392
    check-cast v14, Lf0/u;

    .line 393
    .line 394
    if-eqz v12, :cond_c

    .line 395
    .line 396
    if-eqz v14, :cond_c

    .line 397
    .line 398
    iget-object v13, v9, Lf0/o;->k:Ljava/util/ArrayList;

    .line 399
    .line 400
    invoke-virtual {v13, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 401
    .line 402
    .line 403
    iget-object v12, v9, Lf0/o;->l:Ljava/util/ArrayList;

    .line 404
    .line 405
    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 406
    .line 407
    .line 408
    invoke-virtual {v7, v3}, Lq/k;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    .line 410
    .line 411
    invoke-virtual {v8, v11}, Lq/k;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 412
    .line 413
    .line 414
    :cond_c
    const/4 v3, 0x1

    .line 415
    add-int/2addr v2, v3

    .line 416
    goto :goto_5

    .line 417
    :cond_d
    const/4 v3, 0x1

    .line 418
    iget v0, v7, Lq/k;->c:I

    .line 419
    .line 420
    sub-int/2addr v0, v3

    .line 421
    :goto_6
    if-ltz v0, :cond_4

    .line 422
    .line 423
    invoke-virtual {v7, v0}, Lq/k;->h(I)Ljava/lang/Object;

    .line 424
    .line 425
    .line 426
    move-result-object v1

    .line 427
    check-cast v1, Landroid/view/View;

    .line 428
    .line 429
    if-eqz v1, :cond_e

    .line 430
    .line 431
    invoke-virtual {v9, v1}, Lf0/o;->s(Landroid/view/View;)Z

    .line 432
    .line 433
    .line 434
    move-result v2

    .line 435
    if-eqz v2, :cond_e

    .line 436
    .line 437
    invoke-virtual {v8, v1}, Lq/k;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    .line 439
    .line 440
    move-result-object v1

    .line 441
    check-cast v1, Lf0/u;

    .line 442
    .line 443
    if-eqz v1, :cond_e

    .line 444
    .line 445
    iget-object v2, v1, Lf0/u;->b:Landroid/view/View;

    .line 446
    .line 447
    invoke-virtual {v9, v2}, Lf0/o;->s(Landroid/view/View;)Z

    .line 448
    .line 449
    .line 450
    move-result v2

    .line 451
    if-eqz v2, :cond_e

    .line 452
    .line 453
    invoke-virtual {v7, v0}, Lq/k;->i(I)Ljava/lang/Object;

    .line 454
    .line 455
    .line 456
    move-result-object v2

    .line 457
    check-cast v2, Lf0/u;

    .line 458
    .line 459
    iget-object v3, v9, Lf0/o;->k:Ljava/util/ArrayList;

    .line 460
    .line 461
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 462
    .line 463
    .line 464
    iget-object v2, v9, Lf0/o;->l:Ljava/util/ArrayList;

    .line 465
    .line 466
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 467
    .line 468
    .line 469
    :cond_e
    add-int/lit8 v0, v0, -0x1

    .line 470
    .line 471
    goto :goto_6

    .line 472
    :goto_7
    add-int/2addr v10, v0

    .line 473
    move-object/from16 v0, p0

    .line 474
    .line 475
    const/4 v1, 0x1

    .line 476
    const/4 v2, 0x0

    .line 477
    const/4 v3, 0x0

    .line 478
    goto/16 :goto_2

    .line 479
    .line 480
    :cond_f
    const/4 v0, 0x0

    .line 481
    :goto_8
    iget v1, v7, Lq/k;->c:I

    .line 482
    .line 483
    if-ge v0, v1, :cond_11

    .line 484
    .line 485
    invoke-virtual {v7, v0}, Lq/k;->j(I)Ljava/lang/Object;

    .line 486
    .line 487
    .line 488
    move-result-object v1

    .line 489
    check-cast v1, Lf0/u;

    .line 490
    .line 491
    iget-object v2, v1, Lf0/u;->b:Landroid/view/View;

    .line 492
    .line 493
    invoke-virtual {v9, v2}, Lf0/o;->s(Landroid/view/View;)Z

    .line 494
    .line 495
    .line 496
    move-result v2

    .line 497
    if-eqz v2, :cond_10

    .line 498
    .line 499
    iget-object v2, v9, Lf0/o;->k:Ljava/util/ArrayList;

    .line 500
    .line 501
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 502
    .line 503
    .line 504
    iget-object v1, v9, Lf0/o;->l:Ljava/util/ArrayList;

    .line 505
    .line 506
    const/4 v2, 0x0

    .line 507
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 508
    .line 509
    .line 510
    :cond_10
    const/4 v1, 0x1

    .line 511
    add-int/2addr v0, v1

    .line 512
    goto :goto_8

    .line 513
    :cond_11
    const/4 v2, 0x0

    .line 514
    :goto_9
    iget v0, v8, Lq/k;->c:I

    .line 515
    .line 516
    if-ge v2, v0, :cond_13

    .line 517
    .line 518
    invoke-virtual {v8, v2}, Lq/k;->j(I)Ljava/lang/Object;

    .line 519
    .line 520
    .line 521
    move-result-object v0

    .line 522
    check-cast v0, Lf0/u;

    .line 523
    .line 524
    iget-object v1, v0, Lf0/u;->b:Landroid/view/View;

    .line 525
    .line 526
    invoke-virtual {v9, v1}, Lf0/o;->s(Landroid/view/View;)Z

    .line 527
    .line 528
    .line 529
    move-result v1

    .line 530
    if-eqz v1, :cond_12

    .line 531
    .line 532
    iget-object v1, v9, Lf0/o;->l:Ljava/util/ArrayList;

    .line 533
    .line 534
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 535
    .line 536
    .line 537
    iget-object v0, v9, Lf0/o;->k:Ljava/util/ArrayList;

    .line 538
    .line 539
    const/4 v1, 0x0

    .line 540
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 541
    .line 542
    .line 543
    :cond_12
    const/4 v0, 0x1

    .line 544
    add-int/2addr v2, v0

    .line 545
    goto :goto_9

    .line 546
    :cond_13
    invoke-static {}, Lf0/o;->o()Lq/b;

    .line 547
    .line 548
    .line 549
    move-result-object v0

    .line 550
    iget v1, v0, Lq/k;->c:I

    .line 551
    .line 552
    sget-object v2, Lf0/x;->a:LF0/e;

    .line 553
    .line 554
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 555
    .line 556
    const/16 v3, 0x12

    .line 557
    .line 558
    if-lt v2, v3, :cond_14

    .line 559
    .line 560
    new-instance v2, Lf0/H;

    .line 561
    .line 562
    invoke-direct {v2, v4}, Lf0/H;-><init>(Landroid/view/View;)V

    .line 563
    .line 564
    .line 565
    :goto_a
    const/4 v3, 0x1

    .line 566
    goto :goto_b

    .line 567
    :cond_14
    new-instance v2, Lf0/G;

    .line 568
    .line 569
    invoke-virtual {v4}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    .line 570
    .line 571
    .line 572
    move-result-object v3

    .line 573
    invoke-direct {v2, v3}, Lf0/G;-><init>(Landroid/os/IBinder;)V

    .line 574
    .line 575
    .line 576
    goto :goto_a

    .line 577
    :goto_b
    sub-int/2addr v1, v3

    .line 578
    :goto_c
    if-ltz v1, :cond_1b

    .line 579
    .line 580
    invoke-virtual {v0, v1}, Lq/k;->h(I)Ljava/lang/Object;

    .line 581
    .line 582
    .line 583
    move-result-object v3

    .line 584
    check-cast v3, Landroid/animation/Animator;

    .line 585
    .line 586
    if-eqz v3, :cond_19

    .line 587
    .line 588
    const/4 v5, 0x0

    .line 589
    invoke-virtual {v0, v3, v5}, Lq/k;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    .line 591
    .line 592
    move-result-object v6

    .line 593
    check-cast v6, Lf0/m;

    .line 594
    .line 595
    if-eqz v6, :cond_19

    .line 596
    .line 597
    iget-object v5, v6, Lf0/m;->a:Landroid/view/View;

    .line 598
    .line 599
    if-eqz v5, :cond_19

    .line 600
    .line 601
    iget-object v7, v6, Lf0/m;->d:Lf0/I;

    .line 602
    .line 603
    invoke-virtual {v2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 604
    .line 605
    .line 606
    move-result v7

    .line 607
    if-eqz v7, :cond_19

    .line 608
    .line 609
    const/4 v7, 0x1

    .line 610
    invoke-virtual {v9, v5, v7}, Lf0/o;->q(Landroid/view/View;Z)Lf0/u;

    .line 611
    .line 612
    .line 613
    move-result-object v8

    .line 614
    invoke-virtual {v9, v5, v7}, Lf0/o;->n(Landroid/view/View;Z)Lf0/u;

    .line 615
    .line 616
    .line 617
    move-result-object v10

    .line 618
    if-nez v8, :cond_15

    .line 619
    .line 620
    if-nez v10, :cond_15

    .line 621
    .line 622
    iget-object v7, v9, Lf0/o;->h:LH0/q;

    .line 623
    .line 624
    iget-object v7, v7, LH0/q;->a:Ljava/lang/Object;

    .line 625
    .line 626
    check-cast v7, Lq/b;

    .line 627
    .line 628
    const/4 v11, 0x0

    .line 629
    invoke-virtual {v7, v5, v11}, Lq/k;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 630
    .line 631
    .line 632
    move-result-object v5

    .line 633
    move-object v10, v5

    .line 634
    check-cast v10, Lf0/u;

    .line 635
    .line 636
    goto :goto_d

    .line 637
    :cond_15
    const/4 v11, 0x0

    .line 638
    :goto_d
    if-nez v8, :cond_16

    .line 639
    .line 640
    if-eqz v10, :cond_1a

    .line 641
    .line 642
    :cond_16
    iget-object v5, v6, Lf0/m;->e:Lf0/o;

    .line 643
    .line 644
    iget-object v6, v6, Lf0/m;->c:Lf0/u;

    .line 645
    .line 646
    invoke-virtual {v5, v6, v10}, Lf0/o;->r(Lf0/u;Lf0/u;)Z

    .line 647
    .line 648
    .line 649
    move-result v5

    .line 650
    if-eqz v5, :cond_1a

    .line 651
    .line 652
    invoke-virtual {v3}, Landroid/animation/Animator;->isRunning()Z

    .line 653
    .line 654
    .line 655
    move-result v5

    .line 656
    if-nez v5, :cond_18

    .line 657
    .line 658
    invoke-virtual {v3}, Landroid/animation/Animator;->isStarted()Z

    .line 659
    .line 660
    .line 661
    move-result v5

    .line 662
    if-eqz v5, :cond_17

    .line 663
    .line 664
    goto :goto_e

    .line 665
    :cond_17
    invoke-virtual {v0, v3}, Lq/k;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 666
    .line 667
    .line 668
    goto :goto_f

    .line 669
    :cond_18
    :goto_e
    invoke-virtual {v3}, Landroid/animation/Animator;->cancel()V

    .line 670
    .line 671
    .line 672
    goto :goto_f

    .line 673
    :cond_19
    const/4 v11, 0x0

    .line 674
    :cond_1a
    :goto_f
    add-int/lit8 v1, v1, -0x1

    .line 675
    .line 676
    goto :goto_c

    .line 677
    :cond_1b
    iget-object v5, v9, Lf0/o;->g:LH0/q;

    .line 678
    .line 679
    iget-object v6, v9, Lf0/o;->h:LH0/q;

    .line 680
    .line 681
    iget-object v7, v9, Lf0/o;->k:Ljava/util/ArrayList;

    .line 682
    .line 683
    iget-object v8, v9, Lf0/o;->l:Ljava/util/ArrayList;

    .line 684
    .line 685
    move-object v3, v9

    .line 686
    invoke-virtual/range {v3 .. v8}, Lf0/o;->l(Landroid/view/ViewGroup;LH0/q;LH0/q;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 687
    .line 688
    .line 689
    invoke-virtual {v9}, Lf0/o;->x()V

    .line 690
    .line 691
    .line 692
    const/4 v0, 0x1

    .line 693
    return v0
.end method

.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lf0/r;->b:Landroid/view/ViewGroup;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 11
    .line 12
    .line 13
    sget-object p1, Lf0/s;->c:Ljava/util/ArrayList;

    .line 14
    .line 15
    iget-object v0, p0, Lf0/r;->b:Landroid/view/ViewGroup;

    .line 16
    .line 17
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lf0/s;->b()Lq/b;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    const/4 v1, 0x0

    .line 25
    invoke-virtual {p1, v0, v1}, Lq/k;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    check-cast p1, Ljava/util/ArrayList;

    .line 30
    .line 31
    if-eqz p1, :cond_0

    .line 32
    .line 33
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    if-lez v1, :cond_0

    .line 38
    .line 39
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 44
    .line 45
    .line 46
    move-result v1

    .line 47
    if-eqz v1, :cond_0

    .line 48
    .line 49
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    check-cast v1, Lf0/o;

    .line 54
    .line 55
    invoke-virtual {v1, v0}, Lf0/o;->w(Landroid/view/View;)V

    .line 56
    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_0
    iget-object p1, p0, Lf0/r;->a:Lf0/o;

    .line 60
    .line 61
    const/4 v0, 0x1

    .line 62
    invoke-virtual {p1, v0}, Lf0/o;->i(Z)V

    .line 63
    .line 64
    .line 65
    return-void
.end method
