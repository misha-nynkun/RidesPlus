.class public final Lg/e;
.super Lg/g;
.source "SourceFile"

# interfaces
.implements LE/e;


# instance fields
.field public n:Lg/b;

.field public o:Z

.field public p:Lg/b;

.field public q:LP/i;

.field public r:I

.field public s:I

.field public t:Z


# direct methods
.method public constructor <init>(Lg/b;Landroid/content/res/Resources;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lg/g;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lg/e;->r:I

    .line 6
    .line 7
    iput v0, p0, Lg/e;->s:I

    .line 8
    .line 9
    new-instance v0, Lg/b;

    .line 10
    .line 11
    invoke-direct {v0, p1, p0, p2}, Lg/b;-><init>(Lg/b;Lg/e;Landroid/content/res/Resources;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, v0}, Lg/e;->d(Lg/b;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-virtual {p0, p1}, Lg/e;->onStateChange([I)Z

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Lg/e;->jumpToCurrentState()V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public static e(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Lg/e;
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    move-object/from16 v4, p4

    .line 10
    .line 11
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v5

    .line 15
    const-string v6, "animated-selector"

    .line 16
    .line 17
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v6

    .line 21
    if-eqz v6, :cond_1e

    .line 22
    .line 23
    new-instance v5, Lg/e;

    .line 24
    .line 25
    const/4 v6, 0x0

    .line 26
    invoke-direct {v5, v6, v6}, Lg/e;-><init>(Lg/b;Landroid/content/res/Resources;)V

    .line 27
    .line 28
    .line 29
    sget-object v7, Lh/d;->a:[I

    .line 30
    .line 31
    invoke-static {v1, v4, v3, v7}, LC/b;->h(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 32
    .line 33
    .line 34
    move-result-object v7

    .line 35
    const/4 v8, 0x1

    .line 36
    invoke-virtual {v7, v8, v8}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 37
    .line 38
    .line 39
    move-result v9

    .line 40
    invoke-virtual {v5, v9, v8}, Lg/e;->setVisible(ZZ)Z

    .line 41
    .line 42
    .line 43
    iget-object v9, v5, Lg/e;->p:Lg/b;

    .line 44
    .line 45
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 46
    .line 47
    const/16 v11, 0x15

    .line 48
    .line 49
    if-lt v10, v11, :cond_0

    .line 50
    .line 51
    iget v10, v9, Lg/b;->d:I

    .line 52
    .line 53
    invoke-static {v7}, Lh/c;->b(Landroid/content/res/TypedArray;)I

    .line 54
    .line 55
    .line 56
    move-result v12

    .line 57
    or-int/2addr v10, v12

    .line 58
    iput v10, v9, Lg/b;->d:I

    .line 59
    .line 60
    :cond_0
    iget-boolean v10, v9, Lg/b;->i:Z

    .line 61
    .line 62
    const/4 v12, 0x2

    .line 63
    invoke-virtual {v7, v12, v10}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 64
    .line 65
    .line 66
    move-result v10

    .line 67
    iput-boolean v10, v9, Lg/b;->i:Z

    .line 68
    .line 69
    iget-boolean v10, v9, Lg/b;->l:Z

    .line 70
    .line 71
    const/4 v13, 0x3

    .line 72
    invoke-virtual {v7, v13, v10}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 73
    .line 74
    .line 75
    move-result v10

    .line 76
    iput-boolean v10, v9, Lg/b;->l:Z

    .line 77
    .line 78
    iget v10, v9, Lg/b;->y:I

    .line 79
    .line 80
    const/4 v14, 0x4

    .line 81
    invoke-virtual {v7, v14, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 82
    .line 83
    .line 84
    move-result v10

    .line 85
    iput v10, v9, Lg/b;->y:I

    .line 86
    .line 87
    const/4 v10, 0x5

    .line 88
    iget v15, v9, Lg/b;->z:I

    .line 89
    .line 90
    invoke-virtual {v7, v10, v15}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 91
    .line 92
    .line 93
    move-result v10

    .line 94
    iput v10, v9, Lg/b;->z:I

    .line 95
    .line 96
    iget-boolean v9, v9, Lg/b;->w:Z

    .line 97
    .line 98
    const/4 v10, 0x0

    .line 99
    invoke-virtual {v7, v10, v9}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 100
    .line 101
    .line 102
    move-result v9

    .line 103
    invoke-virtual {v5, v9}, Lg/g;->setDither(Z)V

    .line 104
    .line 105
    .line 106
    iget-object v9, v5, Lg/g;->a:Lg/b;

    .line 107
    .line 108
    if-eqz v1, :cond_2

    .line 109
    .line 110
    iput-object v1, v9, Lg/b;->b:Landroid/content/res/Resources;

    .line 111
    .line 112
    invoke-virtual/range {p1 .. p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 113
    .line 114
    .line 115
    move-result-object v15

    .line 116
    iget v15, v15, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 117
    .line 118
    if-nez v15, :cond_1

    .line 119
    .line 120
    const/16 v15, 0xa0

    .line 121
    .line 122
    :cond_1
    iget v6, v9, Lg/b;->c:I

    .line 123
    .line 124
    iput v15, v9, Lg/b;->c:I

    .line 125
    .line 126
    if-eq v6, v15, :cond_3

    .line 127
    .line 128
    iput-boolean v10, v9, Lg/b;->m:Z

    .line 129
    .line 130
    iput-boolean v10, v9, Lg/b;->j:Z

    .line 131
    .line 132
    goto :goto_0

    .line 133
    :cond_2
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 134
    .line 135
    .line 136
    :cond_3
    :goto_0
    invoke-virtual {v7}, Landroid/content/res/TypedArray;->recycle()V

    .line 137
    .line 138
    .line 139
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 140
    .line 141
    .line 142
    move-result v6

    .line 143
    add-int/2addr v6, v8

    .line 144
    :goto_1
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 145
    .line 146
    .line 147
    move-result v7

    .line 148
    if-eq v7, v8, :cond_1d

    .line 149
    .line 150
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 151
    .line 152
    .line 153
    move-result v9

    .line 154
    if-ge v9, v6, :cond_4

    .line 155
    .line 156
    if-eq v7, v13, :cond_1d

    .line 157
    .line 158
    :cond_4
    if-eq v7, v12, :cond_5

    .line 159
    .line 160
    goto :goto_1

    .line 161
    :cond_5
    if-le v9, v6, :cond_6

    .line 162
    .line 163
    goto :goto_1

    .line 164
    :cond_6
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v7

    .line 168
    const-string v9, "item"

    .line 169
    .line 170
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 171
    .line 172
    .line 173
    move-result v7

    .line 174
    const/4 v9, -0x1

    .line 175
    if-eqz v7, :cond_11

    .line 176
    .line 177
    sget-object v7, Lh/d;->b:[I

    .line 178
    .line 179
    invoke-static {v1, v4, v3, v7}, LC/b;->h(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 180
    .line 181
    .line 182
    move-result-object v7

    .line 183
    invoke-virtual {v7, v10, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 184
    .line 185
    .line 186
    move-result v15

    .line 187
    invoke-virtual {v7, v8, v9}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 188
    .line 189
    .line 190
    move-result v9

    .line 191
    if-lez v9, :cond_7

    .line 192
    .line 193
    invoke-static {}, Ll/T0;->d()Ll/T0;

    .line 194
    .line 195
    .line 196
    move-result-object v13

    .line 197
    invoke-virtual {v13, v0, v9}, Ll/T0;->f(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 198
    .line 199
    .line 200
    move-result-object v9

    .line 201
    goto :goto_2

    .line 202
    :cond_7
    const/4 v9, 0x0

    .line 203
    :goto_2
    invoke-virtual {v7}, Landroid/content/res/TypedArray;->recycle()V

    .line 204
    .line 205
    .line 206
    invoke-interface/range {p3 .. p3}, Landroid/util/AttributeSet;->getAttributeCount()I

    .line 207
    .line 208
    .line 209
    move-result v7

    .line 210
    new-array v13, v7, [I

    .line 211
    .line 212
    const/4 v8, 0x0

    .line 213
    const/4 v11, 0x0

    .line 214
    :goto_3
    if-ge v8, v7, :cond_a

    .line 215
    .line 216
    invoke-interface {v3, v8}, Landroid/util/AttributeSet;->getAttributeNameResource(I)I

    .line 217
    .line 218
    .line 219
    move-result v12

    .line 220
    if-eqz v12, :cond_9

    .line 221
    .line 222
    const v14, 0x10100d0

    .line 223
    .line 224
    .line 225
    if-eq v12, v14, :cond_9

    .line 226
    .line 227
    const v14, 0x1010199

    .line 228
    .line 229
    .line 230
    if-eq v12, v14, :cond_9

    .line 231
    .line 232
    add-int/lit8 v14, v11, 0x1

    .line 233
    .line 234
    invoke-interface {v3, v8, v10}, Landroid/util/AttributeSet;->getAttributeBooleanValue(IZ)Z

    .line 235
    .line 236
    .line 237
    move-result v17

    .line 238
    if-eqz v17, :cond_8

    .line 239
    .line 240
    goto :goto_4

    .line 241
    :cond_8
    neg-int v12, v12

    .line 242
    :goto_4
    aput v12, v13, v11

    .line 243
    .line 244
    move v11, v14

    .line 245
    :cond_9
    add-int/lit8 v8, v8, 0x1

    .line 246
    .line 247
    const/4 v12, 0x2

    .line 248
    const/4 v14, 0x4

    .line 249
    goto :goto_3

    .line 250
    :cond_a
    invoke-static {v13, v11}, Landroid/util/StateSet;->trimStateSet([II)[I

    .line 251
    .line 252
    .line 253
    move-result-object v7

    .line 254
    const-string v8, ": <item> tag requires a \'drawable\' attribute or child tag defining a drawable"

    .line 255
    .line 256
    if-nez v9, :cond_f

    .line 257
    .line 258
    :goto_5
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 259
    .line 260
    .line 261
    move-result v9

    .line 262
    const/4 v11, 0x4

    .line 263
    if-ne v9, v11, :cond_b

    .line 264
    .line 265
    goto :goto_5

    .line 266
    :cond_b
    const/4 v11, 0x2

    .line 267
    if-ne v9, v11, :cond_e

    .line 268
    .line 269
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object v9

    .line 273
    const-string v11, "vector"

    .line 274
    .line 275
    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 276
    .line 277
    .line 278
    move-result v9

    .line 279
    if-eqz v9, :cond_c

    .line 280
    .line 281
    new-instance v9, Lg0/q;

    .line 282
    .line 283
    invoke-direct {v9}, Lg0/q;-><init>()V

    .line 284
    .line 285
    .line 286
    invoke-virtual {v9, v1, v2, v3, v4}, Lg0/q;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V

    .line 287
    .line 288
    .line 289
    goto :goto_6

    .line 290
    :cond_c
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 291
    .line 292
    const/16 v11, 0x15

    .line 293
    .line 294
    if-lt v9, v11, :cond_d

    .line 295
    .line 296
    invoke-static/range {p1 .. p4}, Lh/c;->a(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 297
    .line 298
    .line 299
    move-result-object v9

    .line 300
    goto :goto_6

    .line 301
    :cond_d
    invoke-static/range {p1 .. p3}, Landroid/graphics/drawable/Drawable;->createFromXmlInner(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)Landroid/graphics/drawable/Drawable;

    .line 302
    .line 303
    .line 304
    move-result-object v9

    .line 305
    goto :goto_6

    .line 306
    :cond_e
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    .line 307
    .line 308
    new-instance v1, Ljava/lang/StringBuilder;

    .line 309
    .line 310
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 311
    .line 312
    .line 313
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    .line 314
    .line 315
    .line 316
    move-result-object v2

    .line 317
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    .line 319
    .line 320
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 321
    .line 322
    .line 323
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 324
    .line 325
    .line 326
    move-result-object v1

    .line 327
    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .line 328
    .line 329
    .line 330
    throw v0

    .line 331
    :cond_f
    :goto_6
    if-eqz v9, :cond_10

    .line 332
    .line 333
    iget-object v8, v5, Lg/e;->p:Lg/b;

    .line 334
    .line 335
    invoke-virtual {v8, v9}, Lg/b;->a(Landroid/graphics/drawable/Drawable;)I

    .line 336
    .line 337
    .line 338
    move-result v9

    .line 339
    iget-object v11, v8, Lg/b;->H:[[I

    .line 340
    .line 341
    aput-object v7, v11, v9

    .line 342
    .line 343
    iget-object v7, v8, Lg/b;->J:Lq/l;

    .line 344
    .line 345
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 346
    .line 347
    .line 348
    move-result-object v8

    .line 349
    invoke-virtual {v7, v9, v8}, Lq/l;->d(ILjava/lang/Object;)V

    .line 350
    .line 351
    .line 352
    :goto_7
    const/4 v8, 0x1

    .line 353
    :goto_8
    const/16 v11, 0x15

    .line 354
    .line 355
    const/4 v12, 0x2

    .line 356
    const/4 v13, 0x3

    .line 357
    const/4 v14, 0x4

    .line 358
    goto/16 :goto_1

    .line 359
    .line 360
    :cond_10
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    .line 361
    .line 362
    new-instance v1, Ljava/lang/StringBuilder;

    .line 363
    .line 364
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 365
    .line 366
    .line 367
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    .line 368
    .line 369
    .line 370
    move-result-object v2

    .line 371
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 372
    .line 373
    .line 374
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    .line 376
    .line 377
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 378
    .line 379
    .line 380
    move-result-object v1

    .line 381
    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .line 382
    .line 383
    .line 384
    throw v0

    .line 385
    :cond_11
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 386
    .line 387
    .line 388
    move-result-object v7

    .line 389
    const-string v8, "transition"

    .line 390
    .line 391
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 392
    .line 393
    .line 394
    move-result v7

    .line 395
    if-eqz v7, :cond_1c

    .line 396
    .line 397
    sget-object v7, Lh/d;->c:[I

    .line 398
    .line 399
    invoke-static {v1, v4, v3, v7}, LC/b;->h(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 400
    .line 401
    .line 402
    move-result-object v7

    .line 403
    const/4 v8, 0x2

    .line 404
    invoke-virtual {v7, v8, v9}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 405
    .line 406
    .line 407
    move-result v11

    .line 408
    const/4 v8, 0x1

    .line 409
    invoke-virtual {v7, v8, v9}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 410
    .line 411
    .line 412
    move-result v12

    .line 413
    invoke-virtual {v7, v10, v9}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 414
    .line 415
    .line 416
    move-result v13

    .line 417
    if-lez v13, :cond_12

    .line 418
    .line 419
    invoke-static {}, Ll/T0;->d()Ll/T0;

    .line 420
    .line 421
    .line 422
    move-result-object v14

    .line 423
    invoke-virtual {v14, v0, v13}, Ll/T0;->f(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 424
    .line 425
    .line 426
    move-result-object v13

    .line 427
    :goto_9
    const/4 v14, 0x3

    .line 428
    goto :goto_a

    .line 429
    :cond_12
    const/4 v13, 0x0

    .line 430
    goto :goto_9

    .line 431
    :goto_a
    invoke-virtual {v7, v14, v10}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 432
    .line 433
    .line 434
    move-result v15

    .line 435
    invoke-virtual {v7}, Landroid/content/res/TypedArray;->recycle()V

    .line 436
    .line 437
    .line 438
    const-string v7, ": <transition> tag requires a \'drawable\' attribute or child tag defining a drawable"

    .line 439
    .line 440
    if-nez v13, :cond_14

    .line 441
    .line 442
    :goto_b
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 443
    .line 444
    .line 445
    move-result v13

    .line 446
    const/4 v8, 0x4

    .line 447
    if-ne v13, v8, :cond_13

    .line 448
    .line 449
    const/4 v8, 0x1

    .line 450
    goto :goto_b

    .line 451
    :cond_13
    const/4 v8, 0x2

    .line 452
    if-ne v13, v8, :cond_17

    .line 453
    .line 454
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 455
    .line 456
    .line 457
    move-result-object v13

    .line 458
    const-string v8, "animated-vector"

    .line 459
    .line 460
    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 461
    .line 462
    .line 463
    move-result v8

    .line 464
    if-eqz v8, :cond_15

    .line 465
    .line 466
    new-instance v13, Lg0/e;

    .line 467
    .line 468
    invoke-direct {v13, v0}, Lg0/e;-><init>(Landroid/content/Context;)V

    .line 469
    .line 470
    .line 471
    invoke-virtual {v13, v1, v2, v3, v4}, Lg0/e;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V

    .line 472
    .line 473
    .line 474
    :cond_14
    :goto_c
    const/16 v8, 0x15

    .line 475
    .line 476
    goto :goto_e

    .line 477
    :cond_15
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 478
    .line 479
    const/16 v13, 0x15

    .line 480
    .line 481
    if-lt v8, v13, :cond_16

    .line 482
    .line 483
    invoke-static/range {p1 .. p4}, Lh/c;->a(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    .line 484
    .line 485
    .line 486
    move-result-object v8

    .line 487
    :goto_d
    move-object v13, v8

    .line 488
    goto :goto_c

    .line 489
    :cond_16
    invoke-static/range {p1 .. p3}, Landroid/graphics/drawable/Drawable;->createFromXmlInner(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)Landroid/graphics/drawable/Drawable;

    .line 490
    .line 491
    .line 492
    move-result-object v8

    .line 493
    goto :goto_d

    .line 494
    :cond_17
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    .line 495
    .line 496
    new-instance v1, Ljava/lang/StringBuilder;

    .line 497
    .line 498
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 499
    .line 500
    .line 501
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    .line 502
    .line 503
    .line 504
    move-result-object v2

    .line 505
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 506
    .line 507
    .line 508
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 509
    .line 510
    .line 511
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 512
    .line 513
    .line 514
    move-result-object v1

    .line 515
    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .line 516
    .line 517
    .line 518
    throw v0

    .line 519
    :goto_e
    if-eqz v13, :cond_1b

    .line 520
    .line 521
    if-eq v11, v9, :cond_1a

    .line 522
    .line 523
    if-eq v12, v9, :cond_1a

    .line 524
    .line 525
    iget-object v7, v5, Lg/e;->p:Lg/b;

    .line 526
    .line 527
    invoke-virtual {v7, v13}, Lg/b;->a(Landroid/graphics/drawable/Drawable;)I

    .line 528
    .line 529
    .line 530
    move-result v9

    .line 531
    int-to-long v10, v11

    .line 532
    const/16 v16, 0x20

    .line 533
    .line 534
    shl-long v17, v10, v16

    .line 535
    .line 536
    int-to-long v13, v12

    .line 537
    move/from16 v19, v9

    .line 538
    .line 539
    or-long v8, v17, v13

    .line 540
    .line 541
    if-eqz v15, :cond_18

    .line 542
    .line 543
    const-wide v17, 0x200000000L

    .line 544
    .line 545
    .line 546
    .line 547
    .line 548
    goto :goto_f

    .line 549
    :cond_18
    const-wide/16 v17, 0x0

    .line 550
    .line 551
    :goto_f
    iget-object v12, v7, Lg/b;->I:Lq/e;

    .line 552
    .line 553
    move/from16 v0, v19

    .line 554
    .line 555
    int-to-long v0, v0

    .line 556
    or-long v20, v0, v17

    .line 557
    .line 558
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 559
    .line 560
    .line 561
    move-result-object v2

    .line 562
    invoke-virtual {v12, v8, v9, v2}, Lq/e;->a(JLjava/lang/Long;)V

    .line 563
    .line 564
    .line 565
    if-eqz v15, :cond_19

    .line 566
    .line 567
    shl-long v8, v13, v16

    .line 568
    .line 569
    or-long/2addr v8, v10

    .line 570
    iget-object v2, v7, Lg/b;->I:Lq/e;

    .line 571
    .line 572
    const-wide v10, 0x100000000L

    .line 573
    .line 574
    .line 575
    .line 576
    .line 577
    or-long/2addr v0, v10

    .line 578
    or-long v0, v0, v17

    .line 579
    .line 580
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 581
    .line 582
    .line 583
    move-result-object v0

    .line 584
    invoke-virtual {v2, v8, v9, v0}, Lq/e;->a(JLjava/lang/Long;)V

    .line 585
    .line 586
    .line 587
    :cond_19
    move-object/from16 v0, p0

    .line 588
    .line 589
    move-object/from16 v1, p1

    .line 590
    .line 591
    move-object/from16 v2, p2

    .line 592
    .line 593
    const/4 v8, 0x1

    .line 594
    const/4 v10, 0x0

    .line 595
    goto/16 :goto_8

    .line 596
    .line 597
    :cond_1a
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    .line 598
    .line 599
    new-instance v1, Ljava/lang/StringBuilder;

    .line 600
    .line 601
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 602
    .line 603
    .line 604
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    .line 605
    .line 606
    .line 607
    move-result-object v2

    .line 608
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 609
    .line 610
    .line 611
    const-string v2, ": <transition> tag requires \'fromId\' & \'toId\' attributes"

    .line 612
    .line 613
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 614
    .line 615
    .line 616
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 617
    .line 618
    .line 619
    move-result-object v1

    .line 620
    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .line 621
    .line 622
    .line 623
    throw v0

    .line 624
    :cond_1b
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    .line 625
    .line 626
    new-instance v1, Ljava/lang/StringBuilder;

    .line 627
    .line 628
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 629
    .line 630
    .line 631
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    .line 632
    .line 633
    .line 634
    move-result-object v2

    .line 635
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 636
    .line 637
    .line 638
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 639
    .line 640
    .line 641
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 642
    .line 643
    .line 644
    move-result-object v1

    .line 645
    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .line 646
    .line 647
    .line 648
    throw v0

    .line 649
    :cond_1c
    move-object/from16 v0, p0

    .line 650
    .line 651
    move-object/from16 v1, p1

    .line 652
    .line 653
    move-object/from16 v2, p2

    .line 654
    .line 655
    goto/16 :goto_7

    .line 656
    .line 657
    :cond_1d
    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getState()[I

    .line 658
    .line 659
    .line 660
    move-result-object v0

    .line 661
    invoke-virtual {v5, v0}, Lg/e;->onStateChange([I)Z

    .line 662
    .line 663
    .line 664
    return-object v5

    .line 665
    :cond_1e
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    .line 666
    .line 667
    new-instance v1, Ljava/lang/StringBuilder;

    .line 668
    .line 669
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 670
    .line 671
    .line 672
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    .line 673
    .line 674
    .line 675
    move-result-object v2

    .line 676
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 677
    .line 678
    .line 679
    const-string v2, ": invalid animated-selector tag "

    .line 680
    .line 681
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 682
    .line 683
    .line 684
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 685
    .line 686
    .line 687
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 688
    .line 689
    .line 690
    move-result-object v1

    .line 691
    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .line 692
    .line 693
    .line 694
    goto :goto_11

    .line 695
    :goto_10
    throw v0

    .line 696
    :goto_11
    goto :goto_10
.end method


# virtual methods
.method public final applyTheme(Landroid/content/res/Resources$Theme;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Lg/g;->applyTheme(Landroid/content/res/Resources$Theme;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    invoke-virtual {p0, p1}, Lg/e;->onStateChange([I)Z

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final d(Lg/b;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lg/g;->a:Lg/b;

    .line 2
    .line 3
    iget v0, p0, Lg/g;->g:I

    .line 4
    .line 5
    if-ltz v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p1, v0}, Lg/b;->d(I)Landroid/graphics/drawable/Drawable;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Lg/g;->c:Landroid/graphics/drawable/Drawable;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    invoke-virtual {p0, v0}, Lg/g;->b(Landroid/graphics/drawable/Drawable;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    const/4 v0, 0x0

    .line 19
    iput-object v0, p0, Lg/g;->d:Landroid/graphics/drawable/Drawable;

    .line 20
    .line 21
    instance-of v0, p1, Lg/b;

    .line 22
    .line 23
    if-eqz v0, :cond_1

    .line 24
    .line 25
    iput-object p1, p0, Lg/e;->n:Lg/b;

    .line 26
    .line 27
    :cond_1
    if-eqz v0, :cond_2

    .line 28
    .line 29
    iput-object p1, p0, Lg/e;->p:Lg/b;

    .line 30
    .line 31
    :cond_2
    return-void
.end method

.method public final f()Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 1
    iget-boolean v0, p0, Lg/e;->o:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-super {p0}, Lg/g;->mutate()Landroid/graphics/drawable/Drawable;

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lg/e;->n:Lg/b;

    .line 9
    .line 10
    iget-object v1, v0, Lg/b;->I:Lq/e;

    .line 11
    .line 12
    invoke-virtual {v1}, Lq/e;->c()Lq/e;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    iput-object v1, v0, Lg/b;->I:Lq/e;

    .line 17
    .line 18
    iget-object v1, v0, Lg/b;->J:Lq/l;

    .line 19
    .line 20
    invoke-virtual {v1}, Lq/l;->b()Lq/l;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    iput-object v1, v0, Lg/b;->J:Lq/l;

    .line 25
    .line 26
    const/4 v0, 0x1

    .line 27
    iput-boolean v0, p0, Lg/e;->o:Z

    .line 28
    .line 29
    :cond_0
    return-object p0
.end method

.method public final isStateful()Z
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    return v0
.end method

.method public final jumpToCurrentState()V
    .locals 1

    .line 1
    invoke-super {p0}, Lg/g;->jumpToCurrentState()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lg/e;->q:LP/i;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {v0}, LP/i;->f0()V

    .line 9
    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput-object v0, p0, Lg/e;->q:LP/i;

    .line 13
    .line 14
    iget v0, p0, Lg/e;->r:I

    .line 15
    .line 16
    invoke-virtual {p0, v0}, Lg/g;->c(I)Z

    .line 17
    .line 18
    .line 19
    const/4 v0, -0x1

    .line 20
    iput v0, p0, Lg/e;->r:I

    .line 21
    .line 22
    iput v0, p0, Lg/e;->s:I

    .line 23
    .line 24
    :cond_0
    return-void
.end method

.method public final mutate()Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 1
    iget-boolean v0, p0, Lg/e;->t:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lg/e;->f()Landroid/graphics/drawable/Drawable;

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lg/e;->p:Lg/b;

    .line 9
    .line 10
    iget-object v1, v0, Lg/b;->I:Lq/e;

    .line 11
    .line 12
    invoke-virtual {v1}, Lq/e;->c()Lq/e;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    iput-object v1, v0, Lg/b;->I:Lq/e;

    .line 17
    .line 18
    iget-object v1, v0, Lg/b;->J:Lq/l;

    .line 19
    .line 20
    invoke-virtual {v1}, Lq/l;->b()Lq/l;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    iput-object v1, v0, Lg/b;->J:Lq/l;

    .line 25
    .line 26
    const/4 v0, 0x1

    .line 27
    iput-boolean v0, p0, Lg/e;->t:Z

    .line 28
    .line 29
    :cond_0
    return-object p0
.end method

.method public final onStateChange([I)Z
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lg/e;->p:Lg/b;

    .line 6
    .line 7
    invoke-virtual {v2, v1}, Lg/b;->e([I)I

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    if-ltz v3, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    sget-object v3, Landroid/util/StateSet;->WILD_CARD:[I

    .line 15
    .line 16
    invoke-virtual {v2, v3}, Lg/b;->e([I)I

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    :goto_0
    iget v2, v0, Lg/g;->g:I

    .line 21
    .line 22
    const/4 v4, 0x0

    .line 23
    if-eq v3, v2, :cond_d

    .line 24
    .line 25
    iget-object v5, v0, Lg/e;->q:LP/i;

    .line 26
    .line 27
    const/4 v6, 0x1

    .line 28
    if-eqz v5, :cond_3

    .line 29
    .line 30
    iget v2, v0, Lg/e;->r:I

    .line 31
    .line 32
    if-ne v3, v2, :cond_1

    .line 33
    .line 34
    goto/16 :goto_6

    .line 35
    .line 36
    :cond_1
    iget v2, v0, Lg/e;->s:I

    .line 37
    .line 38
    if-ne v3, v2, :cond_2

    .line 39
    .line 40
    invoke-virtual {v5}, LP/i;->h()Z

    .line 41
    .line 42
    .line 43
    move-result v2

    .line 44
    if-eqz v2, :cond_2

    .line 45
    .line 46
    invoke-virtual {v5}, LP/i;->W()V

    .line 47
    .line 48
    .line 49
    iget v2, v0, Lg/e;->s:I

    .line 50
    .line 51
    iput v2, v0, Lg/e;->r:I

    .line 52
    .line 53
    iput v3, v0, Lg/e;->s:I

    .line 54
    .line 55
    goto/16 :goto_6

    .line 56
    .line 57
    :cond_2
    iget v2, v0, Lg/e;->r:I

    .line 58
    .line 59
    invoke-virtual {v5}, LP/i;->f0()V

    .line 60
    .line 61
    .line 62
    :cond_3
    const/4 v5, 0x0

    .line 63
    iput-object v5, v0, Lg/e;->q:LP/i;

    .line 64
    .line 65
    const/4 v5, -0x1

    .line 66
    iput v5, v0, Lg/e;->s:I

    .line 67
    .line 68
    iput v5, v0, Lg/e;->r:I

    .line 69
    .line 70
    iget-object v5, v0, Lg/e;->p:Lg/b;

    .line 71
    .line 72
    if-gez v2, :cond_4

    .line 73
    .line 74
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 75
    .line 76
    .line 77
    const/4 v7, 0x0

    .line 78
    goto :goto_1

    .line 79
    :cond_4
    iget-object v7, v5, Lg/b;->J:Lq/l;

    .line 80
    .line 81
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 82
    .line 83
    .line 84
    move-result-object v8

    .line 85
    invoke-virtual {v7, v2, v8}, Lq/l;->c(ILjava/lang/Integer;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v7

    .line 89
    check-cast v7, Ljava/lang/Integer;

    .line 90
    .line 91
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 92
    .line 93
    .line 94
    move-result v7

    .line 95
    :goto_1
    if-gez v3, :cond_5

    .line 96
    .line 97
    const/4 v8, 0x0

    .line 98
    goto :goto_2

    .line 99
    :cond_5
    iget-object v8, v5, Lg/b;->J:Lq/l;

    .line 100
    .line 101
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 102
    .line 103
    .line 104
    move-result-object v9

    .line 105
    invoke-virtual {v8, v3, v9}, Lq/l;->c(ILjava/lang/Integer;)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object v8

    .line 109
    check-cast v8, Ljava/lang/Integer;

    .line 110
    .line 111
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 112
    .line 113
    .line 114
    move-result v8

    .line 115
    :goto_2
    if-eqz v8, :cond_c

    .line 116
    .line 117
    if-nez v7, :cond_6

    .line 118
    .line 119
    goto/16 :goto_5

    .line 120
    .line 121
    :cond_6
    int-to-long v9, v7

    .line 122
    const/16 v7, 0x20

    .line 123
    .line 124
    shl-long/2addr v9, v7

    .line 125
    int-to-long v7, v8

    .line 126
    or-long/2addr v7, v9

    .line 127
    iget-object v9, v5, Lg/b;->I:Lq/e;

    .line 128
    .line 129
    const-wide/16 v10, -0x1

    .line 130
    .line 131
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 132
    .line 133
    .line 134
    move-result-object v12

    .line 135
    invoke-virtual {v9, v7, v8, v12}, Lq/e;->e(JLjava/lang/Long;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object v9

    .line 139
    check-cast v9, Ljava/lang/Long;

    .line 140
    .line 141
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    .line 142
    .line 143
    .line 144
    move-result-wide v12

    .line 145
    long-to-int v9, v12

    .line 146
    if-gez v9, :cond_7

    .line 147
    .line 148
    goto :goto_5

    .line 149
    :cond_7
    iget-object v12, v5, Lg/b;->I:Lq/e;

    .line 150
    .line 151
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 152
    .line 153
    .line 154
    move-result-object v13

    .line 155
    invoke-virtual {v12, v7, v8, v13}, Lq/e;->e(JLjava/lang/Long;)Ljava/lang/Object;

    .line 156
    .line 157
    .line 158
    move-result-object v12

    .line 159
    check-cast v12, Ljava/lang/Long;

    .line 160
    .line 161
    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    .line 162
    .line 163
    .line 164
    move-result-wide v12

    .line 165
    const-wide v14, 0x200000000L

    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    and-long/2addr v12, v14

    .line 171
    const-wide/16 v14, 0x0

    .line 172
    .line 173
    cmp-long v16, v12, v14

    .line 174
    .line 175
    if-eqz v16, :cond_8

    .line 176
    .line 177
    const/4 v12, 0x1

    .line 178
    goto :goto_3

    .line 179
    :cond_8
    const/4 v12, 0x0

    .line 180
    :goto_3
    invoke-virtual {v0, v9}, Lg/g;->c(I)Z

    .line 181
    .line 182
    .line 183
    iget-object v9, v0, Lg/g;->c:Landroid/graphics/drawable/Drawable;

    .line 184
    .line 185
    instance-of v13, v9, Landroid/graphics/drawable/AnimationDrawable;

    .line 186
    .line 187
    if-eqz v13, :cond_a

    .line 188
    .line 189
    iget-object v5, v5, Lg/b;->I:Lq/e;

    .line 190
    .line 191
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 192
    .line 193
    .line 194
    move-result-object v10

    .line 195
    invoke-virtual {v5, v7, v8, v10}, Lq/e;->e(JLjava/lang/Long;)Ljava/lang/Object;

    .line 196
    .line 197
    .line 198
    move-result-object v5

    .line 199
    check-cast v5, Ljava/lang/Long;

    .line 200
    .line 201
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    .line 202
    .line 203
    .line 204
    move-result-wide v7

    .line 205
    const-wide v10, 0x100000000L

    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    and-long/2addr v7, v10

    .line 211
    cmp-long v5, v7, v14

    .line 212
    .line 213
    if-eqz v5, :cond_9

    .line 214
    .line 215
    const/4 v4, 0x1

    .line 216
    :cond_9
    new-instance v5, Lg/c;

    .line 217
    .line 218
    check-cast v9, Landroid/graphics/drawable/AnimationDrawable;

    .line 219
    .line 220
    invoke-direct {v5, v9, v4, v12}, Lg/c;-><init>(Landroid/graphics/drawable/AnimationDrawable;ZZ)V

    .line 221
    .line 222
    .line 223
    goto :goto_4

    .line 224
    :cond_a
    instance-of v5, v9, Lg0/e;

    .line 225
    .line 226
    if-eqz v5, :cond_b

    .line 227
    .line 228
    new-instance v5, Lg/a;

    .line 229
    .line 230
    check-cast v9, Lg0/e;

    .line 231
    .line 232
    const/4 v4, 0x1

    .line 233
    invoke-direct {v5, v9, v4}, Lg/a;-><init>(Landroid/graphics/drawable/Animatable;I)V

    .line 234
    .line 235
    .line 236
    goto :goto_4

    .line 237
    :cond_b
    instance-of v5, v9, Landroid/graphics/drawable/Animatable;

    .line 238
    .line 239
    if-eqz v5, :cond_c

    .line 240
    .line 241
    new-instance v5, Lg/a;

    .line 242
    .line 243
    check-cast v9, Landroid/graphics/drawable/Animatable;

    .line 244
    .line 245
    const/4 v4, 0x0

    .line 246
    invoke-direct {v5, v9, v4}, Lg/a;-><init>(Landroid/graphics/drawable/Animatable;I)V

    .line 247
    .line 248
    .line 249
    :goto_4
    invoke-virtual {v5}, LP/i;->e0()V

    .line 250
    .line 251
    .line 252
    iput-object v5, v0, Lg/e;->q:LP/i;

    .line 253
    .line 254
    iput v2, v0, Lg/e;->s:I

    .line 255
    .line 256
    iput v3, v0, Lg/e;->r:I

    .line 257
    .line 258
    goto :goto_6

    .line 259
    :cond_c
    :goto_5
    invoke-virtual {v0, v3}, Lg/g;->c(I)Z

    .line 260
    .line 261
    .line 262
    move-result v2

    .line 263
    if-eqz v2, :cond_d

    .line 264
    .line 265
    :goto_6
    const/4 v4, 0x1

    .line 266
    :cond_d
    iget-object v2, v0, Lg/g;->c:Landroid/graphics/drawable/Drawable;

    .line 267
    .line 268
    if-eqz v2, :cond_e

    .line 269
    .line 270
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 271
    .line 272
    .line 273
    move-result v1

    .line 274
    or-int/2addr v4, v1

    .line 275
    :cond_e
    return v4
.end method

.method public final setVisible(ZZ)Z
    .locals 2

    .line 1
    invoke-super {p0, p1, p2}, Lg/g;->setVisible(ZZ)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Lg/e;->q:LP/i;

    .line 6
    .line 7
    if-eqz v1, :cond_2

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    if-eqz p2, :cond_2

    .line 12
    .line 13
    :cond_0
    if-eqz p1, :cond_1

    .line 14
    .line 15
    invoke-virtual {v1}, LP/i;->e0()V

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_1
    invoke-virtual {p0}, Lg/e;->jumpToCurrentState()V

    .line 20
    .line 21
    .line 22
    :cond_2
    :goto_0
    return v0
.end method
