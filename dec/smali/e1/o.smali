.class public final Le1/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final b:Landroid/view/View;

.field public final c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/view/View;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Le1/o;->a:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Le1/o;->b:Landroid/view/View;

    .line 4
    iput-object p2, p0, Le1/o;->c:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Le1/r;Landroid/widget/TextView;Landroid/app/AlarmManager;Landroid/app/PendingIntent;I)V
    .locals 0

    .line 1
    iput p5, p0, Le1/o;->a:I

    iput-object p1, p0, Le1/o;->e:Ljava/lang/Object;

    iput-object p2, p0, Le1/o;->b:Landroid/view/View;

    iput-object p3, p0, Le1/o;->c:Ljava/lang/Object;

    iput-object p4, p0, Le1/o;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    const/4 v2, 0x1

    .line 4
    iget v3, p0, Le1/o;->a:I

    .line 5
    .line 6
    packed-switch v3, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    iget-object v3, p0, Le1/o;->d:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v3, Ljava/lang/reflect/Method;

    .line 12
    .line 13
    if-nez v3, :cond_4

    .line 14
    .line 15
    iget-object v3, p0, Le1/o;->b:Landroid/view/View;

    .line 16
    .line 17
    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    :goto_0
    iget-object v5, p0, Le1/o;->c:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v5, Ljava/lang/String;

    .line 24
    .line 25
    if-eqz v4, :cond_2

    .line 26
    .line 27
    :try_start_0
    invoke-virtual {v4}, Landroid/content/Context;->isRestricted()Z

    .line 28
    .line 29
    .line 30
    move-result v6

    .line 31
    if-nez v6, :cond_0

    .line 32
    .line 33
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    move-result-object v6

    .line 37
    new-array v7, v2, [Ljava/lang/Class;

    .line 38
    .line 39
    const-class v8, Landroid/view/View;

    .line 40
    .line 41
    aput-object v8, v7, v1

    .line 42
    .line 43
    invoke-virtual {v6, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 44
    .line 45
    .line 46
    move-result-object v5

    .line 47
    if-eqz v5, :cond_0

    .line 48
    .line 49
    iput-object v5, p0, Le1/o;->d:Ljava/lang/Object;

    .line 50
    .line 51
    iput-object v4, p0, Le1/o;->e:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    .line 52
    .line 53
    goto :goto_2

    .line 54
    :catch_0
    nop

    .line 55
    :cond_0
    instance-of v5, v4, Landroid/content/ContextWrapper;

    .line 56
    .line 57
    if-eqz v5, :cond_1

    .line 58
    .line 59
    check-cast v4, Landroid/content/ContextWrapper;

    .line 60
    .line 61
    invoke-virtual {v4}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    goto :goto_0

    .line 66
    :cond_1
    move-object v4, v0

    .line 67
    goto :goto_0

    .line 68
    :cond_2
    invoke-virtual {v3}, Landroid/view/View;->getId()I

    .line 69
    .line 70
    .line 71
    move-result p1

    .line 72
    const/4 v0, -0x1

    .line 73
    if-ne p1, v0, :cond_3

    .line 74
    .line 75
    const-string p1, ""

    .line 76
    .line 77
    goto :goto_1

    .line 78
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    .line 79
    .line 80
    const-string v1, " with id \'"

    .line 81
    .line 82
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 90
    .line 91
    .line 92
    move-result-object v1

    .line 93
    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p1

    .line 97
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    const-string p1, "\'"

    .line 101
    .line 102
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    :goto_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 110
    .line 111
    new-instance v1, Ljava/lang/StringBuilder;

    .line 112
    .line 113
    const-string v2, "Could not find method "

    .line 114
    .line 115
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    const-string v2, "(View) in a parent or ancestor Context for android:onClick attribute defined on view "

    .line 122
    .line 123
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 127
    .line 128
    .line 129
    move-result-object v2

    .line 130
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object p1

    .line 140
    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    throw v0

    .line 144
    :cond_4
    :goto_2
    :try_start_1
    iget-object v0, p0, Le1/o;->d:Ljava/lang/Object;

    .line 145
    .line 146
    check-cast v0, Ljava/lang/reflect/Method;

    .line 147
    .line 148
    iget-object v3, p0, Le1/o;->e:Ljava/lang/Object;

    .line 149
    .line 150
    check-cast v3, Landroid/content/Context;

    .line 151
    .line 152
    new-array v2, v2, [Ljava/lang/Object;

    .line 153
    .line 154
    aput-object p1, v2, v1

    .line 155
    .line 156
    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_1

    .line 157
    .line 158
    .line 159
    return-void

    .line 160
    :catch_1
    move-exception p1

    .line 161
    goto :goto_3

    .line 162
    :catch_2
    move-exception p1

    .line 163
    goto :goto_4

    .line 164
    :goto_3
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 165
    .line 166
    const-string v1, "Could not execute method for android:onClick"

    .line 167
    .line 168
    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 169
    .line 170
    .line 171
    throw v0

    .line 172
    :goto_4
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 173
    .line 174
    const-string v1, "Could not execute non-public method for android:onClick"

    .line 175
    .line 176
    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 177
    .line 178
    .line 179
    throw v0

    .line 180
    :pswitch_0
    new-instance p1, LI/j;

    .line 181
    .line 182
    sget-object v1, Le1/r;->V:Lorg/suchacharmthing/rides/CardActivity;

    .line 183
    .line 184
    invoke-direct {p1, v1}, LI/j;-><init>(Landroid/content/Context;)V

    .line 185
    .line 186
    .line 187
    iget-object v1, p0, Le1/o;->e:Ljava/lang/Object;

    .line 188
    .line 189
    check-cast v1, Le1/r;

    .line 190
    .line 191
    iget-object v3, v1, Landroidx/fragment/app/p;->K:Landroid/view/LayoutInflater;

    .line 192
    .line 193
    if-nez v3, :cond_5

    .line 194
    .line 195
    invoke-virtual {v1, v0}, Landroidx/fragment/app/p;->u(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    .line 196
    .line 197
    .line 198
    move-result-object v3

    .line 199
    iput-object v3, v1, Landroidx/fragment/app/p;->K:Landroid/view/LayoutInflater;

    .line 200
    .line 201
    :cond_5
    const v4, 0x7f0c0075

    .line 202
    .line 203
    .line 204
    invoke-virtual {v3, v4, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    const v3, 0x7f100041

    .line 209
    .line 210
    .line 211
    invoke-virtual {v1, v3}, Landroidx/fragment/app/p;->l(I)Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v3

    .line 215
    iget-object v4, p1, LI/j;->b:Ljava/lang/Object;

    .line 216
    .line 217
    check-cast v4, Le/f;

    .line 218
    .line 219
    iput-object v3, v4, Le/f;->d:Ljava/lang/CharSequence;

    .line 220
    .line 221
    iput-object v0, v4, Le/f;->o:Landroid/view/View;

    .line 222
    .line 223
    const v3, 0x7f090211

    .line 224
    .line 225
    .line 226
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 227
    .line 228
    .line 229
    move-result-object v3

    .line 230
    check-cast v3, Landroid/widget/TextView;

    .line 231
    .line 232
    const v5, 0x7f09009b

    .line 233
    .line 234
    .line 235
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 236
    .line 237
    .line 238
    move-result-object v0

    .line 239
    check-cast v0, Landroid/widget/NumberPicker;

    .line 240
    .line 241
    const/16 v5, 0x1e

    .line 242
    .line 243
    invoke-virtual {v0, v5}, Landroid/widget/NumberPicker;->setMaxValue(I)V

    .line 244
    .line 245
    .line 246
    invoke-virtual {v0, v2}, Landroid/widget/NumberPicker;->setMinValue(I)V

    .line 247
    .line 248
    .line 249
    sget-object v5, Le1/r;->U:Le1/c;

    .line 250
    .line 251
    if-eqz v5, :cond_6

    .line 252
    .line 253
    iget-object v5, v5, Le1/c;->r:Ljava/lang/Integer;

    .line 254
    .line 255
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 256
    .line 257
    .line 258
    move-result v5

    .line 259
    invoke-virtual {v0, v5}, Landroid/widget/NumberPicker;->setValue(I)V

    .line 260
    .line 261
    .line 262
    :cond_6
    invoke-virtual {v0, v2}, Landroid/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    .line 263
    .line 264
    .line 265
    invoke-virtual {v0}, Landroid/widget/NumberPicker;->getValue()I

    .line 266
    .line 267
    .line 268
    move-result v5

    .line 269
    invoke-static {v5}, Le1/k;->n(I)Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object v5

    .line 273
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 274
    .line 275
    .line 276
    new-instance v5, Le1/p;

    .line 277
    .line 278
    invoke-direct {v5, v3}, Le1/p;-><init>(Landroid/widget/TextView;)V

    .line 279
    .line 280
    .line 281
    invoke-virtual {v0, v5}, Landroid/widget/NumberPicker;->setOnValueChangedListener(Landroid/widget/NumberPicker$OnValueChangeListener;)V

    .line 282
    .line 283
    .line 284
    const v3, 0x7f100049

    .line 285
    .line 286
    .line 287
    invoke-virtual {v1, v3}, Landroidx/fragment/app/p;->l(I)Ljava/lang/String;

    .line 288
    .line 289
    .line 290
    move-result-object v3

    .line 291
    new-instance v5, Le1/f;

    .line 292
    .line 293
    invoke-direct {v5, p0, v0, v2}, Le1/f;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    .line 294
    .line 295
    .line 296
    iput-object v3, v4, Le/f;->g:Ljava/lang/CharSequence;

    .line 297
    .line 298
    iput-object v5, v4, Le/f;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 299
    .line 300
    const v0, 0x7f100048

    .line 301
    .line 302
    .line 303
    invoke-virtual {v1, v0}, Landroidx/fragment/app/p;->l(I)Ljava/lang/String;

    .line 304
    .line 305
    .line 306
    move-result-object v0

    .line 307
    new-instance v1, Le1/e;

    .line 308
    .line 309
    const/4 v2, 0x3

    .line 310
    invoke-direct {v1, v2}, Le1/e;-><init>(I)V

    .line 311
    .line 312
    .line 313
    iput-object v0, v4, Le/f;->i:Ljava/lang/CharSequence;

    .line 314
    .line 315
    iput-object v1, v4, Le/f;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 316
    .line 317
    invoke-virtual {p1}, LI/j;->a()Le/i;

    .line 318
    .line 319
    .line 320
    move-result-object p1

    .line 321
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 322
    .line 323
    .line 324
    return-void

    .line 325
    :pswitch_1
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 326
    .line 327
    .line 328
    move-result-object p1

    .line 329
    const/16 v0, 0xb

    .line 330
    .line 331
    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    .line 332
    .line 333
    .line 334
    move-result v4

    .line 335
    const/16 v0, 0xc

    .line 336
    .line 337
    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    .line 338
    .line 339
    .line 340
    move-result v5

    .line 341
    new-instance p1, Landroid/app/TimePickerDialog;

    .line 342
    .line 343
    sget-object v2, Le1/r;->V:Lorg/suchacharmthing/rides/CardActivity;

    .line 344
    .line 345
    new-instance v3, Le1/n;

    .line 346
    .line 347
    invoke-direct {v3, p0}, Le1/n;-><init>(Le1/o;)V

    .line 348
    .line 349
    .line 350
    const/4 v6, 0x1

    .line 351
    move-object v1, p1

    .line 352
    invoke-direct/range {v1 .. v6}, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V

    .line 353
    .line 354
    .line 355
    sget-object v0, Le1/r;->V:Lorg/suchacharmthing/rides/CardActivity;

    .line 356
    .line 357
    const v1, 0x7f1000fa

    .line 358
    .line 359
    .line 360
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 361
    .line 362
    .line 363
    move-result-object v0

    .line 364
    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 365
    .line 366
    .line 367
    invoke-virtual {p1}, Landroid/app/TimePickerDialog;->show()V

    .line 368
    .line 369
    .line 370
    return-void

    .line 371
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
