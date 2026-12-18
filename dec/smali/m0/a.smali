.class public final Lm0/a;
.super Landroid/graphics/drawable/Drawable;
.source "SourceFile"

# interfaces
.implements Lz0/h;


# instance fields
.field public final a:Ljava/lang/ref/WeakReference;

.field public final b:LF0/g;

.field public final c:Lz0/i;

.field public final d:Landroid/graphics/Rect;

.field public final e:Lm0/c;

.field public f:F

.field public g:F

.field public final h:I

.field public i:F

.field public j:F

.field public k:F

.field public l:Ljava/lang/ref/WeakReference;

.field public m:Ljava/lang/ref/WeakReference;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 13

    .line 1
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 5
    .line 6
    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lm0/a;->a:Ljava/lang/ref/WeakReference;

    .line 10
    .line 11
    sget-object v1, Lz0/k;->b:[I

    .line 12
    .line 13
    const-string v2, "Theme.MaterialComponents"

    .line 14
    .line 15
    invoke-static {p1, v1, v2}, Lz0/k;->c(Landroid/content/Context;[ILjava/lang/String;)V

    .line 16
    .line 17
    .line 18
    new-instance v1, Landroid/graphics/Rect;

    .line 19
    .line 20
    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v1, p0, Lm0/a;->d:Landroid/graphics/Rect;

    .line 24
    .line 25
    new-instance v1, Lz0/i;

    .line 26
    .line 27
    invoke-direct {v1, p0}, Lz0/i;-><init>(Lz0/h;)V

    .line 28
    .line 29
    .line 30
    iput-object v1, p0, Lm0/a;->c:Lz0/i;

    .line 31
    .line 32
    iget-object v2, v1, Lz0/i;->a:Landroid/text/TextPaint;

    .line 33
    .line 34
    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    .line 35
    .line 36
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 37
    .line 38
    .line 39
    new-instance v3, Lm0/c;

    .line 40
    .line 41
    invoke-direct {v3, p1}, Lm0/c;-><init>(Landroid/content/Context;)V

    .line 42
    .line 43
    .line 44
    iput-object v3, p0, Lm0/a;->e:Lm0/c;

    .line 45
    .line 46
    new-instance v4, LF0/g;

    .line 47
    .line 48
    invoke-virtual {v3}, Lm0/c;->a()Z

    .line 49
    .line 50
    .line 51
    move-result v5

    .line 52
    iget-object v6, v3, Lm0/c;->b:Lm0/b;

    .line 53
    .line 54
    if-eqz v5, :cond_0

    .line 55
    .line 56
    iget-object v5, v6, Lm0/b;->g:Ljava/lang/Integer;

    .line 57
    .line 58
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 59
    .line 60
    .line 61
    move-result v5

    .line 62
    goto :goto_0

    .line 63
    :cond_0
    iget-object v5, v6, Lm0/b;->e:Ljava/lang/Integer;

    .line 64
    .line 65
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 66
    .line 67
    .line 68
    move-result v5

    .line 69
    :goto_0
    invoke-virtual {v3}, Lm0/c;->a()Z

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    if-eqz v3, :cond_1

    .line 74
    .line 75
    iget-object v3, v6, Lm0/b;->h:Ljava/lang/Integer;

    .line 76
    .line 77
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 78
    .line 79
    .line 80
    move-result v3

    .line 81
    goto :goto_1

    .line 82
    :cond_1
    iget-object v3, v6, Lm0/b;->f:Ljava/lang/Integer;

    .line 83
    .line 84
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 85
    .line 86
    .line 87
    move-result v3

    .line 88
    :goto_1
    new-instance v7, LF0/a;

    .line 89
    .line 90
    const/4 v8, 0x0

    .line 91
    int-to-float v9, v8

    .line 92
    invoke-direct {v7, v9}, LF0/a;-><init>(F)V

    .line 93
    .line 94
    .line 95
    invoke-static {p1, v5, v3, v7}, LF0/k;->a(Landroid/content/Context;IILF0/a;)LF0/j;

    .line 96
    .line 97
    .line 98
    move-result-object p1

    .line 99
    new-instance v3, LF0/k;

    .line 100
    .line 101
    invoke-direct {v3, p1}, LF0/k;-><init>(LF0/j;)V

    .line 102
    .line 103
    .line 104
    invoke-direct {v4, v3}, LF0/g;-><init>(LF0/k;)V

    .line 105
    .line 106
    .line 107
    iput-object v4, p0, Lm0/a;->b:LF0/g;

    .line 108
    .line 109
    invoke-virtual {p0}, Lm0/a;->e()V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object p1

    .line 116
    check-cast p1, Landroid/content/Context;

    .line 117
    .line 118
    if-nez p1, :cond_2

    .line 119
    .line 120
    goto :goto_2

    .line 121
    :cond_2
    new-instance v0, LC0/d;

    .line 122
    .line 123
    iget-object v3, v6, Lm0/b;->d:Ljava/lang/Integer;

    .line 124
    .line 125
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 126
    .line 127
    .line 128
    move-result v3

    .line 129
    invoke-direct {v0, p1, v3}, LC0/d;-><init>(Landroid/content/Context;I)V

    .line 130
    .line 131
    .line 132
    iget-object v3, v1, Lz0/i;->f:LC0/d;

    .line 133
    .line 134
    if-ne v3, v0, :cond_3

    .line 135
    .line 136
    goto :goto_2

    .line 137
    :cond_3
    invoke-virtual {v1, v0, p1}, Lz0/i;->b(LC0/d;Landroid/content/Context;)V

    .line 138
    .line 139
    .line 140
    iget-object p1, v6, Lm0/b;->c:Ljava/lang/Integer;

    .line 141
    .line 142
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 143
    .line 144
    .line 145
    move-result p1

    .line 146
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 150
    .line 151
    .line 152
    invoke-virtual {p0}, Lm0/a;->g()V

    .line 153
    .line 154
    .line 155
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 156
    .line 157
    .line 158
    :goto_2
    iget p1, v6, Lm0/b;->k:I

    .line 159
    .line 160
    int-to-double v9, p1

    .line 161
    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    .line 162
    .line 163
    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    .line 164
    .line 165
    .line 166
    sub-double/2addr v9, v11

    .line 167
    const-wide/high16 v11, 0x4024000000000000L    # 10.0

    .line 168
    .line 169
    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->pow(DD)D

    .line 170
    .line 171
    .line 172
    move-result-wide v9

    .line 173
    double-to-int p1, v9

    .line 174
    const/4 v0, 0x1

    .line 175
    sub-int/2addr p1, v0

    .line 176
    iput p1, p0, Lm0/a;->h:I

    .line 177
    .line 178
    iput-boolean v0, v1, Lz0/i;->d:Z

    .line 179
    .line 180
    invoke-virtual {p0}, Lm0/a;->g()V

    .line 181
    .line 182
    .line 183
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 184
    .line 185
    .line 186
    iput-boolean v0, v1, Lz0/i;->d:Z

    .line 187
    .line 188
    invoke-virtual {p0}, Lm0/a;->e()V

    .line 189
    .line 190
    .line 191
    invoke-virtual {p0}, Lm0/a;->g()V

    .line 192
    .line 193
    .line 194
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 195
    .line 196
    .line 197
    invoke-virtual {p0}, Lm0/a;->getAlpha()I

    .line 198
    .line 199
    .line 200
    move-result p1

    .line 201
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 202
    .line 203
    .line 204
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 205
    .line 206
    .line 207
    iget-object p1, v6, Lm0/b;->b:Ljava/lang/Integer;

    .line 208
    .line 209
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 210
    .line 211
    .line 212
    move-result p1

    .line 213
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    .line 214
    .line 215
    .line 216
    move-result-object p1

    .line 217
    iget-object v0, v4, LF0/g;->a:LF0/f;

    .line 218
    .line 219
    iget-object v0, v0, LF0/f;->c:Landroid/content/res/ColorStateList;

    .line 220
    .line 221
    if-eq v0, p1, :cond_4

    .line 222
    .line 223
    invoke-virtual {v4, p1}, LF0/g;->k(Landroid/content/res/ColorStateList;)V

    .line 224
    .line 225
    .line 226
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 227
    .line 228
    .line 229
    :cond_4
    iget-object p1, v6, Lm0/b;->c:Ljava/lang/Integer;

    .line 230
    .line 231
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 232
    .line 233
    .line 234
    move-result p1

    .line 235
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 236
    .line 237
    .line 238
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 239
    .line 240
    .line 241
    iget-object p1, p0, Lm0/a;->l:Ljava/lang/ref/WeakReference;

    .line 242
    .line 243
    if-eqz p1, :cond_6

    .line 244
    .line 245
    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 246
    .line 247
    .line 248
    move-result-object p1

    .line 249
    if-eqz p1, :cond_6

    .line 250
    .line 251
    iget-object p1, p0, Lm0/a;->l:Ljava/lang/ref/WeakReference;

    .line 252
    .line 253
    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 254
    .line 255
    .line 256
    move-result-object p1

    .line 257
    check-cast p1, Landroid/view/View;

    .line 258
    .line 259
    iget-object v0, p0, Lm0/a;->m:Ljava/lang/ref/WeakReference;

    .line 260
    .line 261
    if-eqz v0, :cond_5

    .line 262
    .line 263
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 264
    .line 265
    .line 266
    move-result-object v0

    .line 267
    check-cast v0, Landroid/widget/FrameLayout;

    .line 268
    .line 269
    goto :goto_3

    .line 270
    :cond_5
    const/4 v0, 0x0

    .line 271
    :goto_3
    invoke-virtual {p0, p1, v0}, Lm0/a;->f(Landroid/view/View;Landroid/widget/FrameLayout;)V

    .line 272
    .line 273
    .line 274
    :cond_6
    invoke-virtual {p0}, Lm0/a;->g()V

    .line 275
    .line 276
    .line 277
    iget-object p1, v6, Lm0/b;->q:Ljava/lang/Boolean;

    .line 278
    .line 279
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 280
    .line 281
    .line 282
    move-result p1

    .line 283
    invoke-virtual {p0, p1, v8}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    .line 284
    .line 285
    .line 286
    sget-boolean v0, Lm0/d;->a:Z

    .line 287
    .line 288
    if-eqz v0, :cond_7

    .line 289
    .line 290
    invoke-virtual {p0}, Lm0/a;->c()Landroid/widget/FrameLayout;

    .line 291
    .line 292
    .line 293
    move-result-object v0

    .line 294
    if-eqz v0, :cond_7

    .line 295
    .line 296
    if-nez p1, :cond_7

    .line 297
    .line 298
    invoke-virtual {p0}, Lm0/a;->c()Landroid/widget/FrameLayout;

    .line 299
    .line 300
    .line 301
    move-result-object p1

    .line 302
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 303
    .line 304
    .line 305
    move-result-object p1

    .line 306
    check-cast p1, Landroid/view/ViewGroup;

    .line 307
    .line 308
    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    .line 309
    .line 310
    .line 311
    :cond_7
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final b()Ljava/lang/String;
    .locals 5

    .line 1
    invoke-virtual {p0}, Lm0/a;->d()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget v1, p0, Lm0/a;->h:I

    .line 6
    .line 7
    iget-object v2, p0, Lm0/a;->e:Lm0/c;

    .line 8
    .line 9
    if-gt v0, v1, :cond_0

    .line 10
    .line 11
    iget-object v0, v2, Lm0/c;->b:Lm0/b;

    .line 12
    .line 13
    iget-object v0, v0, Lm0/b;->l:Ljava/util/Locale;

    .line 14
    .line 15
    invoke-static {v0}, Ljava/text/NumberFormat;->getInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-virtual {p0}, Lm0/a;->d()I

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    int-to-long v1, v1

    .line 24
    invoke-virtual {v0, v1, v2}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    return-object v0

    .line 29
    :cond_0
    iget-object v0, p0, Lm0/a;->a:Ljava/lang/ref/WeakReference;

    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    check-cast v0, Landroid/content/Context;

    .line 36
    .line 37
    if-nez v0, :cond_1

    .line 38
    .line 39
    const-string v0, ""

    .line 40
    .line 41
    return-object v0

    .line 42
    :cond_1
    iget-object v2, v2, Lm0/c;->b:Lm0/b;

    .line 43
    .line 44
    iget-object v2, v2, Lm0/b;->l:Ljava/util/Locale;

    .line 45
    .line 46
    const v3, 0x7f1000a4

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    const/4 v3, 0x2

    .line 58
    new-array v3, v3, [Ljava/lang/Object;

    .line 59
    .line 60
    const/4 v4, 0x0

    .line 61
    aput-object v1, v3, v4

    .line 62
    .line 63
    const-string v1, "+"

    .line 64
    .line 65
    const/4 v4, 0x1

    .line 66
    aput-object v1, v3, v4

    .line 67
    .line 68
    invoke-static {v2, v0, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    return-object v0
.end method

.method public final c()Landroid/widget/FrameLayout;
    .locals 1

    .line 1
    iget-object v0, p0, Lm0/a;->m:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Landroid/widget/FrameLayout;

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 v0, 0x0

    .line 13
    :goto_0
    return-object v0
.end method

.method public final d()I
    .locals 2

    .line 1
    iget-object v0, p0, Lm0/a;->e:Lm0/c;

    .line 2
    .line 3
    invoke-virtual {v0}, Lm0/c;->a()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    iget-object v0, v0, Lm0/c;->b:Lm0/b;

    .line 10
    .line 11
    iget v0, v0, Lm0/b;->j:I

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 v0, 0x0

    .line 15
    :goto_0
    return v0
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 1
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    invoke-virtual {p0}, Lm0/a;->getAlpha()I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_1

    .line 16
    .line 17
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-nez v0, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    iget-object v0, p0, Lm0/a;->b:LF0/g;

    .line 25
    .line 26
    invoke-virtual {v0, p1}, LF0/g;->draw(Landroid/graphics/Canvas;)V

    .line 27
    .line 28
    .line 29
    iget-object v0, p0, Lm0/a;->e:Lm0/c;

    .line 30
    .line 31
    invoke-virtual {v0}, Lm0/c;->a()Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-eqz v0, :cond_1

    .line 36
    .line 37
    new-instance v0, Landroid/graphics/Rect;

    .line 38
    .line 39
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0}, Lm0/a;->b()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    iget-object v2, p0, Lm0/a;->c:Lz0/i;

    .line 47
    .line 48
    iget-object v3, v2, Lz0/i;->a:Landroid/text/TextPaint;

    .line 49
    .line 50
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 51
    .line 52
    .line 53
    move-result v4

    .line 54
    const/4 v5, 0x0

    .line 55
    invoke-virtual {v3, v1, v5, v4, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 56
    .line 57
    .line 58
    iget v3, p0, Lm0/a;->f:F

    .line 59
    .line 60
    iget v4, p0, Lm0/a;->g:F

    .line 61
    .line 62
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    div-int/lit8 v0, v0, 0x2

    .line 67
    .line 68
    int-to-float v0, v0

    .line 69
    add-float/2addr v4, v0

    .line 70
    iget-object v0, v2, Lz0/i;->a:Landroid/text/TextPaint;

    .line 71
    .line 72
    invoke-virtual {p1, v1, v3, v4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 73
    .line 74
    .line 75
    :cond_1
    :goto_0
    return-void
.end method

.method public final e()V
    .locals 5

    .line 1
    iget-object v0, p0, Lm0/a;->a:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Landroid/content/Context;

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    iget-object v1, p0, Lm0/a;->e:Lm0/c;

    .line 13
    .line 14
    invoke-virtual {v1}, Lm0/c;->a()Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    iget-object v3, v1, Lm0/c;->b:Lm0/b;

    .line 19
    .line 20
    if-eqz v2, :cond_1

    .line 21
    .line 22
    iget-object v2, v3, Lm0/b;->g:Ljava/lang/Integer;

    .line 23
    .line 24
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 25
    .line 26
    .line 27
    move-result v2

    .line 28
    goto :goto_0

    .line 29
    :cond_1
    iget-object v2, v3, Lm0/b;->e:Ljava/lang/Integer;

    .line 30
    .line 31
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    :goto_0
    invoke-virtual {v1}, Lm0/c;->a()Z

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    if-eqz v1, :cond_2

    .line 40
    .line 41
    iget-object v1, v3, Lm0/b;->h:Ljava/lang/Integer;

    .line 42
    .line 43
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 44
    .line 45
    .line 46
    move-result v1

    .line 47
    goto :goto_1

    .line 48
    :cond_2
    iget-object v1, v3, Lm0/b;->f:Ljava/lang/Integer;

    .line 49
    .line 50
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    :goto_1
    new-instance v3, LF0/a;

    .line 55
    .line 56
    const/4 v4, 0x0

    .line 57
    int-to-float v4, v4

    .line 58
    invoke-direct {v3, v4}, LF0/a;-><init>(F)V

    .line 59
    .line 60
    .line 61
    invoke-static {v0, v2, v1, v3}, LF0/k;->a(Landroid/content/Context;IILF0/a;)LF0/j;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    new-instance v1, LF0/k;

    .line 66
    .line 67
    invoke-direct {v1, v0}, LF0/k;-><init>(LF0/j;)V

    .line 68
    .line 69
    .line 70
    iget-object v0, p0, Lm0/a;->b:LF0/g;

    .line 71
    .line 72
    invoke-virtual {v0, v1}, LF0/g;->setShapeAppearanceModel(LF0/k;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 76
    .line 77
    .line 78
    return-void
.end method

.method public final f(Landroid/view/View;Landroid/widget/FrameLayout;)V
    .locals 6

    .line 1
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    iput-object v0, p0, Lm0/a;->l:Ljava/lang/ref/WeakReference;

    .line 7
    .line 8
    sget-boolean v0, Lm0/d;->a:Z

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    if-eqz v0, :cond_2

    .line 12
    .line 13
    if-nez p2, :cond_2

    .line 14
    .line 15
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 16
    .line 17
    .line 18
    move-result-object p2

    .line 19
    check-cast p2, Landroid/view/ViewGroup;

    .line 20
    .line 21
    const v2, 0x7f090127

    .line 22
    .line 23
    .line 24
    if-eqz p2, :cond_0

    .line 25
    .line 26
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-eq v3, v2, :cond_3

    .line 31
    .line 32
    :cond_0
    iget-object v3, p0, Lm0/a;->m:Ljava/lang/ref/WeakReference;

    .line 33
    .line 34
    if-eqz v3, :cond_1

    .line 35
    .line 36
    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v3

    .line 40
    if-ne v3, p2, :cond_1

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    check-cast v3, Landroid/view/ViewGroup;

    .line 48
    .line 49
    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 53
    .line 54
    .line 55
    new-instance v3, Landroid/widget/FrameLayout;

    .line 56
    .line 57
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    invoke-direct {v3, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v3, v2}, Landroid/view/View;->setId(I)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 74
    .line 75
    .line 76
    move-result-object v2

    .line 77
    invoke-virtual {v3, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    .line 81
    .line 82
    .line 83
    move-result v2

    .line 84
    invoke-virtual {v3, v2}, Landroid/view/View;->setMinimumWidth(I)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    invoke-virtual {v3, v2}, Landroid/view/View;->setMinimumHeight(I)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    .line 95
    .line 96
    .line 97
    move-result v2

    .line 98
    invoke-virtual {p2, v2}, Landroid/view/ViewGroup;->removeViewAt(I)V

    .line 99
    .line 100
    .line 101
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 102
    .line 103
    const/4 v5, -0x1

    .line 104
    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {p1, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v3, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {p2, v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 114
    .line 115
    .line 116
    new-instance p2, Ljava/lang/ref/WeakReference;

    .line 117
    .line 118
    invoke-direct {p2, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 119
    .line 120
    .line 121
    iput-object p2, p0, Lm0/a;->m:Ljava/lang/ref/WeakReference;

    .line 122
    .line 123
    new-instance p2, LI/n;

    .line 124
    .line 125
    const/4 v2, 0x4

    .line 126
    invoke-direct {p2, p0, p1, v3, v2}, LI/n;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v3, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 130
    .line 131
    .line 132
    goto :goto_0

    .line 133
    :cond_2
    new-instance v2, Ljava/lang/ref/WeakReference;

    .line 134
    .line 135
    invoke-direct {v2, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 136
    .line 137
    .line 138
    iput-object v2, p0, Lm0/a;->m:Ljava/lang/ref/WeakReference;

    .line 139
    .line 140
    :cond_3
    :goto_0
    if-nez v0, :cond_4

    .line 141
    .line 142
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 143
    .line 144
    .line 145
    move-result-object p1

    .line 146
    check-cast p1, Landroid/view/ViewGroup;

    .line 147
    .line 148
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 152
    .line 153
    .line 154
    :cond_4
    invoke-virtual {p0}, Lm0/a;->g()V

    .line 155
    .line 156
    .line 157
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 158
    .line 159
    .line 160
    return-void
.end method

.method public final g()V
    .locals 12

    .line 1
    iget-object v0, p0, Lm0/a;->a:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Landroid/content/Context;

    .line 8
    .line 9
    iget-object v1, p0, Lm0/a;->l:Ljava/lang/ref/WeakReference;

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    check-cast v1, Landroid/view/View;

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    move-object v1, v2

    .line 22
    :goto_0
    if-eqz v0, :cond_15

    .line 23
    .line 24
    if-nez v1, :cond_1

    .line 25
    .line 26
    goto/16 :goto_e

    .line 27
    .line 28
    :cond_1
    new-instance v0, Landroid/graphics/Rect;

    .line 29
    .line 30
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 31
    .line 32
    .line 33
    iget-object v3, p0, Lm0/a;->d:Landroid/graphics/Rect;

    .line 34
    .line 35
    invoke-virtual {v0, v3}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 36
    .line 37
    .line 38
    new-instance v4, Landroid/graphics/Rect;

    .line 39
    .line 40
    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1, v4}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 44
    .line 45
    .line 46
    iget-object v5, p0, Lm0/a;->m:Ljava/lang/ref/WeakReference;

    .line 47
    .line 48
    if-eqz v5, :cond_2

    .line 49
    .line 50
    invoke-virtual {v5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    check-cast v2, Landroid/view/ViewGroup;

    .line 55
    .line 56
    :cond_2
    if-nez v2, :cond_3

    .line 57
    .line 58
    sget-boolean v5, Lm0/d;->a:Z

    .line 59
    .line 60
    if-eqz v5, :cond_5

    .line 61
    .line 62
    :cond_3
    if-nez v2, :cond_4

    .line 63
    .line 64
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 65
    .line 66
    .line 67
    move-result-object v2

    .line 68
    check-cast v2, Landroid/view/ViewGroup;

    .line 69
    .line 70
    :cond_4
    invoke-virtual {v2, v1, v4}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 71
    .line 72
    .line 73
    :cond_5
    iget-object v2, p0, Lm0/a;->e:Lm0/c;

    .line 74
    .line 75
    invoke-virtual {v2}, Lm0/c;->a()Z

    .line 76
    .line 77
    .line 78
    move-result v5

    .line 79
    if-nez v5, :cond_6

    .line 80
    .line 81
    iget v5, v2, Lm0/c;->c:F

    .line 82
    .line 83
    goto :goto_1

    .line 84
    :cond_6
    iget v5, v2, Lm0/c;->d:F

    .line 85
    .line 86
    :goto_1
    iput v5, p0, Lm0/a;->i:F

    .line 87
    .line 88
    const/high16 v6, -0x40800000    # -1.0f

    .line 89
    .line 90
    const/high16 v7, 0x40000000    # 2.0f

    .line 91
    .line 92
    cmpl-float v8, v5, v6

    .line 93
    .line 94
    if-eqz v8, :cond_7

    .line 95
    .line 96
    iput v5, p0, Lm0/a;->k:F

    .line 97
    .line 98
    iput v5, p0, Lm0/a;->j:F

    .line 99
    .line 100
    goto :goto_6

    .line 101
    :cond_7
    invoke-virtual {v2}, Lm0/c;->a()Z

    .line 102
    .line 103
    .line 104
    move-result v5

    .line 105
    if-nez v5, :cond_8

    .line 106
    .line 107
    iget v5, v2, Lm0/c;->f:F

    .line 108
    .line 109
    :goto_2
    div-float/2addr v5, v7

    .line 110
    goto :goto_3

    .line 111
    :cond_8
    iget v5, v2, Lm0/c;->h:F

    .line 112
    .line 113
    goto :goto_2

    .line 114
    :goto_3
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    .line 115
    .line 116
    .line 117
    move-result v5

    .line 118
    int-to-float v5, v5

    .line 119
    iput v5, p0, Lm0/a;->k:F

    .line 120
    .line 121
    invoke-virtual {v2}, Lm0/c;->a()Z

    .line 122
    .line 123
    .line 124
    move-result v5

    .line 125
    if-nez v5, :cond_9

    .line 126
    .line 127
    iget v5, v2, Lm0/c;->e:F

    .line 128
    .line 129
    :goto_4
    div-float/2addr v5, v7

    .line 130
    goto :goto_5

    .line 131
    :cond_9
    iget v5, v2, Lm0/c;->g:F

    .line 132
    .line 133
    goto :goto_4

    .line 134
    :goto_5
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    .line 135
    .line 136
    .line 137
    move-result v5

    .line 138
    int-to-float v5, v5

    .line 139
    iput v5, p0, Lm0/a;->j:F

    .line 140
    .line 141
    :goto_6
    invoke-virtual {p0}, Lm0/a;->d()I

    .line 142
    .line 143
    .line 144
    move-result v5

    .line 145
    const/16 v8, 0x9

    .line 146
    .line 147
    if-le v5, v8, :cond_a

    .line 148
    .line 149
    invoke-virtual {p0}, Lm0/a;->b()Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v5

    .line 153
    iget v8, p0, Lm0/a;->j:F

    .line 154
    .line 155
    iget-object v9, p0, Lm0/a;->c:Lz0/i;

    .line 156
    .line 157
    invoke-virtual {v9, v5}, Lz0/i;->a(Ljava/lang/String;)F

    .line 158
    .line 159
    .line 160
    move-result v5

    .line 161
    div-float/2addr v5, v7

    .line 162
    iget v7, v2, Lm0/c;->i:F

    .line 163
    .line 164
    add-float/2addr v5, v7

    .line 165
    invoke-static {v8, v5}, Ljava/lang/Math;->max(FF)F

    .line 166
    .line 167
    .line 168
    move-result v5

    .line 169
    iput v5, p0, Lm0/a;->j:F

    .line 170
    .line 171
    :cond_a
    invoke-virtual {v2}, Lm0/c;->a()Z

    .line 172
    .line 173
    .line 174
    move-result v5

    .line 175
    iget-object v7, v2, Lm0/c;->b:Lm0/b;

    .line 176
    .line 177
    if-eqz v5, :cond_b

    .line 178
    .line 179
    iget-object v5, v7, Lm0/b;->u:Ljava/lang/Integer;

    .line 180
    .line 181
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 182
    .line 183
    .line 184
    move-result v5

    .line 185
    goto :goto_7

    .line 186
    :cond_b
    iget-object v5, v7, Lm0/b;->s:Ljava/lang/Integer;

    .line 187
    .line 188
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 189
    .line 190
    .line 191
    move-result v5

    .line 192
    :goto_7
    iget v8, v2, Lm0/c;->l:I

    .line 193
    .line 194
    if-nez v8, :cond_c

    .line 195
    .line 196
    iget v9, p0, Lm0/a;->k:F

    .line 197
    .line 198
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    .line 199
    .line 200
    .line 201
    move-result v9

    .line 202
    sub-int/2addr v5, v9

    .line 203
    :cond_c
    iget-object v9, v7, Lm0/b;->w:Ljava/lang/Integer;

    .line 204
    .line 205
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    .line 206
    .line 207
    .line 208
    move-result v9

    .line 209
    add-int/2addr v9, v5

    .line 210
    iget-object v5, v7, Lm0/b;->p:Ljava/lang/Integer;

    .line 211
    .line 212
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 213
    .line 214
    .line 215
    move-result v5

    .line 216
    const v10, 0x800053

    .line 217
    .line 218
    .line 219
    if-eq v5, v10, :cond_d

    .line 220
    .line 221
    const v11, 0x800055

    .line 222
    .line 223
    .line 224
    if-eq v5, v11, :cond_d

    .line 225
    .line 226
    iget v5, v4, Landroid/graphics/Rect;->top:I

    .line 227
    .line 228
    add-int/2addr v5, v9

    .line 229
    int-to-float v5, v5

    .line 230
    iput v5, p0, Lm0/a;->g:F

    .line 231
    .line 232
    goto :goto_8

    .line 233
    :cond_d
    iget v5, v4, Landroid/graphics/Rect;->bottom:I

    .line 234
    .line 235
    sub-int/2addr v5, v9

    .line 236
    int-to-float v5, v5

    .line 237
    iput v5, p0, Lm0/a;->g:F

    .line 238
    .line 239
    :goto_8
    invoke-virtual {v2}, Lm0/c;->a()Z

    .line 240
    .line 241
    .line 242
    move-result v5

    .line 243
    if-eqz v5, :cond_e

    .line 244
    .line 245
    iget-object v5, v7, Lm0/b;->t:Ljava/lang/Integer;

    .line 246
    .line 247
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 248
    .line 249
    .line 250
    move-result v5

    .line 251
    goto :goto_9

    .line 252
    :cond_e
    iget-object v5, v7, Lm0/b;->r:Ljava/lang/Integer;

    .line 253
    .line 254
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 255
    .line 256
    .line 257
    move-result v5

    .line 258
    :goto_9
    const/4 v9, 0x1

    .line 259
    if-ne v8, v9, :cond_10

    .line 260
    .line 261
    invoke-virtual {v2}, Lm0/c;->a()Z

    .line 262
    .line 263
    .line 264
    move-result v8

    .line 265
    if-eqz v8, :cond_f

    .line 266
    .line 267
    iget v2, v2, Lm0/c;->k:I

    .line 268
    .line 269
    goto :goto_a

    .line 270
    :cond_f
    iget v2, v2, Lm0/c;->j:I

    .line 271
    .line 272
    :goto_a
    add-int/2addr v5, v2

    .line 273
    :cond_10
    iget-object v2, v7, Lm0/b;->v:Ljava/lang/Integer;

    .line 274
    .line 275
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 276
    .line 277
    .line 278
    move-result v2

    .line 279
    add-int/2addr v2, v5

    .line 280
    iget-object v5, v7, Lm0/b;->p:Ljava/lang/Integer;

    .line 281
    .line 282
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 283
    .line 284
    .line 285
    move-result v5

    .line 286
    const v7, 0x800033

    .line 287
    .line 288
    .line 289
    if-eq v5, v7, :cond_12

    .line 290
    .line 291
    if-eq v5, v10, :cond_12

    .line 292
    .line 293
    invoke-static {v1}, LL/Z;->l(Landroid/view/View;)I

    .line 294
    .line 295
    .line 296
    move-result v1

    .line 297
    if-nez v1, :cond_11

    .line 298
    .line 299
    iget v1, v4, Landroid/graphics/Rect;->right:I

    .line 300
    .line 301
    int-to-float v1, v1

    .line 302
    iget v4, p0, Lm0/a;->j:F

    .line 303
    .line 304
    add-float/2addr v1, v4

    .line 305
    int-to-float v2, v2

    .line 306
    sub-float/2addr v1, v2

    .line 307
    goto :goto_b

    .line 308
    :cond_11
    iget v1, v4, Landroid/graphics/Rect;->left:I

    .line 309
    .line 310
    int-to-float v1, v1

    .line 311
    iget v4, p0, Lm0/a;->j:F

    .line 312
    .line 313
    sub-float/2addr v1, v4

    .line 314
    int-to-float v2, v2

    .line 315
    add-float/2addr v1, v2

    .line 316
    :goto_b
    iput v1, p0, Lm0/a;->f:F

    .line 317
    .line 318
    goto :goto_d

    .line 319
    :cond_12
    invoke-static {v1}, LL/Z;->l(Landroid/view/View;)I

    .line 320
    .line 321
    .line 322
    move-result v1

    .line 323
    if-nez v1, :cond_13

    .line 324
    .line 325
    iget v1, v4, Landroid/graphics/Rect;->left:I

    .line 326
    .line 327
    int-to-float v1, v1

    .line 328
    iget v4, p0, Lm0/a;->j:F

    .line 329
    .line 330
    sub-float/2addr v1, v4

    .line 331
    int-to-float v2, v2

    .line 332
    add-float/2addr v1, v2

    .line 333
    goto :goto_c

    .line 334
    :cond_13
    iget v1, v4, Landroid/graphics/Rect;->right:I

    .line 335
    .line 336
    int-to-float v1, v1

    .line 337
    iget v4, p0, Lm0/a;->j:F

    .line 338
    .line 339
    add-float/2addr v1, v4

    .line 340
    int-to-float v2, v2

    .line 341
    sub-float/2addr v1, v2

    .line 342
    :goto_c
    iput v1, p0, Lm0/a;->f:F

    .line 343
    .line 344
    :goto_d
    iget v1, p0, Lm0/a;->f:F

    .line 345
    .line 346
    iget v2, p0, Lm0/a;->g:F

    .line 347
    .line 348
    iget v4, p0, Lm0/a;->j:F

    .line 349
    .line 350
    iget v5, p0, Lm0/a;->k:F

    .line 351
    .line 352
    sget-boolean v7, Lm0/d;->a:Z

    .line 353
    .line 354
    sub-float v7, v1, v4

    .line 355
    .line 356
    float-to-int v7, v7

    .line 357
    sub-float v8, v2, v5

    .line 358
    .line 359
    float-to-int v8, v8

    .line 360
    add-float/2addr v1, v4

    .line 361
    float-to-int v1, v1

    .line 362
    add-float/2addr v2, v5

    .line 363
    float-to-int v2, v2

    .line 364
    invoke-virtual {v3, v7, v8, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 365
    .line 366
    .line 367
    iget v1, p0, Lm0/a;->i:F

    .line 368
    .line 369
    iget-object v2, p0, Lm0/a;->b:LF0/g;

    .line 370
    .line 371
    cmpl-float v4, v1, v6

    .line 372
    .line 373
    if-eqz v4, :cond_14

    .line 374
    .line 375
    iget-object v4, v2, LF0/g;->a:LF0/f;

    .line 376
    .line 377
    iget-object v4, v4, LF0/f;->a:LF0/k;

    .line 378
    .line 379
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 380
    .line 381
    .line 382
    new-instance v5, LF0/j;

    .line 383
    .line 384
    invoke-direct {v5, v4}, LF0/j;-><init>(LF0/k;)V

    .line 385
    .line 386
    .line 387
    new-instance v4, LF0/a;

    .line 388
    .line 389
    invoke-direct {v4, v1}, LF0/a;-><init>(F)V

    .line 390
    .line 391
    .line 392
    iput-object v4, v5, LF0/j;->e:LF0/c;

    .line 393
    .line 394
    new-instance v4, LF0/a;

    .line 395
    .line 396
    invoke-direct {v4, v1}, LF0/a;-><init>(F)V

    .line 397
    .line 398
    .line 399
    iput-object v4, v5, LF0/j;->f:LF0/c;

    .line 400
    .line 401
    new-instance v4, LF0/a;

    .line 402
    .line 403
    invoke-direct {v4, v1}, LF0/a;-><init>(F)V

    .line 404
    .line 405
    .line 406
    iput-object v4, v5, LF0/j;->g:LF0/c;

    .line 407
    .line 408
    new-instance v4, LF0/a;

    .line 409
    .line 410
    invoke-direct {v4, v1}, LF0/a;-><init>(F)V

    .line 411
    .line 412
    .line 413
    iput-object v4, v5, LF0/j;->h:LF0/c;

    .line 414
    .line 415
    new-instance v1, LF0/k;

    .line 416
    .line 417
    invoke-direct {v1, v5}, LF0/k;-><init>(LF0/j;)V

    .line 418
    .line 419
    .line 420
    invoke-virtual {v2, v1}, LF0/g;->setShapeAppearanceModel(LF0/k;)V

    .line 421
    .line 422
    .line 423
    :cond_14
    invoke-virtual {v0, v3}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    .line 424
    .line 425
    .line 426
    move-result v0

    .line 427
    if-nez v0, :cond_15

    .line 428
    .line 429
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 430
    .line 431
    .line 432
    :cond_15
    :goto_e
    return-void
.end method

.method public final getAlpha()I
    .locals 1

    .line 1
    iget-object v0, p0, Lm0/a;->e:Lm0/c;

    .line 2
    .line 3
    iget-object v0, v0, Lm0/c;->b:Lm0/b;

    .line 4
    .line 5
    iget v0, v0, Lm0/b;->i:I

    .line 6
    .line 7
    return v0
.end method

.method public final getIntrinsicHeight()I
    .locals 1

    .line 1
    iget-object v0, p0, Lm0/a;->d:Landroid/graphics/Rect;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final getIntrinsicWidth()I
    .locals 1

    .line 1
    iget-object v0, p0, Lm0/a;->d:Landroid/graphics/Rect;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final getOpacity()I
    .locals 1

    .line 1
    const/4 v0, -0x3

    .line 2
    return v0
.end method

.method public final isStateful()Z
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    return v0
.end method

.method public final onStateChange([I)Z
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onStateChange([I)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    return p1
.end method

.method public final setAlpha(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lm0/a;->e:Lm0/c;

    .line 2
    .line 3
    iget-object v1, v0, Lm0/c;->a:Lm0/b;

    .line 4
    .line 5
    iput p1, v1, Lm0/b;->i:I

    .line 6
    .line 7
    iget-object v0, v0, Lm0/c;->b:Lm0/b;

    .line 8
    .line 9
    iput p1, v0, Lm0/b;->i:I

    .line 10
    .line 11
    iget-object p1, p0, Lm0/a;->c:Lz0/i;

    .line 12
    .line 13
    iget-object p1, p1, Lz0/i;->a:Landroid/text/TextPaint;

    .line 14
    .line 15
    invoke-virtual {p0}, Lm0/a;->getAlpha()I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 1
    return-void
.end method
