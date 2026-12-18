.class public final synthetic LA/a;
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
    iput p1, p0, LA/a;->a:I

    iput-object p2, p0, LA/a;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 15

    .line 1
    const/4 v0, 0x2

    .line 2
    const/4 v1, 0x0

    .line 3
    const/4 v2, 0x1

    .line 4
    const/4 v3, 0x0

    .line 5
    iget v4, p0, LA/a;->a:I

    .line 6
    .line 7
    packed-switch v4, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, LA/a;->b:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, Lt0/c;

    .line 13
    .line 14
    iget-object v0, v0, Lt0/c;->m:Landroid/graphics/drawable/Drawable;

    .line 15
    .line 16
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 21
    .line 22
    const/16 v3, 0x21

    .line 23
    .line 24
    if-lt v0, v3, :cond_5

    .line 25
    .line 26
    new-instance v0, Landroid/content/ComponentName;

    .line 27
    .line 28
    iget-object v3, p0, LA/a;->b:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast v3, Landroid/content/Context;

    .line 31
    .line 32
    const-string v4, "androidx.appcompat.app.AppLocalesMetadataHolderService"

    .line 33
    .line 34
    invoke-direct {v0, v3, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 38
    .line 39
    .line 40
    move-result-object v4

    .line 41
    invoke-virtual {v4, v0}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    .line 42
    .line 43
    .line 44
    move-result v4

    .line 45
    if-eq v4, v2, :cond_5

    .line 46
    .line 47
    invoke-static {}, LA0/a;->G()Z

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    const-string v5, "locale"

    .line 52
    .line 53
    if-eqz v4, :cond_2

    .line 54
    .line 55
    sget-object v4, Le/n;->g:Lq/c;

    .line 56
    .line 57
    invoke-virtual {v4}, Lq/c;->iterator()Ljava/util/Iterator;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    :cond_0
    move-object v6, v4

    .line 62
    check-cast v6, Lq/g;

    .line 63
    .line 64
    invoke-virtual {v6}, Lq/g;->hasNext()Z

    .line 65
    .line 66
    .line 67
    move-result v7

    .line 68
    if-eqz v7, :cond_1

    .line 69
    .line 70
    invoke-virtual {v6}, Lq/g;->next()Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v6

    .line 74
    check-cast v6, Ljava/lang/ref/WeakReference;

    .line 75
    .line 76
    invoke-virtual {v6}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v6

    .line 80
    check-cast v6, Le/n;

    .line 81
    .line 82
    if-eqz v6, :cond_0

    .line 83
    .line 84
    check-cast v6, Le/C;

    .line 85
    .line 86
    iget-object v6, v6, Le/C;->k:Landroid/content/Context;

    .line 87
    .line 88
    if-eqz v6, :cond_0

    .line 89
    .line 90
    invoke-virtual {v6, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    :cond_1
    if-eqz v1, :cond_3

    .line 95
    .line 96
    invoke-static {v1}, Le/m;->a(Ljava/lang/Object;)Landroid/os/LocaleList;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    new-instance v4, LH/e;

    .line 101
    .line 102
    new-instance v6, LH/h;

    .line 103
    .line 104
    invoke-direct {v6, v1}, LH/h;-><init>(Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    invoke-direct {v4, v6}, LH/e;-><init>(LH/g;)V

    .line 108
    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_2
    sget-object v4, Le/n;->c:LH/e;

    .line 112
    .line 113
    if-eqz v4, :cond_3

    .line 114
    .line 115
    goto :goto_0

    .line 116
    :cond_3
    sget-object v4, LH/e;->b:LH/e;

    .line 117
    .line 118
    :goto_0
    iget-object v1, v4, LH/e;->a:LH/g;

    .line 119
    .line 120
    invoke-interface {v1}, LH/g;->isEmpty()Z

    .line 121
    .line 122
    .line 123
    move-result v1

    .line 124
    if-eqz v1, :cond_4

    .line 125
    .line 126
    invoke-static {v3}, LP/i;->T(Landroid/content/Context;)Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    invoke-virtual {v3, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    move-result-object v4

    .line 134
    if-eqz v4, :cond_4

    .line 135
    .line 136
    invoke-static {v1}, Le/l;->a(Ljava/lang/String;)Landroid/os/LocaleList;

    .line 137
    .line 138
    .line 139
    move-result-object v1

    .line 140
    invoke-static {v4, v1}, Le/m;->b(Ljava/lang/Object;Landroid/os/LocaleList;)V

    .line 141
    .line 142
    .line 143
    :cond_4
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 144
    .line 145
    .line 146
    move-result-object v1

    .line 147
    invoke-virtual {v1, v0, v2, v2}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    .line 148
    .line 149
    .line 150
    :cond_5
    sput-boolean v2, Le/n;->f:Z

    .line 151
    .line 152
    return-void

    .line 153
    :pswitch_1
    iget-object v0, p0, LA/a;->b:Ljava/lang/Object;

    .line 154
    .line 155
    check-cast v0, Lcom/google/android/material/timepicker/e;

    .line 156
    .line 157
    invoke-virtual {v0}, Lcom/google/android/material/timepicker/e;->l()V

    .line 158
    .line 159
    .line 160
    return-void

    .line 161
    :pswitch_2
    iget-object v1, p0, LA/a;->b:Ljava/lang/Object;

    .line 162
    .line 163
    check-cast v1, Landroidx/emoji2/text/q;

    .line 164
    .line 165
    const-string v4, "fetchFonts result is not OK. ("

    .line 166
    .line 167
    iget-object v5, v1, Landroidx/emoji2/text/q;->d:Ljava/lang/Object;

    .line 168
    .line 169
    monitor-enter v5

    .line 170
    :try_start_0
    iget-object v6, v1, Landroidx/emoji2/text/q;->h:LP/i;

    .line 171
    .line 172
    if-nez v6, :cond_6

    .line 173
    .line 174
    monitor-exit v5

    .line 175
    goto/16 :goto_6

    .line 176
    .line 177
    :catchall_0
    move-exception v0

    .line 178
    goto/16 :goto_8

    .line 179
    .line 180
    :cond_6
    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 181
    :try_start_1
    invoke-virtual {v1}, Landroidx/emoji2/text/q;->c()LI/k;

    .line 182
    .line 183
    .line 184
    move-result-object v5

    .line 185
    iget v6, v5, LI/k;->e:I

    .line 186
    .line 187
    if-ne v6, v0, :cond_7

    .line 188
    .line 189
    iget-object v0, v1, Landroidx/emoji2/text/q;->d:Ljava/lang/Object;

    .line 190
    .line 191
    monitor-enter v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 192
    :try_start_2
    monitor-exit v0

    .line 193
    goto :goto_1

    .line 194
    :catchall_1
    move-exception v2

    .line 195
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 196
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 197
    :catchall_2
    move-exception v0

    .line 198
    goto/16 :goto_4

    .line 199
    .line 200
    :cond_7
    :goto_1
    if-nez v6, :cond_a

    .line 201
    .line 202
    :try_start_4
    const-string v0, "EmojiCompat.FontRequestEmojiCompatConfig.buildTypeface"

    .line 203
    .line 204
    invoke-static {v0}, LH/k;->a(Ljava/lang/String;)V

    .line 205
    .line 206
    .line 207
    iget-object v0, v1, Landroidx/emoji2/text/q;->c:LF0/e;

    .line 208
    .line 209
    iget-object v4, v1, Landroidx/emoji2/text/q;->a:Landroid/content/Context;

    .line 210
    .line 211
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 212
    .line 213
    .line 214
    new-array v0, v2, [LI/k;

    .line 215
    .line 216
    aput-object v5, v0, v3

    .line 217
    .line 218
    sget-object v2, LD/h;->a:LD/g;

    .line 219
    .line 220
    invoke-virtual {v2, v4, v0, v3}, LD/g;->r(Landroid/content/Context;[LI/k;I)Landroid/graphics/Typeface;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    iget-object v2, v1, Landroidx/emoji2/text/q;->a:Landroid/content/Context;

    .line 225
    .line 226
    iget-object v3, v5, LI/k;->a:Landroid/net/Uri;

    .line 227
    .line 228
    invoke-static {v2, v3}, LA0/a;->M(Landroid/content/Context;Landroid/net/Uri;)Ljava/nio/MappedByteBuffer;

    .line 229
    .line 230
    .line 231
    move-result-object v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 232
    if-eqz v2, :cond_9

    .line 233
    .line 234
    if-eqz v0, :cond_9

    .line 235
    .line 236
    :try_start_5
    const-string v3, "EmojiCompat.MetadataRepo.create"

    .line 237
    .line 238
    invoke-static {v3}, LH/k;->a(Ljava/lang/String;)V

    .line 239
    .line 240
    .line 241
    new-instance v3, LH0/q;

    .line 242
    .line 243
    invoke-static {v2}, LP/i;->S(Ljava/nio/MappedByteBuffer;)LT/b;

    .line 244
    .line 245
    .line 246
    move-result-object v2

    .line 247
    invoke-direct {v3, v0, v2}, LH0/q;-><init>(Landroid/graphics/Typeface;LT/b;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 248
    .line 249
    .line 250
    :try_start_6
    invoke-static {}, LH/k;->b()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 251
    .line 252
    .line 253
    :try_start_7
    invoke-static {}, LH/k;->b()V

    .line 254
    .line 255
    .line 256
    iget-object v0, v1, Landroidx/emoji2/text/q;->d:Ljava/lang/Object;

    .line 257
    .line 258
    monitor-enter v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 259
    :try_start_8
    iget-object v2, v1, Landroidx/emoji2/text/q;->h:LP/i;

    .line 260
    .line 261
    if-eqz v2, :cond_8

    .line 262
    .line 263
    invoke-virtual {v2, v3}, LP/i;->I(LH0/q;)V

    .line 264
    .line 265
    .line 266
    goto :goto_2

    .line 267
    :catchall_3
    move-exception v2

    .line 268
    goto :goto_3

    .line 269
    :cond_8
    :goto_2
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 270
    :try_start_9
    invoke-virtual {v1}, Landroidx/emoji2/text/q;->a()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 271
    .line 272
    .line 273
    goto :goto_6

    .line 274
    :goto_3
    :try_start_a
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 275
    :try_start_b
    throw v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 276
    :catchall_4
    move-exception v0

    .line 277
    :try_start_c
    invoke-static {}, LH/k;->b()V

    .line 278
    .line 279
    .line 280
    throw v0

    .line 281
    :cond_9
    new-instance v0, Ljava/lang/RuntimeException;

    .line 282
    .line 283
    const-string v2, "Unable to open file."

    .line 284
    .line 285
    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 286
    .line 287
    .line 288
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 289
    :catchall_5
    move-exception v0

    .line 290
    :try_start_d
    invoke-static {}, LH/k;->b()V

    .line 291
    .line 292
    .line 293
    throw v0

    .line 294
    :cond_a
    new-instance v0, Ljava/lang/RuntimeException;

    .line 295
    .line 296
    new-instance v2, Ljava/lang/StringBuilder;

    .line 297
    .line 298
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 299
    .line 300
    .line 301
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 302
    .line 303
    .line 304
    const-string v3, ")"

    .line 305
    .line 306
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    .line 308
    .line 309
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object v2

    .line 313
    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 314
    .line 315
    .line 316
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 317
    :goto_4
    iget-object v2, v1, Landroidx/emoji2/text/q;->d:Ljava/lang/Object;

    .line 318
    .line 319
    monitor-enter v2

    .line 320
    :try_start_e
    iget-object v3, v1, Landroidx/emoji2/text/q;->h:LP/i;

    .line 321
    .line 322
    if-eqz v3, :cond_b

    .line 323
    .line 324
    invoke-virtual {v3, v0}, LP/i;->F(Ljava/lang/Throwable;)V

    .line 325
    .line 326
    .line 327
    goto :goto_5

    .line 328
    :catchall_6
    move-exception v0

    .line 329
    goto :goto_7

    .line 330
    :cond_b
    :goto_5
    monitor-exit v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 331
    invoke-virtual {v1}, Landroidx/emoji2/text/q;->a()V

    .line 332
    .line 333
    .line 334
    :goto_6
    return-void

    .line 335
    :goto_7
    :try_start_f
    monitor-exit v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 336
    throw v0

    .line 337
    :goto_8
    :try_start_10
    monitor-exit v5
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    .line 338
    throw v0

    .line 339
    :pswitch_3
    iget-object v0, p0, LA/a;->b:Ljava/lang/Object;

    .line 340
    .line 341
    check-cast v0, Landroidx/activity/n;

    .line 342
    .line 343
    invoke-virtual {v0}, Landroidx/activity/n;->b()V

    .line 344
    .line 345
    .line 346
    return-void

    .line 347
    :pswitch_4
    iget-object v0, p0, LA/a;->b:Ljava/lang/Object;

    .line 348
    .line 349
    check-cast v0, Le/i;

    .line 350
    .line 351
    invoke-static {v0}, Le/i;->a(Le/i;)V

    .line 352
    .line 353
    .line 354
    return-void

    .line 355
    :pswitch_5
    iget-object v0, p0, LA/a;->b:Ljava/lang/Object;

    .line 356
    .line 357
    check-cast v0, Le/j;

    .line 358
    .line 359
    invoke-virtual {v0}, Le/j;->invalidateOptionsMenu()V

    .line 360
    .line 361
    .line 362
    return-void

    .line 363
    :pswitch_6
    iget-object v0, p0, LA/a;->b:Ljava/lang/Object;

    .line 364
    .line 365
    check-cast v0, LJ0/p;

    .line 366
    .line 367
    iget-object v1, v0, LJ0/p;->h:Landroid/widget/AutoCompleteTextView;

    .line 368
    .line 369
    invoke-virtual {v1}, Landroid/widget/AutoCompleteTextView;->isPopupShowing()Z

    .line 370
    .line 371
    .line 372
    move-result v1

    .line 373
    invoke-virtual {v0, v1}, LJ0/p;->t(Z)V

    .line 374
    .line 375
    .line 376
    iput-boolean v1, v0, LJ0/p;->m:Z

    .line 377
    .line 378
    return-void

    .line 379
    :pswitch_7
    iget-object v0, p0, LA/a;->b:Ljava/lang/Object;

    .line 380
    .line 381
    check-cast v0, LJ0/e;

    .line 382
    .line 383
    invoke-virtual {v0, v2}, LJ0/e;->t(Z)V

    .line 384
    .line 385
    .line 386
    return-void

    .line 387
    :pswitch_8
    iget-object v1, p0, LA/a;->b:Ljava/lang/Object;

    .line 388
    .line 389
    check-cast v1, LG0/e;

    .line 390
    .line 391
    iput-boolean v3, v1, LG0/e;->c:Z

    .line 392
    .line 393
    iget-object v2, v1, LG0/e;->e:Ly/a;

    .line 394
    .line 395
    check-cast v2, Lcom/google/android/material/sidesheet/SideSheetBehavior;

    .line 396
    .line 397
    iget-object v3, v2, Lcom/google/android/material/sidesheet/SideSheetBehavior;->i:LS/e;

    .line 398
    .line 399
    if-eqz v3, :cond_c

    .line 400
    .line 401
    invoke-virtual {v3}, LS/e;->f()Z

    .line 402
    .line 403
    .line 404
    move-result v3

    .line 405
    if-eqz v3, :cond_c

    .line 406
    .line 407
    iget v0, v1, LG0/e;->b:I

    .line 408
    .line 409
    invoke-virtual {v1, v0}, LG0/e;->a(I)V

    .line 410
    .line 411
    .line 412
    goto :goto_9

    .line 413
    :cond_c
    iget v3, v2, Lcom/google/android/material/sidesheet/SideSheetBehavior;->h:I

    .line 414
    .line 415
    if-ne v3, v0, :cond_d

    .line 416
    .line 417
    iget v0, v1, LG0/e;->b:I

    .line 418
    .line 419
    invoke-virtual {v2, v0}, Lcom/google/android/material/sidesheet/SideSheetBehavior;->r(I)V

    .line 420
    .line 421
    .line 422
    :cond_d
    :goto_9
    return-void

    .line 423
    :pswitch_9
    iget-object v4, p0, LA/a;->b:Ljava/lang/Object;

    .line 424
    .line 425
    check-cast v4, Landroid/app/Activity;

    .line 426
    .line 427
    invoke-virtual {v4}, Landroid/app/Activity;->isFinishing()Z

    .line 428
    .line 429
    .line 430
    move-result v5

    .line 431
    if-nez v5, :cond_18

    .line 432
    .line 433
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 434
    .line 435
    const/16 v6, 0x1c

    .line 436
    .line 437
    if-lt v5, v6, :cond_e

    .line 438
    .line 439
    sget-object v0, LA/f;->a:Ljava/lang/Class;

    .line 440
    .line 441
    invoke-virtual {v4}, Landroid/app/Activity;->recreate()V

    .line 442
    .line 443
    .line 444
    goto/16 :goto_11

    .line 445
    .line 446
    :cond_e
    sget-object v6, LA/f;->a:Ljava/lang/Class;

    .line 447
    .line 448
    const/16 v6, 0x1b

    .line 449
    .line 450
    const/16 v7, 0x1a

    .line 451
    .line 452
    if-eq v5, v7, :cond_10

    .line 453
    .line 454
    if-ne v5, v6, :cond_f

    .line 455
    .line 456
    goto :goto_a

    .line 457
    :cond_f
    const/4 v8, 0x0

    .line 458
    goto :goto_b

    .line 459
    :cond_10
    :goto_a
    const/4 v8, 0x1

    .line 460
    :goto_b
    sget-object v9, LA/f;->f:Ljava/lang/reflect/Method;

    .line 461
    .line 462
    if-eqz v8, :cond_11

    .line 463
    .line 464
    if-nez v9, :cond_11

    .line 465
    .line 466
    goto/16 :goto_10

    .line 467
    .line 468
    :cond_11
    sget-object v8, LA/f;->e:Ljava/lang/reflect/Method;

    .line 469
    .line 470
    if-nez v8, :cond_12

    .line 471
    .line 472
    sget-object v8, LA/f;->d:Ljava/lang/reflect/Method;

    .line 473
    .line 474
    if-nez v8, :cond_12

    .line 475
    .line 476
    goto/16 :goto_10

    .line 477
    .line 478
    :cond_12
    :try_start_11
    sget-object v8, LA/f;->c:Ljava/lang/reflect/Field;

    .line 479
    .line 480
    invoke-virtual {v8, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 481
    .line 482
    .line 483
    move-result-object v8

    .line 484
    if-nez v8, :cond_13

    .line 485
    .line 486
    goto :goto_10

    .line 487
    :cond_13
    sget-object v10, LA/f;->b:Ljava/lang/reflect/Field;

    .line 488
    .line 489
    invoke-virtual {v10, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 490
    .line 491
    .line 492
    move-result-object v10

    .line 493
    if-nez v10, :cond_14

    .line 494
    .line 495
    goto :goto_10

    .line 496
    :cond_14
    invoke-virtual {v4}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 497
    .line 498
    .line 499
    move-result-object v11

    .line 500
    new-instance v12, LA/e;

    .line 501
    .line 502
    invoke-direct {v12, v4}, LA/e;-><init>(Landroid/app/Activity;)V

    .line 503
    .line 504
    .line 505
    invoke-virtual {v11, v12}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    .line 506
    .line 507
    .line 508
    sget-object v13, LA/f;->g:Landroid/os/Handler;

    .line 509
    .line 510
    :try_start_12
    new-instance v14, LA/d;

    .line 511
    .line 512
    invoke-direct {v14, v12, v3, v8}, LA/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 513
    .line 514
    .line 515
    invoke-virtual {v13, v14}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    .line 516
    .line 517
    .line 518
    if-eq v5, v7, :cond_16

    .line 519
    .line 520
    if-ne v5, v6, :cond_15

    .line 521
    .line 522
    goto :goto_c

    .line 523
    :cond_15
    const/4 v5, 0x0

    .line 524
    goto :goto_d

    .line 525
    :cond_16
    :goto_c
    const/4 v5, 0x1

    .line 526
    :goto_d
    if-eqz v5, :cond_17

    .line 527
    .line 528
    :try_start_13
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 529
    .line 530
    .line 531
    move-result-object v5

    .line 532
    const/16 v6, 0x9

    .line 533
    .line 534
    new-array v6, v6, [Ljava/lang/Object;

    .line 535
    .line 536
    aput-object v8, v6, v3

    .line 537
    .line 538
    aput-object v1, v6, v2

    .line 539
    .line 540
    aput-object v1, v6, v0

    .line 541
    .line 542
    const/4 v0, 0x3

    .line 543
    aput-object v5, v6, v0

    .line 544
    .line 545
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 546
    .line 547
    const/4 v5, 0x4

    .line 548
    aput-object v0, v6, v5

    .line 549
    .line 550
    const/4 v5, 0x5

    .line 551
    aput-object v1, v6, v5

    .line 552
    .line 553
    const/4 v5, 0x6

    .line 554
    aput-object v1, v6, v5

    .line 555
    .line 556
    const/4 v1, 0x7

    .line 557
    aput-object v0, v6, v1

    .line 558
    .line 559
    const/16 v1, 0x8

    .line 560
    .line 561
    aput-object v0, v6, v1

    .line 562
    .line 563
    invoke-virtual {v9, v10, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 564
    .line 565
    .line 566
    goto :goto_e

    .line 567
    :catchall_7
    move-exception v0

    .line 568
    goto :goto_f

    .line 569
    :cond_17
    invoke-virtual {v4}, Landroid/app/Activity;->recreate()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_7

    .line 570
    .line 571
    .line 572
    :goto_e
    :try_start_14
    new-instance v0, LA/d;

    .line 573
    .line 574
    invoke-direct {v0, v11, v12, v2, v3}, LA/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 575
    .line 576
    .line 577
    invoke-virtual {v13, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 578
    .line 579
    .line 580
    goto :goto_11

    .line 581
    :goto_f
    new-instance v1, LA/d;

    .line 582
    .line 583
    invoke-direct {v1, v11, v12, v2, v3}, LA/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 584
    .line 585
    .line 586
    invoke-virtual {v13, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 587
    .line 588
    .line 589
    throw v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    .line 590
    :catchall_8
    :goto_10
    invoke-virtual {v4}, Landroid/app/Activity;->recreate()V

    .line 591
    .line 592
    .line 593
    :cond_18
    :goto_11
    return-void

    .line 594
    nop

    .line 595
    :pswitch_data_0
    .packed-switch 0x0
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
