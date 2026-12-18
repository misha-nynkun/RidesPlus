.class public Lorg/suchacharmthing/rides/AlarmReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    .line 1
    const-string v0, "cardNumber"

    .line 2
    .line 3
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    if-eqz p2, :cond_f

    .line 8
    .line 9
    invoke-static {p1}, Le1/i;->d(Landroid/content/Context;)Le1/i;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-virtual {v1, p2}, Le1/i;->c(Ljava/lang/String;)Le1/c;

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    if-eqz p2, :cond_f

    .line 18
    .line 19
    const/4 v2, 0x0

    .line 20
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    iput-object v3, p2, Le1/c;->q:Ljava/lang/Integer;

    .line 25
    .line 26
    invoke-virtual {v1, p2}, Le1/i;->a(Le1/c;)V

    .line 27
    .line 28
    .line 29
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 30
    .line 31
    const/16 v3, 0x17

    .line 32
    .line 33
    if-lt v1, v3, :cond_0

    .line 34
    .line 35
    const/high16 v3, 0xa000000

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    const/high16 v3, 0x8000000

    .line 39
    .line 40
    :goto_0
    new-instance v4, Landroid/content/Intent;

    .line 41
    .line 42
    const-class v5, Lorg/suchacharmthing/rides/CardActivity;

    .line 43
    .line 44
    invoke-direct {v4, p1, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 45
    .line 46
    .line 47
    const v5, 0x10008000

    .line 48
    .line 49
    .line 50
    invoke-virtual {v4, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    iget-object v5, p2, Le1/c;->a:Ljava/lang/String;

    .line 55
    .line 56
    invoke-virtual {v4, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    invoke-static {p1, v2, v0, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    new-instance v3, LA/m;

    .line 65
    .line 66
    invoke-direct {v3, p1}, LA/m;-><init>(Landroid/content/Context;)V

    .line 67
    .line 68
    .line 69
    iget-object v4, v3, LA/m;->l:Landroid/app/Notification;

    .line 70
    .line 71
    const v5, 0x7f080095

    .line 72
    .line 73
    .line 74
    iput v5, v4, Landroid/app/Notification;->icon:I

    .line 75
    .line 76
    iget-object v4, p2, Le1/c;->d:Ljava/lang/String;

    .line 77
    .line 78
    const/16 v5, 0x1400

    .line 79
    .line 80
    if-nez v4, :cond_1

    .line 81
    .line 82
    goto :goto_1

    .line 83
    :cond_1
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 84
    .line 85
    .line 86
    move-result v6

    .line 87
    if-le v6, v5, :cond_2

    .line 88
    .line 89
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    .line 90
    .line 91
    .line 92
    move-result-object v4

    .line 93
    :cond_2
    :goto_1
    iput-object v4, v3, LA/m;->e:Ljava/lang/CharSequence;

    .line 94
    .line 95
    const v4, 0x7f10002e

    .line 96
    .line 97
    .line 98
    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v4

    .line 102
    if-nez v4, :cond_3

    .line 103
    .line 104
    goto :goto_2

    .line 105
    :cond_3
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 106
    .line 107
    .line 108
    move-result v6

    .line 109
    if-le v6, v5, :cond_4

    .line 110
    .line 111
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    .line 112
    .line 113
    .line 114
    move-result-object v4

    .line 115
    :cond_4
    :goto_2
    iput-object v4, v3, LA/m;->f:Ljava/lang/CharSequence;

    .line 116
    .line 117
    iput-object v0, v3, LA/m;->g:Landroid/app/PendingIntent;

    .line 118
    .line 119
    iget-object v0, v3, LA/m;->l:Landroid/app/Notification;

    .line 120
    .line 121
    iget v2, v0, Landroid/app/Notification;->flags:I

    .line 122
    .line 123
    const/16 v4, 0x10

    .line 124
    .line 125
    or-int/2addr v2, v4

    .line 126
    iput v2, v0, Landroid/app/Notification;->flags:I

    .line 127
    .line 128
    const-string v0, "notification"

    .line 129
    .line 130
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    move-result-object p1

    .line 134
    check-cast p1, Landroid/app/NotificationManager;

    .line 135
    .line 136
    if-eqz p1, :cond_f

    .line 137
    .line 138
    iget-object p2, p2, Le1/c;->a:Ljava/lang/String;

    .line 139
    .line 140
    invoke-static {p2}, Le1/k;->o(Ljava/lang/String;)I

    .line 141
    .line 142
    .line 143
    move-result p2

    .line 144
    new-instance v0, LA/o;

    .line 145
    .line 146
    invoke-direct {v0, v3}, LA/o;-><init>(LA/m;)V

    .line 147
    .line 148
    .line 149
    iget-object v2, v0, LA/o;->b:LA/m;

    .line 150
    .line 151
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 152
    .line 153
    .line 154
    iget-object v2, v0, LA/o;->a:Landroid/app/Notification$Builder;

    .line 155
    .line 156
    const/16 v3, 0x1a

    .line 157
    .line 158
    if-lt v1, v3, :cond_5

    .line 159
    .line 160
    invoke-static {v2}, LA/k;->d(Landroid/app/Notification$Builder;)Landroid/app/Notification;

    .line 161
    .line 162
    .line 163
    move-result-object v0

    .line 164
    goto/16 :goto_4

    .line 165
    .line 166
    :cond_5
    const/16 v3, 0x18

    .line 167
    .line 168
    if-lt v1, v3, :cond_6

    .line 169
    .line 170
    invoke-static {v2}, LA/k;->d(Landroid/app/Notification$Builder;)Landroid/app/Notification;

    .line 171
    .line 172
    .line 173
    move-result-object v0

    .line 174
    goto/16 :goto_4

    .line 175
    .line 176
    :cond_6
    const/16 v3, 0x15

    .line 177
    .line 178
    iget-object v5, v0, LA/o;->d:Landroid/os/Bundle;

    .line 179
    .line 180
    if-lt v1, v3, :cond_7

    .line 181
    .line 182
    invoke-static {v2, v5}, LA/g;->n(Landroid/app/Notification$Builder;Landroid/os/Bundle;)V

    .line 183
    .line 184
    .line 185
    invoke-static {v2}, LA/k;->d(Landroid/app/Notification$Builder;)Landroid/app/Notification;

    .line 186
    .line 187
    .line 188
    move-result-object v0

    .line 189
    goto :goto_4

    .line 190
    :cond_7
    const/16 v3, 0x14

    .line 191
    .line 192
    if-lt v1, v3, :cond_8

    .line 193
    .line 194
    invoke-static {v2, v5}, LA/g;->n(Landroid/app/Notification$Builder;Landroid/os/Bundle;)V

    .line 195
    .line 196
    .line 197
    invoke-static {v2}, LA/k;->d(Landroid/app/Notification$Builder;)Landroid/app/Notification;

    .line 198
    .line 199
    .line 200
    move-result-object v0

    .line 201
    goto :goto_4

    .line 202
    :cond_8
    iget-object v0, v0, LA/o;->c:Ljava/util/ArrayList;

    .line 203
    .line 204
    const/16 v3, 0x13

    .line 205
    .line 206
    const-string v6, "android.support.actionExtras"

    .line 207
    .line 208
    if-lt v1, v3, :cond_a

    .line 209
    .line 210
    invoke-static {v0}, LA/p;->a(Ljava/util/ArrayList;)Landroid/util/SparseArray;

    .line 211
    .line 212
    .line 213
    move-result-object v0

    .line 214
    if-eqz v0, :cond_9

    .line 215
    .line 216
    invoke-virtual {v5, v6, v0}, Landroid/os/Bundle;->putSparseParcelableArray(Ljava/lang/String;Landroid/util/SparseArray;)V

    .line 217
    .line 218
    .line 219
    :cond_9
    invoke-static {v2, v5}, LA/g;->n(Landroid/app/Notification$Builder;Landroid/os/Bundle;)V

    .line 220
    .line 221
    .line 222
    invoke-static {v2}, LA/k;->d(Landroid/app/Notification$Builder;)Landroid/app/Notification;

    .line 223
    .line 224
    .line 225
    move-result-object v0

    .line 226
    goto :goto_4

    .line 227
    :cond_a
    if-lt v1, v4, :cond_e

    .line 228
    .line 229
    invoke-static {v2}, LA/k;->d(Landroid/app/Notification$Builder;)Landroid/app/Notification;

    .line 230
    .line 231
    .line 232
    move-result-object v1

    .line 233
    invoke-static {v1}, LA/p;->b(Landroid/app/Notification;)Landroid/os/Bundle;

    .line 234
    .line 235
    .line 236
    move-result-object v2

    .line 237
    new-instance v3, Landroid/os/Bundle;

    .line 238
    .line 239
    invoke-direct {v3, v5}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 240
    .line 241
    .line 242
    invoke-virtual {v5}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    .line 243
    .line 244
    .line 245
    move-result-object v4

    .line 246
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 247
    .line 248
    .line 249
    move-result-object v4

    .line 250
    :cond_b
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 251
    .line 252
    .line 253
    move-result v5

    .line 254
    if-eqz v5, :cond_c

    .line 255
    .line 256
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 257
    .line 258
    .line 259
    move-result-object v5

    .line 260
    check-cast v5, Ljava/lang/String;

    .line 261
    .line 262
    invoke-virtual {v2, v5}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    .line 263
    .line 264
    .line 265
    move-result v7

    .line 266
    if-eqz v7, :cond_b

    .line 267
    .line 268
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 269
    .line 270
    .line 271
    goto :goto_3

    .line 272
    :cond_c
    invoke-virtual {v2, v3}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 273
    .line 274
    .line 275
    invoke-static {v0}, LA/p;->a(Ljava/util/ArrayList;)Landroid/util/SparseArray;

    .line 276
    .line 277
    .line 278
    move-result-object v0

    .line 279
    if-eqz v0, :cond_d

    .line 280
    .line 281
    invoke-static {v1}, LA/p;->b(Landroid/app/Notification;)Landroid/os/Bundle;

    .line 282
    .line 283
    .line 284
    move-result-object v2

    .line 285
    invoke-virtual {v2, v6, v0}, Landroid/os/Bundle;->putSparseParcelableArray(Ljava/lang/String;Landroid/util/SparseArray;)V

    .line 286
    .line 287
    .line 288
    :cond_d
    move-object v0, v1

    .line 289
    goto :goto_4

    .line 290
    :cond_e
    invoke-virtual {v2}, Landroid/app/Notification$Builder;->getNotification()Landroid/app/Notification;

    .line 291
    .line 292
    .line 293
    move-result-object v0

    .line 294
    :goto_4
    invoke-virtual {p1, p2, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 295
    .line 296
    .line 297
    :cond_f
    return-void
.end method
