.class public final Lg0/q;
.super Lg0/h;
.source "SourceFile"


# static fields
.field public static final j:Landroid/graphics/PorterDuff$Mode;


# instance fields
.field public b:Lg0/o;

.field public c:Landroid/graphics/PorterDuffColorFilter;

.field public d:Landroid/graphics/ColorFilter;

.field public e:Z

.field public f:Z

.field public final g:[F

.field public final h:Landroid/graphics/Matrix;

.field public final i:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    .line 2
    .line 3
    sput-object v0, Lg0/q;->j:Landroid/graphics/PorterDuff$Mode;

    .line 4
    .line 5
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lg0/h;-><init>()V

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lg0/q;->f:Z

    const/16 v0, 0x9

    .line 3
    new-array v0, v0, [F

    iput-object v0, p0, Lg0/q;->g:[F

    .line 4
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lg0/q;->h:Landroid/graphics/Matrix;

    .line 5
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lg0/q;->i:Landroid/graphics/Rect;

    .line 6
    new-instance v0, Lg0/o;

    invoke-direct {v0}, Lg0/o;-><init>()V

    iput-object v0, p0, Lg0/q;->b:Lg0/o;

    return-void
.end method

.method public constructor <init>(Lg0/o;)V
    .locals 1

    .line 7
    invoke-direct {p0}, Lg0/h;-><init>()V

    const/4 v0, 0x1

    .line 8
    iput-boolean v0, p0, Lg0/q;->f:Z

    const/16 v0, 0x9

    .line 9
    new-array v0, v0, [F

    iput-object v0, p0, Lg0/q;->g:[F

    .line 10
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lg0/q;->h:Landroid/graphics/Matrix;

    .line 11
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lg0/q;->i:Landroid/graphics/Rect;

    .line 12
    iput-object p1, p0, Lg0/q;->b:Lg0/o;

    .line 13
    iget-object v0, p1, Lg0/o;->c:Landroid/content/res/ColorStateList;

    iget-object p1, p1, Lg0/o;->d:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, v0, p1}, Lg0/q;->a(Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    move-result-object p1

    iput-object p1, p0, Lg0/q;->c:Landroid/graphics/PorterDuffColorFilter;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;
    .locals 2

    .line 1
    if-eqz p1, :cond_1

    .line 2
    .line 3
    if-nez p2, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {p0}, Lg0/h;->getState()[I

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-virtual {p1, v0, v1}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    .line 16
    .line 17
    invoke-direct {v0, p1, p2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    .line 18
    .line 19
    .line 20
    return-object v0

    .line 21
    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 22
    return-object p1
.end method

.method public final canApplyTheme()Z
    .locals 3

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v2, 0x15

    .line 8
    .line 9
    if-lt v1, v2, :cond_0

    .line 10
    .line 11
    invoke-static {v0}, LE/b;->b(Landroid/graphics/drawable/Drawable;)Z

    .line 12
    .line 13
    .line 14
    :cond_0
    const/4 v0, 0x0

    .line 15
    return v0
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    iget-object v2, v0, Lg0/q;->i:Landroid/graphics/Rect;

    .line 14
    .line 15
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->copyBounds(Landroid/graphics/Rect;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    if-lez v3, :cond_d

    .line 23
    .line 24
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    if-gtz v3, :cond_1

    .line 29
    .line 30
    goto/16 :goto_4

    .line 31
    .line 32
    :cond_1
    iget-object v3, v0, Lg0/q;->d:Landroid/graphics/ColorFilter;

    .line 33
    .line 34
    if-nez v3, :cond_2

    .line 35
    .line 36
    iget-object v3, v0, Lg0/q;->c:Landroid/graphics/PorterDuffColorFilter;

    .line 37
    .line 38
    :cond_2
    iget-object v4, v0, Lg0/q;->h:Landroid/graphics/Matrix;

    .line 39
    .line 40
    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->getMatrix(Landroid/graphics/Matrix;)V

    .line 41
    .line 42
    .line 43
    iget-object v5, v0, Lg0/q;->g:[F

    .line 44
    .line 45
    invoke-virtual {v4, v5}, Landroid/graphics/Matrix;->getValues([F)V

    .line 46
    .line 47
    .line 48
    const/4 v4, 0x0

    .line 49
    aget v6, v5, v4

    .line 50
    .line 51
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    .line 52
    .line 53
    .line 54
    move-result v6

    .line 55
    const/4 v7, 0x4

    .line 56
    aget v7, v5, v7

    .line 57
    .line 58
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    .line 59
    .line 60
    .line 61
    move-result v7

    .line 62
    const/4 v8, 0x1

    .line 63
    aget v9, v5, v8

    .line 64
    .line 65
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    .line 66
    .line 67
    .line 68
    move-result v9

    .line 69
    const/4 v10, 0x3

    .line 70
    aget v5, v5, v10

    .line 71
    .line 72
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    .line 73
    .line 74
    .line 75
    move-result v5

    .line 76
    const/high16 v10, 0x3f800000    # 1.0f

    .line 77
    .line 78
    const/4 v11, 0x0

    .line 79
    cmpl-float v9, v9, v11

    .line 80
    .line 81
    if-nez v9, :cond_3

    .line 82
    .line 83
    cmpl-float v5, v5, v11

    .line 84
    .line 85
    if-eqz v5, :cond_4

    .line 86
    .line 87
    :cond_3
    const/high16 v6, 0x3f800000    # 1.0f

    .line 88
    .line 89
    const/high16 v7, 0x3f800000    # 1.0f

    .line 90
    .line 91
    :cond_4
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    .line 92
    .line 93
    .line 94
    move-result v5

    .line 95
    int-to-float v5, v5

    .line 96
    mul-float v5, v5, v6

    .line 97
    .line 98
    float-to-int v5, v5

    .line 99
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    .line 100
    .line 101
    .line 102
    move-result v6

    .line 103
    int-to-float v6, v6

    .line 104
    mul-float v6, v6, v7

    .line 105
    .line 106
    float-to-int v6, v6

    .line 107
    const/16 v7, 0x800

    .line 108
    .line 109
    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    .line 110
    .line 111
    .line 112
    move-result v5

    .line 113
    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    .line 114
    .line 115
    .line 116
    move-result v6

    .line 117
    if-lez v5, :cond_d

    .line 118
    .line 119
    if-gtz v6, :cond_5

    .line 120
    .line 121
    goto/16 :goto_4

    .line 122
    .line 123
    :cond_5
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 124
    .line 125
    .line 126
    move-result v7

    .line 127
    iget v9, v2, Landroid/graphics/Rect;->left:I

    .line 128
    .line 129
    int-to-float v9, v9

    .line 130
    iget v12, v2, Landroid/graphics/Rect;->top:I

    .line 131
    .line 132
    int-to-float v12, v12

    .line 133
    invoke-virtual {v1, v9, v12}, Landroid/graphics/Canvas;->translate(FF)V

    .line 134
    .line 135
    .line 136
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 137
    .line 138
    const/16 v12, 0x11

    .line 139
    .line 140
    if-lt v9, v12, :cond_6

    .line 141
    .line 142
    invoke-virtual/range {p0 .. p0}, Lg0/q;->isAutoMirrored()Z

    .line 143
    .line 144
    .line 145
    move-result v9

    .line 146
    if-eqz v9, :cond_6

    .line 147
    .line 148
    invoke-static/range {p0 .. p0}, LA0/a;->B(Landroid/graphics/drawable/Drawable;)I

    .line 149
    .line 150
    .line 151
    move-result v9

    .line 152
    if-ne v9, v8, :cond_6

    .line 153
    .line 154
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    .line 155
    .line 156
    .line 157
    move-result v9

    .line 158
    int-to-float v9, v9

    .line 159
    invoke-virtual {v1, v9, v11}, Landroid/graphics/Canvas;->translate(FF)V

    .line 160
    .line 161
    .line 162
    const/high16 v9, -0x40800000    # -1.0f

    .line 163
    .line 164
    invoke-virtual {v1, v9, v10}, Landroid/graphics/Canvas;->scale(FF)V

    .line 165
    .line 166
    .line 167
    :cond_6
    invoke-virtual {v2, v4, v4}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 168
    .line 169
    .line 170
    iget-object v9, v0, Lg0/q;->b:Lg0/o;

    .line 171
    .line 172
    iget-object v10, v9, Lg0/o;->f:Landroid/graphics/Bitmap;

    .line 173
    .line 174
    if-eqz v10, :cond_7

    .line 175
    .line 176
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    .line 177
    .line 178
    .line 179
    move-result v10

    .line 180
    if-ne v5, v10, :cond_7

    .line 181
    .line 182
    iget-object v10, v9, Lg0/o;->f:Landroid/graphics/Bitmap;

    .line 183
    .line 184
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    .line 185
    .line 186
    .line 187
    move-result v10

    .line 188
    if-ne v6, v10, :cond_7

    .line 189
    .line 190
    goto :goto_0

    .line 191
    :cond_7
    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 192
    .line 193
    invoke-static {v5, v6, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 194
    .line 195
    .line 196
    move-result-object v10

    .line 197
    iput-object v10, v9, Lg0/o;->f:Landroid/graphics/Bitmap;

    .line 198
    .line 199
    iput-boolean v8, v9, Lg0/o;->k:Z

    .line 200
    .line 201
    :goto_0
    iget-boolean v9, v0, Lg0/q;->f:Z

    .line 202
    .line 203
    if-nez v9, :cond_8

    .line 204
    .line 205
    iget-object v9, v0, Lg0/q;->b:Lg0/o;

    .line 206
    .line 207
    iget-object v10, v9, Lg0/o;->f:Landroid/graphics/Bitmap;

    .line 208
    .line 209
    invoke-virtual {v10, v4}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 210
    .line 211
    .line 212
    new-instance v15, Landroid/graphics/Canvas;

    .line 213
    .line 214
    iget-object v4, v9, Lg0/o;->f:Landroid/graphics/Bitmap;

    .line 215
    .line 216
    invoke-direct {v15, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 217
    .line 218
    .line 219
    iget-object v12, v9, Lg0/o;->b:Lg0/n;

    .line 220
    .line 221
    sget-object v14, Lg0/n;->p:Landroid/graphics/Matrix;

    .line 222
    .line 223
    iget-object v13, v12, Lg0/n;->g:Lg0/k;

    .line 224
    .line 225
    move/from16 v16, v5

    .line 226
    .line 227
    move/from16 v17, v6

    .line 228
    .line 229
    invoke-virtual/range {v12 .. v17}, Lg0/n;->a(Lg0/k;Landroid/graphics/Matrix;Landroid/graphics/Canvas;II)V

    .line 230
    .line 231
    .line 232
    goto :goto_1

    .line 233
    :cond_8
    iget-object v9, v0, Lg0/q;->b:Lg0/o;

    .line 234
    .line 235
    iget-boolean v10, v9, Lg0/o;->k:Z

    .line 236
    .line 237
    if-nez v10, :cond_9

    .line 238
    .line 239
    iget-object v10, v9, Lg0/o;->g:Landroid/content/res/ColorStateList;

    .line 240
    .line 241
    iget-object v11, v9, Lg0/o;->c:Landroid/content/res/ColorStateList;

    .line 242
    .line 243
    if-ne v10, v11, :cond_9

    .line 244
    .line 245
    iget-object v10, v9, Lg0/o;->h:Landroid/graphics/PorterDuff$Mode;

    .line 246
    .line 247
    iget-object v11, v9, Lg0/o;->d:Landroid/graphics/PorterDuff$Mode;

    .line 248
    .line 249
    if-ne v10, v11, :cond_9

    .line 250
    .line 251
    iget-boolean v10, v9, Lg0/o;->j:Z

    .line 252
    .line 253
    iget-boolean v11, v9, Lg0/o;->e:Z

    .line 254
    .line 255
    if-ne v10, v11, :cond_9

    .line 256
    .line 257
    iget v10, v9, Lg0/o;->i:I

    .line 258
    .line 259
    iget-object v9, v9, Lg0/o;->b:Lg0/n;

    .line 260
    .line 261
    invoke-virtual {v9}, Lg0/n;->getRootAlpha()I

    .line 262
    .line 263
    .line 264
    move-result v9

    .line 265
    if-ne v10, v9, :cond_9

    .line 266
    .line 267
    goto :goto_1

    .line 268
    :cond_9
    iget-object v9, v0, Lg0/q;->b:Lg0/o;

    .line 269
    .line 270
    iget-object v10, v9, Lg0/o;->f:Landroid/graphics/Bitmap;

    .line 271
    .line 272
    invoke-virtual {v10, v4}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 273
    .line 274
    .line 275
    new-instance v15, Landroid/graphics/Canvas;

    .line 276
    .line 277
    iget-object v10, v9, Lg0/o;->f:Landroid/graphics/Bitmap;

    .line 278
    .line 279
    invoke-direct {v15, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 280
    .line 281
    .line 282
    iget-object v12, v9, Lg0/o;->b:Lg0/n;

    .line 283
    .line 284
    sget-object v14, Lg0/n;->p:Landroid/graphics/Matrix;

    .line 285
    .line 286
    iget-object v13, v12, Lg0/n;->g:Lg0/k;

    .line 287
    .line 288
    move/from16 v16, v5

    .line 289
    .line 290
    move/from16 v17, v6

    .line 291
    .line 292
    invoke-virtual/range {v12 .. v17}, Lg0/n;->a(Lg0/k;Landroid/graphics/Matrix;Landroid/graphics/Canvas;II)V

    .line 293
    .line 294
    .line 295
    iget-object v5, v0, Lg0/q;->b:Lg0/o;

    .line 296
    .line 297
    iget-object v6, v5, Lg0/o;->c:Landroid/content/res/ColorStateList;

    .line 298
    .line 299
    iput-object v6, v5, Lg0/o;->g:Landroid/content/res/ColorStateList;

    .line 300
    .line 301
    iget-object v6, v5, Lg0/o;->d:Landroid/graphics/PorterDuff$Mode;

    .line 302
    .line 303
    iput-object v6, v5, Lg0/o;->h:Landroid/graphics/PorterDuff$Mode;

    .line 304
    .line 305
    iget-object v6, v5, Lg0/o;->b:Lg0/n;

    .line 306
    .line 307
    invoke-virtual {v6}, Lg0/n;->getRootAlpha()I

    .line 308
    .line 309
    .line 310
    move-result v6

    .line 311
    iput v6, v5, Lg0/o;->i:I

    .line 312
    .line 313
    iget-boolean v6, v5, Lg0/o;->e:Z

    .line 314
    .line 315
    iput-boolean v6, v5, Lg0/o;->j:Z

    .line 316
    .line 317
    iput-boolean v4, v5, Lg0/o;->k:Z

    .line 318
    .line 319
    :goto_1
    iget-object v4, v0, Lg0/q;->b:Lg0/o;

    .line 320
    .line 321
    iget-object v5, v4, Lg0/o;->b:Lg0/n;

    .line 322
    .line 323
    invoke-virtual {v5}, Lg0/n;->getRootAlpha()I

    .line 324
    .line 325
    .line 326
    move-result v5

    .line 327
    const/16 v6, 0xff

    .line 328
    .line 329
    const/4 v9, 0x0

    .line 330
    if-ge v5, v6, :cond_a

    .line 331
    .line 332
    goto :goto_2

    .line 333
    :cond_a
    if-nez v3, :cond_b

    .line 334
    .line 335
    move-object v3, v9

    .line 336
    goto :goto_3

    .line 337
    :cond_b
    :goto_2
    iget-object v5, v4, Lg0/o;->l:Landroid/graphics/Paint;

    .line 338
    .line 339
    if-nez v5, :cond_c

    .line 340
    .line 341
    new-instance v5, Landroid/graphics/Paint;

    .line 342
    .line 343
    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    .line 344
    .line 345
    .line 346
    iput-object v5, v4, Lg0/o;->l:Landroid/graphics/Paint;

    .line 347
    .line 348
    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 349
    .line 350
    .line 351
    :cond_c
    iget-object v5, v4, Lg0/o;->l:Landroid/graphics/Paint;

    .line 352
    .line 353
    iget-object v6, v4, Lg0/o;->b:Lg0/n;

    .line 354
    .line 355
    invoke-virtual {v6}, Lg0/n;->getRootAlpha()I

    .line 356
    .line 357
    .line 358
    move-result v6

    .line 359
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 360
    .line 361
    .line 362
    iget-object v5, v4, Lg0/o;->l:Landroid/graphics/Paint;

    .line 363
    .line 364
    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 365
    .line 366
    .line 367
    iget-object v3, v4, Lg0/o;->l:Landroid/graphics/Paint;

    .line 368
    .line 369
    :goto_3
    iget-object v4, v4, Lg0/o;->f:Landroid/graphics/Bitmap;

    .line 370
    .line 371
    invoke-virtual {v1, v4, v9, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 372
    .line 373
    .line 374
    invoke-virtual {v1, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 375
    .line 376
    .line 377
    :cond_d
    :goto_4
    return-void
.end method

.method public final getAlpha()I
    .locals 3

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v2, 0x13

    .line 8
    .line 9
    if-lt v1, v2, :cond_0

    .line 10
    .line 11
    invoke-static {v0}, LE/a;->a(Landroid/graphics/drawable/Drawable;)I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 v0, 0x0

    .line 17
    :goto_0
    return v0

    .line 18
    :cond_1
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 19
    .line 20
    iget-object v0, v0, Lg0/o;->b:Lg0/n;

    .line 21
    .line 22
    invoke-virtual {v0}, Lg0/n;->getRootAlpha()I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    return v0
.end method

.method public final getChangingConfigurations()I
    .locals 2

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getChangingConfigurations()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    return v0

    .line 10
    :cond_0
    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->getChangingConfigurations()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    iget-object v1, p0, Lg0/q;->b:Lg0/o;

    .line 15
    .line 16
    invoke-virtual {v1}, Lg0/o;->getChangingConfigurations()I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    or-int/2addr v0, v1

    .line 21
    return v0
.end method

.method public final getColorFilter()Landroid/graphics/ColorFilter;
    .locals 3

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v2, 0x15

    .line 8
    .line 9
    if-lt v1, v2, :cond_0

    .line 10
    .line 11
    invoke-static {v0}, LE/b;->c(Landroid/graphics/drawable/Drawable;)Landroid/graphics/ColorFilter;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 v0, 0x0

    .line 17
    :goto_0
    return-object v0

    .line 18
    :cond_1
    iget-object v0, p0, Lg0/q;->d:Landroid/graphics/ColorFilter;

    .line 19
    .line 20
    return-object v0
.end method

.method public final getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    .locals 2

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v1, 0x18

    .line 8
    .line 9
    if-lt v0, v1, :cond_0

    .line 10
    .line 11
    new-instance v0, Lg0/p;

    .line 12
    .line 13
    iget-object v1, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 14
    .line 15
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-direct {v0, v1}, Lg0/p;-><init>(Landroid/graphics/drawable/Drawable$ConstantState;)V

    .line 20
    .line 21
    .line 22
    return-object v0

    .line 23
    :cond_0
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 24
    .line 25
    invoke-virtual {p0}, Lg0/q;->getChangingConfigurations()I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    iput v1, v0, Lg0/o;->a:I

    .line 30
    .line 31
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 32
    .line 33
    return-object v0
.end method

.method public final getIntrinsicHeight()I
    .locals 1

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    return v0

    .line 10
    :cond_0
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 11
    .line 12
    iget-object v0, v0, Lg0/o;->b:Lg0/n;

    .line 13
    .line 14
    iget v0, v0, Lg0/n;->i:F

    .line 15
    .line 16
    float-to-int v0, v0

    .line 17
    return v0
.end method

.method public final getIntrinsicWidth()I
    .locals 1

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    return v0

    .line 10
    :cond_0
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 11
    .line 12
    iget-object v0, v0, Lg0/o;->b:Lg0/n;

    .line 13
    .line 14
    iget v0, v0, Lg0/n;->h:F

    .line 15
    .line 16
    float-to-int v0, v0

    .line 17
    return v0
.end method

.method public final getOpacity()I
    .locals 1

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    return v0

    .line 10
    :cond_0
    const/4 v0, -0x3

    .line 11
    return v0
.end method

.method public final inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0, p1, p2, p3}, Landroid/graphics/drawable/Drawable;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 3
    invoke-virtual {p0, p1, p2, p3, v0}, Lg0/q;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V

    return-void
.end method

.method public final inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    .locals 20

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    .line 4
    iget-object v0, v1, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1

    .line 5
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x15

    if-lt v6, v7, :cond_0

    .line 6
    invoke-static {v0, v2, v3, v4, v5}, LE/b;->d(Landroid/graphics/drawable/Drawable;Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V

    goto :goto_0

    .line 7
    :cond_0
    invoke-virtual {v0, v2, v3, v4}, Landroid/graphics/drawable/Drawable;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)V

    :goto_0
    return-void

    .line 8
    :cond_1
    iget-object v6, v1, Lg0/q;->b:Lg0/o;

    .line 9
    new-instance v0, Lg0/n;

    invoke-direct {v0}, Lg0/n;-><init>()V

    .line 10
    iput-object v0, v6, Lg0/o;->b:Lg0/n;

    .line 11
    sget-object v0, Lg0/a;->a:[I

    invoke-static {v2, v5, v4, v0}, LC/b;->h(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v7

    .line 12
    iget-object v8, v1, Lg0/q;->b:Lg0/o;

    .line 13
    iget-object v9, v8, Lg0/o;->b:Lg0/n;

    .line 14
    const-string v0, "tintMode"

    invoke-static {v3, v0}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    const/4 v10, 0x6

    const/4 v11, -0x1

    if-nez v0, :cond_2

    const/4 v0, -0x1

    goto :goto_1

    .line 15
    :cond_2
    invoke-virtual {v7, v10, v11}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    .line 16
    :goto_1
    sget-object v12, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    const/4 v13, 0x3

    const/16 v14, 0x9

    const/4 v15, 0x5

    if-eq v0, v13, :cond_4

    if-eq v0, v15, :cond_5

    if-eq v0, v14, :cond_3

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    .line 17
    :pswitch_0
    sget-object v12, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    goto :goto_2

    .line 18
    :pswitch_1
    sget-object v12, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    goto :goto_2

    .line 19
    :pswitch_2
    sget-object v12, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    goto :goto_2

    .line 20
    :cond_3
    sget-object v12, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    goto :goto_2

    .line 21
    :cond_4
    sget-object v12, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;

    .line 22
    :cond_5
    :goto_2
    iput-object v12, v8, Lg0/o;->d:Landroid/graphics/PorterDuff$Mode;

    .line 23
    const-string v0, "tint"

    invoke-static {v3, v0}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    const/4 v12, 0x1

    const/16 v16, 0x0

    const/4 v10, 0x2

    const/4 v14, 0x0

    if-eqz v0, :cond_6

    .line 24
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 25
    invoke-virtual {v7, v12, v0}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    .line 26
    iget v11, v0, Landroid/util/TypedValue;->type:I

    if-eq v11, v10, :cond_8

    const/16 v10, 0x1c

    if-lt v11, v10, :cond_7

    const/16 v10, 0x1f

    if-gt v11, v10, :cond_7

    .line 27
    iget v0, v0, Landroid/util/TypedValue;->data:I

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v16

    :cond_6
    :goto_3
    move-object/from16 v0, v16

    goto :goto_4

    .line 28
    :cond_7
    invoke-virtual {v7}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 29
    invoke-virtual {v7, v12, v14}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v10

    .line 30
    sget-object v11, LC/c;->a:Ljava/lang/ThreadLocal;

    .line 31
    :try_start_0
    invoke-virtual {v0, v10}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v10

    .line 32
    invoke-static {v0, v10, v5}, LC/c;->a(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object v16
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 33
    const-string v10, "CSLCompat"

    const-string v11, "Failed to inflate ColorStateList."

    invoke-static {v10, v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3

    .line 34
    :cond_8
    new-instance v2, Ljava/lang/UnsupportedOperationException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to resolve attribute at index 1: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v2

    :goto_4
    if-eqz v0, :cond_9

    .line 35
    iput-object v0, v8, Lg0/o;->c:Landroid/content/res/ColorStateList;

    .line 36
    :cond_9
    iget-boolean v0, v8, Lg0/o;->e:Z

    .line 37
    const-string v10, "autoMirrored"

    invoke-static {v3, v10}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_a

    goto :goto_5

    .line 38
    :cond_a
    invoke-virtual {v7, v15, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    .line 39
    :goto_5
    iput-boolean v0, v8, Lg0/o;->e:Z

    .line 40
    iget v0, v9, Lg0/n;->j:F

    .line 41
    const-string v8, "viewportWidth"

    invoke-static {v3, v8}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    const/4 v10, 0x7

    if-nez v8, :cond_b

    goto :goto_6

    .line 42
    :cond_b
    invoke-virtual {v7, v10, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    .line 43
    :goto_6
    iput v0, v9, Lg0/n;->j:F

    .line 44
    iget v0, v9, Lg0/n;->k:F

    .line 45
    const-string v8, "viewportHeight"

    invoke-static {v3, v8}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    const/16 v11, 0x8

    if-nez v8, :cond_c

    goto :goto_7

    .line 46
    :cond_c
    invoke-virtual {v7, v11, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    .line 47
    :goto_7
    iput v0, v9, Lg0/n;->k:F

    .line 48
    iget v8, v9, Lg0/n;->j:F

    const/16 v16, 0x0

    cmpg-float v8, v8, v16

    if-lez v8, :cond_3a

    cmpg-float v0, v0, v16

    if-lez v0, :cond_39

    .line 49
    iget v0, v9, Lg0/n;->h:F

    invoke-virtual {v7, v13, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    iput v0, v9, Lg0/n;->h:F

    .line 50
    iget v0, v9, Lg0/n;->i:F

    const/4 v8, 0x2

    invoke-virtual {v7, v8, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    iput v0, v9, Lg0/n;->i:F

    .line 51
    iget v8, v9, Lg0/n;->h:F

    cmpg-float v8, v8, v16

    if-lez v8, :cond_38

    cmpg-float v0, v0, v16

    if-lez v0, :cond_37

    .line 52
    invoke-virtual {v9}, Lg0/n;->getAlpha()F

    move-result v0

    .line 53
    const-string v8, "alpha"

    invoke-static {v3, v8}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    const/4 v15, 0x4

    if-nez v8, :cond_d

    goto :goto_8

    .line 54
    :cond_d
    invoke-virtual {v7, v15, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    .line 55
    :goto_8
    invoke-virtual {v9, v0}, Lg0/n;->setAlpha(F)V

    .line 56
    invoke-virtual {v7, v14}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 57
    iput-object v0, v9, Lg0/n;->m:Ljava/lang/String;

    .line 58
    iget-object v8, v9, Lg0/n;->o:Lq/b;

    invoke-virtual {v8, v0, v9}, Lq/k;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    :cond_e
    invoke-virtual {v7}, Landroid/content/res/TypedArray;->recycle()V

    .line 60
    invoke-virtual/range {p0 .. p0}, Lg0/q;->getChangingConfigurations()I

    move-result v0

    iput v0, v6, Lg0/o;->a:I

    .line 61
    iput-boolean v12, v6, Lg0/o;->k:Z

    .line 62
    iget-object v0, v1, Lg0/q;->b:Lg0/o;

    .line 63
    iget-object v7, v0, Lg0/o;->b:Lg0/n;

    .line 64
    new-instance v8, Ljava/util/ArrayDeque;

    invoke-direct {v8}, Ljava/util/ArrayDeque;-><init>()V

    .line 65
    iget-object v9, v7, Lg0/n;->g:Lg0/k;

    invoke-virtual {v8, v9}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 66
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v9

    .line 67
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v17

    add-int/lit8 v10, v17, 0x1

    const/16 v17, 0x1

    :goto_9
    if-eq v9, v12, :cond_35

    .line 68
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v15

    if-ge v15, v10, :cond_f

    if-eq v9, v13, :cond_35

    .line 69
    :cond_f
    const-string v15, "group"

    const/4 v13, 0x2

    if-ne v9, v13, :cond_33

    .line 70
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9

    .line 71
    invoke-virtual {v8}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lg0/k;

    .line 72
    const-string v11, "path"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v12, "fillType"

    const-string v14, "pathData"

    move/from16 v18, v10

    iget-object v10, v7, Lg0/n;->o:Lq/b;

    if-eqz v11, :cond_24

    .line 73
    new-instance v9, Lg0/j;

    invoke-direct {v9}, Lg0/j;-><init>()V

    .line 74
    sget-object v11, Lg0/a;->c:[I

    invoke-static {v2, v5, v4, v11}, LC/b;->h(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v11

    .line 75
    invoke-static {v3, v14}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_10

    move-object/from16 v19, v7

    goto/16 :goto_16

    :cond_10
    const/4 v14, 0x0

    .line 76
    invoke-virtual {v11, v14}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_11

    .line 77
    iput-object v15, v9, Lg0/m;->b:Ljava/lang/String;

    :cond_11
    const/4 v14, 0x2

    .line 78
    invoke-virtual {v11, v14}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_12

    .line 79
    invoke-static {v15}, LA0/a;->o(Ljava/lang/String;)[LD/f;

    move-result-object v14

    iput-object v14, v9, Lg0/m;->a:[LD/f;

    .line 80
    :cond_12
    const-string v14, "fillColor"

    const/4 v15, 0x1

    invoke-static {v11, v3, v5, v14, v15}, LC/b;->c(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources$Theme;Ljava/lang/String;I)Le1/d;

    move-result-object v14

    iput-object v14, v9, Lg0/j;->f:Le1/d;

    .line 81
    iget v14, v9, Lg0/j;->h:F

    .line 82
    const-string v15, "fillAlpha"

    invoke-static {v3, v15}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_13

    goto :goto_a

    :cond_13
    const/16 v15, 0xc

    .line 83
    invoke-virtual {v11, v15, v14}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v14

    .line 84
    :goto_a
    iput v14, v9, Lg0/j;->h:F

    .line 85
    const-string v14, "strokeLineCap"

    invoke-static {v3, v14}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_14

    const/4 v14, -0x1

    goto :goto_b

    :cond_14
    const/4 v14, -0x1

    const/16 v15, 0x8

    .line 86
    invoke-virtual {v11, v15, v14}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v17

    move/from16 v14, v17

    .line 87
    :goto_b
    iget-object v15, v9, Lg0/j;->l:Landroid/graphics/Paint$Cap;

    if-eqz v14, :cond_17

    move-object/from16 v19, v7

    const/4 v7, 0x1

    if-eq v14, v7, :cond_16

    const/4 v7, 0x2

    if-eq v14, v7, :cond_15

    goto :goto_c

    .line 88
    :cond_15
    sget-object v15, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    goto :goto_c

    .line 89
    :cond_16
    sget-object v15, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    goto :goto_c

    :cond_17
    move-object/from16 v19, v7

    .line 90
    sget-object v15, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    .line 91
    :goto_c
    iput-object v15, v9, Lg0/j;->l:Landroid/graphics/Paint$Cap;

    .line 92
    const-string v7, "strokeLineJoin"

    invoke-static {v3, v7}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_18

    const/16 v14, 0x9

    const/4 v15, -0x1

    goto :goto_d

    :cond_18
    const/4 v7, -0x1

    const/16 v14, 0x9

    .line 93
    invoke-virtual {v11, v14, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v15

    .line 94
    :goto_d
    iget-object v7, v9, Lg0/j;->m:Landroid/graphics/Paint$Join;

    if-eqz v15, :cond_1b

    const/4 v14, 0x1

    if-eq v15, v14, :cond_1a

    const/4 v14, 0x2

    if-eq v15, v14, :cond_19

    goto :goto_e

    .line 95
    :cond_19
    sget-object v7, Landroid/graphics/Paint$Join;->BEVEL:Landroid/graphics/Paint$Join;

    goto :goto_e

    .line 96
    :cond_1a
    sget-object v7, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    goto :goto_e

    .line 97
    :cond_1b
    sget-object v7, Landroid/graphics/Paint$Join;->MITER:Landroid/graphics/Paint$Join;

    .line 98
    :goto_e
    iput-object v7, v9, Lg0/j;->m:Landroid/graphics/Paint$Join;

    .line 99
    iget v7, v9, Lg0/j;->n:F

    .line 100
    const-string v14, "strokeMiterLimit"

    invoke-static {v3, v14}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_1c

    goto :goto_f

    :cond_1c
    const/16 v14, 0xa

    .line 101
    invoke-virtual {v11, v14, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v7

    .line 102
    :goto_f
    iput v7, v9, Lg0/j;->n:F

    .line 103
    const-string v7, "strokeColor"

    const/4 v14, 0x3

    invoke-static {v11, v3, v5, v7, v14}, LC/b;->c(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources$Theme;Ljava/lang/String;I)Le1/d;

    move-result-object v7

    iput-object v7, v9, Lg0/j;->d:Le1/d;

    .line 104
    iget v7, v9, Lg0/j;->g:F

    .line 105
    const-string v14, "strokeAlpha"

    invoke-static {v3, v14}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_1d

    goto :goto_10

    :cond_1d
    const/16 v14, 0xb

    .line 106
    invoke-virtual {v11, v14, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v7

    .line 107
    :goto_10
    iput v7, v9, Lg0/j;->g:F

    .line 108
    iget v7, v9, Lg0/j;->e:F

    .line 109
    const-string v14, "strokeWidth"

    invoke-static {v3, v14}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_1e

    goto :goto_11

    :cond_1e
    const/4 v14, 0x4

    .line 110
    invoke-virtual {v11, v14, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v7

    .line 111
    :goto_11
    iput v7, v9, Lg0/j;->e:F

    .line 112
    iget v7, v9, Lg0/j;->j:F

    .line 113
    const-string v14, "trimPathEnd"

    invoke-static {v3, v14}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_1f

    goto :goto_12

    :cond_1f
    const/4 v14, 0x6

    .line 114
    invoke-virtual {v11, v14, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v7

    .line 115
    :goto_12
    iput v7, v9, Lg0/j;->j:F

    .line 116
    iget v7, v9, Lg0/j;->k:F

    .line 117
    const-string v14, "trimPathOffset"

    invoke-static {v3, v14}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_20

    goto :goto_13

    :cond_20
    const/4 v14, 0x7

    .line 118
    invoke-virtual {v11, v14, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v7

    .line 119
    :goto_13
    iput v7, v9, Lg0/j;->k:F

    .line 120
    iget v7, v9, Lg0/j;->i:F

    .line 121
    const-string v14, "trimPathStart"

    invoke-static {v3, v14}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_21

    goto :goto_14

    :cond_21
    const/4 v14, 0x5

    .line 122
    invoke-virtual {v11, v14, v7}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v7

    .line 123
    :goto_14
    iput v7, v9, Lg0/j;->i:F

    .line 124
    iget v7, v9, Lg0/m;->c:I

    .line 125
    invoke-static {v3, v12}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_22

    goto :goto_15

    :cond_22
    const/16 v12, 0xd

    .line 126
    invoke-virtual {v11, v12, v7}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v7

    .line 127
    :goto_15
    iput v7, v9, Lg0/m;->c:I

    .line 128
    :goto_16
    invoke-virtual {v11}, Landroid/content/res/TypedArray;->recycle()V

    .line 129
    iget-object v7, v13, Lg0/k;->b:Ljava/util/ArrayList;

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    invoke-virtual {v9}, Lg0/m;->getPathName()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_23

    .line 131
    invoke-virtual {v9}, Lg0/m;->getPathName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7, v9}, Lq/k;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    :cond_23
    iget v7, v0, Lg0/o;->a:I

    iput v7, v0, Lg0/o;->a:I

    const/4 v11, 0x0

    const/4 v14, 0x5

    const/4 v15, 0x1

    const/16 v17, 0x0

    goto/16 :goto_1e

    :cond_24
    move-object/from16 v19, v7

    const/16 v11, 0x8

    .line 133
    const-string v7, "clip-path"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2b

    .line 134
    new-instance v7, Lg0/i;

    invoke-direct {v7}, Lg0/i;-><init>()V

    .line 135
    invoke-static {v3, v14}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_25

    goto :goto_18

    .line 136
    :cond_25
    sget-object v9, Lg0/a;->d:[I

    invoke-static {v2, v5, v4, v9}, LC/b;->h(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v9

    const/4 v14, 0x0

    .line 137
    invoke-virtual {v9, v14}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_26

    .line 138
    iput-object v15, v7, Lg0/m;->b:Ljava/lang/String;

    :cond_26
    const/4 v14, 0x1

    .line 139
    invoke-virtual {v9, v14}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_27

    .line 140
    invoke-static {v15}, LA0/a;->o(Ljava/lang/String;)[LD/f;

    move-result-object v14

    iput-object v14, v7, Lg0/m;->a:[LD/f;

    .line 141
    :cond_27
    invoke-static {v3, v12}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_28

    const/4 v14, 0x0

    goto :goto_17

    :cond_28
    const/4 v12, 0x2

    const/4 v14, 0x0

    .line 142
    invoke-virtual {v9, v12, v14}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v15

    move v14, v15

    .line 143
    :goto_17
    iput v14, v7, Lg0/m;->c:I

    .line 144
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    .line 145
    :goto_18
    iget-object v9, v13, Lg0/k;->b:Ljava/util/ArrayList;

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 146
    invoke-virtual {v7}, Lg0/m;->getPathName()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_29

    .line 147
    invoke-virtual {v7}, Lg0/m;->getPathName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9, v7}, Lq/k;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    :cond_29
    iget v7, v0, Lg0/o;->a:I

    iput v7, v0, Lg0/o;->a:I

    :cond_2a
    const/4 v11, 0x0

    const/4 v14, 0x5

    const/4 v15, 0x1

    goto/16 :goto_1e

    .line 149
    :cond_2b
    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2a

    .line 150
    new-instance v7, Lg0/k;

    invoke-direct {v7}, Lg0/k;-><init>()V

    .line 151
    sget-object v9, Lg0/a;->b:[I

    invoke-static {v2, v5, v4, v9}, LC/b;->h(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v9

    .line 152
    iget v12, v7, Lg0/k;->c:F

    .line 153
    const-string v14, "rotation"

    invoke-static {v3, v14}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_2c

    const/4 v14, 0x5

    goto :goto_19

    :cond_2c
    const/4 v14, 0x5

    .line 154
    invoke-virtual {v9, v14, v12}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v12

    .line 155
    :goto_19
    iput v12, v7, Lg0/k;->c:F

    .line 156
    iget v12, v7, Lg0/k;->d:F

    const/4 v15, 0x1

    invoke-virtual {v9, v15, v12}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v12

    iput v12, v7, Lg0/k;->d:F

    .line 157
    iget v12, v7, Lg0/k;->e:F

    const/4 v11, 0x2

    invoke-virtual {v9, v11, v12}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v12

    iput v12, v7, Lg0/k;->e:F

    .line 158
    iget v12, v7, Lg0/k;->f:F

    .line 159
    const-string v11, "scaleX"

    invoke-static {v3, v11}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_2d

    goto :goto_1a

    :cond_2d
    const/4 v11, 0x3

    .line 160
    invoke-virtual {v9, v11, v12}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v12

    .line 161
    :goto_1a
    iput v12, v7, Lg0/k;->f:F

    .line 162
    iget v11, v7, Lg0/k;->g:F

    .line 163
    const-string v12, "scaleY"

    invoke-static {v3, v12}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_2e

    const/4 v12, 0x4

    goto :goto_1b

    :cond_2e
    const/4 v12, 0x4

    .line 164
    invoke-virtual {v9, v12, v11}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    .line 165
    :goto_1b
    iput v11, v7, Lg0/k;->g:F

    .line 166
    iget v11, v7, Lg0/k;->h:F

    .line 167
    const-string v12, "translateX"

    invoke-static {v3, v12}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_2f

    const/4 v12, 0x6

    goto :goto_1c

    :cond_2f
    const/4 v12, 0x6

    .line 168
    invoke-virtual {v9, v12, v11}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    .line 169
    :goto_1c
    iput v11, v7, Lg0/k;->h:F

    .line 170
    iget v11, v7, Lg0/k;->i:F

    .line 171
    const-string v12, "translateY"

    invoke-static {v3, v12}, LC/b;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_30

    const/4 v12, 0x7

    goto :goto_1d

    :cond_30
    const/4 v12, 0x7

    .line 172
    invoke-virtual {v9, v12, v11}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    .line 173
    :goto_1d
    iput v11, v7, Lg0/k;->i:F

    const/4 v11, 0x0

    .line 174
    invoke-virtual {v9, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_31

    .line 175
    iput-object v12, v7, Lg0/k;->k:Ljava/lang/String;

    .line 176
    :cond_31
    invoke-virtual {v7}, Lg0/k;->c()V

    .line 177
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    .line 178
    iget-object v9, v13, Lg0/k;->b:Ljava/util/ArrayList;

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    invoke-virtual {v8, v7}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 180
    invoke-virtual {v7}, Lg0/k;->getGroupName()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_32

    .line 181
    invoke-virtual {v7}, Lg0/k;->getGroupName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9, v7}, Lq/k;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    :cond_32
    iget v7, v0, Lg0/o;->a:I

    iput v7, v0, Lg0/o;->a:I

    :goto_1e
    const/4 v7, 0x3

    const/4 v10, 0x1

    goto :goto_1f

    :cond_33
    move-object/from16 v19, v7

    move/from16 v18, v10

    const/4 v7, 0x3

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v14, 0x5

    if-ne v9, v7, :cond_34

    .line 183
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9

    .line 184
    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_34

    .line 185
    invoke-virtual {v8}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 186
    :cond_34
    :goto_1f
    invoke-interface/range {p2 .. p2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v9

    move/from16 v10, v18

    move-object/from16 v7, v19

    const/16 v11, 0x8

    const/4 v12, 0x1

    const/4 v13, 0x3

    const/4 v14, 0x0

    const/4 v15, 0x4

    goto/16 :goto_9

    :cond_35
    if-nez v17, :cond_36

    .line 187
    iget-object v0, v6, Lg0/o;->c:Landroid/content/res/ColorStateList;

    iget-object v2, v6, Lg0/o;->d:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v0, v2}, Lg0/q;->a(Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    move-result-object v0

    iput-object v0, v1, Lg0/q;->c:Landroid/graphics/PorterDuffColorFilter;

    return-void

    .line 188
    :cond_36
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v2, "no path defined"

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 189
    :cond_37
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Landroid/content/res/TypedArray;->getPositionDescription()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "<vector> tag requires height > 0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 190
    :cond_38
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Landroid/content/res/TypedArray;->getPositionDescription()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "<vector> tag requires width > 0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 191
    :cond_39
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Landroid/content/res/TypedArray;->getPositionDescription()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "<vector> tag requires viewportHeight > 0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 192
    :cond_3a
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Landroid/content/res/TypedArray;->getPositionDescription()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "<vector> tag requires viewportWidth > 0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    goto :goto_21

    :goto_20
    throw v0

    :goto_21
    goto :goto_20

    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invalidateSelf()V
    .locals 1

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final isAutoMirrored()Z
    .locals 3

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v2, 0x13

    .line 8
    .line 9
    if-lt v1, v2, :cond_0

    .line 10
    .line 11
    invoke-static {v0}, LE/a;->d(Landroid/graphics/drawable/Drawable;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 v0, 0x0

    .line 17
    :goto_0
    return v0

    .line 18
    :cond_1
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 19
    .line 20
    iget-boolean v0, v0, Lg0/o;->e:Z

    .line 21
    .line 22
    return v0
.end method

.method public final isStateful()Z
    .locals 2

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    return v0

    .line 10
    :cond_0
    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-nez v0, :cond_3

    .line 15
    .line 16
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 17
    .line 18
    if-eqz v0, :cond_2

    .line 19
    .line 20
    iget-object v0, v0, Lg0/o;->b:Lg0/n;

    .line 21
    .line 22
    iget-object v1, v0, Lg0/n;->n:Ljava/lang/Boolean;

    .line 23
    .line 24
    if-nez v1, :cond_1

    .line 25
    .line 26
    iget-object v1, v0, Lg0/n;->g:Lg0/k;

    .line 27
    .line 28
    invoke-virtual {v1}, Lg0/k;->a()Z

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    iput-object v1, v0, Lg0/n;->n:Ljava/lang/Boolean;

    .line 37
    .line 38
    :cond_1
    iget-object v0, v0, Lg0/n;->n:Ljava/lang/Boolean;

    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-nez v0, :cond_3

    .line 45
    .line 46
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 47
    .line 48
    iget-object v0, v0, Lg0/o;->c:Landroid/content/res/ColorStateList;

    .line 49
    .line 50
    if-eqz v0, :cond_2

    .line 51
    .line 52
    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    if-eqz v0, :cond_2

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_2
    const/4 v0, 0x0

    .line 60
    goto :goto_1

    .line 61
    :cond_3
    :goto_0
    const/4 v0, 0x1

    .line 62
    :goto_1
    return v0
.end method

.method public final mutate()Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 6
    .line 7
    .line 8
    return-object p0

    .line 9
    :cond_0
    iget-boolean v0, p0, Lg0/q;->e:Z

    .line 10
    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    if-ne v0, p0, :cond_1

    .line 18
    .line 19
    new-instance v0, Lg0/o;

    .line 20
    .line 21
    iget-object v1, p0, Lg0/q;->b:Lg0/o;

    .line 22
    .line 23
    invoke-direct {v0, v1}, Lg0/o;-><init>(Lg0/o;)V

    .line 24
    .line 25
    .line 26
    iput-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 27
    .line 28
    const/4 v0, 0x1

    .line 29
    iput-boolean v0, p0, Lg0/q;->e:Z

    .line 30
    .line 31
    :cond_1
    return-object p0
.end method

.method public final onBoundsChange(Landroid/graphics/Rect;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public final onStateChange([I)Z
    .locals 5

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    return p1

    .line 10
    :cond_0
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 11
    .line 12
    iget-object v1, v0, Lg0/o;->c:Landroid/content/res/ColorStateList;

    .line 13
    .line 14
    const/4 v2, 0x1

    .line 15
    if-eqz v1, :cond_1

    .line 16
    .line 17
    iget-object v3, v0, Lg0/o;->d:Landroid/graphics/PorterDuff$Mode;

    .line 18
    .line 19
    if-eqz v3, :cond_1

    .line 20
    .line 21
    invoke-virtual {p0, v1, v3}, Lg0/q;->a(Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    iput-object v1, p0, Lg0/q;->c:Landroid/graphics/PorterDuffColorFilter;

    .line 26
    .line 27
    invoke-virtual {p0}, Lg0/q;->invalidateSelf()V

    .line 28
    .line 29
    .line 30
    const/4 v1, 0x1

    .line 31
    goto :goto_0

    .line 32
    :cond_1
    const/4 v1, 0x0

    .line 33
    :goto_0
    iget-object v3, v0, Lg0/o;->b:Lg0/n;

    .line 34
    .line 35
    iget-object v4, v3, Lg0/n;->n:Ljava/lang/Boolean;

    .line 36
    .line 37
    if-nez v4, :cond_2

    .line 38
    .line 39
    iget-object v4, v3, Lg0/n;->g:Lg0/k;

    .line 40
    .line 41
    invoke-virtual {v4}, Lg0/k;->a()Z

    .line 42
    .line 43
    .line 44
    move-result v4

    .line 45
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    iput-object v4, v3, Lg0/n;->n:Ljava/lang/Boolean;

    .line 50
    .line 51
    :cond_2
    iget-object v3, v3, Lg0/n;->n:Ljava/lang/Boolean;

    .line 52
    .line 53
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    .line 54
    .line 55
    .line 56
    move-result v3

    .line 57
    if-eqz v3, :cond_3

    .line 58
    .line 59
    iget-object v3, v0, Lg0/o;->b:Lg0/n;

    .line 60
    .line 61
    iget-object v3, v3, Lg0/n;->g:Lg0/k;

    .line 62
    .line 63
    invoke-virtual {v3, p1}, Lg0/k;->b([I)Z

    .line 64
    .line 65
    .line 66
    move-result p1

    .line 67
    iget-boolean v3, v0, Lg0/o;->k:Z

    .line 68
    .line 69
    or-int/2addr v3, p1

    .line 70
    iput-boolean v3, v0, Lg0/o;->k:Z

    .line 71
    .line 72
    if-eqz p1, :cond_3

    .line 73
    .line 74
    invoke-virtual {p0}, Lg0/q;->invalidateSelf()V

    .line 75
    .line 76
    .line 77
    goto :goto_1

    .line 78
    :cond_3
    move v2, v1

    .line 79
    :goto_1
    return v2
.end method

.method public final scheduleSelf(Ljava/lang/Runnable;J)V
    .locals 1

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1, p2, p3}, Landroid/graphics/drawable/Drawable;->scheduleSelf(Ljava/lang/Runnable;J)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/graphics/drawable/Drawable;->scheduleSelf(Ljava/lang/Runnable;J)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final setAlpha(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 10
    .line 11
    iget-object v0, v0, Lg0/o;->b:Lg0/n;

    .line 12
    .line 13
    invoke-virtual {v0}, Lg0/n;->getRootAlpha()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eq v0, p1, :cond_1

    .line 18
    .line 19
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 20
    .line 21
    iget-object v0, v0, Lg0/o;->b:Lg0/n;

    .line 22
    .line 23
    invoke-virtual {v0, p1}, Lg0/n;->setRootAlpha(I)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0}, Lg0/q;->invalidateSelf()V

    .line 27
    .line 28
    .line 29
    :cond_1
    return-void
.end method

.method public final setAutoMirrored(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-static {v0, p1}, LA0/a;->W(Landroid/graphics/drawable/Drawable;Z)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 10
    .line 11
    iput-boolean p1, v0, Lg0/o;->e:Z

    .line 12
    .line 13
    return-void
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    iput-object p1, p0, Lg0/q;->d:Landroid/graphics/ColorFilter;

    .line 10
    .line 11
    invoke-virtual {p0}, Lg0/q;->invalidateSelf()V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final setTint(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-static {v0, p1}, LA0/a;->g0(Landroid/graphics/drawable/Drawable;I)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {p0, p1}, Lg0/q;->setTintList(Landroid/content/res/ColorStateList;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final setTintList(Landroid/content/res/ColorStateList;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-static {v0, p1}, LA0/a;->h0(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 10
    .line 11
    iget-object v1, v0, Lg0/o;->c:Landroid/content/res/ColorStateList;

    .line 12
    .line 13
    if-eq v1, p1, :cond_1

    .line 14
    .line 15
    iput-object p1, v0, Lg0/o;->c:Landroid/content/res/ColorStateList;

    .line 16
    .line 17
    iget-object v0, v0, Lg0/o;->d:Landroid/graphics/PorterDuff$Mode;

    .line 18
    .line 19
    invoke-virtual {p0, p1, v0}, Lg0/q;->a(Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    iput-object p1, p0, Lg0/q;->c:Landroid/graphics/PorterDuffColorFilter;

    .line 24
    .line 25
    invoke-virtual {p0}, Lg0/q;->invalidateSelf()V

    .line 26
    .line 27
    .line 28
    :cond_1
    return-void
.end method

.method public final setTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-static {v0, p1}, LA0/a;->i0(Landroid/graphics/drawable/Drawable;Landroid/graphics/PorterDuff$Mode;)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    iget-object v0, p0, Lg0/q;->b:Lg0/o;

    .line 10
    .line 11
    iget-object v1, v0, Lg0/o;->d:Landroid/graphics/PorterDuff$Mode;

    .line 12
    .line 13
    if-eq v1, p1, :cond_1

    .line 14
    .line 15
    iput-object p1, v0, Lg0/o;->d:Landroid/graphics/PorterDuff$Mode;

    .line 16
    .line 17
    iget-object v0, v0, Lg0/o;->c:Landroid/content/res/ColorStateList;

    .line 18
    .line 19
    invoke-virtual {p0, v0, p1}, Lg0/q;->a(Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    iput-object p1, p0, Lg0/q;->c:Landroid/graphics/PorterDuffColorFilter;

    .line 24
    .line 25
    invoke-virtual {p0}, Lg0/q;->invalidateSelf()V

    .line 26
    .line 27
    .line 28
    :cond_1
    return-void
.end method

.method public final setVisible(ZZ)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    return p1

    .line 10
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    return p1
.end method

.method public final unscheduleSelf(Ljava/lang/Runnable;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lg0/h;->a:Landroid/graphics/drawable/Drawable;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->unscheduleSelf(Ljava/lang/Runnable;)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->unscheduleSelf(Ljava/lang/Runnable;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
