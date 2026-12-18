.class public final LL/n0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final a:LL/f;

.field public b:LL/G0;


# direct methods
.method public constructor <init>(Landroid/view/View;LL/f;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, LL/n0;->a:LL/f;

    .line 5
    .line 6
    invoke-static {p1}, LL/Z;->r(Landroid/view/View;)LL/G0;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    if-eqz p1, :cond_3

    .line 11
    .line 12
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 13
    .line 14
    const/16 v0, 0x1e

    .line 15
    .line 16
    if-lt p2, v0, :cond_0

    .line 17
    .line 18
    new-instance p2, LL/x0;

    .line 19
    .line 20
    invoke-direct {p2, p1}, LL/x0;-><init>(LL/G0;)V

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/16 v0, 0x1d

    .line 25
    .line 26
    if-lt p2, v0, :cond_1

    .line 27
    .line 28
    new-instance p2, LL/w0;

    .line 29
    .line 30
    invoke-direct {p2, p1}, LL/w0;-><init>(LL/G0;)V

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    const/16 v0, 0x14

    .line 35
    .line 36
    if-lt p2, v0, :cond_2

    .line 37
    .line 38
    new-instance p2, LL/v0;

    .line 39
    .line 40
    invoke-direct {p2, p1}, LL/v0;-><init>(LL/G0;)V

    .line 41
    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_2
    new-instance p2, LL/y0;

    .line 45
    .line 46
    invoke-direct {p2, p1}, LL/y0;-><init>(LL/G0;)V

    .line 47
    .line 48
    .line 49
    :goto_0
    invoke-virtual {p2}, LL/y0;->b()LL/G0;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    goto :goto_1

    .line 54
    :cond_3
    const/4 p1, 0x0

    .line 55
    :goto_1
    iput-object p1, p0, LL/n0;->b:LL/G0;

    .line 56
    .line 57
    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v7, p1

    .line 4
    .line 5
    move-object/from16 v8, p2

    .line 6
    .line 7
    const/4 v9, 0x1

    .line 8
    invoke-static/range {p1 .. p1}, LA/g;->x(Landroid/view/View;)Z

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    if-nez v1, :cond_0

    .line 13
    .line 14
    invoke-static/range {p1 .. p2}, LL/G0;->h(Landroid/view/View;Landroid/view/WindowInsets;)LL/G0;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    iput-object v1, v0, LL/n0;->b:LL/G0;

    .line 19
    .line 20
    invoke-static/range {p1 .. p2}, LL/o0;->i(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    return-object v1

    .line 25
    :cond_0
    invoke-static/range {p1 .. p2}, LL/G0;->h(Landroid/view/View;Landroid/view/WindowInsets;)LL/G0;

    .line 26
    .line 27
    .line 28
    move-result-object v10

    .line 29
    iget-object v1, v0, LL/n0;->b:LL/G0;

    .line 30
    .line 31
    if-nez v1, :cond_1

    .line 32
    .line 33
    invoke-static/range {p1 .. p1}, LL/Z;->r(Landroid/view/View;)LL/G0;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    iput-object v1, v0, LL/n0;->b:LL/G0;

    .line 38
    .line 39
    :cond_1
    iget-object v1, v0, LL/n0;->b:LL/G0;

    .line 40
    .line 41
    if-nez v1, :cond_2

    .line 42
    .line 43
    iput-object v10, v0, LL/n0;->b:LL/G0;

    .line 44
    .line 45
    invoke-static/range {p1 .. p2}, LL/o0;->i(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    return-object v1

    .line 50
    :cond_2
    invoke-static/range {p1 .. p1}, LL/o0;->j(Landroid/view/View;)LL/f;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    if-eqz v1, :cond_4

    .line 55
    .line 56
    iget-object v1, v1, LL/f;->b:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast v1, Landroid/view/WindowInsets;

    .line 59
    .line 60
    if-eq v1, v8, :cond_3

    .line 61
    .line 62
    if-eqz v1, :cond_4

    .line 63
    .line 64
    invoke-virtual {v1, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    move-result v1

    .line 68
    if-eqz v1, :cond_4

    .line 69
    .line 70
    :cond_3
    invoke-static/range {p1 .. p2}, LL/o0;->i(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    return-object v1

    .line 75
    :cond_4
    iget-object v1, v0, LL/n0;->b:LL/G0;

    .line 76
    .line 77
    const/4 v3, 0x1

    .line 78
    const/4 v5, 0x0

    .line 79
    :goto_0
    iget-object v4, v10, LL/G0;->a:LL/E0;

    .line 80
    .line 81
    const/16 v6, 0x100

    .line 82
    .line 83
    if-gt v3, v6, :cond_6

    .line 84
    .line 85
    invoke-virtual {v4, v3}, LL/E0;->f(I)LD/c;

    .line 86
    .line 87
    .line 88
    move-result-object v4

    .line 89
    iget-object v6, v1, LL/G0;->a:LL/E0;

    .line 90
    .line 91
    invoke-virtual {v6, v3}, LL/E0;->f(I)LD/c;

    .line 92
    .line 93
    .line 94
    move-result-object v6

    .line 95
    invoke-virtual {v4, v6}, LD/c;->equals(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result v4

    .line 99
    if-nez v4, :cond_5

    .line 100
    .line 101
    or-int/2addr v5, v3

    .line 102
    :cond_5
    shl-int/2addr v3, v9

    .line 103
    goto :goto_0

    .line 104
    :cond_6
    if-nez v5, :cond_7

    .line 105
    .line 106
    invoke-static/range {p1 .. p2}, LL/o0;->i(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 107
    .line 108
    .line 109
    move-result-object v1

    .line 110
    return-object v1

    .line 111
    :cond_7
    iget-object v6, v0, LL/n0;->b:LL/G0;

    .line 112
    .line 113
    new-instance v11, LL/t0;

    .line 114
    .line 115
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    .line 116
    .line 117
    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 118
    .line 119
    .line 120
    const-wide/16 v12, 0xa0

    .line 121
    .line 122
    invoke-direct {v11, v5, v1, v12, v13}, LL/t0;-><init>(ILandroid/view/animation/DecelerateInterpolator;J)V

    .line 123
    .line 124
    .line 125
    iget-object v1, v11, LL/t0;->a:LL/s0;

    .line 126
    .line 127
    const/4 v3, 0x0

    .line 128
    invoke-virtual {v1, v3}, LL/s0;->d(F)V

    .line 129
    .line 130
    .line 131
    const/4 v1, 0x2

    .line 132
    new-array v1, v1, [F

    .line 133
    .line 134
    fill-array-data v1, :array_0

    .line 135
    .line 136
    .line 137
    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    .line 138
    .line 139
    .line 140
    move-result-object v1

    .line 141
    iget-object v3, v11, LL/t0;->a:LL/s0;

    .line 142
    .line 143
    invoke-virtual {v3}, LL/s0;->a()J

    .line 144
    .line 145
    .line 146
    move-result-wide v12

    .line 147
    invoke-virtual {v1, v12, v13}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 148
    .line 149
    .line 150
    move-result-object v12

    .line 151
    invoke-virtual {v4, v5}, LL/E0;->f(I)LD/c;

    .line 152
    .line 153
    .line 154
    move-result-object v1

    .line 155
    iget-object v3, v6, LL/G0;->a:LL/E0;

    .line 156
    .line 157
    invoke-virtual {v3, v5}, LL/E0;->f(I)LD/c;

    .line 158
    .line 159
    .line 160
    move-result-object v3

    .line 161
    iget v4, v1, LD/c;->a:I

    .line 162
    .line 163
    iget v13, v3, LD/c;->a:I

    .line 164
    .line 165
    invoke-static {v4, v13}, Ljava/lang/Math;->min(II)I

    .line 166
    .line 167
    .line 168
    move-result v4

    .line 169
    iget v13, v1, LD/c;->b:I

    .line 170
    .line 171
    iget v14, v3, LD/c;->b:I

    .line 172
    .line 173
    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    .line 174
    .line 175
    .line 176
    move-result v15

    .line 177
    iget v9, v1, LD/c;->c:I

    .line 178
    .line 179
    iget v2, v3, LD/c;->c:I

    .line 180
    .line 181
    invoke-static {v9, v2}, Ljava/lang/Math;->min(II)I

    .line 182
    .line 183
    .line 184
    move-result v0

    .line 185
    move-object/from16 v16, v12

    .line 186
    .line 187
    iget v12, v1, LD/c;->d:I

    .line 188
    .line 189
    move/from16 v17, v5

    .line 190
    .line 191
    iget v5, v3, LD/c;->d:I

    .line 192
    .line 193
    move-object/from16 v18, v6

    .line 194
    .line 195
    invoke-static {v12, v5}, Ljava/lang/Math;->min(II)I

    .line 196
    .line 197
    .line 198
    move-result v6

    .line 199
    invoke-static {v4, v15, v0, v6}, LD/c;->b(IIII)LD/c;

    .line 200
    .line 201
    .line 202
    move-result-object v0

    .line 203
    iget v1, v1, LD/c;->a:I

    .line 204
    .line 205
    iget v3, v3, LD/c;->a:I

    .line 206
    .line 207
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    .line 208
    .line 209
    .line 210
    move-result v1

    .line 211
    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    .line 212
    .line 213
    .line 214
    move-result v3

    .line 215
    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    .line 216
    .line 217
    .line 218
    move-result v2

    .line 219
    invoke-static {v12, v5}, Ljava/lang/Math;->max(II)I

    .line 220
    .line 221
    .line 222
    move-result v4

    .line 223
    invoke-static {v1, v3, v2, v4}, LD/c;->b(IIII)LD/c;

    .line 224
    .line 225
    .line 226
    move-result-object v1

    .line 227
    new-instance v9, LC/i;

    .line 228
    .line 229
    const/4 v2, 0x3

    .line 230
    invoke-direct {v9, v0, v2, v1}, LC/i;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 231
    .line 232
    .line 233
    const/4 v0, 0x0

    .line 234
    invoke-static {v7, v8, v0}, LL/o0;->f(Landroid/view/View;Landroid/view/WindowInsets;Z)V

    .line 235
    .line 236
    .line 237
    new-instance v0, LL/m0;

    .line 238
    .line 239
    move-object v1, v0

    .line 240
    move-object v2, v11

    .line 241
    move-object v3, v10

    .line 242
    move-object/from16 v4, v18

    .line 243
    .line 244
    move/from16 v5, v17

    .line 245
    .line 246
    move-object/from16 v6, p1

    .line 247
    .line 248
    invoke-direct/range {v1 .. v6}, LL/m0;-><init>(LL/t0;LL/G0;LL/G0;ILandroid/view/View;)V

    .line 249
    .line 250
    .line 251
    move-object/from16 v1, v16

    .line 252
    .line 253
    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 254
    .line 255
    .line 256
    new-instance v0, LL/e0;

    .line 257
    .line 258
    const/4 v2, 0x1

    .line 259
    invoke-direct {v0, v11, v7, v2}, LL/e0;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    .line 260
    .line 261
    .line 262
    invoke-virtual {v1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 263
    .line 264
    .line 265
    new-instance v0, LI/n;

    .line 266
    .line 267
    invoke-direct {v0, v7, v11, v9, v1}, LI/n;-><init>(Landroid/view/View;LL/t0;LC/i;Landroid/animation/ValueAnimator;)V

    .line 268
    .line 269
    .line 270
    invoke-static {v7, v0}, LL/x;->a(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 271
    .line 272
    .line 273
    move-object/from16 v0, p0

    .line 274
    .line 275
    iput-object v10, v0, LL/n0;->b:LL/G0;

    .line 276
    .line 277
    invoke-static/range {p1 .. p2}, LL/o0;->i(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 278
    .line 279
    .line 280
    move-result-object v1

    .line 281
    return-object v1

    .line 282
    nop

    .line 283
    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method
