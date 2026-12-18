.class public final LH0/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:LH0/l;


# direct methods
.method public synthetic constructor <init>(LH0/l;I)V
    .locals 0

    .line 1
    iput p2, p0, LH0/f;->a:I

    iput-object p1, p0, LH0/f;->b:LH0/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    .line 1
    iget-object v0, p0, LH0/f;->b:LH0/l;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x1

    .line 6
    iget v4, p0, LH0/f;->a:I

    .line 7
    .line 8
    packed-switch v4, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    iget-object v4, v0, LH0/l;->i:LH0/k;

    .line 12
    .line 13
    if-nez v4, :cond_0

    .line 14
    .line 15
    goto/16 :goto_1

    .line 16
    .line 17
    :cond_0
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    iget-object v5, v0, LH0/l;->i:LH0/k;

    .line 22
    .line 23
    if-eqz v4, :cond_1

    .line 24
    .line 25
    invoke-virtual {v5, v2}, Landroid/view/View;->setVisibility(I)V

    .line 26
    .line 27
    .line 28
    :cond_1
    invoke-virtual {v5}, LH0/k;->getAnimationMode()I

    .line 29
    .line 30
    .line 31
    move-result v4

    .line 32
    if-ne v4, v3, :cond_2

    .line 33
    .line 34
    new-array v4, v1, [F

    .line 35
    .line 36
    fill-array-data v4, :array_0

    .line 37
    .line 38
    .line 39
    invoke-static {v4}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    iget-object v5, v0, LH0/l;->d:Landroid/animation/TimeInterpolator;

    .line 44
    .line 45
    invoke-virtual {v4, v5}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 46
    .line 47
    .line 48
    new-instance v5, LH0/c;

    .line 49
    .line 50
    invoke-direct {v5, v0, v2}, LH0/c;-><init>(LH0/l;I)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v4, v5}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 54
    .line 55
    .line 56
    new-array v5, v1, [F

    .line 57
    .line 58
    fill-array-data v5, :array_1

    .line 59
    .line 60
    .line 61
    invoke-static {v5}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    .line 62
    .line 63
    .line 64
    move-result-object v5

    .line 65
    iget-object v6, v0, LH0/l;->f:Landroid/animation/TimeInterpolator;

    .line 66
    .line 67
    invoke-virtual {v5, v6}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 68
    .line 69
    .line 70
    new-instance v6, LH0/c;

    .line 71
    .line 72
    invoke-direct {v6, v0, v3}, LH0/c;-><init>(LH0/l;I)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v5, v6}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 76
    .line 77
    .line 78
    new-instance v6, Landroid/animation/AnimatorSet;

    .line 79
    .line 80
    invoke-direct {v6}, Landroid/animation/AnimatorSet;-><init>()V

    .line 81
    .line 82
    .line 83
    new-array v1, v1, [Landroid/animation/Animator;

    .line 84
    .line 85
    aput-object v4, v1, v2

    .line 86
    .line 87
    aput-object v5, v1, v3

    .line 88
    .line 89
    invoke-virtual {v6, v1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 90
    .line 91
    .line 92
    iget v1, v0, LH0/l;->a:I

    .line 93
    .line 94
    int-to-long v1, v1

    .line 95
    invoke-virtual {v6, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 96
    .line 97
    .line 98
    new-instance v1, LH0/b;

    .line 99
    .line 100
    const/4 v2, 0x3

    .line 101
    invoke-direct {v1, v0, v2}, LH0/b;-><init>(LH0/l;I)V

    .line 102
    .line 103
    .line 104
    invoke-virtual {v6, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {v6}, Landroid/animation/AnimatorSet;->start()V

    .line 108
    .line 109
    .line 110
    goto :goto_1

    .line 111
    :cond_2
    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    .line 112
    .line 113
    .line 114
    move-result v1

    .line 115
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 116
    .line 117
    .line 118
    move-result-object v4

    .line 119
    instance-of v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 120
    .line 121
    if-eqz v6, :cond_3

    .line 122
    .line 123
    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 124
    .line 125
    iget v4, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 126
    .line 127
    add-int/2addr v1, v4

    .line 128
    :cond_3
    sget-boolean v4, LH0/l;->y:Z

    .line 129
    .line 130
    if-eqz v4, :cond_4

    .line 131
    .line 132
    invoke-static {v5, v1}, LL/Z;->x(Landroid/view/View;I)V

    .line 133
    .line 134
    .line 135
    goto :goto_0

    .line 136
    :cond_4
    int-to-float v4, v1

    .line 137
    invoke-virtual {v5, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 138
    .line 139
    .line 140
    :goto_0
    new-instance v4, Landroid/animation/ValueAnimator;

    .line 141
    .line 142
    invoke-direct {v4}, Landroid/animation/ValueAnimator;-><init>()V

    .line 143
    .line 144
    .line 145
    filled-new-array {v1, v2}, [I

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    invoke-virtual {v4, v2}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    .line 150
    .line 151
    .line 152
    iget-object v2, v0, LH0/l;->e:Landroid/animation/TimeInterpolator;

    .line 153
    .line 154
    invoke-virtual {v4, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 155
    .line 156
    .line 157
    iget v2, v0, LH0/l;->c:I

    .line 158
    .line 159
    int-to-long v5, v2

    .line 160
    invoke-virtual {v4, v5, v6}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 161
    .line 162
    .line 163
    new-instance v2, LH0/b;

    .line 164
    .line 165
    invoke-direct {v2, v0, v3}, LH0/b;-><init>(LH0/l;I)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {v4, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 169
    .line 170
    .line 171
    new-instance v2, LH0/d;

    .line 172
    .line 173
    invoke-direct {v2, v0, v1}, LH0/d;-><init>(LH0/l;I)V

    .line 174
    .line 175
    .line 176
    invoke-virtual {v4, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v4}, Landroid/animation/ValueAnimator;->start()V

    .line 180
    .line 181
    .line 182
    :goto_1
    return-void

    .line 183
    :pswitch_0
    invoke-virtual {v0}, LH0/l;->b()V

    .line 184
    .line 185
    .line 186
    return-void

    .line 187
    :pswitch_1
    iget-object v4, v0, LH0/l;->i:LH0/k;

    .line 188
    .line 189
    if-eqz v4, :cond_b

    .line 190
    .line 191
    iget-object v4, v0, LH0/l;->h:Landroid/content/Context;

    .line 192
    .line 193
    sget v5, Lz0/k;->d:I

    .line 194
    .line 195
    const-string v5, "window"

    .line 196
    .line 197
    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    move-result-object v4

    .line 201
    check-cast v4, Landroid/view/WindowManager;

    .line 202
    .line 203
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 204
    .line 205
    const/16 v6, 0x1e

    .line 206
    .line 207
    if-lt v5, v6, :cond_5

    .line 208
    .line 209
    invoke-static {v4}, Lz0/n;->b(Landroid/view/WindowManager;)Landroid/view/WindowMetrics;

    .line 210
    .line 211
    .line 212
    move-result-object v2

    .line 213
    invoke-static {v2}, Lz0/n;->a(Landroid/view/WindowMetrics;)Landroid/graphics/Rect;

    .line 214
    .line 215
    .line 216
    move-result-object v2

    .line 217
    goto/16 :goto_7

    .line 218
    .line 219
    :cond_5
    const/16 v6, 0x11

    .line 220
    .line 221
    if-lt v5, v6, :cond_6

    .line 222
    .line 223
    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 224
    .line 225
    .line 226
    move-result-object v2

    .line 227
    new-instance v4, Landroid/graphics/Point;

    .line 228
    .line 229
    invoke-direct {v4}, Landroid/graphics/Point;-><init>()V

    .line 230
    .line 231
    .line 232
    invoke-static {v2, v4}, LJ/f;->k(Landroid/view/Display;Landroid/graphics/Point;)V

    .line 233
    .line 234
    .line 235
    new-instance v2, Landroid/graphics/Rect;

    .line 236
    .line 237
    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 238
    .line 239
    .line 240
    iget v5, v4, Landroid/graphics/Point;->x:I

    .line 241
    .line 242
    iput v5, v2, Landroid/graphics/Rect;->right:I

    .line 243
    .line 244
    iget v4, v4, Landroid/graphics/Point;->y:I

    .line 245
    .line 246
    iput v4, v2, Landroid/graphics/Rect;->bottom:I

    .line 247
    .line 248
    goto :goto_7

    .line 249
    :cond_6
    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 250
    .line 251
    .line 252
    move-result-object v4

    .line 253
    const-string v5, "k"

    .line 254
    .line 255
    new-instance v6, Landroid/graphics/Point;

    .line 256
    .line 257
    invoke-direct {v6}, Landroid/graphics/Point;-><init>()V

    .line 258
    .line 259
    .line 260
    :try_start_0
    const-class v7, Landroid/view/Display;

    .line 261
    .line 262
    const-string v8, "getRealSize"

    .line 263
    .line 264
    new-array v9, v3, [Ljava/lang/Class;

    .line 265
    .line 266
    const-class v10, Landroid/graphics/Point;

    .line 267
    .line 268
    aput-object v10, v9, v2

    .line 269
    .line 270
    invoke-virtual {v7, v8, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 271
    .line 272
    .line 273
    move-result-object v7

    .line 274
    invoke-virtual {v7, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 275
    .line 276
    .line 277
    new-array v8, v3, [Ljava/lang/Object;

    .line 278
    .line 279
    aput-object v6, v8, v2

    .line 280
    .line 281
    invoke-virtual {v7, v4, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 282
    .line 283
    .line 284
    goto :goto_5

    .line 285
    :catch_0
    move-exception v2

    .line 286
    goto :goto_2

    .line 287
    :catch_1
    move-exception v2

    .line 288
    goto :goto_3

    .line 289
    :catch_2
    move-exception v2

    .line 290
    goto :goto_4

    .line 291
    :goto_2
    invoke-static {v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 292
    .line 293
    .line 294
    goto :goto_5

    .line 295
    :goto_3
    invoke-static {v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 296
    .line 297
    .line 298
    goto :goto_5

    .line 299
    :goto_4
    invoke-static {v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 300
    .line 301
    .line 302
    :goto_5
    new-instance v2, Landroid/graphics/Rect;

    .line 303
    .line 304
    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 305
    .line 306
    .line 307
    iget v5, v6, Landroid/graphics/Point;->x:I

    .line 308
    .line 309
    if-eqz v5, :cond_8

    .line 310
    .line 311
    iget v6, v6, Landroid/graphics/Point;->y:I

    .line 312
    .line 313
    if-nez v6, :cond_7

    .line 314
    .line 315
    goto :goto_6

    .line 316
    :cond_7
    iput v5, v2, Landroid/graphics/Rect;->right:I

    .line 317
    .line 318
    iput v6, v2, Landroid/graphics/Rect;->bottom:I

    .line 319
    .line 320
    goto :goto_7

    .line 321
    :cond_8
    :goto_6
    invoke-virtual {v4, v2}, Landroid/view/Display;->getRectSize(Landroid/graphics/Rect;)V

    .line 322
    .line 323
    .line 324
    :goto_7
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    .line 325
    .line 326
    .line 327
    move-result v2

    .line 328
    new-array v1, v1, [I

    .line 329
    .line 330
    iget-object v4, v0, LH0/l;->i:LH0/k;

    .line 331
    .line 332
    invoke-virtual {v4, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 333
    .line 334
    .line 335
    aget v1, v1, v3

    .line 336
    .line 337
    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    .line 338
    .line 339
    .line 340
    move-result v3

    .line 341
    add-int/2addr v3, v1

    .line 342
    sub-int/2addr v2, v3

    .line 343
    invoke-virtual {v4}, Landroid/view/View;->getTranslationY()F

    .line 344
    .line 345
    .line 346
    move-result v1

    .line 347
    float-to-int v1, v1

    .line 348
    add-int/2addr v2, v1

    .line 349
    iget v1, v0, LH0/l;->p:I

    .line 350
    .line 351
    if-lt v2, v1, :cond_9

    .line 352
    .line 353
    iput v1, v0, LH0/l;->q:I

    .line 354
    .line 355
    goto :goto_8

    .line 356
    :cond_9
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 357
    .line 358
    .line 359
    move-result-object v1

    .line 360
    instance-of v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 361
    .line 362
    if-nez v3, :cond_a

    .line 363
    .line 364
    sget-object v0, LH0/l;->A:Ljava/lang/String;

    .line 365
    .line 366
    const-string v1, "Unable to apply gesture inset because layout params are not MarginLayoutParams"

    .line 367
    .line 368
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    .line 370
    .line 371
    goto :goto_8

    .line 372
    :cond_a
    iget v3, v0, LH0/l;->p:I

    .line 373
    .line 374
    iput v3, v0, LH0/l;->q:I

    .line 375
    .line 376
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 377
    .line 378
    iget v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 379
    .line 380
    sub-int/2addr v3, v2

    .line 381
    add-int/2addr v3, v0

    .line 382
    iput v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 383
    .line 384
    invoke-virtual {v4}, Landroid/view/View;->requestLayout()V

    .line 385
    .line 386
    .line 387
    :cond_b
    :goto_8
    return-void

    .line 388
    nop

    .line 389
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch

    .line 390
    .line 391
    .line 392
    .line 393
    .line 394
    .line 395
    .line 396
    .line 397
    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    .line 398
    .line 399
    .line 400
    .line 401
    .line 402
    .line 403
    .line 404
    .line 405
    :array_1
    .array-data 4
        0x3f4ccccd    # 0.8f
        0x3f800000    # 1.0f
    .end array-data
.end method
