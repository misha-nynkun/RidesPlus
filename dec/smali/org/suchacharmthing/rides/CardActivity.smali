.class public Lorg/suchacharmthing/rides/CardActivity;
.super Le1/b;
.source "SourceFile"


# static fields
.field public static z:Lorg/suchacharmthing/rides/CardActivity;


# instance fields
.field public v:Le1/c;

.field public w:Lorg/suchacharmthing/rides/WrapContentHeightViewPager;

.field public x:Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;

.field public y:Lcom/google/android/material/tabs/TabLayout;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Le1/b;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-static {p0, p1}, Lorg/suchacharmthing/rides/CardSwipe;->intercept(Landroid/app/Activity;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    invoke-super {p0, p1}, Le1/b;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public onBackClick(Landroid/view/View;)V
    .locals 2

    .line 1
    invoke-static {p0}, LA/p;->c(Le/j;)Landroid/content/Intent;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-static {p0, p1}, LA/p;->g(Le/j;Landroid/content/Intent;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    invoke-virtual {p0}, Landroid/app/Activity;->isTaskRoot()Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    invoke-static {p0, p1}, LA/p;->f(Le/j;Landroid/content/Intent;)V

    .line 19
    .line 20
    .line 21
    goto :goto_1

    .line 22
    :cond_1
    :goto_0
    new-instance v0, LA/s;

    .line 23
    .line 24
    invoke-direct {v0, p0}, LA/s;-><init>(Le/j;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    if-nez v1, :cond_2

    .line 32
    .line 33
    iget-object v1, v0, LA/s;->b:Le/j;

    .line 34
    .line 35
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    invoke-virtual {p1, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    :cond_2
    if-eqz v1, :cond_3

    .line 44
    .line 45
    invoke-virtual {v0, v1}, LA/s;->a(Landroid/content/ComponentName;)V

    .line 46
    .line 47
    .line 48
    :cond_3
    iget-object v1, v0, LA/s;->a:Ljava/util/ArrayList;

    .line 49
    .line 50
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0}, LA/s;->b()V

    .line 54
    .line 55
    .line 56
    :goto_1
    const p1, 0x7f01002c

    .line 57
    .line 58
    .line 59
    const v0, 0x7f01002f

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 63
    .line 64
    .line 65
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 66
    .line 67
    const/16 v0, 0x15

    .line 68
    .line 69
    if-lt p1, v0, :cond_4

    .line 70
    .line 71
    invoke-static {p0}, LA/c;->a(Landroid/app/Activity;)V

    .line 72
    .line 73
    .line 74
    goto :goto_2

    .line 75
    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 76
    .line 77
    .line 78
    :goto_2
    return-void
.end method

.method public final onBackPressed()V
    .locals 2

    .line 1
    invoke-static {p0}, LA/p;->c(Le/j;)Landroid/content/Intent;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {p0, v0}, LA/p;->g(Le/j;Landroid/content/Intent;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-nez v1, :cond_2

    .line 10
    .line 11
    invoke-virtual {p0}, Landroid/app/Activity;->isTaskRoot()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    invoke-static {p0, v0}, LA/p;->f(Le/j;Landroid/content/Intent;)V

    .line 19
    .line 20
    .line 21
    const v0, 0x7f01002c

    .line 22
    .line 23
    .line 24
    const v1, 0x7f01002f

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 28
    .line 29
    .line 30
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 31
    .line 32
    const/16 v1, 0x15

    .line 33
    .line 34
    if-lt v0, v1, :cond_1

    .line 35
    .line 36
    invoke-static {p0}, LA/c;->a(Landroid/app/Activity;)V

    .line 37
    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 41
    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_2
    :goto_0
    invoke-super {p0}, Landroidx/activity/i;->onBackPressed()V

    .line 45
    .line 46
    .line 47
    :goto_1
    return-void
.end method

.method public onCopyNumberClick(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object p1, p0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    const-string p1, "clipboard"

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    check-cast p1, Landroid/content/ClipboardManager;

    .line 13
    .line 14
    iget-object v1, p0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 15
    .line 16
    iget-object v1, v1, Le1/c;->a:Ljava/lang/String;

    .line 17
    .line 18
    const-string v2, ""

    .line 19
    .line 20
    invoke-static {v2, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-virtual {p1, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 25
    .line 26
    .line 27
    const p1, 0x7f100040

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 39
    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    const p1, 0x7f10005d

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 54
    .line 55
    .line 56
    :goto_0
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 1
    sput-object p0, Lorg/suchacharmthing/rides/CardActivity;->z:Lorg/suchacharmthing/rides/CardActivity;

    .line 2
    .line 3
    invoke-super {p0, p1}, Le1/b;->onCreate(Landroid/os/Bundle;)V
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->apply(Landroid/app/Activity;)V


    .line 4
    .line 5
    .line 6
    const p1, 0x7f0c001c

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, p1}, Le/j;->setContentView(I)V

    .line 10
    .line 11
    .line 12
    const p1, 0x7f090159

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1}, Le/j;->findViewById(I)Landroid/view/View;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    check-cast p1, Lorg/suchacharmthing/rides/WrapContentHeightViewPager;

    .line 20
    .line 21
    iput-object p1, p0, Lorg/suchacharmthing/rides/CardActivity;->w:Lorg/suchacharmthing/rides/WrapContentHeightViewPager;

    .line 22
    .line 23
    const p1, 0x7f0900e8

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0, p1}, Le/j;->findViewById(I)Landroid/view/View;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    check-cast p1, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;

    .line 31
    .line 32
    iput-object p1, p0, Lorg/suchacharmthing/rides/CardActivity;->x:Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;

    .line 33
    .line 34
    const p1, 0x7f0901d0

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0, p1}, Le/j;->findViewById(I)Landroid/view/View;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    check-cast p1, Lcom/google/android/material/tabs/TabLayout;

    .line 42
    .line 43
    iput-object p1, p0, Lorg/suchacharmthing/rides/CardActivity;->y:Lcom/google/android/material/tabs/TabLayout;

    .line 44
    .line 45
    const p1, 0x7f0901a6

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, p1}, Le/j;->findViewById(I)Landroid/view/View;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    invoke-virtual {p0}, Le/j;->getResources()Landroid/content/res/Resources;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    const v2, 0x7f0a0044

    .line 61
    .line 62
    .line 63
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    const v2, 0x7f090146

    .line 68
    .line 69
    .line 70
    invoke-virtual {p0, v2}, Le/j;->findViewById(I)Landroid/view/View;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    check-cast v2, Landroidx/core/widget/NestedScrollView;

    .line 75
    .line 76
    new-instance v3, Le1/d;

    .line 77
    .line 78
    const/4 v4, 0x0

    .line 79
    invoke-direct {v3, p1, v0, v1, v4}, Le1/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v2, v3}, Landroidx/core/widget/NestedScrollView;->setOnScrollChangeListener(LP/o;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    const-string v0, "cardNumber"

    .line 90
    .line 91
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    if-eqz p1, :cond_1

    .line 96
    .line 97
    invoke-static {p0}, Le1/i;->d(Landroid/content/Context;)Le1/i;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    invoke-virtual {v0, p1}, Le1/i;->c(Ljava/lang/String;)Le1/c;

    .line 102
    .line 103
    .line 104
    move-result-object p1

    .line 105
    iput-object p1, p0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 106
    .line 107
    const/4 v0, 0x0

    .line 108
    if-eqz p1, :cond_0

    .line 109
    .line 110
    sput-object p0, Le1/s;->c0:Lorg/suchacharmthing/rides/CardActivity;

    .line 111
    .line 112
    new-instance v1, Le1/s;

    .line 113
    .line 114
    invoke-direct {v1}, Le1/s;-><init>()V

    .line 115
    .line 116
    .line 117
    new-instance v2, Landroid/os/Bundle;

    .line 118
    .line 119
    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 120
    .line 121
    .line 122
    iget-object v3, p1, Le1/c;->c:Ljava/lang/Integer;

    .line 123
    .line 124
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 125
    .line 126
    .line 127
    move-result v3

    .line 128
    const-string v4, "type"

    .line 129
    .line 130
    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 131
    .line 132
    .line 133
    iget-object v3, p1, Le1/c;->e:Ljava/lang/Long;

    .line 134
    .line 135
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 136
    .line 137
    .line 138
    move-result-wide v3

    .line 139
    const-string v5, "resource"

    .line 140
    .line 141
    invoke-virtual {v2, v5, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 142
    .line 143
    .line 144
    iget-object v3, p1, Le1/c;->g:Ljava/lang/Integer;

    .line 145
    .line 146
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 147
    .line 148
    .line 149
    move-result v3

    .line 150
    const-string v4, "busCounter"

    .line 151
    .line 152
    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 153
    .line 154
    .line 155
    iget-object v3, p1, Le1/c;->l:Ljava/lang/Long;

    .line 156
    .line 157
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 158
    .line 159
    .line 160
    move-result-wide v3

    .line 161
    const-string v5, "troykaResource"

    .line 162
    .line 163
    invoke-virtual {v2, v5, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 164
    .line 165
    .line 166
    iget-object v3, p1, Le1/c;->b:Ljava/lang/Long;

    .line 167
    .line 168
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 169
    .line 170
    .line 171
    move-result-wide v3

    .line 172
    const-string v5, "date"

    .line 173
    .line 174
    invoke-virtual {v2, v5, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 175
    .line 176
    .line 177
    iget-object v3, p1, Le1/c;->w:Ljava/lang/Long;

    .line 178
    .line 179
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 180
    .line 181
    .line 182
    move-result-wide v3

    .line 183
    const-string v5, "bsk_start"

    .line 184
    .line 185
    invoke-virtual {v2, v5, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 186
    .line 187
    .line 188
    iget-object v3, p1, Le1/c;->x:Ljava/lang/Long;

    .line 189
    .line 190
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 191
    .line 192
    .line 193
    move-result-wide v3

    .line 194
    const-string v5, "bsk_end"

    .line 195
    .line 196
    invoke-virtual {v2, v5, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 197
    .line 198
    .line 199
    iget-object v3, p1, Le1/c;->y:Ljava/lang/Long;

    .line 200
    .line 201
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 202
    .line 203
    .line 204
    move-result-wide v3

    .line 205
    const-string v5, "bsk_next_start"

    .line 206
    .line 207
    invoke-virtual {v2, v5, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 208
    .line 209
    .line 210
    iget-object p1, p1, Le1/c;->z:Ljava/lang/Long;

    .line 211
    .line 212
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 213
    .line 214
    .line 215
    move-result-wide v3

    .line 216
    const-string p1, "bsk_next_end"

    .line 217
    .line 218
    invoke-virtual {v2, p1, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 219
    .line 220
    .line 221
    invoke-virtual {v1, v2}, Landroidx/fragment/app/p;->H(Landroid/os/Bundle;)V

    .line 222
    .line 223
    .line 224
    iget-object p1, p0, Le/j;->n:LD/g;

    .line 225
    .line 226
    iget-object v2, p1, LD/g;->b:Ljava/lang/Object;

    .line 227
    .line 228
    check-cast v2, Landroidx/fragment/app/s;

    .line 229
    .line 230
    iget-object v2, v2, Landroidx/fragment/app/s;->B:Landroidx/fragment/app/E;

    .line 231
    .line 232
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 233
    .line 234
    .line 235
    new-instance v3, Landroidx/fragment/app/a;

    .line 236
    .line 237
    invoke-direct {v3, v2}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/E;)V

    .line 238
    .line 239
    .line 240
    const/4 v2, 0x2

    .line 241
    const/4 v4, 0x0

    .line 242
    const v5, 0x7f0900c9

    .line 243
    .line 244
    .line 245
    invoke-virtual {v3, v5, v1, v4, v2}, Landroidx/fragment/app/a;->e(ILandroidx/fragment/app/p;Ljava/lang/String;I)V

    .line 246
    .line 247
    .line 248
    invoke-virtual {v3, v0}, Landroidx/fragment/app/a;->d(Z)I

    .line 249
    .line 250
    .line 251
    iget-object v0, p0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 252
    .line 253
    iget-object v0, v0, Le1/c;->d:Ljava/lang/String;

    .line 254
    .line 255
    new-instance v1, Le1/a;

    .line 256
    .line 257
    const v2, 0x7f090203

    .line 258
    .line 259
    .line 260
    invoke-direct {v1, p0, v2, v0}, Le1/a;-><init>(Le1/b;ILjava/lang/String;)V

    .line 261
    .line 262
    .line 263
    invoke-virtual {p0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 264
    .line 265
    .line 266
    new-instance v0, Le1/j;

    .line 267
    .line 268
    iget-object p1, p1, LD/g;->b:Ljava/lang/Object;

    .line 269
    .line 270
    check-cast p1, Landroidx/fragment/app/s;

    .line 271
    .line 272
    iget-object v1, p0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 273
    .line 274
    iget-object p1, p1, Landroidx/fragment/app/s;->B:Landroidx/fragment/app/E;

    .line 275
    .line 276
    invoke-direct {v0, p1, p0, v1}, Le1/j;-><init>(Landroidx/fragment/app/E;Lorg/suchacharmthing/rides/CardActivity;Le1/c;)V

    .line 277
    .line 278
    .line 279
    iget-object p1, p0, Lorg/suchacharmthing/rides/CardActivity;->w:Lorg/suchacharmthing/rides/WrapContentHeightViewPager;

    .line 280
    .line 281
    invoke-virtual {p1, v0}, Li0/g;->setAdapter(Li0/a;)V

    .line 282
    .line 283
    .line 284
    iget-object p1, p0, Lorg/suchacharmthing/rides/CardActivity;->x:Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;

    .line 285
    .line 286
    iget-object v0, p0, Lorg/suchacharmthing/rides/CardActivity;->y:Lcom/google/android/material/tabs/TabLayout;

    .line 287
    .line 288
    iget-object v1, p0, Lorg/suchacharmthing/rides/CardActivity;->w:Lorg/suchacharmthing/rides/WrapContentHeightViewPager;

    .line 289
    .line 290
    invoke-virtual {p1, v0, v1}, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->d(Lcom/google/android/material/tabs/TabLayout;Li0/g;)V

    .line 291
    .line 292
    .line 293
    goto :goto_0

    .line 294
    :cond_0
    sget-object p1, Lorg/suchacharmthing/rides/CardActivity;->z:Lorg/suchacharmthing/rides/CardActivity;

    .line 295
    .line 296
    const v1, 0x7f100046

    .line 297
    .line 298
    .line 299
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 300
    .line 301
    .line 302
    move-result-object v1

    .line 303
    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    .line 304
    .line 305
    .line 306
    move-result-object p1

    .line 307
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 308
    .line 309
    .line 310
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/CardActivity;->onBackPressed()V

    .line 311
    .line 312
    .line 313
    :cond_1
    :goto_0
    invoke-static {p0}, Lorg/suchacharmthing/rides/UiMotion;->enterScreen(Landroid/app/Activity;)V
    return-void
.end method

.method public onDeleteClick(Landroid/view/View;)V
    .locals 5

    .line 1
    const/4 p1, 0x1

    .line 2
    const/4 v0, 0x0

    .line 3
    iget-object v1, p0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    new-instance v1, LI/j;

    .line 8
    .line 9
    invoke-direct {v1, p0}, LI/j;-><init>(Landroid/content/Context;)V

    .line 10
    .line 11
    .line 12
    const v2, 0x7f100045

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    iget-object v3, v1, LI/j;->b:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v3, Le/f;

    .line 22
    .line 23
    iput-object v2, v3, Le/f;->d:Ljava/lang/CharSequence;

    .line 24
    .line 25
    iget-object v2, p0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 26
    .line 27
    iget-object v2, v2, Le1/c;->d:Ljava/lang/String;

    .line 28
    .line 29
    new-array v4, p1, [Ljava/lang/Object;

    .line 30
    .line 31
    aput-object v2, v4, v0

    .line 32
    .line 33
    const v2, 0x7f100042

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0, v2, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    iput-object v2, v3, Le/f;->f:Ljava/lang/CharSequence;

    .line 41
    .line 42
    const v2, 0x7f100044

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    new-instance v4, LZ/g;

    .line 50
    .line 51
    invoke-direct {v4, p1, p0}, LZ/g;-><init>(ILjava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iput-object v2, v3, Le/f;->g:Ljava/lang/CharSequence;

    .line 55
    .line 56
    iput-object v4, v3, Le/f;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 57
    .line 58
    const p1, 0x7f100043

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    new-instance v2, Le1/e;

    .line 66
    .line 67
    invoke-direct {v2, v0}, Le1/e;-><init>(I)V

    .line 68
    .line 69
    .line 70
    iput-object p1, v3, Le/f;->i:Ljava/lang/CharSequence;

    .line 71
    .line 72
    iput-object v2, v3, Le/f;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 73
    .line 74
    invoke-virtual {v1}, LI/j;->a()Le/i;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 79
    .line 80
    .line 81
    goto :goto_0

    .line 82
    :cond_0
    const p1, 0x7f10005d

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 94
    .line 95
    .line 96
    :goto_0
    return-void
.end method

.method public onGoToMetroClick(Landroid/view/View;)V
    .locals 0

    .line 1
    const p1, 0x7f100093

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Lorg/suchacharmthing/rides/CardActivity;->r(I)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public onGoToYandexClick(Landroid/view/View;)V
    .locals 0

    .line 1
    const p1, 0x7f10010f

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Lorg/suchacharmthing/rides/CardActivity;->r(I)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Le/j;->onNewIntent(Landroid/content/Intent;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public onRenameCardClick(Landroid/view/View;)V
    .locals 4

    .line 1
    iget-object p1, p0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    new-instance p1, LI/j;

    .line 6
    .line 7
    invoke-direct {p1, p0}, LI/j;-><init>(Landroid/content/Context;)V

    .line 8
    .line 9
    .line 10
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const v1, 0x7f0c0086

    .line 15
    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    iget-object v1, p1, LI/j;->b:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v1, Le/f;

    .line 25
    .line 26
    iput-object v0, v1, Le/f;->o:Landroid/view/View;

    .line 27
    .line 28
    const v2, 0x7f0900ea

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    check-cast v0, Landroid/widget/EditText;

    .line 36
    .line 37
    iget-object v2, p0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 38
    .line 39
    iget-object v2, v2, Le1/c;->d:Ljava/lang/String;

    .line 40
    .line 41
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 42
    .line 43
    .line 44
    const v2, 0x7f1000f3

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setHint(I)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 51
    .line 52
    .line 53
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    new-instance v2, Le1/f;

    .line 57
    .line 58
    const/4 v3, 0x0

    .line 59
    invoke-direct {v2, p0, v0, v3}, Le1/f;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    .line 60
    .line 61
    .line 62
    iget-object v0, v1, Le/f;->a:Landroid/view/ContextThemeWrapper;

    .line 63
    .line 64
    const v3, 0x7f100049

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    iput-object v0, v1, Le/f;->g:Ljava/lang/CharSequence;

    .line 72
    .line 73
    iput-object v2, v1, Le/f;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 74
    .line 75
    new-instance v0, Le1/e;

    .line 76
    .line 77
    const/4 v2, 0x1

    .line 78
    invoke-direct {v0, v2}, Le1/e;-><init>(I)V

    .line 79
    .line 80
    .line 81
    iget-object v2, v1, Le/f;->a:Landroid/view/ContextThemeWrapper;

    .line 82
    .line 83
    const v3, 0x7f100048

    .line 84
    .line 85
    .line 86
    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    .line 87
    .line 88
    .line 89
    move-result-object v2

    .line 90
    iput-object v2, v1, Le/f;->i:Ljava/lang/CharSequence;

    .line 91
    .line 92
    iput-object v0, v1, Le/f;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 93
    .line 94
    invoke-virtual {p1}, LI/j;->a()Le/i;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    const/4 v1, 0x4

    .line 103
    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 107
    .line 108
    .line 109
    :cond_0
    return-void
.end method

.method public final r(I)V
    .locals 5

    .line 1
    iget-object v0, p0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    const p1, 0x7f10005d

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :cond_0
    sget-object v0, Lorg/suchacharmthing/rides/CardActivity;->z:Lorg/suchacharmthing/rides/CardActivity;

    .line 22
    .line 23
    invoke-static {v0}, LZ/z;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    iget-object v2, p0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 32
    .line 33
    iget-object v2, v2, Le1/c;->a:Ljava/lang/String;

    .line 34
    .line 35
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    if-eqz v0, :cond_1

    .line 40
    .line 41
    iget-object v0, p0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 42
    .line 43
    iget-object v0, v0, Le1/c;->a:Ljava/lang/String;

    .line 44
    .line 45
    const/4 v2, 0x1

    .line 46
    new-array v2, v2, [Ljava/lang/Object;

    .line 47
    .line 48
    aput-object v0, v2, v1

    .line 49
    .line 50
    invoke-virtual {p0, p1, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    new-instance v0, Landroid/content/Intent;

    .line 55
    .line 56
    const-string v1, "android.intent.action.VIEW"

    .line 57
    .line 58
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 63
    .line 64
    .line 65
    sget-object p1, Lorg/suchacharmthing/rides/CardActivity;->z:Lorg/suchacharmthing/rides/CardActivity;

    .line 66
    .line 67
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    const-string v1, "com.android.browser.application_id"

    .line 72
    .line 73
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 74
    .line 75
    .line 76
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 77
    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_1
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    const v1, 0x7f0c0030

    .line 85
    .line 86
    .line 87
    const/4 v2, 0x0

    .line 88
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    const v1, 0x7f090212

    .line 93
    .line 94
    .line 95
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    check-cast v1, Landroid/widget/TextView;

    .line 100
    .line 101
    iget-object v2, p0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 102
    .line 103
    iget-object v2, v2, Le1/c;->a:Ljava/lang/String;

    .line 104
    .line 105
    sget-object v3, Le1/k;->a:Ljava/util/TimeZone;

    .line 106
    .line 107
    const-string v3, "(.{4})"

    .line 108
    .line 109
    const-string v4, "$1 "

    .line 110
    .line 111
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v2

    .line 115
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    .line 117
    .line 118
    new-instance v1, LI/j;

    .line 119
    .line 120
    invoke-direct {v1, p0}, LI/j;-><init>(Landroid/content/Context;)V

    .line 121
    .line 122
    .line 123
    iget-object v2, v1, LI/j;->b:Ljava/lang/Object;

    .line 124
    .line 125
    check-cast v2, Le/f;

    .line 126
    .line 127
    iput-object v0, v2, Le/f;->o:Landroid/view/View;

    .line 128
    .line 129
    const v3, 0x7f100047

    .line 130
    .line 131
    .line 132
    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v3

    .line 136
    iput-object v3, v2, Le/f;->d:Ljava/lang/CharSequence;

    .line 137
    .line 138
    new-instance v3, Le1/g;

    .line 139
    .line 140
    invoke-direct {v3, p0, v0, p1}, Le1/g;-><init>(Lorg/suchacharmthing/rides/CardActivity;Landroid/view/View;I)V

    .line 141
    .line 142
    .line 143
    iget-object p1, v2, Le/f;->a:Landroid/view/ContextThemeWrapper;

    .line 144
    .line 145
    const v0, 0x7f100068

    .line 146
    .line 147
    .line 148
    invoke-virtual {p1, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    .line 149
    .line 150
    .line 151
    move-result-object p1

    .line 152
    iput-object p1, v2, Le/f;->g:Ljava/lang/CharSequence;

    .line 153
    .line 154
    iput-object v3, v2, Le/f;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 155
    .line 156
    new-instance p1, Le1/e;

    .line 157
    .line 158
    const/4 v0, 0x2

    .line 159
    invoke-direct {p1, v0}, Le1/e;-><init>(I)V

    .line 160
    .line 161
    .line 162
    iget-object v0, v2, Le/f;->a:Landroid/view/ContextThemeWrapper;

    .line 163
    .line 164
    const v3, 0x7f100067

    .line 165
    .line 166
    .line 167
    invoke-virtual {v0, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    .line 168
    .line 169
    .line 170
    move-result-object v0

    .line 171
    iput-object v0, v2, Le/f;->i:Ljava/lang/CharSequence;

    .line 172
    .line 173
    iput-object p1, v2, Le/f;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 174
    .line 175
    invoke-virtual {v1}, LI/j;->a()Le/i;

    .line 176
    .line 177
    .line 178
    move-result-object p1

    .line 179
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 180
    .line 181
    .line 182
    :goto_0
    return-void
.end method
