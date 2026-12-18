.class public final LA/o;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/app/Notification$Builder;

.field public final b:LA/m;

.field public final c:Ljava/util/ArrayList;

.field public final d:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(LA/m;)V
    .locals 13

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, LA/o;->c:Ljava/util/ArrayList;

    .line 10
    .line 11
    new-instance v0, Landroid/os/Bundle;

    .line 12
    .line 13
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, LA/o;->d:Landroid/os/Bundle;

    .line 17
    .line 18
    iput-object p1, p0, LA/o;->b:LA/m;

    .line 19
    .line 20
    iget-object v0, p1, LA/m;->a:Landroid/content/Context;

    .line 21
    .line 22
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 23
    .line 24
    iget-object v2, p1, LA/m;->j:Ljava/lang/String;

    .line 25
    .line 26
    const/16 v3, 0x1a

    .line 27
    .line 28
    if-lt v1, v3, :cond_0

    .line 29
    .line 30
    new-instance v4, Landroid/app/Notification$Builder;

    .line 31
    .line 32
    invoke-direct {v4, v0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    iput-object v4, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    new-instance v4, Landroid/app/Notification$Builder;

    .line 39
    .line 40
    invoke-direct {v4, v0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 41
    .line 42
    .line 43
    iput-object v4, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 44
    .line 45
    :goto_0
    iget-object v0, p1, LA/m;->l:Landroid/app/Notification;

    .line 46
    .line 47
    iget-object v4, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 48
    .line 49
    iget-wide v5, v0, Landroid/app/Notification;->when:J

    .line 50
    .line 51
    invoke-virtual {v4, v5, v6}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    iget v5, v0, Landroid/app/Notification;->icon:I

    .line 56
    .line 57
    iget v6, v0, Landroid/app/Notification;->iconLevel:I

    .line 58
    .line 59
    invoke-virtual {v4, v5, v6}, Landroid/app/Notification$Builder;->setSmallIcon(II)Landroid/app/Notification$Builder;

    .line 60
    .line 61
    .line 62
    move-result-object v4

    .line 63
    iget-object v5, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 64
    .line 65
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setContent(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    iget-object v5, v0, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    .line 70
    .line 71
    const/4 v6, 0x0

    .line 72
    invoke-virtual {v4, v5, v6}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    .line 73
    .line 74
    .line 75
    move-result-object v4

    .line 76
    iget-object v5, v0, Landroid/app/Notification;->vibrate:[J

    .line 77
    .line 78
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setVibrate([J)Landroid/app/Notification$Builder;

    .line 79
    .line 80
    .line 81
    move-result-object v4

    .line 82
    iget v5, v0, Landroid/app/Notification;->ledARGB:I

    .line 83
    .line 84
    iget v7, v0, Landroid/app/Notification;->ledOnMS:I

    .line 85
    .line 86
    iget v8, v0, Landroid/app/Notification;->ledOffMS:I

    .line 87
    .line 88
    invoke-virtual {v4, v5, v7, v8}, Landroid/app/Notification$Builder;->setLights(III)Landroid/app/Notification$Builder;

    .line 89
    .line 90
    .line 91
    move-result-object v4

    .line 92
    iget v5, v0, Landroid/app/Notification;->flags:I

    .line 93
    .line 94
    and-int/lit8 v5, v5, 0x2

    .line 95
    .line 96
    const/4 v7, 0x0

    .line 97
    const/4 v8, 0x1

    .line 98
    if-eqz v5, :cond_1

    .line 99
    .line 100
    const/4 v5, 0x1

    .line 101
    goto :goto_1

    .line 102
    :cond_1
    const/4 v5, 0x0

    .line 103
    :goto_1
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 104
    .line 105
    .line 106
    move-result-object v4

    .line 107
    iget v5, v0, Landroid/app/Notification;->flags:I

    .line 108
    .line 109
    and-int/lit8 v5, v5, 0x8

    .line 110
    .line 111
    if-eqz v5, :cond_2

    .line 112
    .line 113
    const/4 v5, 0x1

    .line 114
    goto :goto_2

    .line 115
    :cond_2
    const/4 v5, 0x0

    .line 116
    :goto_2
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    .line 117
    .line 118
    .line 119
    move-result-object v4

    .line 120
    iget v5, v0, Landroid/app/Notification;->flags:I

    .line 121
    .line 122
    const/16 v9, 0x10

    .line 123
    .line 124
    and-int/2addr v5, v9

    .line 125
    if-eqz v5, :cond_3

    .line 126
    .line 127
    const/4 v5, 0x1

    .line 128
    goto :goto_3

    .line 129
    :cond_3
    const/4 v5, 0x0

    .line 130
    :goto_3
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 131
    .line 132
    .line 133
    move-result-object v4

    .line 134
    iget v5, v0, Landroid/app/Notification;->defaults:I

    .line 135
    .line 136
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    .line 137
    .line 138
    .line 139
    move-result-object v4

    .line 140
    iget-object v5, p1, LA/m;->e:Ljava/lang/CharSequence;

    .line 141
    .line 142
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 143
    .line 144
    .line 145
    move-result-object v4

    .line 146
    iget-object v5, p1, LA/m;->f:Ljava/lang/CharSequence;

    .line 147
    .line 148
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 149
    .line 150
    .line 151
    move-result-object v4

    .line 152
    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setContentInfo(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 153
    .line 154
    .line 155
    move-result-object v4

    .line 156
    iget-object v5, p1, LA/m;->g:Landroid/app/PendingIntent;

    .line 157
    .line 158
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 159
    .line 160
    .line 161
    move-result-object v4

    .line 162
    iget-object v5, v0, Landroid/app/Notification;->deleteIntent:Landroid/app/PendingIntent;

    .line 163
    .line 164
    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 165
    .line 166
    .line 167
    move-result-object v4

    .line 168
    iget v5, v0, Landroid/app/Notification;->flags:I

    .line 169
    .line 170
    and-int/lit16 v5, v5, 0x80

    .line 171
    .line 172
    if-eqz v5, :cond_4

    .line 173
    .line 174
    goto :goto_4

    .line 175
    :cond_4
    const/4 v8, 0x0

    .line 176
    :goto_4
    invoke-virtual {v4, v6, v8}, Landroid/app/Notification$Builder;->setFullScreenIntent(Landroid/app/PendingIntent;Z)Landroid/app/Notification$Builder;

    .line 177
    .line 178
    .line 179
    move-result-object v4

    .line 180
    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroid/app/Notification$Builder;

    .line 181
    .line 182
    .line 183
    move-result-object v4

    .line 184
    invoke-virtual {v4, v7}, Landroid/app/Notification$Builder;->setNumber(I)Landroid/app/Notification$Builder;

    .line 185
    .line 186
    .line 187
    move-result-object v4

    .line 188
    invoke-virtual {v4, v7, v7, v7}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    .line 189
    .line 190
    .line 191
    const/16 v4, 0x15

    .line 192
    .line 193
    if-ge v1, v4, :cond_5

    .line 194
    .line 195
    iget-object v5, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 196
    .line 197
    iget-object v8, v0, Landroid/app/Notification;->sound:Landroid/net/Uri;

    .line 198
    .line 199
    iget v10, v0, Landroid/app/Notification;->audioStreamType:I

    .line 200
    .line 201
    invoke-virtual {v5, v8, v10}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;I)Landroid/app/Notification$Builder;

    .line 202
    .line 203
    .line 204
    :cond_5
    const/16 v5, 0x14

    .line 205
    .line 206
    if-lt v1, v9, :cond_a

    .line 207
    .line 208
    iget-object v1, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 209
    .line 210
    invoke-virtual {v1, v6}, Landroid/app/Notification$Builder;->setSubText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 211
    .line 212
    .line 213
    move-result-object v1

    .line 214
    invoke-virtual {v1, v7}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;

    .line 215
    .line 216
    .line 217
    move-result-object v1

    .line 218
    invoke-virtual {v1, v7}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    .line 219
    .line 220
    .line 221
    iget-object v1, p1, LA/m;->b:Ljava/util/ArrayList;

    .line 222
    .line 223
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 224
    .line 225
    .line 226
    move-result-object v1

    .line 227
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 228
    .line 229
    .line 230
    move-result v8

    .line 231
    if-eqz v8, :cond_9

    .line 232
    .line 233
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 234
    .line 235
    .line 236
    move-result-object v8

    .line 237
    if-nez v8, :cond_8

    .line 238
    .line 239
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 240
    .line 241
    if-ge v8, v5, :cond_7

    .line 242
    .line 243
    if-ge v8, v9, :cond_6

    .line 244
    .line 245
    goto :goto_5

    .line 246
    :cond_6
    throw v6

    .line 247
    :cond_7
    throw v6

    .line 248
    :cond_8
    new-instance p1, Ljava/lang/ClassCastException;

    .line 249
    .line 250
    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    .line 251
    .line 252
    .line 253
    throw p1

    .line 254
    :cond_9
    iget-object v1, p1, LA/m;->i:Landroid/os/Bundle;

    .line 255
    .line 256
    if-eqz v1, :cond_a

    .line 257
    .line 258
    iget-object v8, p0, LA/o;->d:Landroid/os/Bundle;

    .line 259
    .line 260
    invoke-virtual {v8, v1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 261
    .line 262
    .line 263
    :cond_a
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 264
    .line 265
    const/16 v8, 0x11

    .line 266
    .line 267
    if-lt v1, v8, :cond_b

    .line 268
    .line 269
    iget-object v8, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 270
    .line 271
    iget-boolean v9, p1, LA/m;->h:Z

    .line 272
    .line 273
    invoke-virtual {v8, v9}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 274
    .line 275
    .line 276
    :cond_b
    iget-object v8, p1, LA/m;->m:Ljava/util/ArrayList;

    .line 277
    .line 278
    iget-object v9, p1, LA/m;->c:Ljava/util/ArrayList;

    .line 279
    .line 280
    const/16 v10, 0x13

    .line 281
    .line 282
    if-lt v1, v10, :cond_e

    .line 283
    .line 284
    if-ge v1, v4, :cond_e

    .line 285
    .line 286
    if-nez v9, :cond_c

    .line 287
    .line 288
    move-object v10, v6

    .line 289
    goto :goto_6

    .line 290
    :cond_c
    new-instance v10, Ljava/util/ArrayList;

    .line 291
    .line 292
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 293
    .line 294
    .line 295
    move-result v11

    .line 296
    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 297
    .line 298
    .line 299
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 300
    .line 301
    .line 302
    move-result-object v11

    .line 303
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    .line 304
    .line 305
    .line 306
    move-result v12

    .line 307
    if-nez v12, :cond_d

    .line 308
    .line 309
    :goto_6
    invoke-static {v10, v8}, LA/o;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/util/List;

    .line 310
    .line 311
    .line 312
    move-result-object v10

    .line 313
    if-eqz v10, :cond_e

    .line 314
    .line 315
    check-cast v10, Ljava/util/ArrayList;

    .line 316
    .line 317
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    .line 318
    .line 319
    .line 320
    move-result v11

    .line 321
    if-nez v11, :cond_e

    .line 322
    .line 323
    iget-object v11, p0, LA/o;->d:Landroid/os/Bundle;

    .line 324
    .line 325
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 326
    .line 327
    .line 328
    move-result v12

    .line 329
    new-array v12, v12, [Ljava/lang/String;

    .line 330
    .line 331
    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 332
    .line 333
    .line 334
    move-result-object v10

    .line 335
    check-cast v10, [Ljava/lang/String;

    .line 336
    .line 337
    const-string v12, "android.people"

    .line 338
    .line 339
    invoke-virtual {v11, v12, v10}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 340
    .line 341
    .line 342
    goto :goto_7

    .line 343
    :cond_d
    invoke-static {v11}, Landroidx/activity/d;->d(Ljava/util/Iterator;)Ljava/lang/ClassCastException;

    .line 344
    .line 345
    .line 346
    move-result-object p1

    .line 347
    throw p1

    .line 348
    :cond_e
    :goto_7
    if-lt v1, v5, :cond_f

    .line 349
    .line 350
    iget-object v5, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 351
    .line 352
    invoke-virtual {v5, v7}, Landroid/app/Notification$Builder;->setLocalOnly(Z)Landroid/app/Notification$Builder;

    .line 353
    .line 354
    .line 355
    move-result-object v5

    .line 356
    invoke-virtual {v5, v6}, Landroid/app/Notification$Builder;->setGroup(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 357
    .line 358
    .line 359
    move-result-object v5

    .line 360
    invoke-virtual {v5, v7}, Landroid/app/Notification$Builder;->setGroupSummary(Z)Landroid/app/Notification$Builder;

    .line 361
    .line 362
    .line 363
    move-result-object v5

    .line 364
    invoke-virtual {v5, v6}, Landroid/app/Notification$Builder;->setSortKey(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 365
    .line 366
    .line 367
    :cond_f
    const/16 v5, 0x1c

    .line 368
    .line 369
    if-lt v1, v4, :cond_19

    .line 370
    .line 371
    iget-object v4, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 372
    .line 373
    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 374
    .line 375
    .line 376
    move-result-object v4

    .line 377
    invoke-virtual {v4, v7}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    .line 378
    .line 379
    .line 380
    move-result-object v4

    .line 381
    invoke-virtual {v4, v7}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    .line 382
    .line 383
    .line 384
    move-result-object v4

    .line 385
    invoke-virtual {v4, v6}, Landroid/app/Notification$Builder;->setPublicVersion(Landroid/app/Notification;)Landroid/app/Notification$Builder;

    .line 386
    .line 387
    .line 388
    move-result-object v4

    .line 389
    iget-object v10, v0, Landroid/app/Notification;->sound:Landroid/net/Uri;

    .line 390
    .line 391
    iget-object v0, v0, Landroid/app/Notification;->audioAttributes:Landroid/media/AudioAttributes;

    .line 392
    .line 393
    invoke-virtual {v4, v10, v0}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)Landroid/app/Notification$Builder;

    .line 394
    .line 395
    .line 396
    if-ge v1, v5, :cond_12

    .line 397
    .line 398
    if-nez v9, :cond_10

    .line 399
    .line 400
    move-object v0, v6

    .line 401
    goto :goto_8

    .line 402
    :cond_10
    new-instance v0, Ljava/util/ArrayList;

    .line 403
    .line 404
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 405
    .line 406
    .line 407
    move-result v1

    .line 408
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 409
    .line 410
    .line 411
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 412
    .line 413
    .line 414
    move-result-object v1

    .line 415
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 416
    .line 417
    .line 418
    move-result v4

    .line 419
    if-nez v4, :cond_11

    .line 420
    .line 421
    :goto_8
    invoke-static {v0, v8}, LA/o;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/util/List;

    .line 422
    .line 423
    .line 424
    move-result-object v8

    .line 425
    goto :goto_9

    .line 426
    :cond_11
    invoke-static {v1}, Landroidx/activity/d;->d(Ljava/util/Iterator;)Ljava/lang/ClassCastException;

    .line 427
    .line 428
    .line 429
    move-result-object p1

    .line 430
    throw p1

    .line 431
    :cond_12
    :goto_9
    if-eqz v8, :cond_13

    .line 432
    .line 433
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    .line 434
    .line 435
    .line 436
    move-result v0

    .line 437
    if-nez v0, :cond_13

    .line 438
    .line 439
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 440
    .line 441
    .line 442
    move-result-object v0

    .line 443
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 444
    .line 445
    .line 446
    move-result v1

    .line 447
    if-eqz v1, :cond_13

    .line 448
    .line 449
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 450
    .line 451
    .line 452
    move-result-object v1

    .line 453
    check-cast v1, Ljava/lang/String;

    .line 454
    .line 455
    iget-object v4, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 456
    .line 457
    invoke-virtual {v4, v1}, Landroid/app/Notification$Builder;->addPerson(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 458
    .line 459
    .line 460
    goto :goto_a

    .line 461
    :cond_13
    iget-object v0, p1, LA/m;->d:Ljava/util/ArrayList;

    .line 462
    .line 463
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 464
    .line 465
    .line 466
    move-result v1

    .line 467
    if-lez v1, :cond_19

    .line 468
    .line 469
    iget-object v1, p1, LA/m;->i:Landroid/os/Bundle;

    .line 470
    .line 471
    if-nez v1, :cond_14

    .line 472
    .line 473
    new-instance v1, Landroid/os/Bundle;

    .line 474
    .line 475
    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 476
    .line 477
    .line 478
    iput-object v1, p1, LA/m;->i:Landroid/os/Bundle;

    .line 479
    .line 480
    :cond_14
    iget-object v1, p1, LA/m;->i:Landroid/os/Bundle;

    .line 481
    .line 482
    const-string v4, "android.car.EXTENSIONS"

    .line 483
    .line 484
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 485
    .line 486
    .line 487
    move-result-object v1

    .line 488
    if-nez v1, :cond_15

    .line 489
    .line 490
    new-instance v1, Landroid/os/Bundle;

    .line 491
    .line 492
    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 493
    .line 494
    .line 495
    :cond_15
    new-instance v8, Landroid/os/Bundle;

    .line 496
    .line 497
    invoke-direct {v8, v1}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 498
    .line 499
    .line 500
    new-instance v10, Landroid/os/Bundle;

    .line 501
    .line 502
    invoke-direct {v10}, Landroid/os/Bundle;-><init>()V

    .line 503
    .line 504
    .line 505
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 506
    .line 507
    .line 508
    move-result v11

    .line 509
    if-gtz v11, :cond_17

    .line 510
    .line 511
    const-string v0, "invisible_actions"

    .line 512
    .line 513
    invoke-virtual {v1, v0, v10}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 514
    .line 515
    .line 516
    invoke-virtual {v8, v0, v10}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 517
    .line 518
    .line 519
    iget-object v0, p1, LA/m;->i:Landroid/os/Bundle;

    .line 520
    .line 521
    if-nez v0, :cond_16

    .line 522
    .line 523
    new-instance v0, Landroid/os/Bundle;

    .line 524
    .line 525
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 526
    .line 527
    .line 528
    iput-object v0, p1, LA/m;->i:Landroid/os/Bundle;

    .line 529
    .line 530
    :cond_16
    iget-object v0, p1, LA/m;->i:Landroid/os/Bundle;

    .line 531
    .line 532
    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 533
    .line 534
    .line 535
    iget-object v0, p0, LA/o;->d:Landroid/os/Bundle;

    .line 536
    .line 537
    invoke-virtual {v0, v4, v8}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 538
    .line 539
    .line 540
    goto :goto_b

    .line 541
    :cond_17
    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 542
    .line 543
    .line 544
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 545
    .line 546
    .line 547
    move-result-object p1

    .line 548
    if-nez p1, :cond_18

    .line 549
    .line 550
    new-instance p1, Landroid/os/Bundle;

    .line 551
    .line 552
    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 553
    .line 554
    .line 555
    throw v6

    .line 556
    :cond_18
    new-instance p1, Ljava/lang/ClassCastException;

    .line 557
    .line 558
    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    .line 559
    .line 560
    .line 561
    throw p1

    .line 562
    :cond_19
    :goto_b
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 563
    .line 564
    const/16 v1, 0x18

    .line 565
    .line 566
    if-lt v0, v1, :cond_1a

    .line 567
    .line 568
    iget-object v1, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 569
    .line 570
    iget-object v4, p1, LA/m;->i:Landroid/os/Bundle;

    .line 571
    .line 572
    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    .line 573
    .line 574
    .line 575
    move-result-object v1

    .line 576
    invoke-virtual {v1, v6}, Landroid/app/Notification$Builder;->setRemoteInputHistory([Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 577
    .line 578
    .line 579
    :cond_1a
    if-lt v0, v3, :cond_1b

    .line 580
    .line 581
    iget-object v1, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 582
    .line 583
    invoke-virtual {v1, v7}, Landroid/app/Notification$Builder;->setBadgeIconType(I)Landroid/app/Notification$Builder;

    .line 584
    .line 585
    .line 586
    move-result-object v1

    .line 587
    invoke-virtual {v1, v6}, Landroid/app/Notification$Builder;->setSettingsText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 588
    .line 589
    .line 590
    move-result-object v1

    .line 591
    invoke-virtual {v1, v6}, Landroid/app/Notification$Builder;->setShortcutId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 592
    .line 593
    .line 594
    move-result-object v1

    .line 595
    const-wide/16 v3, 0x0

    .line 596
    .line 597
    invoke-virtual {v1, v3, v4}, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;

    .line 598
    .line 599
    .line 600
    move-result-object v1

    .line 601
    invoke-virtual {v1, v7}, Landroid/app/Notification$Builder;->setGroupAlertBehavior(I)Landroid/app/Notification$Builder;

    .line 602
    .line 603
    .line 604
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 605
    .line 606
    .line 607
    move-result v1

    .line 608
    if-nez v1, :cond_1b

    .line 609
    .line 610
    iget-object v1, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 611
    .line 612
    invoke-virtual {v1, v6}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;)Landroid/app/Notification$Builder;

    .line 613
    .line 614
    .line 615
    move-result-object v1

    .line 616
    invoke-virtual {v1, v7}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    .line 617
    .line 618
    .line 619
    move-result-object v1

    .line 620
    invoke-virtual {v1, v7, v7, v7}, Landroid/app/Notification$Builder;->setLights(III)Landroid/app/Notification$Builder;

    .line 621
    .line 622
    .line 623
    move-result-object v1

    .line 624
    invoke-virtual {v1, v6}, Landroid/app/Notification$Builder;->setVibrate([J)Landroid/app/Notification$Builder;

    .line 625
    .line 626
    .line 627
    :cond_1b
    if-lt v0, v5, :cond_1d

    .line 628
    .line 629
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 630
    .line 631
    .line 632
    move-result-object v1

    .line 633
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 634
    .line 635
    .line 636
    move-result v2

    .line 637
    if-nez v2, :cond_1c

    .line 638
    .line 639
    goto :goto_c

    .line 640
    :cond_1c
    invoke-static {v1}, Landroidx/activity/d;->d(Ljava/util/Iterator;)Ljava/lang/ClassCastException;

    .line 641
    .line 642
    .line 643
    move-result-object p1

    .line 644
    throw p1

    .line 645
    :cond_1d
    :goto_c
    const/16 v1, 0x1d

    .line 646
    .line 647
    if-lt v0, v1, :cond_1e

    .line 648
    .line 649
    iget-object v0, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 650
    .line 651
    iget-boolean p1, p1, LA/m;->k:Z

    .line 652
    .line 653
    invoke-static {v0, p1}, LA/n;->l(Landroid/app/Notification$Builder;Z)V

    .line 654
    .line 655
    .line 656
    iget-object p1, p0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 657
    .line 658
    invoke-static {p1}, LA/n;->k(Landroid/app/Notification$Builder;)V

    .line 659
    .line 660
    .line 661
    :cond_1e
    return-void
.end method

.method public static a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/util/List;
    .locals 3

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    return-object p1

    .line 4
    :cond_0
    if-nez p1, :cond_1

    .line 5
    .line 6
    return-object p0

    .line 7
    :cond_1
    new-instance v0, Lq/c;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    add-int/2addr v2, v1

    .line 18
    invoke-direct {v0, v2}, Lq/c;-><init>(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, p0}, Lq/c;->addAll(Ljava/util/Collection;)Z

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p1}, Lq/c;->addAll(Ljava/util/Collection;)Z

    .line 25
    .line 26
    .line 27
    new-instance p0, Ljava/util/ArrayList;

    .line 28
    .line 29
    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 30
    .line 31
    .line 32
    return-object p0
.end method
