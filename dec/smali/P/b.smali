.class public final LP/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LP/b;->a:I

    iput-object p2, p0, LP/b;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    const/4 v0, 0x2

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x1

    .line 6
    iget-object v4, v1, LP/b;->b:Ljava/lang/Object;

    .line 7
    .line 8
    iget v5, v1, LP/b;->a:I

    .line 9
    .line 10
    packed-switch v5, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    check-cast v4, Landroid/view/View;

    .line 14
    .line 15
    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const-string v2, "input_method"

    .line 20
    .line 21
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 26
    .line 27
    invoke-virtual {v0, v4, v3}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :pswitch_0
    check-cast v4, LG0/e;

    .line 32
    .line 33
    iput-boolean v2, v4, LG0/e;->c:Z

    .line 34
    .line 35
    iget-object v2, v4, LG0/e;->e:Ly/a;

    .line 36
    .line 37
    check-cast v2, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 38
    .line 39
    iget-object v3, v2, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->M:LS/e;

    .line 40
    .line 41
    if-eqz v3, :cond_0

    .line 42
    .line 43
    invoke-virtual {v3}, LS/e;->f()Z

    .line 44
    .line 45
    .line 46
    move-result v3

    .line 47
    if-eqz v3, :cond_0

    .line 48
    .line 49
    iget v0, v4, LG0/e;->b:I

    .line 50
    .line 51
    invoke-virtual {v4, v0}, LG0/e;->a(I)V

    .line 52
    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_0
    iget v3, v2, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->L:I

    .line 56
    .line 57
    if-ne v3, v0, :cond_1

    .line 58
    .line 59
    iget v0, v4, LG0/e;->b:I

    .line 60
    .line 61
    invoke-virtual {v2, v0}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->A(I)V

    .line 62
    .line 63
    .line 64
    :cond_1
    :goto_0
    return-void

    .line 65
    :pswitch_1
    check-cast v4, Landroidx/appcompat/widget/Toolbar;

    .line 66
    .line 67
    iget-object v0, v4, Landroidx/appcompat/widget/Toolbar;->a:Landroidx/appcompat/widget/ActionMenuView;

    .line 68
    .line 69
    if-eqz v0, :cond_2

    .line 70
    .line 71
    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->t:Ll/j;

    .line 72
    .line 73
    if-eqz v0, :cond_2

    .line 74
    .line 75
    invoke-virtual {v0}, Ll/j;->l()Z

    .line 76
    .line 77
    .line 78
    :cond_2
    return-void

    .line 79
    :pswitch_2
    const/4 v0, 0x0

    .line 80
    check-cast v4, Ll/z0;

    .line 81
    .line 82
    iput-object v0, v4, Ll/z0;->l:LP/b;

    .line 83
    .line 84
    invoke-virtual {v4}, Ll/z0;->drawableStateChanged()V

    .line 85
    .line 86
    .line 87
    return-void

    .line 88
    :pswitch_3
    check-cast v4, Li0/g;

    .line 89
    .line 90
    invoke-virtual {v4, v2}, Li0/g;->setScrollState(I)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v4}, Li0/g;->p()V

    .line 94
    .line 95
    .line 96
    return-void

    .line 97
    :pswitch_4
    check-cast v4, Lg/e;

    .line 98
    .line 99
    invoke-virtual {v4, v3}, Lg/g;->a(Z)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 103
    .line 104
    .line 105
    return-void

    .line 106
    :pswitch_5
    check-cast v4, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    .line 107
    .line 108
    invoke-virtual {v4}, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->x0()Z

    .line 109
    .line 110
    .line 111
    return-void

    .line 112
    :pswitch_6
    check-cast v4, Lb0/m;

    .line 113
    .line 114
    iget v5, v4, Lb0/m;->A:I

    .line 115
    .line 116
    iget-object v6, v4, Lb0/m;->z:Landroid/animation/ValueAnimator;

    .line 117
    .line 118
    if-eq v5, v3, :cond_3

    .line 119
    .line 120
    if-eq v5, v0, :cond_4

    .line 121
    .line 122
    goto :goto_1

    .line 123
    :cond_3
    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->cancel()V

    .line 124
    .line 125
    .line 126
    :cond_4
    const/4 v5, 0x3

    .line 127
    iput v5, v4, Lb0/m;->A:I

    .line 128
    .line 129
    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object v4

    .line 133
    check-cast v4, Ljava/lang/Float;

    .line 134
    .line 135
    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    .line 136
    .line 137
    .line 138
    move-result v4

    .line 139
    new-array v0, v0, [F

    .line 140
    .line 141
    aput v4, v0, v2

    .line 142
    .line 143
    const/4 v2, 0x0

    .line 144
    aput v2, v0, v3

    .line 145
    .line 146
    invoke-virtual {v6, v0}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 147
    .line 148
    .line 149
    const/16 v0, 0x1f4

    .line 150
    .line 151
    int-to-long v2, v0

    .line 152
    invoke-virtual {v6, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 153
    .line 154
    .line 155
    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->start()V

    .line 156
    .line 157
    .line 158
    :goto_1
    return-void

    .line 159
    :pswitch_7
    check-cast v4, Landroidx/lifecycle/z;

    .line 160
    .line 161
    iget v0, v4, Landroidx/lifecycle/z;->b:I

    .line 162
    .line 163
    iget-object v2, v4, Landroidx/lifecycle/z;->f:Landroidx/lifecycle/s;

    .line 164
    .line 165
    if-nez v0, :cond_5

    .line 166
    .line 167
    iput-boolean v3, v4, Landroidx/lifecycle/z;->c:Z

    .line 168
    .line 169
    sget-object v0, Landroidx/lifecycle/k;->ON_PAUSE:Landroidx/lifecycle/k;

    .line 170
    .line 171
    invoke-virtual {v2, v0}, Landroidx/lifecycle/s;->d(Landroidx/lifecycle/k;)V

    .line 172
    .line 173
    .line 174
    :cond_5
    iget v0, v4, Landroidx/lifecycle/z;->a:I

    .line 175
    .line 176
    if-nez v0, :cond_6

    .line 177
    .line 178
    iget-boolean v0, v4, Landroidx/lifecycle/z;->c:Z

    .line 179
    .line 180
    if-eqz v0, :cond_6

    .line 181
    .line 182
    sget-object v0, Landroidx/lifecycle/k;->ON_STOP:Landroidx/lifecycle/k;

    .line 183
    .line 184
    invoke-virtual {v2, v0}, Landroidx/lifecycle/s;->d(Landroidx/lifecycle/k;)V

    .line 185
    .line 186
    .line 187
    iput-boolean v3, v4, Landroidx/lifecycle/z;->d:Z

    .line 188
    .line 189
    :cond_6
    return-void

    .line 190
    :pswitch_8
    check-cast v4, Landroidx/fragment/app/E;

    .line 191
    .line 192
    invoke-virtual {v4, v3}, Landroidx/fragment/app/E;->x(Z)Z

    .line 193
    .line 194
    .line 195
    return-void

    .line 196
    :pswitch_9
    check-cast v4, Landroidx/fragment/app/l;

    .line 197
    .line 198
    iget-object v0, v4, Landroidx/fragment/app/l;->U:Landroidx/fragment/app/j;

    .line 199
    .line 200
    iget-object v2, v4, Landroidx/fragment/app/l;->c0:Landroid/app/Dialog;

    .line 201
    .line 202
    invoke-virtual {v0, v2}, Landroidx/fragment/app/j;->onDismiss(Landroid/content/DialogInterface;)V

    .line 203
    .line 204
    .line 205
    return-void

    .line 206
    :pswitch_a
    check-cast v4, Landroidx/fragment/app/d;

    .line 207
    .line 208
    iget-object v0, v4, Landroidx/fragment/app/d;->a:Landroid/view/ViewGroup;

    .line 209
    .line 210
    iget-object v2, v4, Landroidx/fragment/app/d;->b:Landroid/view/View;

    .line 211
    .line 212
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->endViewTransition(Landroid/view/View;)V

    .line 213
    .line 214
    .line 215
    iget-object v0, v4, Landroidx/fragment/app/d;->c:Landroidx/fragment/app/e;

    .line 216
    .line 217
    invoke-virtual {v0}, Landroidx/fragment/app/f;->d()V

    .line 218
    .line 219
    .line 220
    return-void

    .line 221
    :pswitch_b
    :try_start_0
    check-cast v4, Le/j;

    .line 222
    .line 223
    invoke-static {v4}, Landroidx/activity/i;->f(Le/j;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 224
    .line 225
    .line 226
    goto :goto_2

    .line 227
    :catch_0
    move-exception v0

    .line 228
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 229
    .line 230
    .line 231
    move-result-object v2

    .line 232
    const-string v3, "Can not perform this action after onSaveInstanceState"

    .line 233
    .line 234
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 235
    .line 236
    .line 237
    move-result v2

    .line 238
    if-eqz v2, :cond_7

    .line 239
    .line 240
    :goto_2
    return-void

    .line 241
    :cond_7
    throw v0

    .line 242
    :pswitch_c
    check-cast v4, LZ/x;

    .line 243
    .line 244
    invoke-virtual {v4}, LZ/x;->k()V

    .line 245
    .line 246
    .line 247
    return-void

    .line 248
    :pswitch_d
    check-cast v4, LZ/u;

    .line 249
    .line 250
    iget-object v0, v4, LZ/u;->V:Landroidx/recyclerview/widget/RecyclerView;

    .line 251
    .line 252
    invoke-virtual {v0, v0}, Landroid/view/ViewGroup;->focusableViewAvailable(Landroid/view/View;)V

    .line 253
    .line 254
    .line 255
    return-void

    .line 256
    :pswitch_e
    check-cast v4, LZ/d;

    .line 257
    .line 258
    invoke-virtual {v4}, LZ/d;->Q()V

    .line 259
    .line 260
    .line 261
    return-void

    .line 262
    :pswitch_f
    check-cast v4, LS/e;

    .line 263
    .line 264
    invoke-virtual {v4, v2}, LS/e;->n(I)V

    .line 265
    .line 266
    .line 267
    return-void

    .line 268
    :pswitch_10
    check-cast v4, LP/k;

    .line 269
    .line 270
    iget-boolean v0, v4, LP/k;->o:Z

    .line 271
    .line 272
    if-nez v0, :cond_8

    .line 273
    .line 274
    goto/16 :goto_5

    .line 275
    .line 276
    :cond_8
    iget-boolean v0, v4, LP/k;->m:Z

    .line 277
    .line 278
    iget-object v3, v4, LP/k;->a:LP/a;

    .line 279
    .line 280
    if-eqz v0, :cond_9

    .line 281
    .line 282
    iput-boolean v2, v4, LP/k;->m:Z

    .line 283
    .line 284
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    .line 285
    .line 286
    .line 287
    move-result-wide v5

    .line 288
    iput-wide v5, v3, LP/a;->e:J

    .line 289
    .line 290
    const-wide/16 v7, -0x1

    .line 291
    .line 292
    iput-wide v7, v3, LP/a;->g:J

    .line 293
    .line 294
    iput-wide v5, v3, LP/a;->f:J

    .line 295
    .line 296
    const/high16 v0, 0x3f000000    # 0.5f

    .line 297
    .line 298
    iput v0, v3, LP/a;->h:F

    .line 299
    .line 300
    :cond_9
    iget-wide v5, v3, LP/a;->g:J

    .line 301
    .line 302
    const-wide/16 v7, 0x0

    .line 303
    .line 304
    cmp-long v0, v5, v7

    .line 305
    .line 306
    if-lez v0, :cond_a

    .line 307
    .line 308
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    .line 309
    .line 310
    .line 311
    move-result-wide v5

    .line 312
    iget-wide v9, v3, LP/a;->g:J

    .line 313
    .line 314
    iget v0, v3, LP/a;->i:I

    .line 315
    .line 316
    int-to-long v11, v0

    .line 317
    add-long/2addr v9, v11

    .line 318
    cmp-long v0, v5, v9

    .line 319
    .line 320
    if-lez v0, :cond_a

    .line 321
    .line 322
    goto :goto_3

    .line 323
    :cond_a
    invoke-virtual {v4}, LP/k;->e()Z

    .line 324
    .line 325
    .line 326
    move-result v0

    .line 327
    if-nez v0, :cond_b

    .line 328
    .line 329
    :goto_3
    iput-boolean v2, v4, LP/k;->o:Z

    .line 330
    .line 331
    goto :goto_5

    .line 332
    :cond_b
    iget-boolean v0, v4, LP/k;->n:Z

    .line 333
    .line 334
    iget-object v5, v4, LP/k;->c:Landroid/widget/ListView;

    .line 335
    .line 336
    if-eqz v0, :cond_c

    .line 337
    .line 338
    iput-boolean v2, v4, LP/k;->n:Z

    .line 339
    .line 340
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 341
    .line 342
    .line 343
    move-result-wide v11

    .line 344
    const/4 v15, 0x0

    .line 345
    const/16 v16, 0x0

    .line 346
    .line 347
    const/4 v13, 0x3

    .line 348
    const/4 v14, 0x0

    .line 349
    move-wide v9, v11

    .line 350
    invoke-static/range {v9 .. v16}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    .line 351
    .line 352
    .line 353
    move-result-object v0

    .line 354
    invoke-virtual {v5, v0}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 355
    .line 356
    .line 357
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 358
    .line 359
    .line 360
    :cond_c
    iget-wide v9, v3, LP/a;->f:J

    .line 361
    .line 362
    cmp-long v0, v9, v7

    .line 363
    .line 364
    if-eqz v0, :cond_10

    .line 365
    .line 366
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    .line 367
    .line 368
    .line 369
    move-result-wide v6

    .line 370
    invoke-virtual {v3, v6, v7}, LP/a;->a(J)F

    .line 371
    .line 372
    .line 373
    move-result v0

    .line 374
    const/high16 v8, -0x3f800000    # -4.0f

    .line 375
    .line 376
    mul-float v8, v8, v0

    .line 377
    .line 378
    mul-float v8, v8, v0

    .line 379
    .line 380
    const/high16 v9, 0x40800000    # 4.0f

    .line 381
    .line 382
    mul-float v0, v0, v9

    .line 383
    .line 384
    add-float/2addr v0, v8

    .line 385
    iget-wide v8, v3, LP/a;->f:J

    .line 386
    .line 387
    sub-long v8, v6, v8

    .line 388
    .line 389
    iput-wide v6, v3, LP/a;->f:J

    .line 390
    .line 391
    long-to-float v6, v8

    .line 392
    mul-float v6, v6, v0

    .line 393
    .line 394
    iget v0, v3, LP/a;->d:F

    .line 395
    .line 396
    mul-float v6, v6, v0

    .line 397
    .line 398
    float-to-int v0, v6

    .line 399
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 400
    .line 401
    const/16 v6, 0x13

    .line 402
    .line 403
    iget-object v4, v4, LP/k;->q:Ll/z0;

    .line 404
    .line 405
    if-lt v3, v6, :cond_d

    .line 406
    .line 407
    invoke-static {v4, v0}, LP/l;->b(Landroid/widget/ListView;I)V

    .line 408
    .line 409
    .line 410
    goto :goto_4

    .line 411
    :cond_d
    invoke-virtual {v4}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    .line 412
    .line 413
    .line 414
    move-result v3

    .line 415
    const/4 v6, -0x1

    .line 416
    if-ne v3, v6, :cond_e

    .line 417
    .line 418
    goto :goto_4

    .line 419
    :cond_e
    invoke-virtual {v4, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 420
    .line 421
    .line 422
    move-result-object v2

    .line 423
    if-nez v2, :cond_f

    .line 424
    .line 425
    goto :goto_4

    .line 426
    :cond_f
    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    .line 427
    .line 428
    .line 429
    move-result v2

    .line 430
    sub-int/2addr v2, v0

    .line 431
    invoke-virtual {v4, v3, v2}, Landroid/widget/ListView;->setSelectionFromTop(II)V

    .line 432
    .line 433
    .line 434
    :goto_4
    invoke-static {v5, v1}, LL/Z;->B(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 435
    .line 436
    .line 437
    :goto_5
    return-void

    .line 438
    :cond_10
    new-instance v0, Ljava/lang/RuntimeException;

    .line 439
    .line 440
    const-string v2, "Cannot compute scroll delta before calling start()"

    .line 441
    .line 442
    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 443
    .line 444
    .line 445
    throw v0

    .line 446
    nop

    .line 447
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
