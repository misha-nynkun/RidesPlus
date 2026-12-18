.class public Le1/r;
.super Landroidx/fragment/app/p;
.source "SourceFile"


# static fields
.field public static U:Le1/c;

.field public static V:Lorg/suchacharmthing/rides/CardActivity;

.field public static W:Landroid/os/Handler;


# instance fields
.field public T:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/p;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final L(Landroid/view/View;ILjava/lang/String;)V
    .locals 2

    .line 1
    new-instance v0, Le1/q;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p1, p2, p3, v1}, Le1/q;-><init>(Landroid/view/View;ILjava/lang/String;I)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final q(Landroid/os/Bundle;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/p;->q(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Landroidx/fragment/app/p;->g:Landroid/os/Bundle;

    .line 5
    .line 6
    const-string v0, "arg_page_number"

    .line 7
    .line 8
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    iput p1, p0, Le1/r;->T:I

    .line 13
    .line 14
    new-instance p1, Landroid/os/Handler;

    .line 15
    .line 16
    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    .line 17
    .line 18
    .line 19
    sput-object p1, Le1/r;->W:Landroid/os/Handler;

    .line 20
    .line 21
    return-void
.end method

.method public final r(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 12

    .line 1
    const/4 p2, 0x2

    .line 2
    const/4 v0, 0x0

    .line 3
    const/4 v1, 0x1

    .line 4
    sget-object v2, Le1/r;->U:Le1/c;

    .line 5
    .line 6
    const/4 v3, 0x0

    .line 7
    const v4, 0x7f0c0034

    .line 8
    .line 9
    .line 10
    if-nez v2, :cond_0

    .line 11
    .line 12
    invoke-virtual {p1, v4, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    return-object p1

    .line 17
    :cond_0
    iget v5, p0, Le1/r;->T:I

    .line 18
    .line 19
    const/4 v6, 0x3

    .line 20
    if-eqz v5, :cond_4

    .line 21
    .line 22
    if-eq v5, v1, :cond_3

    .line 23
    .line 24
    if-eq v5, p2, :cond_1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    iget-object v2, v2, Le1/c;->c:Ljava/lang/Integer;

    .line 28
    .line 29
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    if-ne v2, v6, :cond_2

    .line 34
    .line 35
    const v4, 0x7f0c0032

    .line 36
    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_2
    const v4, 0x7f0c0036

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_3
    const v4, 0x7f0c0035

    .line 44
    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_4
    iget-object v2, v2, Le1/c;->c:Ljava/lang/Integer;

    .line 48
    .line 49
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 50
    .line 51
    .line 52
    move-result v2

    .line 53
    if-ne v2, v6, :cond_5

    .line 54
    .line 55
    const v4, 0x7f0c0033

    .line 56
    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_5
    const v4, 0x7f0c0037

    .line 60
    .line 61
    .line 62
    :goto_0
    invoke-virtual {p1, v4, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    iget v2, p0, Le1/r;->T:I

    .line 67
    .line 68
    const-wide/16 v3, 0x41

    .line 69
    .line 70
    const-wide/16 v7, 0x41

    .line 71
    .line 72
    const-wide/16 v9, 0x0

    .line 73
    .line 74
    if-eqz v2, :cond_e

    .line 75
    .line 76
    if-eq v2, v1, :cond_8

    .line 77
    .line 78
    if-eq v2, p2, :cond_6

    .line 79
    .line 80
    goto/16 :goto_6

    .line 81
    .line 82
    :cond_6
    sget-object p2, Le1/r;->U:Le1/c;

    .line 83
    .line 84
    iget-object p2, p2, Le1/c;->c:Ljava/lang/Integer;

    .line 85
    .line 86
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 87
    .line 88
    .line 89
    move-result p2

    .line 90
    const v0, 0x7f090204

    .line 91
    .line 92
    .line 93
    if-ne p2, v6, :cond_7

    .line 94
    .line 95
    new-instance p2, Ljava/lang/StringBuilder;

    .line 96
    .line 97
    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 98
    .line 99
    .line 100
    sget-object v1, Le1/r;->U:Le1/c;

    .line 101
    .line 102
    iget-object v1, v1, Le1/c;->u:Ljava/lang/String;

    .line 103
    .line 104
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    .line 106
    .line 107
    const-string v1, " "

    .line 108
    .line 109
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    sget-object v1, Le1/r;->U:Le1/c;

    .line 113
    .line 114
    iget-object v1, v1, Le1/c;->v:Ljava/lang/String;

    .line 115
    .line 116
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p2

    .line 123
    const v1, 0x7f090207

    .line 124
    .line 125
    .line 126
    invoke-virtual {p0, p1, v1, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 127
    .line 128
    .line 129
    sget-object p2, Le1/r;->U:Le1/c;

    .line 130
    .line 131
    iget-object p2, p2, Le1/c;->f:Ljava/lang/Integer;

    .line 132
    .line 133
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object p2

    .line 137
    const v1, 0x7f0901ff

    .line 138
    .line 139
    .line 140
    invoke-virtual {p0, p1, v1, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 141
    .line 142
    .line 143
    sget-object p2, Le1/r;->U:Le1/c;

    .line 144
    .line 145
    iget-object p2, p2, Le1/c;->a:Ljava/lang/String;

    .line 146
    .line 147
    invoke-virtual {p0, p1, v0, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 148
    .line 149
    .line 150
    goto/16 :goto_6

    .line 151
    .line 152
    :cond_7
    sget-object p2, Le1/r;->U:Le1/c;

    .line 153
    .line 154
    iget-object p2, p2, Le1/c;->g:Ljava/lang/Integer;

    .line 155
    .line 156
    sget-object p2, Le1/k;->a:Ljava/util/TimeZone;

    .line 157
    .line 158
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 159
    .line 160
    .line 161
    move-result-object p2

    .line 162
    invoke-static {p2}, Le1/k;->g(Ljava/lang/Long;)Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object p2

    .line 166
    const v1, 0x7f090200

    .line 167
    .line 168
    .line 169
    invoke-virtual {p0, p1, v1, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 170
    .line 171
    .line 172
    sget-object p2, Le1/r;->U:Le1/c;

    .line 173
    .line 174
    iget-object p2, p2, Le1/c;->g:Ljava/lang/Integer;

    .line 175
    .line 176
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 177
    .line 178
    .line 179
    move-result p2

    .line 180
    invoke-static {p2}, Le1/k;->c(I)Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object p2

    .line 184
    const v1, 0x7f090201

    .line 185
    .line 186
    .line 187
    invoke-virtual {p0, p1, v1, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 188
    .line 189
    .line 190
    const p2, 0x7f09016c

    .line 191
    .line 192
    .line 193
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 194
    .line 195
    .line 196
    move-result-object p2

    .line 197
    check-cast p2, Landroid/widget/ProgressBar;

    .line 198
    .line 199
    sget-object p2, Le1/r;->U:Le1/c;

    .line 200
    .line 201
    iget-object p2, p2, Le1/c;->f:Ljava/lang/Integer;

    .line 202
    .line 203
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 204
    .line 205
    .line 206
    move-result-object p2

    .line 207
    invoke-static {p2}, Le1/k;->g(Ljava/lang/Long;)Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object p2

    .line 211
    const v1, 0x7f090209

    .line 212
    .line 213
    .line 214
    invoke-virtual {p0, p1, v1, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 215
    .line 216
    .line 217
    sget-object p2, Le1/r;->U:Le1/c;

    .line 218
    .line 219
    iget-object p2, p2, Le1/c;->f:Ljava/lang/Integer;

    .line 220
    .line 221
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 222
    .line 223
    .line 224
    move-result p2

    .line 225
    invoke-static {p2}, Le1/k;->c(I)Ljava/lang/String;

    .line 226
    .line 227
    .line 228
    move-result-object p2

    .line 229
    const v1, 0x7f09020a

    .line 230
    .line 231
    .line 232
    invoke-virtual {p0, p1, v1, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 233
    .line 234
    .line 235
    const p2, 0x7f09016d

    .line 236
    .line 237
    .line 238
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 239
    .line 240
    .line 241
    move-result-object p2

    .line 242
    check-cast p2, Landroid/widget/ProgressBar;

    .line 243
    .line 244
    sget-object p2, Le1/r;->U:Le1/c;

    .line 245
    .line 246
    iget-object p2, p2, Le1/c;->a:Ljava/lang/String;

    .line 247
    .line 248
    invoke-virtual {p0, p1, v0, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    invoke-static {p1}, Lorg/suchacharmthing/rides/BankLauncher;->bindInfoTab(Landroid/view/View;)V

    .line 249
    .line 250
    .line 251
    goto/16 :goto_6

    .line 252
    .line 253
    :cond_8
    sget-object p2, Le1/r;->U:Le1/c;

    .line 254
    .line 255
    iget-object p2, p2, Le1/c;->c:Ljava/lang/Integer;

    .line 256
    .line 257
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 258
    .line 259
    .line 260
    move-result p2

    .line 261
    const v0, 0x7f090218

    .line 262
    .line 263
    .line 264
    const v2, 0x7f090213

    .line 265
    .line 266
    .line 267
    if-ne p2, v6, :cond_d

    .line 268
    .line 269
    sget-object p2, Le1/r;->U:Le1/c;

    .line 270
    .line 271
    iget-object p2, p2, Le1/c;->j:Ljava/lang/Long;

    .line 272
    .line 273
    sget-object v3, Le1/k;->a:Ljava/util/TimeZone;

    .line 274
    .line 275
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 276
    .line 277
    .line 278
    move-result-wide v3

    .line 279
    cmp-long v5, v3, v9

    .line 280
    .line 281
    if-nez v5, :cond_9

    .line 282
    .line 283
    const-string p2, "\u043d\u0435\u0442 \u0434\u0430\u043d\u043d\u044b\u0445"

    .line 284
    .line 285
    goto :goto_2

    .line 286
    :cond_9
    sget-object v3, Le1/k;->a:Ljava/util/TimeZone;

    .line 287
    .line 288
    invoke-static {v3}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    .line 289
    .line 290
    .line 291
    move-result-object v4

    .line 292
    invoke-static {v3}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    .line 293
    .line 294
    .line 295
    move-result-object v3

    .line 296
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 297
    .line 298
    .line 299
    move-result-wide v5

    .line 300
    invoke-virtual {v3, v5, v6}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 301
    .line 302
    .line 303
    invoke-virtual {v4, v1}, Ljava/util/Calendar;->get(I)I

    .line 304
    .line 305
    .line 306
    move-result v4

    .line 307
    invoke-virtual {v3, v1}, Ljava/util/Calendar;->get(I)I

    .line 308
    .line 309
    .line 310
    move-result v1

    .line 311
    if-eq v4, v1, :cond_a

    .line 312
    .line 313
    const-string p2, "d MMMM yyyy"

    .line 314
    .line 315
    goto :goto_1

    .line 316
    :cond_a
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 317
    .line 318
    .line 319
    move-result-wide v4

    .line 320
    invoke-static {v4, v5}, Landroid/text/format/DateUtils;->isToday(J)Z

    .line 321
    .line 322
    .line 323
    move-result v1

    .line 324
    if-eqz v1, :cond_b

    .line 325
    .line 326
    const-string p2, "\u0421\u0435\u0433\u043e\u0434\u043d\u044f"

    .line 327
    .line 328
    goto :goto_1

    .line 329
    :cond_b
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 330
    .line 331
    .line 332
    move-result-wide v4

    .line 333
    const-wide/32 v6, 0x5265c00

    .line 334
    .line 335
    .line 336
    add-long/2addr v4, v6

    .line 337
    invoke-static {v4, v5}, Landroid/text/format/DateUtils;->isToday(J)Z

    .line 338
    .line 339
    .line 340
    move-result p2

    .line 341
    if-eqz p2, :cond_c

    .line 342
    .line 343
    const-string p2, "\u0412\u0447\u0435\u0440\u0430"

    .line 344
    .line 345
    goto :goto_1

    .line 346
    :cond_c
    const-string p2, "d MMMM"

    .line 347
    .line 348
    :goto_1
    new-instance v1, Ljava/text/SimpleDateFormat;

    .line 349
    .line 350
    sget-object v4, Le1/k;->b:Ljava/util/Locale;

    .line 351
    .line 352
    invoke-direct {v1, p2, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 353
    .line 354
    .line 355
    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    .line 356
    .line 357
    .line 358
    move-result-object p2

    .line 359
    invoke-virtual {v1, p2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    .line 360
    .line 361
    .line 362
    move-result-object p2

    .line 363
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 364
    .line 365
    .line 366
    move-result-object p2

    .line 367
    :goto_2
    invoke-virtual {p0, p1, v2, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 368
    .line 369
    .line 370
    sget-object p2, Le1/r;->U:Le1/c;

    .line 371
    .line 372
    iget-object p2, p2, Le1/c;->h:Ljava/lang/Long;

    .line 373
    .line 374
    invoke-static {p2}, Le1/k;->e(Ljava/lang/Long;)Ljava/lang/String;

    .line 375
    .line 376
    .line 377
    move-result-object p2

    .line 378
    invoke-virtual {p0, p1, v0, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    sget-object p2, Le1/r;->U:Le1/c;

    invoke-static {p1, p2}, Lorg/suchacharmthing/rides/RideDetailsBinder;->bind(Landroid/view/View;Ljava/lang/Object;)V
    .line 380
    .line 381
    goto/16 :goto_6

    .line 382
    .line 383
    :cond_d
    sget-object p2, Le1/r;->U:Le1/c;

    .line 384
    .line 385
    iget-object p2, p2, Le1/c;->k:Ljava/lang/Long;

    .line 386
    .line 387
    invoke-static {p2}, Le1/k;->g(Ljava/lang/Long;)Ljava/lang/String;

    .line 388
    .line 389
    .line 390
    move-result-object p2

    .line 391
    const v1, 0x7f090214

    .line 392
    .line 393
    .line 394
    invoke-virtual {p0, p1, v1, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 395
    .line 396
    .line 397
    sget-object p2, Le1/r;->U:Le1/c;

    .line 398
    .line 399
    iget-object p2, p2, Le1/c;->i:Ljava/lang/Long;

    .line 400
    .line 401
    invoke-static {p2}, Le1/k;->g(Ljava/lang/Long;)Ljava/lang/String;

    .line 402
    .line 403
    .line 404
    move-result-object p2

    .line 405
    const v1, 0x7f090219

    .line 406
    .line 407
    .line 408
    invoke-virtual {p0, p1, v1, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 409
    .line 410
    .line 411
    sget-object p2, Le1/r;->U:Le1/c;

    .line 412
    .line 413
    iget-object p2, p2, Le1/c;->j:Ljava/lang/Long;

    .line 414
    .line 415
    invoke-static {p2}, Le1/k;->e(Ljava/lang/Long;)Ljava/lang/String;

    .line 416
    .line 417
    .line 418
    move-result-object p2

    .line 419
    invoke-virtual {p0, p1, v2, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 420
    .line 421
    .line 422
    sget-object p2, Le1/r;->U:Le1/c;

    .line 423
    .line 424
    iget-object p2, p2, Le1/c;->h:Ljava/lang/Long;

    .line 425
    .line 426
    invoke-static {p2}, Le1/k;->e(Ljava/lang/Long;)Ljava/lang/String;

    .line 427
    .line 428
    .line 429
    move-result-object p2

    .line 430
    invoke-virtual {p0, p1, v0, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    sget-object p2, Le1/r;->U:Le1/c;

    invoke-static {p1, p2}, Lorg/suchacharmthing/rides/RideDetailsBinder;->bind(Landroid/view/View;Ljava/lang/Object;)V
    .line 432
    .line 433
    goto/16 :goto_6

    .line 434
    .line 435
    :cond_e
    sget-object v2, Le1/r;->U:Le1/c;

    .line 436
    .line 437
    iget-object v2, v2, Le1/c;->c:Ljava/lang/Integer;

    .line 438
    .line 439
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 440
    .line 441
    .line 442
    move-result v2

    .line 443
    if-ne v2, v6, :cond_15

    .line 444
    .line 445
    sget-object v2, Le1/r;->U:Le1/c;

    .line 446
    .line 447
    iget-object v2, v2, Le1/c;->x:Ljava/lang/Long;

    .line 448
    .line 449
    invoke-static {v2}, Le1/k;->d(Ljava/lang/Long;)Ljava/lang/String;

    .line 450
    .line 451
    .line 452
    move-result-object v2

    .line 453
    const v3, 0x7f090206

    .line 454
    .line 455
    .line 456
    invoke-virtual {p0, p1, v3, v2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 457
    .line 458
    .line 459
    sget-object v2, Le1/r;->U:Le1/c;

    .line 460
    .line 461
    iget-object v2, v2, Le1/c;->y:Ljava/lang/Long;

    .line 462
    .line 463
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 464
    .line 465
    .line 466
    move-result-wide v2

    .line 467
    cmp-long v4, v2, v9

    .line 468
    .line 469
    if-eqz v4, :cond_f

    .line 470
    .line 471
    sget-object v2, Le1/r;->U:Le1/c;

    .line 472
    .line 473
    iget-object v2, v2, Le1/c;->z:Ljava/lang/Long;

    .line 474
    .line 475
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 476
    .line 477
    .line 478
    move-result-wide v2

    .line 479
    cmp-long v4, v2, v9

    .line 480
    .line 481
    if-eqz v4, :cond_f

    .line 482
    .line 483
    const v2, 0x7f0900fb

    .line 484
    .line 485
    .line 486
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 487
    .line 488
    .line 489
    move-result-object v2

    .line 490
    check-cast v2, Landroid/widget/LinearLayout;

    .line 491
    .line 492
    if-eqz v2, :cond_f

    .line 493
    .line 494
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 495
    .line 496
    .line 497
    sget-object v2, Le1/r;->U:Le1/c;

    .line 498
    .line 499
    iget-object v2, v2, Le1/c;->z:Ljava/lang/Long;

    .line 500
    .line 501
    invoke-static {v2}, Le1/k;->d(Ljava/lang/Long;)Ljava/lang/String;

    .line 502
    .line 503
    .line 504
    move-result-object v2

    .line 505
    const v3, 0x7f09020d

    .line 506
    .line 507
    .line 508
    invoke-virtual {p0, p1, v3, v2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 509
    .line 510
    .line 511
    :cond_f
    sget-object v2, Le1/r;->V:Lorg/suchacharmthing/rides/CardActivity;

    .line 512
    .line 513
    const-string v3, "alarm"

    .line 514
    .line 515
    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 516
    .line 517
    .line 518
    move-result-object v2

    .line 519
    check-cast v2, Landroid/app/AlarmManager;

    .line 520
    .line 521
    new-instance v3, Landroid/content/Intent;

    .line 522
    .line 523
    sget-object v4, Le1/r;->V:Lorg/suchacharmthing/rides/CardActivity;

    .line 524
    .line 525
    const-class v5, Lorg/suchacharmthing/rides/AlarmReceiver;

    .line 526
    .line 527
    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 528
    .line 529
    .line 530
    const-string v4, "action 1"

    .line 531
    .line 532
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 533
    .line 534
    .line 535
    sget-object v4, Le1/r;->U:Le1/c;

    .line 536
    .line 537
    iget-object v4, v4, Le1/c;->a:Ljava/lang/String;

    .line 538
    .line 539
    const-string v5, "cardNumber"

    .line 540
    .line 541
    invoke-virtual {v3, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 542
    .line 543
    .line 544
    sget-object v4, Le1/r;->U:Le1/c;

    .line 545
    .line 546
    iget-object v4, v4, Le1/c;->a:Ljava/lang/String;

    .line 547
    .line 548
    invoke-static {v4}, Le1/k;->o(Ljava/lang/String;)I

    .line 549
    .line 550
    .line 551
    move-result v4

    .line 552
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 553
    .line 554
    const/16 v6, 0x17

    .line 555
    .line 556
    if-lt v5, v6, :cond_10

    .line 557
    .line 558
    const/high16 v5, 0xa000000

    .line 559
    .line 560
    goto :goto_3

    .line 561
    :cond_10
    const/high16 v5, 0x8000000

    .line 562
    .line 563
    :goto_3
    sget-object v6, Le1/r;->V:Lorg/suchacharmthing/rides/CardActivity;

    .line 564
    .line 565
    invoke-static {v6, v4, v3, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 566
    .line 567
    .line 568
    move-result-object v9

    .line 569
    const v3, 0x7f0901ce

    .line 570
    .line 571
    .line 572
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 573
    .line 574
    .line 575
    move-result-object v3

    .line 576
    check-cast v3, Landroidx/appcompat/widget/SwitchCompat;

    .line 577
    .line 578
    sget-object v4, Le1/r;->U:Le1/c;

    .line 579
    .line 580
    if-eqz v4, :cond_12

    .line 581
    .line 582
    iget-object v4, v4, Le1/c;->q:Ljava/lang/Integer;

    .line 583
    .line 584
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 585
    .line 586
    .line 587
    move-result v4

    .line 588
    if-ne v4, v1, :cond_11

    .line 589
    .line 590
    const/4 v4, 0x1

    .line 591
    goto :goto_4

    .line 592
    :cond_11
    const/4 v4, 0x0

    .line 593
    :goto_4
    invoke-virtual {v3, v4}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    .line 594
    .line 595
    .line 596
    :cond_12
    new-instance v4, Le1/m;

    .line 597
    .line 598
    invoke-direct {v4, v2, v9}, Le1/m;-><init>(Landroid/app/AlarmManager;Landroid/app/PendingIntent;)V

    .line 599
    .line 600
    .line 601
    invoke-virtual {v3, v4}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 602
    .line 603
    .line 604
    const v3, 0x7f090210

    .line 605
    .line 606
    .line 607
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 608
    .line 609
    .line 610
    move-result-object v3

    .line 611
    move-object v10, v3

    .line 612
    check-cast v10, Landroid/widget/TextView;

    .line 613
    .line 614
    sget-object v3, Le1/r;->U:Le1/c;

    .line 615
    .line 616
    if-eqz v3, :cond_13

    .line 617
    .line 618
    iget-object v4, v3, Le1/c;->s:Ljava/lang/Integer;

    .line 619
    .line 620
    iget-object v3, v3, Le1/c;->t:Ljava/lang/Integer;

    .line 621
    .line 622
    new-array v5, p2, [Ljava/lang/Object;

    .line 623
    .line 624
    aput-object v4, v5, v0

    .line 625
    .line 626
    aput-object v3, v5, v1

    .line 627
    .line 628
    const v3, 0x7f1000e1

    .line 629
    .line 630
    .line 631
    invoke-virtual {p0, v3, v5}, Landroidx/fragment/app/p;->m(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 632
    .line 633
    .line 634
    move-result-object v3

    .line 635
    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 636
    .line 637
    .line 638
    :cond_13
    new-instance v11, Le1/o;

    .line 639
    .line 640
    const/4 v8, 0x0

    .line 641
    move-object v3, v11

    .line 642
    move-object v4, p0

    .line 643
    move-object v5, v10

    .line 644
    move-object v6, v2

    .line 645
    move-object v7, v9

    .line 646
    invoke-direct/range {v3 .. v8}, Le1/o;-><init>(Le1/r;Landroid/widget/TextView;Landroid/app/AlarmManager;Landroid/app/PendingIntent;I)V

    .line 647
    .line 648
    .line 649
    invoke-virtual {v10, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 650
    .line 651
    .line 652
    const v3, 0x7f09020f

    .line 653
    .line 654
    .line 655
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 656
    .line 657
    .line 658
    move-result-object v3

    .line 659
    move-object v10, v3

    .line 660
    check-cast v10, Landroid/widget/TextView;

    .line 661
    .line 662
    sget-object v3, Le1/r;->U:Le1/c;

    .line 663
    .line 664
    if-eqz v3, :cond_14

    .line 665
    .line 666
    iget-object v3, v3, Le1/c;->r:Ljava/lang/Integer;

    .line 667
    .line 668
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 669
    .line 670
    .line 671
    move-result v4

    .line 672
    invoke-static {v4}, Le1/k;->n(I)Ljava/lang/String;

    .line 673
    .line 674
    .line 675
    move-result-object v4

    .line 676
    new-array p2, p2, [Ljava/lang/Object;

    .line 677
    .line 678
    aput-object v3, p2, v0

    .line 679
    .line 680
    aput-object v4, p2, v1

    .line 681
    .line 682
    const v0, 0x7f1000de

    .line 683
    .line 684
    .line 685
    invoke-virtual {p0, v0, p2}, Landroidx/fragment/app/p;->m(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 686
    .line 687
    .line 688
    move-result-object p2

    .line 689
    invoke-virtual {v10, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 690
    .line 691
    .line 692
    :cond_14
    new-instance p2, Le1/o;

    .line 693
    .line 694
    const/4 v8, 0x1

    .line 695
    move-object v3, p2

    .line 696
    move-object v4, p0

    .line 697
    move-object v5, v10

    .line 698
    move-object v6, v2

    .line 699
    move-object v7, v9

    .line 700
    invoke-direct/range {v3 .. v8}, Le1/o;-><init>(Le1/r;Landroid/widget/TextView;Landroid/app/AlarmManager;Landroid/app/PendingIntent;I)V

    .line 701
    .line 702
    .line 703
    invoke-virtual {v10, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 704
    .line 705
    .line 706
    goto/16 :goto_6

    .line 707
    .line 708
    :cond_15
    sget-object v2, Le1/r;->U:Le1/c;

    .line 709
    .line 710
    iget-object v2, v2, Le1/c;->e:Ljava/lang/Long;

    .line 711
    .line 712
    sget-object v5, Le1/k;->a:Ljava/util/TimeZone;

    .line 713
    .line 714
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 715
    .line 716
    .line 717
    move-result-wide v5

    .line 718
    div-long/2addr v5, v3

    .line 719
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 720
    .line 721
    .line 722
    move-result-object v2

    .line 723
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 724
    .line 725
    .line 726
    move-result-object v2

    .line 727
    const v5, 0x7f090215

    .line 728
    .line 729
    .line 730
    invoke-virtual {p0, p1, v5, v2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 731
    .line 732
    .line 733
    sget-object v2, Le1/r;->U:Le1/c;

    .line 734
    .line 735
    iget-object v2, v2, Le1/c;->g:Ljava/lang/Integer;

    .line 736
    .line 737
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 738
    .line 739
    .line 740
    move-result-object v2

    .line 741
    invoke-static {v2}, Le1/k;->g(Ljava/lang/Long;)Ljava/lang/String;

    .line 742
    .line 743
    .line 744
    move-result-object v2

    .line 745
    new-array v5, v1, [Ljava/lang/Object;

    .line 746
    .line 747
    aput-object v2, v5, v0

    .line 748
    .line 749
    const v2, 0x7f1000f5

    .line 750
    .line 751
    .line 752
    invoke-virtual {p0, v2, v5}, Landroidx/fragment/app/p;->m(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 753
    .line 754
    .line 755
    move-result-object v5

    .line 756
    const v6, 0x7f090202

    .line 757
    .line 758
    .line 759
    invoke-virtual {p0, p1, v6, v5}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 760
    .line 761
    .line 762
    sget-object v5, Le1/r;->U:Le1/c;

    .line 763
    .line 764
    iget-object v5, v5, Le1/c;->e:Ljava/lang/Long;

    .line 765
    .line 766
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    .line 767
    .line 768
    .line 769
    move-result-wide v5

    .line 770
    div-long/2addr v5, v7

    .line 771
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 772
    .line 773
    .line 774
    move-result-object v5

    .line 775
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 776
    .line 777
    .line 778
    move-result-object v5

    .line 779
    const v6, 0x7f090216

    .line 780
    .line 781
    .line 782
    invoke-virtual {p0, p1, v6, v5}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 783
    .line 784
    .line 785
    sget-object v5, Le1/r;->U:Le1/c;

    .line 786
    .line 787
    iget-object v5, v5, Le1/c;->f:Ljava/lang/Integer;

    .line 788
    .line 789
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 790
    .line 791
    .line 792
    move-result-object v5

    .line 793
    invoke-static {v5}, Le1/k;->g(Ljava/lang/Long;)Ljava/lang/String;

    .line 794
    .line 795
    .line 796
    move-result-object v5

    .line 797
    new-array v6, v1, [Ljava/lang/Object;

    .line 798
    .line 799
    aput-object v5, v6, v0

    .line 800
    .line 801
    invoke-virtual {p0, v2, v6}, Landroidx/fragment/app/p;->m(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 802
    .line 803
    .line 804
    move-result-object v0

    .line 805
    const v2, 0x7f09020b

    .line 806
    .line 807
    .line 808
    invoke-virtual {p0, p1, v2, v0}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 809
    .line 810
    .line 811
    sget-object v0, Le1/r;->U:Le1/c;

    .line 812
    .line 813
    iget-object v0, v0, Le1/c;->p:Ljava/lang/Integer;

    .line 814
    .line 815
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 816
    .line 817
    .line 818
    move-result v2

    .line 819
    if-ge v2, v1, :cond_16

    const-wide/16 v0, 0xe

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 822
    .line 823
    .line 824
    move-result-object p2

    .line 825
    goto :goto_5

    .line 826
    :cond_16
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 827
    .line 828
    .line 829
    move-result v0

    .line 830
    if-ge v0, p2, :cond_17

    .line 831
    .line 832
    const-wide/16 v0, 0xe

    .line 833
    .line 834
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 835
    .line 836
    .line 837
    move-result-object p2

    .line 838
    goto :goto_5

    .line 839
    :cond_17
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 840
    .line 841
    .line 842
    move-result-object p2

    .line 843
    :goto_5
    invoke-static {p2}, Le1/k;->g(Ljava/lang/Long;)Ljava/lang/String;

    .line 844
    .line 845
    .line 846
    move-result-object p2

    .line 847
    const v0, 0x7f09021d

    .line 848
    .line 849
    .line 850
    invoke-virtual {p0, p1, v0, p2}, Le1/r;->L(Landroid/view/View;ILjava/lang/String;)V

    .line 851
    .line 852
    .line 853
    const p2, 0x7f0900ff

    .line 854
    .line 855
    .line 856
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 857
    .line 858
    .line 859
    move-result-object p2

    .line 860
    check-cast p2, Landroid/widget/LinearLayout;

    .line 861
    .line 862
    const v0, 0x7f09021c

    .line 863
    .line 864
    .line 865
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 866
    .line 867
    .line 868
    move-result-object v0

    .line 869
    check-cast v0, Landroid/widget/TextView;

    .line 870
    .line 871
    const v1, 0x7f09016f

    .line 872
    .line 873
    .line 874
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 875
    .line 876
    .line 877
    move-result-object v1

    .line 878
    check-cast v1, Landroid/widget/ProgressBar;

    .line 879
    .line 880
    new-instance v2, LI/n;

    .line 881
    .line 882
    invoke-direct {v2, p2, v0, v1}, LI/n;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/ProgressBar;)V

    .line 883
    .line 884
    .line 885
    sget-object p2, Le1/r;->W:Landroid/os/Handler;

    .line 886
    .line 887
    const-wide/16 v0, 0xa

    .line 888
    .line 889
    invoke-virtual {p2, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 890
    .line 891
    .line 892
    :goto_6
    return-object p1
.end method

.method public final v()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Landroidx/fragment/app/p;->D:Z

    .line 3
    .line 4
    return-void
.end method

.method public final y()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Landroidx/fragment/app/p;->D:Z

    .line 3
    .line 4
    return-void
.end method
