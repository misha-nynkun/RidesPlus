.class public final LL/a;
.super Landroid/view/View$AccessibilityDelegate;
.source "SourceFile"


# instance fields
.field public final a:LL/c;


# direct methods
.method public constructor <init>(LL/c;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LL/a;->a:LL/c;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final dispatchPopulateAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 1

    .line 1
    iget-object v0, p0, LL/a;->a:LL/c;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, LL/c;->a(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method

.method public final getAccessibilityNodeProvider(Landroid/view/View;)Landroid/view/accessibility/AccessibilityNodeProvider;
    .locals 1

    .line 1
    iget-object v0, p0, LL/a;->a:LL/c;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, LL/c;->b(Landroid/view/View;)LM/j;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    iget-object p1, p1, LM/j;->a:Ljava/lang/Object;

    .line 10
    .line 11
    invoke-static {p1}, LA/k;->g(Ljava/lang/Object;)Landroid/view/accessibility/AccessibilityNodeProvider;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 p1, 0x0

    .line 17
    :goto_0
    return-object p1
.end method

.method public final onInitializeAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    .line 1
    iget-object v0, p0, LL/a;->a:LL/c;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, LL/c;->c(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 17

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    new-instance v3, LM/k;

    .line 7
    .line 8
    invoke-direct {v3, v1}, LM/k;-><init>(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 9
    .line 10
    .line 11
    sget-object v4, LL/Z;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 12
    .line 13
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 14
    .line 15
    const-class v5, Ljava/lang/Boolean;

    .line 16
    .line 17
    const/16 v6, 0x1c

    .line 18
    .line 19
    const/4 v7, 0x0

    .line 20
    const/16 v8, 0x13

    .line 21
    .line 22
    if-lt v4, v6, :cond_0

    .line 23
    .line 24
    invoke-static/range {p1 .. p1}, LL/S;->d(Landroid/view/View;)Z

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 29
    .line 30
    .line 31
    move-result-object v4

    .line 32
    goto :goto_0

    .line 33
    :cond_0
    if-lt v4, v8, :cond_1

    .line 34
    .line 35
    const v4, 0x7f0901d9

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0, v4}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    invoke-virtual {v5, v4}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v9

    .line 46
    if-eqz v9, :cond_1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    move-object v4, v7

    .line 50
    :goto_0
    check-cast v4, Ljava/lang/Boolean;

    .line 51
    .line 52
    const/4 v9, 0x0

    .line 53
    if-eqz v4, :cond_2

    .line 54
    .line 55
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 56
    .line 57
    .line 58
    move-result v4

    .line 59
    if-eqz v4, :cond_2

    .line 60
    .line 61
    const/4 v4, 0x1

    .line 62
    goto :goto_1

    .line 63
    :cond_2
    const/4 v4, 0x0

    .line 64
    :goto_1
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 65
    .line 66
    if-lt v10, v6, :cond_3

    .line 67
    .line 68
    invoke-static {v1, v4}, LC0/f;->r(Landroid/view/accessibility/AccessibilityNodeInfo;Z)V

    .line 69
    .line 70
    .line 71
    goto :goto_2

    .line 72
    :cond_3
    invoke-virtual {v3, v2, v4}, LM/k;->h(IZ)V

    .line 73
    .line 74
    .line 75
    :goto_2
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 76
    .line 77
    if-lt v4, v6, :cond_4

    .line 78
    .line 79
    invoke-static/range {p1 .. p1}, LL/S;->c(Landroid/view/View;)Z

    .line 80
    .line 81
    .line 82
    move-result v4

    .line 83
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 84
    .line 85
    .line 86
    move-result-object v4

    .line 87
    goto :goto_3

    .line 88
    :cond_4
    if-lt v4, v8, :cond_5

    .line 89
    .line 90
    const v4, 0x7f0901d4

    .line 91
    .line 92
    .line 93
    invoke-virtual {v0, v4}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v4

    .line 97
    invoke-virtual {v5, v4}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    move-result v5

    .line 101
    if-eqz v5, :cond_5

    .line 102
    .line 103
    goto :goto_3

    .line 104
    :cond_5
    move-object v4, v7

    .line 105
    :goto_3
    check-cast v4, Ljava/lang/Boolean;

    .line 106
    .line 107
    if-eqz v4, :cond_6

    .line 108
    .line 109
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 110
    .line 111
    .line 112
    move-result v4

    .line 113
    if-eqz v4, :cond_6

    .line 114
    .line 115
    const/4 v4, 0x1

    .line 116
    goto :goto_4

    .line 117
    :cond_6
    const/4 v4, 0x0

    .line 118
    :goto_4
    if-lt v10, v6, :cond_7

    .line 119
    .line 120
    invoke-static {v1, v4}, LC0/f;->n(Landroid/view/accessibility/AccessibilityNodeInfo;Z)V

    .line 121
    .line 122
    .line 123
    goto :goto_5

    .line 124
    :cond_7
    const/4 v5, 0x2

    .line 125
    invoke-virtual {v3, v5, v4}, LM/k;->h(IZ)V

    .line 126
    .line 127
    .line 128
    :goto_5
    invoke-static/range {p1 .. p1}, LL/Z;->f(Landroid/view/View;)Ljava/lang/CharSequence;

    .line 129
    .line 130
    .line 131
    move-result-object v4

    .line 132
    if-lt v10, v6, :cond_8

    .line 133
    .line 134
    invoke-static {v1, v4}, LC0/f;->m(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/CharSequence;)V

    .line 135
    .line 136
    .line 137
    goto :goto_6

    .line 138
    :cond_8
    if-lt v10, v8, :cond_9

    .line 139
    .line 140
    invoke-static/range {p2 .. p2}, LA/g;->e(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/os/Bundle;

    .line 141
    .line 142
    .line 143
    move-result-object v5

    .line 144
    const-string v6, "androidx.view.accessibility.AccessibilityNodeInfoCompat.PANE_TITLE_KEY"

    .line 145
    .line 146
    invoke-virtual {v5, v6, v4}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 147
    .line 148
    .line 149
    :cond_9
    :goto_6
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 150
    .line 151
    const/16 v5, 0x1e

    .line 152
    .line 153
    if-lt v4, v5, :cond_a

    .line 154
    .line 155
    invoke-static/range {p1 .. p1}, LL/U;->a(Landroid/view/View;)Ljava/lang/CharSequence;

    .line 156
    .line 157
    .line 158
    move-result-object v4

    .line 159
    goto :goto_7

    .line 160
    :cond_a
    if-lt v4, v8, :cond_b

    .line 161
    .line 162
    const v4, 0x7f0901da

    .line 163
    .line 164
    .line 165
    invoke-virtual {v0, v4}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    move-result-object v4

    .line 169
    const-class v6, Ljava/lang/CharSequence;

    .line 170
    .line 171
    invoke-virtual {v6, v4}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    .line 172
    .line 173
    .line 174
    move-result v6

    .line 175
    if-eqz v6, :cond_b

    .line 176
    .line 177
    goto :goto_7

    .line 178
    :cond_b
    move-object v4, v7

    .line 179
    :goto_7
    check-cast v4, Ljava/lang/CharSequence;

    .line 180
    .line 181
    if-lt v10, v5, :cond_d

    .line 182
    .line 183
    invoke-static {v1, v4}, LL/p0;->p(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/CharSequence;)V

    .line 184
    .line 185
    .line 186
    :cond_c
    :goto_8
    move-object/from16 v4, p0

    .line 187
    .line 188
    goto :goto_9

    .line 189
    :cond_d
    if-lt v10, v8, :cond_c

    .line 190
    .line 191
    invoke-static/range {p2 .. p2}, LA/g;->e(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/os/Bundle;

    .line 192
    .line 193
    .line 194
    move-result-object v5

    .line 195
    const-string v6, "androidx.view.accessibility.AccessibilityNodeInfoCompat.STATE_DESCRIPTION_KEY"

    .line 196
    .line 197
    invoke-virtual {v5, v6, v4}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 198
    .line 199
    .line 200
    goto :goto_8

    .line 201
    :goto_9
    iget-object v5, v4, LL/a;->a:LL/c;

    .line 202
    .line 203
    invoke-virtual {v5, v0, v3}, LL/c;->d(Landroid/view/View;LM/k;)V

    .line 204
    .line 205
    .line 206
    invoke-virtual/range {p2 .. p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    .line 207
    .line 208
    .line 209
    move-result-object v5

    .line 210
    if-lt v10, v8, :cond_16

    .line 211
    .line 212
    const/16 v6, 0x1a

    .line 213
    .line 214
    if-ge v10, v6, :cond_16

    .line 215
    .line 216
    const-string v6, "androidx.view.accessibility.AccessibilityNodeInfoCompat.SPANS_ID_KEY"

    .line 217
    .line 218
    const-string v11, "androidx.view.accessibility.AccessibilityNodeInfoCompat.SPANS_FLAGS_KEY"

    .line 219
    .line 220
    const-string v12, "androidx.view.accessibility.AccessibilityNodeInfoCompat.SPANS_END_KEY"

    .line 221
    .line 222
    const-string v13, "androidx.view.accessibility.AccessibilityNodeInfoCompat.SPANS_START_KEY"

    .line 223
    .line 224
    if-lt v10, v8, :cond_e

    .line 225
    .line 226
    invoke-static/range {p2 .. p2}, LA/g;->e(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/os/Bundle;

    .line 227
    .line 228
    .line 229
    move-result-object v8

    .line 230
    invoke-virtual {v8, v13}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 231
    .line 232
    .line 233
    invoke-static/range {p2 .. p2}, LA/g;->e(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/os/Bundle;

    .line 234
    .line 235
    .line 236
    move-result-object v8

    .line 237
    invoke-virtual {v8, v12}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 238
    .line 239
    .line 240
    invoke-static/range {p2 .. p2}, LA/g;->e(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/os/Bundle;

    .line 241
    .line 242
    .line 243
    move-result-object v8

    .line 244
    invoke-virtual {v8, v11}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 245
    .line 246
    .line 247
    invoke-static/range {p2 .. p2}, LA/g;->e(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/os/Bundle;

    .line 248
    .line 249
    .line 250
    move-result-object v1

    .line 251
    invoke-virtual {v1, v6}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 252
    .line 253
    .line 254
    :cond_e
    const v1, 0x7f0901d3

    .line 255
    .line 256
    .line 257
    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    .line 258
    .line 259
    .line 260
    move-result-object v8

    .line 261
    check-cast v8, Landroid/util/SparseArray;

    .line 262
    .line 263
    if-eqz v8, :cond_11

    .line 264
    .line 265
    new-instance v10, Ljava/util/ArrayList;

    .line 266
    .line 267
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 268
    .line 269
    .line 270
    const/4 v14, 0x0

    .line 271
    :goto_a
    invoke-virtual {v8}, Landroid/util/SparseArray;->size()I

    .line 272
    .line 273
    .line 274
    move-result v15

    .line 275
    if-ge v14, v15, :cond_10

    .line 276
    .line 277
    invoke-virtual {v8, v14}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 278
    .line 279
    .line 280
    move-result-object v15

    .line 281
    check-cast v15, Ljava/lang/ref/WeakReference;

    .line 282
    .line 283
    invoke-virtual {v15}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 284
    .line 285
    .line 286
    move-result-object v15

    .line 287
    if-nez v15, :cond_f

    .line 288
    .line 289
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 290
    .line 291
    .line 292
    move-result-object v15

    .line 293
    invoke-virtual {v10, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 294
    .line 295
    .line 296
    :cond_f
    add-int/2addr v14, v2

    .line 297
    goto :goto_a

    .line 298
    :cond_10
    const/4 v14, 0x0

    .line 299
    :goto_b
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 300
    .line 301
    .line 302
    move-result v15

    .line 303
    if-ge v14, v15, :cond_11

    .line 304
    .line 305
    invoke-virtual {v10, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 306
    .line 307
    .line 308
    move-result-object v15

    .line 309
    check-cast v15, Ljava/lang/Integer;

    .line 310
    .line 311
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    .line 312
    .line 313
    .line 314
    move-result v15

    .line 315
    invoke-virtual {v8, v15}, Landroid/util/SparseArray;->remove(I)V

    .line 316
    .line 317
    .line 318
    add-int/2addr v14, v2

    .line 319
    goto :goto_b

    .line 320
    :cond_11
    instance-of v8, v5, Landroid/text/Spanned;

    .line 321
    .line 322
    if-eqz v8, :cond_12

    .line 323
    .line 324
    move-object v7, v5

    .line 325
    check-cast v7, Landroid/text/Spanned;

    .line 326
    .line 327
    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    .line 328
    .line 329
    .line 330
    move-result v8

    .line 331
    const-class v10, Landroid/text/style/ClickableSpan;

    .line 332
    .line 333
    invoke-interface {v7, v9, v8, v10}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 334
    .line 335
    .line 336
    move-result-object v7

    .line 337
    check-cast v7, [Landroid/text/style/ClickableSpan;

    .line 338
    .line 339
    :cond_12
    if-eqz v7, :cond_16

    .line 340
    .line 341
    array-length v8, v7

    .line 342
    if-lez v8, :cond_16

    .line 343
    .line 344
    invoke-virtual {v3}, LM/k;->f()Landroid/os/Bundle;

    .line 345
    .line 346
    .line 347
    move-result-object v8

    .line 348
    const-string v10, "androidx.view.accessibility.AccessibilityNodeInfoCompat.SPANS_ACTION_ID_KEY"

    .line 349
    .line 350
    const v14, 0x7f09000f

    .line 351
    .line 352
    .line 353
    invoke-virtual {v8, v10, v14}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 354
    .line 355
    .line 356
    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    .line 357
    .line 358
    .line 359
    move-result-object v8

    .line 360
    check-cast v8, Landroid/util/SparseArray;

    .line 361
    .line 362
    if-nez v8, :cond_13

    .line 363
    .line 364
    new-instance v8, Landroid/util/SparseArray;

    .line 365
    .line 366
    invoke-direct {v8}, Landroid/util/SparseArray;-><init>()V

    .line 367
    .line 368
    .line 369
    invoke-virtual {v0, v1, v8}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 370
    .line 371
    .line 372
    :cond_13
    const/4 v1, 0x0

    .line 373
    :goto_c
    array-length v10, v7

    .line 374
    if-ge v1, v10, :cond_16

    .line 375
    .line 376
    aget-object v10, v7, v1

    .line 377
    .line 378
    const/4 v14, 0x0

    .line 379
    :goto_d
    invoke-virtual {v8}, Landroid/util/SparseArray;->size()I

    .line 380
    .line 381
    .line 382
    move-result v15

    .line 383
    if-ge v14, v15, :cond_15

    .line 384
    .line 385
    invoke-virtual {v8, v14}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 386
    .line 387
    .line 388
    move-result-object v15

    .line 389
    check-cast v15, Ljava/lang/ref/WeakReference;

    .line 390
    .line 391
    invoke-virtual {v15}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 392
    .line 393
    .line 394
    move-result-object v15

    .line 395
    check-cast v15, Landroid/text/style/ClickableSpan;

    .line 396
    .line 397
    invoke-virtual {v10, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 398
    .line 399
    .line 400
    move-result v15

    .line 401
    if-eqz v15, :cond_14

    .line 402
    .line 403
    invoke-virtual {v8, v14}, Landroid/util/SparseArray;->keyAt(I)I

    .line 404
    .line 405
    .line 406
    move-result v10

    .line 407
    goto :goto_e

    .line 408
    :cond_14
    add-int/2addr v14, v2

    .line 409
    goto :goto_d

    .line 410
    :cond_15
    sget v10, LM/k;->c:I

    .line 411
    .line 412
    add-int/lit8 v14, v10, 0x1

    .line 413
    .line 414
    sput v14, LM/k;->c:I

    .line 415
    .line 416
    :goto_e
    new-instance v14, Ljava/lang/ref/WeakReference;

    .line 417
    .line 418
    aget-object v15, v7, v1

    .line 419
    .line 420
    invoke-direct {v14, v15}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 421
    .line 422
    .line 423
    invoke-virtual {v8, v10, v14}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 424
    .line 425
    .line 426
    aget-object v14, v7, v1

    .line 427
    .line 428
    move-object v15, v5

    .line 429
    check-cast v15, Landroid/text/Spanned;

    .line 430
    .line 431
    invoke-virtual {v3, v13}, LM/k;->c(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 432
    .line 433
    .line 434
    move-result-object v9

    .line 435
    invoke-interface {v15, v14}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    .line 436
    .line 437
    .line 438
    move-result v16

    .line 439
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 440
    .line 441
    .line 442
    move-result-object v2

    .line 443
    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 444
    .line 445
    .line 446
    invoke-virtual {v3, v12}, LM/k;->c(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 447
    .line 448
    .line 449
    move-result-object v2

    .line 450
    invoke-interface {v15, v14}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    .line 451
    .line 452
    .line 453
    move-result v9

    .line 454
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 455
    .line 456
    .line 457
    move-result-object v9

    .line 458
    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 459
    .line 460
    .line 461
    invoke-virtual {v3, v11}, LM/k;->c(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 462
    .line 463
    .line 464
    move-result-object v2

    .line 465
    invoke-interface {v15, v14}, Landroid/text/Spanned;->getSpanFlags(Ljava/lang/Object;)I

    .line 466
    .line 467
    .line 468
    move-result v9

    .line 469
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 470
    .line 471
    .line 472
    move-result-object v9

    .line 473
    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 474
    .line 475
    .line 476
    invoke-virtual {v3, v6}, LM/k;->c(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 477
    .line 478
    .line 479
    move-result-object v2

    .line 480
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 481
    .line 482
    .line 483
    move-result-object v9

    .line 484
    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 485
    .line 486
    .line 487
    const/4 v2, 0x1

    .line 488
    add-int/2addr v1, v2

    .line 489
    const/4 v9, 0x0

    .line 490
    goto :goto_c

    .line 491
    :cond_16
    const v1, 0x7f0901d2

    .line 492
    .line 493
    .line 494
    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    .line 495
    .line 496
    .line 497
    move-result-object v0

    .line 498
    check-cast v0, Ljava/util/List;

    .line 499
    .line 500
    if-nez v0, :cond_17

    .line 501
    .line 502
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 503
    .line 504
    .line 505
    move-result-object v0

    .line 506
    :cond_17
    const/4 v9, 0x0

    .line 507
    :goto_f
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 508
    .line 509
    .line 510
    move-result v1

    .line 511
    if-ge v9, v1, :cond_18

    .line 512
    .line 513
    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 514
    .line 515
    .line 516
    move-result-object v1

    .line 517
    check-cast v1, LM/i;

    .line 518
    .line 519
    invoke-virtual {v3, v1}, LM/k;->b(LM/i;)V

    .line 520
    .line 521
    .line 522
    const/4 v1, 0x1

    .line 523
    add-int/2addr v9, v1

    .line 524
    goto :goto_f

    .line 525
    :cond_18
    return-void
.end method

.method public final onPopulateAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    .line 1
    iget-object v0, p0, LL/a;->a:LL/c;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, LL/c;->e(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onRequestSendAccessibilityEvent(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 1

    .line 1
    iget-object v0, p0, LL/a;->a:LL/c;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2, p3}, LL/c;->f(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method

.method public final performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
    .locals 1

    .line 1
    iget-object v0, p0, LL/a;->a:LL/c;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2, p3}, LL/c;->g(Landroid/view/View;ILandroid/os/Bundle;)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    return p1
.end method

.method public final sendAccessibilityEvent(Landroid/view/View;I)V
    .locals 1

    .line 1
    iget-object v0, p0, LL/a;->a:LL/c;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, LL/c;->h(Landroid/view/View;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final sendAccessibilityEventUnchecked(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    .line 1
    iget-object v0, p0, LL/a;->a:LL/c;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, LL/c;->i(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
