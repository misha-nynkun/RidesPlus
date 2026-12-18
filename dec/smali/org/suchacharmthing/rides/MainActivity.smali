.class public Lorg/suchacharmthing/rides/MainActivity;
.super Le1/b;
.source "SourceFile"


# static fields
.field public static B:I


# instance fields
.field public final A:Ljava/util/Hashtable;

.field public v:Ljava/util/ArrayList;

.field public w:Landroid/widget/ListView;

.field public x:Le1/h;

.field public y:Landroid/widget/LinearLayout;

.field public z:Landroidx/cardview/widget/CardView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Le1/b;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/Hashtable;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lorg/suchacharmthing/rides/MainActivity;->A:Ljava/util/Hashtable;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public addSampleCard(Landroid/view/View;)V
    .locals 6

    .line 1
    sget p1, Lorg/suchacharmthing/rides/MainActivity;->B:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    add-int/2addr p1, v0

    .line 5
    sput p1, Lorg/suchacharmthing/rides/MainActivity;->B:I

    .line 6
    .line 7
    const/4 v1, 0x5

    .line 8
    if-lt p1, v1, :cond_1

    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    sput p1, Lorg/suchacharmthing/rides/MainActivity;->B:I

    .line 12
    .line 13
    new-instance v1, Le1/c;

    .line 14
    .line 15
    invoke-direct {v1}, Le1/c;-><init>()V

    .line 16
    .line 17
    .line 18
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 19
    .line 20
    .line 21
    move-result-wide v2

    .line 22
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    iput-object v2, v1, Le1/c;->b:Ljava/lang/Long;

    .line 27
    .line 28
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    iput-object v0, v1, Le1/c;->c:Ljava/lang/Integer;

    .line 33
    .line 34
    const-string v0, "96433078361231231231230420"

    .line 35
    .line 36
    iput-object v0, v1, Le1/c;->a:Ljava/lang/String;

    .line 37
    .line 38
    const-string v0, "Sample Card"

    .line 39
    .line 40
    iput-object v0, v1, Le1/c;->d:Ljava/lang/String;

    .line 41
    .line 42
    const-wide/16 v2, 0x234

    .line 43
    .line 44
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    iput-object v0, v1, Le1/c;->e:Ljava/lang/Long;

    .line 49
    .line 50
    const/16 v0, 0xc

    .line 51
    .line 52
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    iput-object v0, v1, Le1/c;->g:Ljava/lang/Integer;

    .line 57
    .line 58
    const/4 v0, 0x3

    .line 59
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    iput-object v0, v1, Le1/c;->f:Ljava/lang/Integer;

    .line 64
    .line 65
    const-wide/16 v2, 0x0

    .line 66
    .line 67
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    iput-object v0, v1, Le1/c;->j:Ljava/lang/Long;

    .line 72
    .line 73
    const-wide/16 v4, 0x190

    .line 74
    .line 75
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    iput-object v0, v1, Le1/c;->k:Ljava/lang/Long;

    .line 80
    .line 81
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    iput-object v0, v1, Le1/c;->h:Ljava/lang/Long;

    .line 86
    .line 87
    const-wide/16 v4, 0x2c

    .line 88
    .line 89
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    iput-object v0, v1, Le1/c;->i:Ljava/lang/Long;

    .line 94
    .line 95
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    iput-object v0, v1, Le1/c;->m:Ljava/lang/Long;

    .line 100
    .line 101
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    iput-object v0, v1, Le1/c;->n:Ljava/lang/Long;

    .line 106
    .line 107
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    iput-object v0, v1, Le1/c;->o:Ljava/lang/Long;

    .line 112
    .line 113
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    iput-object p1, v1, Le1/c;->p:Ljava/lang/Integer;

    .line 118
    .line 119
    invoke-static {p0}, Le1/i;->d(Landroid/content/Context;)Le1/i;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    iget-object v0, v1, Le1/c;->a:Ljava/lang/String;

    .line 124
    .line 125
    invoke-virtual {p1, v0}, Le1/i;->c(Ljava/lang/String;)Le1/c;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    if-eqz v0, :cond_0

    .line 130
    .line 131
    iget-object v0, v0, Le1/c;->d:Ljava/lang/String;

    .line 132
    .line 133
    iput-object v0, v1, Le1/c;->d:Ljava/lang/String;

    .line 134
    .line 135
    :cond_0
    invoke-virtual {p1, v1}, Le1/i;->a(Le1/c;)V

    .line 136
    .line 137
    .line 138
    new-instance p1, Landroid/content/Intent;

    .line 139
    .line 140
    const-class v0, Lorg/suchacharmthing/rides/CardActivity;

    .line 141
    .line 142
    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 143
    .line 144
    .line 145
    const-string v0, "cardNumber"

    .line 146
    .line 147
    iget-object v1, v1, Le1/c;->a:Ljava/lang/String;

    .line 148
    .line 149
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 150
    .line 151
    .line 152
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 153
    .line 154
    .line 155
    :cond_1
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 1
    invoke-super {p0, p1}, Le1/b;->onCreate(Landroid/os/Bundle;)V
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->apply(Landroid/app/Activity;)V


    .line 2
    .line 3
    .line 4
    const p1, 0x7f0c001d

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, p1}, Le/j;->setContentView(I)V

    invoke-static {p0}, Lorg/suchacharmthing/rides/TimerNotifier;->ensurePermission(Landroid/app/Activity;)V

    .line 8
    .line 9
    .line 10
    new-instance p1, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v0, "Debug-info:\n OS Version: "

    .line 13
    .line 14
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    const-string v0, "os.version"

    .line 18
    .line 19
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    const-string v0, "("

    .line 27
    .line 28
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    sget-object v1, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    .line 32
    .line 33
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    const-string v1, ")"

    .line 37
    .line 38
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    new-instance v2, Ljava/lang/StringBuilder;

    .line 46
    .line 47
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string p1, "\n OS API Level: "

    .line 54
    .line 55
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    sget-object p1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 59
    .line 60
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 67
    .line 68
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    sget-object p1, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 75
    .line 76
    sget-object p1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 77
    .line 78
    sget-object p1, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    .line 79
    .line 80
    const p1, 0x7f0900fc

    .line 81
    .line 82
    .line 83
    invoke-virtual {p0, p1}, Le/j;->findViewById(I)Landroid/view/View;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    check-cast p1, Landroid/widget/LinearLayout;

    .line 88
    .line 89
    iput-object p1, p0, Lorg/suchacharmthing/rides/MainActivity;->y:Landroid/widget/LinearLayout;

    .line 90
    .line 91
    const p1, 0x7f09008d

    .line 92
    .line 93
    .line 94
    invoke-virtual {p0, p1}, Le/j;->findViewById(I)Landroid/view/View;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    check-cast p1, Landroidx/cardview/widget/CardView;

    .line 99
    .line 100
    iput-object p1, p0, Lorg/suchacharmthing/rides/MainActivity;->z:Landroidx/cardview/widget/CardView;

    .line 101
    .line 102
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 103
    .line 104
    .line 105
    move-result-object p1

    .line 106
    const-string v0, "android.hardware.nfc"

    .line 107
    .line 108
    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 109
    .line 110
    .line 111
    move-result p1

    .line 112
    if-nez p1, :cond_0

    .line 113
    .line 114
    const p1, 0x7f10003b

    .line 115
    .line 116
    .line 117
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    new-instance v0, Le1/a;

    .line 122
    .line 123
    const v1, 0x7f09020e

    .line 124
    .line 125
    .line 126
    invoke-direct {v0, p0, v1, p1}, Le1/a;-><init>(Le1/b;ILjava/lang/String;)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 130
    .line 131
    .line 132
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    .line 133
    .line 134
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 135
    .line 136
    .line 137
    iput-object p1, p0, Lorg/suchacharmthing/rides/MainActivity;->v:Ljava/util/ArrayList;

    .line 138
    .line 139
    new-instance p1, Le1/h;

    .line 140
    .line 141
    iget-object v0, p0, Lorg/suchacharmthing/rides/MainActivity;->v:Ljava/util/ArrayList;

    .line 142
    .line 143
    invoke-direct {p1, p0, v0}, Le1/h;-><init>(Lorg/suchacharmthing/rides/MainActivity;Ljava/util/ArrayList;)V

    .line 144
    .line 145
    .line 146
    iput-object p1, p0, Lorg/suchacharmthing/rides/MainActivity;->x:Le1/h;

    .line 147
    .line 148
    const p1, 0x7f090102

    .line 149
    .line 150
    .line 151
    invoke-virtual {p0, p1}, Le/j;->findViewById(I)Landroid/view/View;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    check-cast p1, Landroid/widget/ListView;

    .line 156
    .line 157
    iput-object p1, p0, Lorg/suchacharmthing/rides/MainActivity;->w:Landroid/widget/ListView;

    .line 158
    .line 159
    iget-object v0, p0, Lorg/suchacharmthing/rides/MainActivity;->x:Le1/h;

    .line 160
    .line 161
    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 162
    .line 163
    .line 164
    iget-object p1, p0, Lorg/suchacharmthing/rides/MainActivity;->w:Landroid/widget/ListView;

    .line 165
    .line 166
    new-instance v0, LJ0/z;

    .line 167
    .line 168
    const/4 v1, 0x1

    .line 169
    invoke-direct {v0, v1, p0}, LJ0/z;-><init>(ILjava/lang/Object;)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {p1, v0}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 173
    .line 174
    .line 175
    const p1, 0x7f0901a6

    .line 176
    .line 177
    .line 178
    invoke-virtual {p0, p1}, Le/j;->findViewById(I)Landroid/view/View;

    .line 179
    .line 180
    .line 181
    move-result-object p1

    .line 182
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    invoke-virtual {p0}, Le/j;->getResources()Landroid/content/res/Resources;

    .line 187
    .line 188
    .line 189
    move-result-object v1

    .line 190
    const v2, 0x7f0a0044

    .line 191
    .line 192
    .line 193
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    .line 194
    .line 195
    .line 196
    move-result v1

    .line 197
    iget-object v2, p0, Lorg/suchacharmthing/rides/MainActivity;->w:Landroid/widget/ListView;

    .line 198
    .line 199
    new-instance v3, Le1/l;

    .line 200
    .line 201
    invoke-direct {v3, p0, p1, v0, v1}, Le1/l;-><init>(Lorg/suchacharmthing/rides/MainActivity;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;I)V

    .line 202
    .line 203
    .line 204
    invoke-virtual {v2, v3}, Landroid/widget/AbsListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 205
    .line 206
    .line 207
    invoke-static {p0}, LZ/z;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object p1

    .line 211
    const/4 v0, 0x0

    .line 212
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 213
    .line 214
    .line 215
    move-result-object p1

    .line 216
    const-string v1, "donation_hide"

    .line 217
    .line 218
    const-wide/16 v2, 0x0

    .line 219
    .line 220
    invoke-interface {p1, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 221
    .line 222
    .line 223
    move-result-wide v4

    .line 224
    cmp-long p1, v4, v2

    .line 225
    .line 226
    if-nez p1, :cond_2

    .line 227
    .line 228
    invoke-static {p0}, LZ/z;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 229
    .line 230
    .line 231
    move-result-object p1

    .line 232
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 233
    .line 234
    .line 235
    move-result-object p1

    .line 236
    const-string v1, "first_time"

    .line 237
    .line 238
    invoke-interface {p1, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 239
    .line 240
    .line 241
    move-result-wide v4

    .line 242
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 243
    .line 244
    .line 245
    move-result-wide v6

    .line 246
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 247
    .line 248
    .line 249
    move-result-object p1

    .line 250
    cmp-long v8, v4, v2

    .line 251
    .line 252
    if-nez v8, :cond_1

    .line 253
    .line 254
    invoke-virtual {p0, v1, p1}, Lorg/suchacharmthing/rides/MainActivity;->s(Ljava/lang/String;Ljava/lang/Long;)V

    .line 255
    .line 256
    .line 257
    goto :goto_0

    .line 258
    :cond_1
    sub-long/2addr v6, v4

    .line 259
    const-wide/16 v1, 0x3e8

    .line 260
    .line 261
    div-long/2addr v6, v1

    .line 262
    const-wide/16 v1, 0x3c

    .line 263
    .line 264
    div-long/2addr v6, v1

    .line 265
    div-long/2addr v6, v1

    .line 266
    const-wide/16 v1, 0x18

    .line 267
    .line 268
    div-long/2addr v6, v1

    .line 269
    const-wide/16 v1, 0x7

    .line 270
    .line 271
    cmp-long p1, v6, v1

    .line 272
    .line 273
    if-lez p1, :cond_2

    .line 274
    .line 275
    iget-object p1, p0, Lorg/suchacharmthing/rides/MainActivity;->z:Landroidx/cardview/widget/CardView;

    .line 276
    .line 277
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 278
    .line 279
    .line 280
    :cond_2
    :goto_0
    invoke-static {p0}, Lorg/suchacharmthing/rides/UiMotion;->enterScreen(Landroid/app/Activity;)V
    return-void
.end method

.method public onDonateCancelClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lorg/suchacharmthing/rides/MainActivity;->z:Landroidx/cardview/widget/CardView;

    .line 2
    .line 3
    const/16 v0, 0x8

    .line 4
    .line 5
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 6
    .line 7
    .line 8
    const p1, 0x7f090068

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0, p1}, Le/j;->findViewById(I)Landroid/view/View;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    check-cast p1, Landroid/widget/CheckBox;

    .line 16
    .line 17
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    if-eqz p1, :cond_0

    .line 22
    .line 23
    const-wide/16 v0, 0x1

    .line 24
    .line 25
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    const-string v0, "donation_hide"

    .line 30
    .line 31
    invoke-virtual {p0, v0, p1}, Lorg/suchacharmthing/rides/MainActivity;->s(Ljava/lang/String;Ljava/lang/Long;)V

    .line 32
    .line 33
    .line 34
    :cond_0
    return-void
.end method

.method public onDonateGoClick(Landroid/view/View;)V
    .locals 1

    invoke-static {p0}, Lorg/suchacharmthing/rides/Links;->donate(Landroid/app/Activity;)V

    return-void
.end method

.method public onRateClick(Landroid/view/View;)V
    .locals 1

    invoke-static {p0}, Lorg/suchacharmthing/rides/Links;->openTelegram(Landroid/app/Activity;)V

    return-void
.end method

.method public final onResume()V
    .locals 14

    .line 1
    const/4 v0, 0x2

    .line 2
    const/4 v1, -0x1

    .line 3
    const/4 v2, 0x4

    .line 4
    const/4 v3, 0x3

    .line 5
    const/4 v4, 0x1

    .line 6
    invoke-super {p0}, Le1/b;->onResume()V

    .line 7
    .line 8
    .line 9
    invoke-static {p0}, Le1/i;->d(Landroid/content/Context;)Le1/i;

    .line 10
    .line 11
    .line 12
    move-result-object v5

    .line 13
    invoke-virtual {v5}, Le1/i;->b()Ljava/util/ArrayList;

    .line 14
    .line 15
    .line 16
    move-result-object v5

    .line 17
    iput-object v5, p0, Lorg/suchacharmthing/rides/MainActivity;->v:Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    const/16 v6, 0x8

    .line 24
    .line 25
    const/4 v7, 0x0

    .line 26
    if-nez v5, :cond_0

    .line 27
    .line 28
    iget-object v5, p0, Lorg/suchacharmthing/rides/MainActivity;->y:Landroid/widget/LinearLayout;

    .line 29
    .line 30
    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    iget-object v5, p0, Lorg/suchacharmthing/rides/MainActivity;->y:Landroid/widget/LinearLayout;

    .line 35
    .line 36
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    .line 37
    .line 38
    .line 39
    :goto_0
    invoke-static {p0}, LZ/z;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v5

    .line 43
    invoke-virtual {p0, v5, v7}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 44
    .line 45
    .line 46
    move-result-object v5

    .line 47
    const-string v8, "sortType"

    .line 48
    .line 49
    const-string v9, "name"

    .line 50
    .line 51
    invoke-interface {v5, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v5

    .line 55
    iget-object v8, p0, Lorg/suchacharmthing/rides/MainActivity;->v:Ljava/util/ArrayList;

    .line 56
    .line 57
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    .line 61
    .line 62
    .line 63
    move-result v9

    .line 64
    sparse-switch v9, :sswitch_data_0

    .line 65
    .line 66
    .line 67
    :goto_1
    const/4 v5, -0x1

    .line 68
    goto :goto_2

    .line 69
    :sswitch_0
    const-string v9, "nameReverse"

    .line 70
    .line 71
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result v5

    .line 75
    if-nez v5, :cond_1

    .line 76
    .line 77
    goto :goto_1

    .line 78
    :cond_1
    const/4 v5, 0x3

    .line 79
    goto :goto_2

    .line 80
    :sswitch_1
    const-string v9, "name"

    .line 81
    .line 82
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    move-result v5

    .line 86
    if-nez v5, :cond_2

    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_2
    const/4 v5, 0x2

    .line 90
    goto :goto_2

    .line 91
    :sswitch_2
    const-string v9, "date"

    .line 92
    .line 93
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    move-result v5

    .line 97
    if-nez v5, :cond_3

    .line 98
    .line 99
    goto :goto_1

    .line 100
    :cond_3
    const/4 v5, 0x1

    .line 101
    goto :goto_2

    .line 102
    :sswitch_3
    const-string v9, "dateReverse"

    .line 103
    .line 104
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    move-result v5

    .line 108
    if-nez v5, :cond_4

    .line 109
    .line 110
    goto :goto_1

    .line 111
    :cond_4
    const/4 v5, 0x0

    .line 112
    :goto_2
    packed-switch v5, :pswitch_data_0

    .line 113
    .line 114
    .line 115
    goto :goto_3

    .line 116
    :pswitch_0
    new-instance v0, Lb0/n;

    .line 117
    .line 118
    invoke-direct {v0, v2}, Lb0/n;-><init>(I)V

    .line 119
    .line 120
    .line 121
    invoke-static {v8, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 122
    .line 123
    .line 124
    goto :goto_3

    .line 125
    :pswitch_1
    new-instance v0, Lb0/n;

    .line 126
    .line 127
    invoke-direct {v0, v3}, Lb0/n;-><init>(I)V

    .line 128
    .line 129
    .line 130
    invoke-static {v8, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 131
    .line 132
    .line 133
    goto :goto_3

    .line 134
    :pswitch_2
    new-instance v0, Lb0/n;

    .line 135
    .line 136
    invoke-direct {v0, v4}, Lb0/n;-><init>(I)V

    .line 137
    .line 138
    .line 139
    invoke-static {v8, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 140
    .line 141
    .line 142
    goto :goto_3

    .line 143
    :pswitch_3
    new-instance v5, Lb0/n;

    .line 144
    .line 145
    invoke-direct {v5, v0}, Lb0/n;-><init>(I)V

    .line 146
    .line 147
    .line 148
    invoke-static {v8, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 149
    .line 150
    .line 151
    :goto_3
    iget-object v0, p0, Lorg/suchacharmthing/rides/MainActivity;->x:Le1/h;

    .line 152
    .line 153
    iget-object v5, p0, Lorg/suchacharmthing/rides/MainActivity;->v:Ljava/util/ArrayList;

    .line 154
    .line 155
    iput-object v5, v0, Le1/h;->c:Ljava/util/ArrayList;

    .line 156
    .line 157
    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 158
    .line 159
    .line 160
    invoke-static {p0}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    .line 161
    .line 162
    .line 163
    move-result-object v0

    .line 164
    if-eqz v0, :cond_16

    .line 165
    .line 166
    invoke-virtual {v0}, Landroid/nfc/NfcAdapter;->isEnabled()Z

    .line 167
    .line 168
    .line 169
    move-result v0

    .line 170
    if-nez v0, :cond_16

    .line 171
    .line 172
    const v0, 0x1020002

    .line 173
    .line 174
    .line 175
    invoke-virtual {p0, v0}, Le/j;->findViewById(I)Landroid/view/View;

    .line 176
    .line 177
    .line 178
    move-result-object v5

    .line 179
    const v8, 0x7f1000d4

    .line 180
    .line 181
    .line 182
    invoke-virtual {p0, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v8

    .line 186
    sget-object v9, LH0/n;->D:[I

    .line 187
    .line 188
    const/4 v9, 0x0

    .line 189
    move-object v10, v9

    .line 190
    :cond_5
    instance-of v11, v5, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    .line 191
    .line 192
    if-eqz v11, :cond_6

    .line 193
    .line 194
    check-cast v5, Landroid/view/ViewGroup;

    .line 195
    .line 196
    goto :goto_5

    .line 197
    :cond_6
    instance-of v11, v5, Landroid/widget/FrameLayout;

    .line 198
    .line 199
    if-eqz v11, :cond_8

    .line 200
    .line 201
    invoke-virtual {v5}, Landroid/view/View;->getId()I

    .line 202
    .line 203
    .line 204
    move-result v10

    .line 205
    if-ne v10, v0, :cond_7

    .line 206
    .line 207
    check-cast v5, Landroid/view/ViewGroup;

    .line 208
    .line 209
    goto :goto_5

    .line 210
    :cond_7
    move-object v10, v5

    .line 211
    check-cast v10, Landroid/view/ViewGroup;

    .line 212
    .line 213
    :cond_8
    if-eqz v5, :cond_a

    .line 214
    .line 215
    invoke-virtual {v5}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 216
    .line 217
    .line 218
    move-result-object v5

    .line 219
    instance-of v11, v5, Landroid/view/View;

    .line 220
    .line 221
    if-eqz v11, :cond_9

    .line 222
    .line 223
    check-cast v5, Landroid/view/View;

    .line 224
    .line 225
    goto :goto_4

    .line 226
    :cond_9
    move-object v5, v9

    .line 227
    :cond_a
    :goto_4
    if-nez v5, :cond_5

    .line 228
    .line 229
    move-object v5, v10

    .line 230
    :goto_5
    if-eqz v5, :cond_15

    .line 231
    .line 232
    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 233
    .line 234
    .line 235
    move-result-object v0

    .line 236
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 237
    .line 238
    .line 239
    move-result-object v10

    .line 240
    sget-object v11, LH0/n;->D:[I

    .line 241
    .line 242
    invoke-virtual {v0, v11}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    .line 243
    .line 244
    .line 245
    move-result-object v11

    .line 246
    invoke-virtual {v11, v7, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 247
    .line 248
    .line 249
    move-result v12

    .line 250
    invoke-virtual {v11, v4, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 251
    .line 252
    .line 253
    move-result v13

    .line 254
    invoke-virtual {v11}, Landroid/content/res/TypedArray;->recycle()V

    .line 255
    .line 256
    .line 257
    if-eq v12, v1, :cond_b

    .line 258
    .line 259
    if-eq v13, v1, :cond_b

    .line 260
    .line 261
    const v1, 0x7f0c0061

    .line 262
    .line 263
    .line 264
    goto :goto_6

    .line 265
    :cond_b
    const v1, 0x7f0c0024

    .line 266
    .line 267
    .line 268
    :goto_6
    invoke-virtual {v10, v1, v5, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 269
    .line 270
    .line 271
    move-result-object v1

    .line 272
    check-cast v1, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    .line 273
    .line 274
    new-instance v10, LH0/n;

    .line 275
    .line 276
    invoke-direct {v10, v0, v5, v1, v1}, LH0/n;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/google/android/material/snackbar/SnackbarContentLayout;Lcom/google/android/material/snackbar/SnackbarContentLayout;)V

    .line 277
    .line 278
    .line 279
    iget-object v0, v10, LH0/l;->i:LH0/k;

    .line 280
    .line 281
    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 282
    .line 283
    .line 284
    move-result-object v0

    .line 285
    check-cast v0, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    .line 286
    .line 287
    invoke-virtual {v0}, Lcom/google/android/material/snackbar/SnackbarContentLayout;->getMessageView()Landroid/widget/TextView;

    .line 288
    .line 289
    .line 290
    move-result-object v0

    .line 291
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 292
    .line 293
    .line 294
    const/4 v0, -0x2

    .line 295
    iput v0, v10, LH0/l;->k:I

    .line 296
    .line 297
    const v1, 0x7f1000d5

    .line 298
    .line 299
    .line 300
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 301
    .line 302
    .line 303
    move-result-object v1

    .line 304
    new-instance v5, LZ/l;

    .line 305
    .line 306
    invoke-direct {v5, v2, p0}, LZ/l;-><init>(ILjava/lang/Object;)V

    .line 307
    .line 308
    .line 309
    iget-object v8, v10, LH0/l;->i:LH0/k;

    .line 310
    .line 311
    invoke-virtual {v8, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 312
    .line 313
    .line 314
    move-result-object v8

    .line 315
    check-cast v8, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    .line 316
    .line 317
    invoke-virtual {v8}, Lcom/google/android/material/snackbar/SnackbarContentLayout;->getActionView()Landroid/widget/Button;

    .line 318
    .line 319
    .line 320
    move-result-object v8

    .line 321
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 322
    .line 323
    .line 324
    move-result v11

    .line 325
    if-nez v11, :cond_c

    .line 326
    .line 327
    iput-boolean v4, v10, LH0/n;->C:Z

    .line 328
    .line 329
    invoke-virtual {v8, v7}, Landroid/view/View;->setVisibility(I)V

    .line 330
    .line 331
    .line 332
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 333
    .line 334
    .line 335
    new-instance v1, LH0/m;

    .line 336
    .line 337
    invoke-direct {v1, v10, v5}, LH0/m;-><init>(LH0/n;LZ/l;)V

    .line 338
    .line 339
    .line 340
    invoke-virtual {v8, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 341
    .line 342
    .line 343
    goto :goto_7

    .line 344
    :cond_c
    invoke-virtual {v8, v6}, Landroid/view/View;->setVisibility(I)V

    .line 345
    .line 346
    .line 347
    invoke-virtual {v8, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 348
    .line 349
    .line 350
    iput-boolean v7, v10, LH0/n;->C:Z

    .line 351
    .line 352
    :goto_7
    invoke-static {}, LH0/q;->d()LH0/q;

    .line 353
    .line 354
    .line 355
    move-result-object v1

    .line 356
    iget v5, v10, LH0/l;->k:I

    .line 357
    .line 358
    if-ne v5, v0, :cond_d

    .line 359
    .line 360
    goto :goto_9

    .line 361
    :cond_d
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 362
    .line 363
    iget-object v8, v10, LH0/n;->B:Landroid/view/accessibility/AccessibilityManager;

    .line 364
    .line 365
    const/16 v11, 0x1d

    .line 366
    .line 367
    if-lt v6, v11, :cond_f

    .line 368
    .line 369
    iget-boolean v0, v10, LH0/n;->C:Z

    .line 370
    .line 371
    if-eqz v0, :cond_e

    .line 372
    .line 373
    const/4 v0, 0x4

    .line 374
    goto :goto_8

    .line 375
    :cond_e
    const/4 v0, 0x0

    .line 376
    :goto_8
    or-int/2addr v0, v3

    .line 377
    invoke-static {v8, v5, v0}, LA/n;->b(Landroid/view/accessibility/AccessibilityManager;II)I

    .line 378
    .line 379
    .line 380
    move-result v0

    .line 381
    goto :goto_9

    .line 382
    :cond_f
    iget-boolean v3, v10, LH0/n;->C:Z

    .line 383
    .line 384
    if-eqz v3, :cond_10

    .line 385
    .line 386
    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    .line 387
    .line 388
    .line 389
    move-result v3

    .line 390
    if-eqz v3, :cond_10

    .line 391
    .line 392
    goto :goto_9

    .line 393
    :cond_10
    move v0, v5

    .line 394
    :goto_9
    iget-object v3, v10, LH0/l;->t:LH0/i;

    .line 395
    .line 396
    iget-object v5, v1, LH0/q;->a:Ljava/lang/Object;

    .line 397
    .line 398
    monitor-enter v5

    .line 399
    :try_start_0
    invoke-virtual {v1, v3}, LH0/q;->e(LH0/i;)Z

    .line 400
    .line 401
    .line 402
    move-result v6

    .line 403
    if-eqz v6, :cond_11

    .line 404
    .line 405
    iget-object v2, v1, LH0/q;->c:Ljava/lang/Object;

    .line 406
    .line 407
    check-cast v2, LH0/p;

    .line 408
    .line 409
    iput v0, v2, LH0/p;->b:I

    .line 410
    .line 411
    iget-object v0, v1, LH0/q;->b:Ljava/lang/Object;

    .line 412
    .line 413
    check-cast v0, Landroid/os/Handler;

    .line 414
    .line 415
    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 416
    .line 417
    .line 418
    iget-object v0, v1, LH0/q;->c:Ljava/lang/Object;

    .line 419
    .line 420
    check-cast v0, LH0/p;

    .line 421
    .line 422
    invoke-virtual {v1, v0}, LH0/q;->j(LH0/p;)V

    .line 423
    .line 424
    .line 425
    monitor-exit v5

    .line 426
    goto :goto_d

    .line 427
    :catchall_0
    move-exception v0

    .line 428
    goto :goto_c

    .line 429
    :cond_11
    iget-object v6, v1, LH0/q;->d:Ljava/lang/Object;

    .line 430
    .line 431
    check-cast v6, LH0/p;

    .line 432
    .line 433
    if-eqz v6, :cond_12

    .line 434
    .line 435
    iget-object v6, v6, LH0/p;->a:Ljava/lang/ref/WeakReference;

    .line 436
    .line 437
    invoke-virtual {v6}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 438
    .line 439
    .line 440
    move-result-object v6

    .line 441
    if-ne v6, v3, :cond_12

    .line 442
    .line 443
    goto :goto_a

    .line 444
    :cond_12
    const/4 v4, 0x0

    .line 445
    :goto_a
    if-eqz v4, :cond_13

    .line 446
    .line 447
    iget-object v3, v1, LH0/q;->d:Ljava/lang/Object;

    .line 448
    .line 449
    check-cast v3, LH0/p;

    .line 450
    .line 451
    iput v0, v3, LH0/p;->b:I

    .line 452
    .line 453
    goto :goto_b

    .line 454
    :cond_13
    new-instance v4, LH0/p;

    .line 455
    .line 456
    invoke-direct {v4, v0, v3}, LH0/p;-><init>(ILH0/i;)V

    .line 457
    .line 458
    .line 459
    iput-object v4, v1, LH0/q;->d:Ljava/lang/Object;

    .line 460
    .line 461
    :goto_b
    iget-object v0, v1, LH0/q;->c:Ljava/lang/Object;

    .line 462
    .line 463
    check-cast v0, LH0/p;

    .line 464
    .line 465
    if-eqz v0, :cond_14

    .line 466
    .line 467
    invoke-virtual {v1, v0, v2}, LH0/q;->a(LH0/p;I)Z

    .line 468
    .line 469
    .line 470
    move-result v0

    .line 471
    if-eqz v0, :cond_14

    .line 472
    .line 473
    monitor-exit v5

    .line 474
    goto :goto_d

    .line 475
    :cond_14
    iput-object v9, v1, LH0/q;->c:Ljava/lang/Object;

    .line 476
    .line 477
    invoke-virtual {v1}, LH0/q;->k()V

    .line 478
    .line 479
    .line 480
    monitor-exit v5

    .line 481
    goto :goto_d

    .line 482
    :goto_c
    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 483
    throw v0

    .line 484
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 485
    .line 486
    const-string v1, "No suitable parent found from the given view. Please provide a valid view."

    .line 487
    .line 488
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 489
    .line 490
    .line 491
    throw v0

    .line 492
    :cond_16
    :goto_d
    return-void

    .line 493
    :sswitch_data_0
    .sparse-switch
        -0x773664ac -> :sswitch_3
        0x2eefae -> :sswitch_2
        0x337a8b -> :sswitch_1
        0x4bd98dd7 -> :sswitch_0
    .end sparse-switch

    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final r(Ljava/lang/String;)Landroid/content/Intent;
    .locals 3

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    new-instance v2, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    const-string p1, "?id="

    .line 16
    .line 17
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    const-string v1, "android.intent.action.VIEW"

    .line 32
    .line 33
    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 34
    .line 35
    .line 36
    const/high16 p1, 0x48080000    # 139264.0f

    .line 37
    .line 38
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 39
    .line 40
    .line 41
    return-object v0
.end method

.method public final s(Ljava/lang/String;Ljava/lang/Long;)V
    .locals 3

    .line 1
    invoke-static {p0}, LZ/z;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 15
    .line 16
    .line 17
    move-result-wide v1

    .line 18
    invoke-interface {v0, p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 19
    .line 20
    .line 21
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public startFaresActivity(Landroid/view/View;)V
    .locals 1

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lorg/suchacharmthing/rides/InfoActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public startSettingsActivity(Landroid/view/View;)V
    .locals 1

    .line 1
    new-instance p1, Landroid/content/Intent;

    .line 2
    .line 3
    const-class v0, Lorg/suchacharmthing/rides/Settings2Activity;

    .line 4
    .line 5
    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method
