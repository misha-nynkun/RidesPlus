.class public final Ll/b0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/widget/TextView;

.field public b:Ll/l1;

.field public c:Ll/l1;

.field public d:Ll/l1;

.field public e:Ll/l1;

.field public f:Ll/l1;

.field public g:Ll/l1;

.field public h:Ll/l1;

.field public final i:Ll/m0;

.field public j:I

.field public k:I

.field public l:Landroid/graphics/Typeface;

.field public m:Z


# direct methods
.method public constructor <init>(Landroid/widget/TextView;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Ll/b0;->j:I

    .line 6
    .line 7
    const/4 v0, -0x1

    .line 8
    iput v0, p0, Ll/b0;->k:I

    .line 9
    .line 10
    iput-object p1, p0, Ll/b0;->a:Landroid/widget/TextView;

    .line 11
    .line 12
    new-instance v0, Ll/m0;

    .line 13
    .line 14
    invoke-direct {v0, p1}, Ll/m0;-><init>(Landroid/widget/TextView;)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Ll/b0;->i:Ll/m0;

    .line 18
    .line 19
    return-void
.end method

.method public static c(Landroid/content/Context;Ll/s;I)Ll/l1;
    .locals 1

    .line 1
    monitor-enter p1

    .line 2
    :try_start_0
    iget-object v0, p1, Ll/s;->a:Ll/T0;

    .line 3
    .line 4
    invoke-virtual {v0, p0, p2}, Ll/T0;->i(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    .line 5
    .line 6
    .line 7
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 8
    monitor-exit p1

    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    new-instance p1, Ll/l1;

    .line 12
    .line 13
    invoke-direct {p1}, Ll/l1;-><init>()V

    .line 14
    .line 15
    .line 16
    const/4 p2, 0x1

    .line 17
    iput-boolean p2, p1, Ll/l1;->d:Z

    .line 18
    .line 19
    iput-object p0, p1, Ll/l1;->a:Landroid/content/res/ColorStateList;

    .line 20
    .line 21
    return-object p1

    .line 22
    :cond_0
    const/4 p0, 0x0

    .line 23
    return-object p0

    .line 24
    :catchall_0
    move-exception p0

    .line 25
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 26
    throw p0
.end method

.method public static h(Landroid/view/inputmethod/EditorInfo;Landroid/view/inputmethod/InputConnection;Landroid/widget/TextView;)V
    .locals 11

    .line 1
    const/16 v0, 0x800

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v4, 0x1e

    .line 8
    .line 9
    if-ge v3, v4, :cond_d

    .line 10
    .line 11
    if-eqz p1, :cond_d

    .line 12
    .line 13
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    if-lt v3, v4, :cond_0

    .line 18
    .line 19
    invoke-static {p0, p1}, LO/b;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;)V

    .line 20
    .line 21
    .line 22
    goto/16 :goto_6

    .line 23
    .line 24
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    if-lt v3, v4, :cond_1

    .line 28
    .line 29
    invoke-static {p0, p1}, LO/b;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;)V

    .line 30
    .line 31
    .line 32
    goto/16 :goto_6

    .line 33
    .line 34
    :cond_1
    iget p2, p0, Landroid/view/inputmethod/EditorInfo;->initialSelStart:I

    .line 35
    .line 36
    iget v3, p0, Landroid/view/inputmethod/EditorInfo;->initialSelEnd:I

    .line 37
    .line 38
    if-le p2, v3, :cond_2

    .line 39
    .line 40
    move v4, v3

    .line 41
    goto :goto_0

    .line 42
    :cond_2
    move v4, p2

    .line 43
    :goto_0
    if-le p2, v3, :cond_3

    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_3
    move p2, v3

    .line 47
    :goto_1
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    const/4 v5, 0x0

    .line 52
    if-ltz v4, :cond_c

    .line 53
    .line 54
    if-le p2, v3, :cond_4

    .line 55
    .line 56
    goto/16 :goto_5

    .line 57
    .line 58
    :cond_4
    iget v6, p0, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 59
    .line 60
    and-int/lit16 v6, v6, 0xfff

    .line 61
    .line 62
    const/16 v7, 0x81

    .line 63
    .line 64
    if-eq v6, v7, :cond_b

    .line 65
    .line 66
    const/16 v7, 0xe1

    .line 67
    .line 68
    if-eq v6, v7, :cond_b

    .line 69
    .line 70
    const/16 v7, 0x12

    .line 71
    .line 72
    if-ne v6, v7, :cond_5

    .line 73
    .line 74
    goto/16 :goto_4

    .line 75
    .line 76
    :cond_5
    if-gt v3, v0, :cond_6

    .line 77
    .line 78
    invoke-static {p0, p1, v4, p2}, LO/c;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;II)V

    .line 79
    .line 80
    .line 81
    goto/16 :goto_6

    .line 82
    .line 83
    :cond_6
    sub-int v3, p2, v4

    .line 84
    .line 85
    const/16 v5, 0x400

    .line 86
    .line 87
    if-le v3, v5, :cond_7

    .line 88
    .line 89
    const/4 v5, 0x0

    .line 90
    goto :goto_2

    .line 91
    :cond_7
    move v5, v3

    .line 92
    :goto_2
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 93
    .line 94
    .line 95
    move-result v6

    .line 96
    sub-int/2addr v6, p2

    .line 97
    sub-int/2addr v0, v5

    .line 98
    const-wide v7, 0x3fe999999999999aL    # 0.8

    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    int-to-double v9, v0

    .line 104
    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    .line 105
    .line 106
    .line 107
    mul-double v9, v9, v7

    .line 108
    .line 109
    double-to-int v7, v9

    .line 110
    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    .line 111
    .line 112
    .line 113
    move-result v7

    .line 114
    sub-int v7, v0, v7

    .line 115
    .line 116
    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    .line 117
    .line 118
    .line 119
    move-result v6

    .line 120
    sub-int/2addr v0, v6

    .line 121
    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    .line 122
    .line 123
    .line 124
    move-result v0

    .line 125
    sub-int/2addr v4, v0

    .line 126
    invoke-interface {p1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    .line 127
    .line 128
    .line 129
    move-result v7

    .line 130
    invoke-static {v7}, Ljava/lang/Character;->isLowSurrogate(C)Z

    .line 131
    .line 132
    .line 133
    move-result v7

    .line 134
    if-eqz v7, :cond_8

    .line 135
    .line 136
    add-int/2addr v4, v2

    .line 137
    sub-int/2addr v0, v2

    .line 138
    :cond_8
    add-int v7, p2, v6

    .line 139
    .line 140
    sub-int/2addr v7, v2

    .line 141
    invoke-interface {p1, v7}, Ljava/lang/CharSequence;->charAt(I)C

    .line 142
    .line 143
    .line 144
    move-result v7

    .line 145
    invoke-static {v7}, Ljava/lang/Character;->isHighSurrogate(C)Z

    .line 146
    .line 147
    .line 148
    move-result v7

    .line 149
    if-eqz v7, :cond_9

    .line 150
    .line 151
    sub-int/2addr v6, v2

    .line 152
    :cond_9
    add-int v7, v0, v5

    .line 153
    .line 154
    add-int v8, v7, v6

    .line 155
    .line 156
    if-eq v5, v3, :cond_a

    .line 157
    .line 158
    add-int v3, v4, v0

    .line 159
    .line 160
    invoke-interface {p1, v4, v3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 161
    .line 162
    .line 163
    move-result-object v3

    .line 164
    add-int/2addr v6, p2

    .line 165
    invoke-interface {p1, p2, v6}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 166
    .line 167
    .line 168
    move-result-object p1

    .line 169
    const/4 p2, 0x2

    .line 170
    new-array p2, p2, [Ljava/lang/CharSequence;

    .line 171
    .line 172
    aput-object v3, p2, v1

    .line 173
    .line 174
    aput-object p1, p2, v2

    .line 175
    .line 176
    invoke-static {p2}, Landroid/text/TextUtils;->concat([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 177
    .line 178
    .line 179
    move-result-object p1

    .line 180
    goto :goto_3

    .line 181
    :cond_a
    add-int/2addr v8, v4

    .line 182
    invoke-interface {p1, v4, v8}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    .line 183
    .line 184
    .line 185
    move-result-object p1

    .line 186
    :goto_3
    invoke-static {p0, p1, v0, v7}, LO/c;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;II)V

    .line 187
    .line 188
    .line 189
    goto :goto_6

    .line 190
    :cond_b
    :goto_4
    invoke-static {p0, v5, v1, v1}, LO/c;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;II)V

    .line 191
    .line 192
    .line 193
    goto :goto_6

    .line 194
    :cond_c
    :goto_5
    invoke-static {p0, v5, v1, v1}, LO/c;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;II)V

    .line 195
    .line 196
    .line 197
    :cond_d
    :goto_6
    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/drawable/Drawable;Ll/l1;)V
    .locals 1

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    if-eqz p2, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Ll/b0;->a:Landroid/widget/TextView;

    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-static {p1, p2, v0}, Ll/s;->e(Landroid/graphics/drawable/Drawable;Ll/l1;[I)V

    .line 12
    .line 13
    .line 14
    :cond_0
    return-void
.end method

.method public final b()V
    .locals 6

    .line 1
    iget-object v0, p0, Ll/b0;->b:Ll/l1;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const/4 v2, 0x0

    .line 5
    iget-object v3, p0, Ll/b0;->a:Landroid/widget/TextView;

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Ll/b0;->c:Ll/l1;

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    iget-object v0, p0, Ll/b0;->d:Ll/l1;

    .line 14
    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    iget-object v0, p0, Ll/b0;->e:Ll/l1;

    .line 18
    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    :cond_0
    invoke-virtual {v3}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    aget-object v4, v0, v2

    .line 26
    .line 27
    iget-object v5, p0, Ll/b0;->b:Ll/l1;

    .line 28
    .line 29
    invoke-virtual {p0, v4, v5}, Ll/b0;->a(Landroid/graphics/drawable/Drawable;Ll/l1;)V

    .line 30
    .line 31
    .line 32
    const/4 v4, 0x1

    .line 33
    aget-object v4, v0, v4

    .line 34
    .line 35
    iget-object v5, p0, Ll/b0;->c:Ll/l1;

    .line 36
    .line 37
    invoke-virtual {p0, v4, v5}, Ll/b0;->a(Landroid/graphics/drawable/Drawable;Ll/l1;)V

    .line 38
    .line 39
    .line 40
    aget-object v4, v0, v1

    .line 41
    .line 42
    iget-object v5, p0, Ll/b0;->d:Ll/l1;

    .line 43
    .line 44
    invoke-virtual {p0, v4, v5}, Ll/b0;->a(Landroid/graphics/drawable/Drawable;Ll/l1;)V

    .line 45
    .line 46
    .line 47
    const/4 v4, 0x3

    .line 48
    aget-object v0, v0, v4

    .line 49
    .line 50
    iget-object v4, p0, Ll/b0;->e:Ll/l1;

    .line 51
    .line 52
    invoke-virtual {p0, v0, v4}, Ll/b0;->a(Landroid/graphics/drawable/Drawable;Ll/l1;)V

    .line 53
    .line 54
    .line 55
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 56
    .line 57
    const/16 v4, 0x11

    .line 58
    .line 59
    if-lt v0, v4, :cond_3

    .line 60
    .line 61
    iget-object v0, p0, Ll/b0;->f:Ll/l1;

    .line 62
    .line 63
    if-nez v0, :cond_2

    .line 64
    .line 65
    iget-object v0, p0, Ll/b0;->g:Ll/l1;

    .line 66
    .line 67
    if-eqz v0, :cond_3

    .line 68
    .line 69
    :cond_2
    invoke-static {v3}, Ll/W;->a(Landroid/widget/TextView;)[Landroid/graphics/drawable/Drawable;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    aget-object v2, v0, v2

    .line 74
    .line 75
    iget-object v3, p0, Ll/b0;->f:Ll/l1;

    .line 76
    .line 77
    invoke-virtual {p0, v2, v3}, Ll/b0;->a(Landroid/graphics/drawable/Drawable;Ll/l1;)V

    .line 78
    .line 79
    .line 80
    aget-object v0, v0, v1

    .line 81
    .line 82
    iget-object v1, p0, Ll/b0;->g:Ll/l1;

    .line 83
    .line 84
    invoke-virtual {p0, v0, v1}, Ll/b0;->a(Landroid/graphics/drawable/Drawable;Ll/l1;)V

    .line 85
    .line 86
    .line 87
    :cond_3
    return-void
.end method

.method public final d()Landroid/content/res/ColorStateList;
    .locals 1

    .line 1
    iget-object v0, p0, Ll/b0;->h:Ll/l1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, v0, Ll/l1;->a:Landroid/content/res/ColorStateList;

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const/4 v0, 0x0

    .line 9
    :goto_0
    return-object v0
.end method

.method public final e()Landroid/graphics/PorterDuff$Mode;
    .locals 1

    .line 1
    iget-object v0, p0, Ll/b0;->h:Ll/l1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, v0, Ll/l1;->b:Landroid/graphics/PorterDuff$Mode;

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const/4 v0, 0x0

    .line 9
    :goto_0
    return-object v0
.end method

.method public final f(Landroid/util/AttributeSet;I)V
    .locals 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v7, p1

    .line 4
    .line 5
    move/from16 v8, p2

    .line 6
    .line 7
    iget-object v9, v0, Ll/b0;->a:Landroid/widget/TextView;

    .line 8
    .line 9
    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 10
    .line 11
    .line 12
    move-result-object v10

    .line 13
    invoke-static {}, Ll/s;->a()Ll/s;

    .line 14
    .line 15
    .line 16
    move-result-object v11

    .line 17
    sget-object v3, Ld/a;->h:[I

    .line 18
    .line 19
    invoke-static {v10, v7, v3, v8}, LO/g;->B(Landroid/content/Context;Landroid/util/AttributeSet;[II)LO/g;

    .line 20
    .line 21
    .line 22
    move-result-object v12

    .line 23
    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    iget-object v1, v12, LO/g;->c:Ljava/lang/Object;

    .line 28
    .line 29
    move-object v5, v1

    .line 30
    check-cast v5, Landroid/content/res/TypedArray;

    .line 31
    .line 32
    move-object v1, v9

    .line 33
    move-object/from16 v4, p1

    .line 34
    .line 35
    move/from16 v6, p2

    .line 36
    .line 37
    invoke-static/range {v1 .. v6}, LL/Z;->H(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    .line 38
    .line 39
    .line 40
    iget-object v1, v12, LO/g;->c:Ljava/lang/Object;

    .line 41
    .line 42
    check-cast v1, Landroid/content/res/TypedArray;

    .line 43
    .line 44
    const/4 v13, 0x0

    .line 45
    const/4 v14, -0x1

    .line 46
    invoke-virtual {v1, v13, v14}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 47
    .line 48
    .line 49
    move-result v2

    .line 50
    const/4 v15, 0x3

    .line 51
    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 52
    .line 53
    .line 54
    move-result v3

    .line 55
    if-eqz v3, :cond_0

    .line 56
    .line 57
    invoke-virtual {v1, v15, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    invoke-static {v10, v11, v3}, Ll/b0;->c(Landroid/content/Context;Ll/s;I)Ll/l1;

    .line 62
    .line 63
    .line 64
    move-result-object v3

    .line 65
    iput-object v3, v0, Ll/b0;->b:Ll/l1;

    .line 66
    .line 67
    :cond_0
    const/4 v6, 0x1

    .line 68
    invoke-virtual {v1, v6}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 69
    .line 70
    .line 71
    move-result v3

    .line 72
    if-eqz v3, :cond_1

    .line 73
    .line 74
    invoke-virtual {v1, v6, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 75
    .line 76
    .line 77
    move-result v3

    .line 78
    invoke-static {v10, v11, v3}, Ll/b0;->c(Landroid/content/Context;Ll/s;I)Ll/l1;

    .line 79
    .line 80
    .line 81
    move-result-object v3

    .line 82
    iput-object v3, v0, Ll/b0;->c:Ll/l1;

    .line 83
    .line 84
    :cond_1
    const/4 v5, 0x4

    .line 85
    invoke-virtual {v1, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 86
    .line 87
    .line 88
    move-result v3

    .line 89
    if-eqz v3, :cond_2

    .line 90
    .line 91
    invoke-virtual {v1, v5, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 92
    .line 93
    .line 94
    move-result v3

    .line 95
    invoke-static {v10, v11, v3}, Ll/b0;->c(Landroid/content/Context;Ll/s;I)Ll/l1;

    .line 96
    .line 97
    .line 98
    move-result-object v3

    .line 99
    iput-object v3, v0, Ll/b0;->d:Ll/l1;

    .line 100
    .line 101
    :cond_2
    const/4 v4, 0x2

    .line 102
    invoke-virtual {v1, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 103
    .line 104
    .line 105
    move-result v3

    .line 106
    if-eqz v3, :cond_3

    .line 107
    .line 108
    invoke-virtual {v1, v4, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 109
    .line 110
    .line 111
    move-result v3

    .line 112
    invoke-static {v10, v11, v3}, Ll/b0;->c(Landroid/content/Context;Ll/s;I)Ll/l1;

    .line 113
    .line 114
    .line 115
    move-result-object v3

    .line 116
    iput-object v3, v0, Ll/b0;->e:Ll/l1;

    .line 117
    .line 118
    :cond_3
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 119
    .line 120
    const/16 v5, 0x11

    .line 121
    .line 122
    const/4 v15, 0x6

    .line 123
    const/4 v14, 0x5

    .line 124
    if-lt v3, v5, :cond_5

    .line 125
    .line 126
    invoke-virtual {v1, v14}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 127
    .line 128
    .line 129
    move-result v18

    .line 130
    if-eqz v18, :cond_4

    .line 131
    .line 132
    invoke-virtual {v1, v14, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 133
    .line 134
    .line 135
    move-result v4

    .line 136
    invoke-static {v10, v11, v4}, Ll/b0;->c(Landroid/content/Context;Ll/s;I)Ll/l1;

    .line 137
    .line 138
    .line 139
    move-result-object v4

    .line 140
    iput-object v4, v0, Ll/b0;->f:Ll/l1;

    .line 141
    .line 142
    :cond_4
    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 143
    .line 144
    .line 145
    move-result v4

    .line 146
    if-eqz v4, :cond_5

    .line 147
    .line 148
    invoke-virtual {v1, v15, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 149
    .line 150
    .line 151
    move-result v1

    .line 152
    invoke-static {v10, v11, v1}, Ll/b0;->c(Landroid/content/Context;Ll/s;I)Ll/l1;

    .line 153
    .line 154
    .line 155
    move-result-object v1

    .line 156
    iput-object v1, v0, Ll/b0;->g:Ll/l1;

    .line 157
    .line 158
    :cond_5
    invoke-virtual {v12}, LO/g;->D()V

    .line 159
    .line 160
    .line 161
    invoke-virtual {v9}, Landroid/widget/TextView;->getTransformationMethod()Landroid/text/method/TransformationMethod;

    .line 162
    .line 163
    .line 164
    move-result-object v1

    .line 165
    instance-of v1, v1, Landroid/text/method/PasswordTransformationMethod;

    .line 166
    .line 167
    sget-object v4, Ld/a;->x:[I

    .line 168
    .line 169
    const/16 v6, 0x17

    .line 170
    .line 171
    const/16 v12, 0xe

    .line 172
    .line 173
    const/16 v15, 0xf

    .line 174
    .line 175
    const/4 v5, -0x1

    .line 176
    if-eq v2, v5, :cond_d

    .line 177
    .line 178
    new-instance v5, LO/g;

    .line 179
    .line 180
    invoke-virtual {v10, v2, v4}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    .line 181
    .line 182
    .line 183
    move-result-object v2

    .line 184
    invoke-direct {v5, v10, v2}, LO/g;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    .line 185
    .line 186
    .line 187
    if-nez v1, :cond_6

    .line 188
    .line 189
    invoke-virtual {v2, v12}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 190
    .line 191
    .line 192
    move-result v21

    .line 193
    if-eqz v21, :cond_6

    .line 194
    .line 195
    invoke-virtual {v2, v12, v13}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 196
    .line 197
    .line 198
    move-result v21

    .line 199
    const/16 v22, 0x1

    .line 200
    .line 201
    goto :goto_0

    .line 202
    :cond_6
    const/16 v21, 0x0

    .line 203
    .line 204
    const/16 v22, 0x0

    .line 205
    .line 206
    :goto_0
    invoke-virtual {v0, v10, v5}, Ll/b0;->n(Landroid/content/Context;LO/g;)V

    .line 207
    .line 208
    .line 209
    if-ge v3, v6, :cond_a

    .line 210
    .line 211
    const/4 v6, 0x3

    .line 212
    invoke-virtual {v2, v6}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 213
    .line 214
    .line 215
    move-result v17

    .line 216
    if-eqz v17, :cond_7

    .line 217
    .line 218
    invoke-virtual {v5, v6}, LO/g;->p(I)Landroid/content/res/ColorStateList;

    .line 219
    .line 220
    .line 221
    move-result-object v24

    .line 222
    const/4 v6, 0x4

    .line 223
    goto :goto_1

    .line 224
    :cond_7
    const/4 v6, 0x4

    .line 225
    const/16 v24, 0x0

    .line 226
    .line 227
    :goto_1
    invoke-virtual {v2, v6}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 228
    .line 229
    .line 230
    move-result v16

    .line 231
    if-eqz v16, :cond_8

    .line 232
    .line 233
    invoke-virtual {v5, v6}, LO/g;->p(I)Landroid/content/res/ColorStateList;

    .line 234
    .line 235
    .line 236
    move-result-object v25

    .line 237
    goto :goto_2

    .line 238
    :cond_8
    const/16 v25, 0x0

    .line 239
    .line 240
    :goto_2
    invoke-virtual {v2, v14}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 241
    .line 242
    .line 243
    move-result v6

    .line 244
    if-eqz v6, :cond_9

    .line 245
    .line 246
    invoke-virtual {v5, v14}, LO/g;->p(I)Landroid/content/res/ColorStateList;

    .line 247
    .line 248
    .line 249
    move-result-object v6

    .line 250
    goto :goto_3

    .line 251
    :cond_9
    const/4 v6, 0x0

    .line 252
    goto :goto_3

    .line 253
    :cond_a
    const/4 v6, 0x0

    .line 254
    const/16 v24, 0x0

    .line 255
    .line 256
    const/16 v25, 0x0

    .line 257
    .line 258
    :goto_3
    invoke-virtual {v2, v15}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 259
    .line 260
    .line 261
    move-result v26

    .line 262
    if-eqz v26, :cond_b

    .line 263
    .line 264
    invoke-virtual {v2, v15}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 265
    .line 266
    .line 267
    move-result-object v26

    .line 268
    const/16 v15, 0x1a

    .line 269
    .line 270
    goto :goto_4

    .line 271
    :cond_b
    const/16 v15, 0x1a

    .line 272
    .line 273
    const/16 v26, 0x0

    .line 274
    .line 275
    :goto_4
    if-lt v3, v15, :cond_c

    .line 276
    .line 277
    const/16 v15, 0xd

    .line 278
    .line 279
    invoke-virtual {v2, v15}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 280
    .line 281
    .line 282
    move-result v19

    .line 283
    if-eqz v19, :cond_c

    .line 284
    .line 285
    invoke-virtual {v2, v15}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 286
    .line 287
    .line 288
    move-result-object v2

    .line 289
    goto :goto_5

    .line 290
    :cond_c
    const/4 v2, 0x0

    .line 291
    :goto_5
    invoke-virtual {v5}, LO/g;->D()V

    .line 292
    .line 293
    .line 294
    goto :goto_6

    .line 295
    :cond_d
    const/4 v2, 0x0

    .line 296
    const/4 v6, 0x0

    .line 297
    const/16 v21, 0x0

    .line 298
    .line 299
    const/16 v22, 0x0

    .line 300
    .line 301
    const/16 v24, 0x0

    .line 302
    .line 303
    const/16 v25, 0x0

    .line 304
    .line 305
    const/16 v26, 0x0

    .line 306
    .line 307
    :goto_6
    new-instance v5, LO/g;

    .line 308
    .line 309
    invoke-virtual {v10, v7, v4, v8, v13}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 310
    .line 311
    .line 312
    move-result-object v4

    .line 313
    invoke-direct {v5, v10, v4}, LO/g;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    .line 314
    .line 315
    .line 316
    if-nez v1, :cond_e

    .line 317
    .line 318
    invoke-virtual {v4, v12}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 319
    .line 320
    .line 321
    move-result v15

    .line 322
    if-eqz v15, :cond_e

    .line 323
    .line 324
    invoke-virtual {v4, v12, v13}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 325
    .line 326
    .line 327
    move-result v21

    .line 328
    move/from16 v12, v21

    .line 329
    .line 330
    const/16 v15, 0x17

    .line 331
    .line 332
    const/16 v22, 0x1

    .line 333
    .line 334
    goto :goto_7

    .line 335
    :cond_e
    move/from16 v12, v21

    .line 336
    .line 337
    const/16 v15, 0x17

    .line 338
    .line 339
    :goto_7
    if-ge v3, v15, :cond_11

    .line 340
    .line 341
    const/4 v15, 0x3

    .line 342
    invoke-virtual {v4, v15}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 343
    .line 344
    .line 345
    move-result v17

    .line 346
    if-eqz v17, :cond_f

    .line 347
    .line 348
    invoke-virtual {v5, v15}, LO/g;->p(I)Landroid/content/res/ColorStateList;

    .line 349
    .line 350
    .line 351
    move-result-object v24

    .line 352
    :cond_f
    const/4 v15, 0x4

    .line 353
    invoke-virtual {v4, v15}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 354
    .line 355
    .line 356
    move-result v16

    .line 357
    if-eqz v16, :cond_10

    .line 358
    .line 359
    invoke-virtual {v5, v15}, LO/g;->p(I)Landroid/content/res/ColorStateList;

    .line 360
    .line 361
    .line 362
    move-result-object v25

    .line 363
    :cond_10
    invoke-virtual {v4, v14}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 364
    .line 365
    .line 366
    move-result v16

    .line 367
    if-eqz v16, :cond_11

    .line 368
    .line 369
    invoke-virtual {v5, v14}, LO/g;->p(I)Landroid/content/res/ColorStateList;

    .line 370
    .line 371
    .line 372
    move-result-object v6

    .line 373
    :cond_11
    move-object/from16 v15, v24

    .line 374
    .line 375
    move-object/from16 v14, v25

    .line 376
    .line 377
    const/16 v13, 0xf

    .line 378
    .line 379
    invoke-virtual {v4, v13}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 380
    .line 381
    .line 382
    move-result v24

    .line 383
    if-eqz v24, :cond_12

    .line 384
    .line 385
    invoke-virtual {v4, v13}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 386
    .line 387
    .line 388
    move-result-object v26

    .line 389
    :cond_12
    move-object/from16 v20, v2

    .line 390
    .line 391
    move-object/from16 v13, v26

    .line 392
    .line 393
    const/16 v2, 0x1a

    .line 394
    .line 395
    if-lt v3, v2, :cond_13

    .line 396
    .line 397
    const/16 v2, 0xd

    .line 398
    .line 399
    invoke-virtual {v4, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 400
    .line 401
    .line 402
    move-result v19

    .line 403
    if-eqz v19, :cond_13

    .line 404
    .line 405
    invoke-virtual {v4, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 406
    .line 407
    .line 408
    move-result-object v20

    .line 409
    :cond_13
    move-object/from16 v2, v20

    .line 410
    .line 411
    move-object/from16 v20, v11

    .line 412
    .line 413
    const/16 v11, 0x1c

    .line 414
    .line 415
    if-lt v3, v11, :cond_14

    .line 416
    .line 417
    const/4 v11, 0x0

    .line 418
    invoke-virtual {v4, v11}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 419
    .line 420
    .line 421
    move-result v23

    .line 422
    if-eqz v23, :cond_14

    .line 423
    .line 424
    const/4 v7, -0x1

    .line 425
    invoke-virtual {v4, v11, v7}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 426
    .line 427
    .line 428
    move-result v4

    .line 429
    if-nez v4, :cond_14

    .line 430
    .line 431
    const/4 v4, 0x0

    .line 432
    invoke-virtual {v9, v11, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 433
    .line 434
    .line 435
    :cond_14
    invoke-virtual {v0, v10, v5}, Ll/b0;->n(Landroid/content/Context;LO/g;)V

    .line 436
    .line 437
    .line 438
    invoke-virtual {v5}, LO/g;->D()V

    .line 439
    .line 440
    .line 441
    if-eqz v15, :cond_15

    .line 442
    .line 443
    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 444
    .line 445
    .line 446
    :cond_15
    if-eqz v14, :cond_16

    .line 447
    .line 448
    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setHintTextColor(Landroid/content/res/ColorStateList;)V

    .line 449
    .line 450
    .line 451
    :cond_16
    if-eqz v6, :cond_17

    .line 452
    .line 453
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setLinkTextColor(Landroid/content/res/ColorStateList;)V

    .line 454
    .line 455
    .line 456
    :cond_17
    if-nez v1, :cond_18

    .line 457
    .line 458
    if-eqz v22, :cond_18

    .line 459
    .line 460
    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 461
    .line 462
    .line 463
    :cond_18
    iget-object v1, v0, Ll/b0;->l:Landroid/graphics/Typeface;

    .line 464
    .line 465
    if-eqz v1, :cond_1a

    .line 466
    .line 467
    iget v4, v0, Ll/b0;->k:I

    .line 468
    .line 469
    const/4 v5, -0x1

    .line 470
    if-ne v4, v5, :cond_19

    .line 471
    .line 472
    iget v4, v0, Ll/b0;->j:I

    .line 473
    .line 474
    invoke-virtual {v9, v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 475
    .line 476
    .line 477
    goto :goto_8

    .line 478
    :cond_19
    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 479
    .line 480
    .line 481
    :cond_1a
    :goto_8
    if-eqz v2, :cond_1b

    .line 482
    .line 483
    invoke-static {v9, v2}, Ll/Z;->d(Landroid/widget/TextView;Ljava/lang/String;)Z

    .line 484
    .line 485
    .line 486
    :cond_1b
    const/16 v7, 0x18

    .line 487
    .line 488
    if-eqz v13, :cond_1c

    .line 489
    .line 490
    if-lt v3, v7, :cond_1d

    .line 491
    .line 492
    invoke-static {v13}, Ll/Y;->a(Ljava/lang/String;)Landroid/os/LocaleList;

    .line 493
    .line 494
    .line 495
    move-result-object v1

    .line 496
    invoke-static {v9, v1}, Ll/Y;->b(Landroid/widget/TextView;Landroid/os/LocaleList;)V

    .line 497
    .line 498
    .line 499
    :cond_1c
    const/4 v2, 0x0

    .line 500
    goto :goto_9

    .line 501
    :cond_1d
    const/16 v1, 0x15

    .line 502
    .line 503
    if-lt v3, v1, :cond_1c

    .line 504
    .line 505
    const-string v1, ","

    .line 506
    .line 507
    invoke-virtual {v13, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 508
    .line 509
    .line 510
    move-result-object v1

    .line 511
    const/4 v2, 0x0

    .line 512
    aget-object v1, v1, v2

    .line 513
    .line 514
    invoke-static {v1}, Ll/X;->a(Ljava/lang/String;)Ljava/util/Locale;

    .line 515
    .line 516
    .line 517
    move-result-object v1

    .line 518
    invoke-static {v9, v1}, Ll/W;->c(Landroid/widget/TextView;Ljava/util/Locale;)V

    .line 519
    .line 520
    .line 521
    :goto_9
    sget-object v11, Ld/a;->i:[I

    .line 522
    .line 523
    iget-object v12, v0, Ll/b0;->i:Ll/m0;

    .line 524
    .line 525
    iget-object v13, v12, Ll/m0;->j:Landroid/content/Context;

    .line 526
    .line 527
    move-object/from16 v14, p1

    .line 528
    .line 529
    invoke-virtual {v13, v14, v11, v8, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 530
    .line 531
    .line 532
    move-result-object v15

    .line 533
    iget-object v1, v12, Ll/m0;->i:Landroid/widget/TextView;

    .line 534
    .line 535
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 536
    .line 537
    .line 538
    move-result-object v2

    .line 539
    move-object v3, v11

    .line 540
    const/4 v6, 0x2

    .line 541
    move-object/from16 v4, p1

    .line 542
    .line 543
    const/4 v7, 0x4

    .line 544
    move-object v5, v15

    .line 545
    move/from16 v6, p2

    .line 546
    .line 547
    invoke-static/range {v1 .. v6}, LL/Z;->H(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    .line 548
    .line 549
    .line 550
    const/4 v1, 0x5

    .line 551
    invoke-virtual {v15, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 552
    .line 553
    .line 554
    move-result v2

    .line 555
    if-eqz v2, :cond_1e

    .line 556
    .line 557
    const/4 v2, 0x0

    .line 558
    invoke-virtual {v15, v1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 559
    .line 560
    .line 561
    move-result v1

    .line 562
    iput v1, v12, Ll/m0;->a:I

    .line 563
    .line 564
    :cond_1e
    invoke-virtual {v15, v7}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 565
    .line 566
    .line 567
    move-result v1

    .line 568
    const/high16 v2, -0x40800000    # -1.0f

    .line 569
    .line 570
    if-eqz v1, :cond_1f

    .line 571
    .line 572
    invoke-virtual {v15, v7, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 573
    .line 574
    .line 575
    move-result v1

    .line 576
    :goto_a
    const/4 v3, 0x2

    .line 577
    goto :goto_b

    .line 578
    :cond_1f
    const/high16 v1, -0x40800000    # -1.0f

    .line 579
    .line 580
    goto :goto_a

    .line 581
    :goto_b
    invoke-virtual {v15, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 582
    .line 583
    .line 584
    move-result v4

    .line 585
    if-eqz v4, :cond_20

    .line 586
    .line 587
    invoke-virtual {v15, v3, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 588
    .line 589
    .line 590
    move-result v4

    .line 591
    :goto_c
    const/4 v5, 0x1

    .line 592
    goto :goto_d

    .line 593
    :cond_20
    const/high16 v4, -0x40800000    # -1.0f

    .line 594
    .line 595
    goto :goto_c

    .line 596
    :goto_d
    invoke-virtual {v15, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 597
    .line 598
    .line 599
    move-result v6

    .line 600
    if-eqz v6, :cond_21

    .line 601
    .line 602
    invoke-virtual {v15, v5, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    .line 603
    .line 604
    .line 605
    move-result v6

    .line 606
    :goto_e
    const/4 v7, 0x3

    .line 607
    goto :goto_f

    .line 608
    :cond_21
    const/high16 v6, -0x40800000    # -1.0f

    .line 609
    .line 610
    goto :goto_e

    .line 611
    :goto_f
    invoke-virtual {v15, v7}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 612
    .line 613
    .line 614
    move-result v8

    .line 615
    if-eqz v8, :cond_24

    .line 616
    .line 617
    const/4 v8, 0x0

    .line 618
    invoke-virtual {v15, v7, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 619
    .line 620
    .line 621
    move-result v3

    .line 622
    if-lez v3, :cond_24

    .line 623
    .line 624
    invoke-virtual {v15}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    .line 625
    .line 626
    .line 627
    move-result-object v7

    .line 628
    invoke-virtual {v7, v3}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    .line 629
    .line 630
    .line 631
    move-result-object v3

    .line 632
    invoke-virtual {v3}, Landroid/content/res/TypedArray;->length()I

    .line 633
    .line 634
    .line 635
    move-result v7

    .line 636
    new-array v8, v7, [I

    .line 637
    .line 638
    if-lez v7, :cond_23

    .line 639
    .line 640
    const/4 v2, 0x0

    .line 641
    :goto_10
    if-ge v2, v7, :cond_22

    .line 642
    .line 643
    const/4 v5, -0x1

    .line 644
    invoke-virtual {v3, v2, v5}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 645
    .line 646
    .line 647
    move-result v16

    .line 648
    aput v16, v8, v2

    .line 649
    .line 650
    add-int/lit8 v2, v2, 0x1

    .line 651
    .line 652
    const/4 v5, 0x1

    .line 653
    goto :goto_10

    .line 654
    :cond_22
    invoke-static {v8}, Ll/m0;->c([I)[I

    .line 655
    .line 656
    .line 657
    move-result-object v2

    .line 658
    iput-object v2, v12, Ll/m0;->f:[I

    .line 659
    .line 660
    invoke-virtual {v12}, Ll/m0;->k()Z

    .line 661
    .line 662
    .line 663
    :cond_23
    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    .line 664
    .line 665
    .line 666
    :cond_24
    invoke-virtual {v15}, Landroid/content/res/TypedArray;->recycle()V

    .line 667
    .line 668
    .line 669
    invoke-virtual {v12}, Ll/m0;->l()Z

    .line 670
    .line 671
    .line 672
    move-result v2

    .line 673
    const/high16 v3, 0x3f800000    # 1.0f

    .line 674
    .line 675
    if-eqz v2, :cond_29

    .line 676
    .line 677
    iget v2, v12, Ll/m0;->a:I

    .line 678
    .line 679
    const/4 v5, 0x1

    .line 680
    if-ne v2, v5, :cond_2a

    .line 681
    .line 682
    iget-boolean v2, v12, Ll/m0;->g:Z

    .line 683
    .line 684
    if-nez v2, :cond_28

    .line 685
    .line 686
    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 687
    .line 688
    .line 689
    move-result-object v2

    .line 690
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 691
    .line 692
    .line 693
    move-result-object v2

    .line 694
    const/high16 v5, -0x40800000    # -1.0f

    .line 695
    .line 696
    cmpl-float v7, v4, v5

    .line 697
    .line 698
    if-nez v7, :cond_25

    .line 699
    .line 700
    const/high16 v4, 0x41400000    # 12.0f

    .line 701
    .line 702
    const/4 v7, 0x2

    .line 703
    invoke-static {v7, v4, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 704
    .line 705
    .line 706
    move-result v4

    .line 707
    goto :goto_11

    .line 708
    :cond_25
    const/4 v7, 0x2

    .line 709
    :goto_11
    cmpl-float v8, v6, v5

    .line 710
    .line 711
    if-nez v8, :cond_26

    .line 712
    .line 713
    const/high16 v6, 0x42e00000    # 112.0f

    .line 714
    .line 715
    invoke-static {v7, v6, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 716
    .line 717
    .line 718
    move-result v6

    .line 719
    :cond_26
    cmpl-float v2, v1, v5

    .line 720
    .line 721
    if-nez v2, :cond_27

    .line 722
    .line 723
    const/high16 v1, 0x3f800000    # 1.0f

    .line 724
    .line 725
    :cond_27
    invoke-virtual {v12, v4, v6, v1}, Ll/m0;->m(FFF)V

    .line 726
    .line 727
    .line 728
    :cond_28
    invoke-virtual {v12}, Ll/m0;->j()Z

    .line 729
    .line 730
    .line 731
    goto :goto_12

    .line 732
    :cond_29
    const/4 v1, 0x0

    .line 733
    iput v1, v12, Ll/m0;->a:I

    .line 734
    .line 735
    :cond_2a
    :goto_12
    sget-boolean v1, Ll/C1;->b:Z

    .line 736
    .line 737
    if-eqz v1, :cond_2c

    .line 738
    .line 739
    iget v1, v12, Ll/m0;->a:I

    .line 740
    .line 741
    if-eqz v1, :cond_2c

    .line 742
    .line 743
    iget-object v1, v12, Ll/m0;->f:[I

    .line 744
    .line 745
    array-length v2, v1

    .line 746
    if-lez v2, :cond_2c

    .line 747
    .line 748
    invoke-static {v9}, Ll/Z;->a(Landroid/widget/TextView;)I

    .line 749
    .line 750
    .line 751
    move-result v2

    .line 752
    int-to-float v2, v2

    .line 753
    const/high16 v4, -0x40800000    # -1.0f

    .line 754
    .line 755
    cmpl-float v2, v2, v4

    .line 756
    .line 757
    if-eqz v2, :cond_2b

    .line 758
    .line 759
    iget v1, v12, Ll/m0;->d:F

    .line 760
    .line 761
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    .line 762
    .line 763
    .line 764
    move-result v1

    .line 765
    iget v2, v12, Ll/m0;->e:F

    .line 766
    .line 767
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    .line 768
    .line 769
    .line 770
    move-result v2

    .line 771
    iget v4, v12, Ll/m0;->c:F

    .line 772
    .line 773
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 774
    .line 775
    .line 776
    move-result v4

    .line 777
    const/4 v5, 0x0

    .line 778
    invoke-static {v9, v1, v2, v4, v5}, Ll/Z;->b(Landroid/widget/TextView;IIII)V

    .line 779
    .line 780
    .line 781
    goto :goto_13

    .line 782
    :cond_2b
    const/4 v5, 0x0

    .line 783
    invoke-static {v9, v1, v5}, Ll/Z;->c(Landroid/widget/TextView;[II)V

    .line 784
    .line 785
    .line 786
    :cond_2c
    :goto_13
    invoke-virtual {v10, v14, v11}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    .line 787
    .line 788
    .line 789
    move-result-object v1

    .line 790
    const/16 v2, 0x8

    .line 791
    .line 792
    const/4 v4, -0x1

    .line 793
    invoke-virtual {v1, v2, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 794
    .line 795
    .line 796
    move-result v2

    .line 797
    move-object/from16 v5, v20

    .line 798
    .line 799
    if-eq v2, v4, :cond_2d

    .line 800
    .line 801
    invoke-virtual {v5, v10, v2}, Ll/s;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 802
    .line 803
    .line 804
    move-result-object v2

    .line 805
    :goto_14
    const/16 v6, 0xd

    .line 806
    .line 807
    goto :goto_15

    .line 808
    :cond_2d
    const/4 v2, 0x0

    .line 809
    goto :goto_14

    .line 810
    :goto_15
    invoke-virtual {v1, v6, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 811
    .line 812
    .line 813
    move-result v6

    .line 814
    if-eq v6, v4, :cond_2e

    .line 815
    .line 816
    invoke-virtual {v5, v10, v6}, Ll/s;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 817
    .line 818
    .line 819
    move-result-object v6

    .line 820
    goto :goto_16

    .line 821
    :cond_2e
    const/4 v6, 0x0

    .line 822
    :goto_16
    const/16 v7, 0x9

    .line 823
    .line 824
    invoke-virtual {v1, v7, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 825
    .line 826
    .line 827
    move-result v7

    .line 828
    if-eq v7, v4, :cond_2f

    .line 829
    .line 830
    invoke-virtual {v5, v10, v7}, Ll/s;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 831
    .line 832
    .line 833
    move-result-object v7

    .line 834
    :goto_17
    const/4 v8, 0x6

    .line 835
    goto :goto_18

    .line 836
    :cond_2f
    const/4 v7, 0x0

    .line 837
    goto :goto_17

    .line 838
    :goto_18
    invoke-virtual {v1, v8, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 839
    .line 840
    .line 841
    move-result v8

    .line 842
    if-eq v8, v4, :cond_30

    .line 843
    .line 844
    invoke-virtual {v5, v10, v8}, Ll/s;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 845
    .line 846
    .line 847
    move-result-object v8

    .line 848
    goto :goto_19

    .line 849
    :cond_30
    const/4 v8, 0x0

    .line 850
    :goto_19
    const/16 v11, 0xa

    .line 851
    .line 852
    invoke-virtual {v1, v11, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 853
    .line 854
    .line 855
    move-result v11

    .line 856
    if-eq v11, v4, :cond_31

    .line 857
    .line 858
    invoke-virtual {v5, v10, v11}, Ll/s;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 859
    .line 860
    .line 861
    move-result-object v11

    .line 862
    goto :goto_1a

    .line 863
    :cond_31
    const/4 v11, 0x0

    .line 864
    :goto_1a
    const/4 v12, 0x7

    .line 865
    invoke-virtual {v1, v12, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 866
    .line 867
    .line 868
    move-result v12

    .line 869
    if-eq v12, v4, :cond_32

    .line 870
    .line 871
    invoke-virtual {v5, v10, v12}, Ll/s;->b(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 872
    .line 873
    .line 874
    move-result-object v4

    .line 875
    goto :goto_1b

    .line 876
    :cond_32
    const/4 v4, 0x0

    .line 877
    :goto_1b
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 878
    .line 879
    const/16 v12, 0x11

    .line 880
    .line 881
    if-lt v5, v12, :cond_38

    .line 882
    .line 883
    if-nez v11, :cond_33

    .line 884
    .line 885
    if-eqz v4, :cond_38

    .line 886
    .line 887
    :cond_33
    invoke-static {v9}, Ll/W;->a(Landroid/widget/TextView;)[Landroid/graphics/drawable/Drawable;

    .line 888
    .line 889
    .line 890
    move-result-object v2

    .line 891
    if-eqz v11, :cond_34

    .line 892
    .line 893
    goto :goto_1c

    .line 894
    :cond_34
    const/4 v7, 0x0

    .line 895
    aget-object v11, v2, v7

    .line 896
    .line 897
    :goto_1c
    if-eqz v6, :cond_35

    .line 898
    .line 899
    goto :goto_1d

    .line 900
    :cond_35
    const/4 v6, 0x1

    .line 901
    aget-object v6, v2, v6

    .line 902
    .line 903
    :goto_1d
    if-eqz v4, :cond_36

    .line 904
    .line 905
    goto :goto_1e

    .line 906
    :cond_36
    const/4 v4, 0x2

    .line 907
    aget-object v4, v2, v4

    .line 908
    .line 909
    :goto_1e
    if-eqz v8, :cond_37

    .line 910
    .line 911
    goto :goto_1f

    .line 912
    :cond_37
    const/4 v7, 0x3

    .line 913
    aget-object v8, v2, v7

    .line 914
    .line 915
    :goto_1f
    invoke-static {v9, v11, v6, v4, v8}, Ll/W;->b(Landroid/widget/TextView;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 916
    .line 917
    .line 918
    goto :goto_26

    .line 919
    :cond_38
    if-nez v2, :cond_39

    .line 920
    .line 921
    if-nez v6, :cond_39

    .line 922
    .line 923
    if-nez v7, :cond_39

    .line 924
    .line 925
    if-eqz v8, :cond_42

    .line 926
    .line 927
    :cond_39
    if-lt v5, v12, :cond_3d

    .line 928
    .line 929
    invoke-static {v9}, Ll/W;->a(Landroid/widget/TextView;)[Landroid/graphics/drawable/Drawable;

    .line 930
    .line 931
    .line 932
    move-result-object v4

    .line 933
    const/4 v11, 0x0

    .line 934
    aget-object v12, v4, v11

    .line 935
    .line 936
    const/4 v11, 0x2

    .line 937
    if-nez v12, :cond_3a

    .line 938
    .line 939
    aget-object v13, v4, v11

    .line 940
    .line 941
    if-eqz v13, :cond_3d

    .line 942
    .line 943
    :cond_3a
    if-eqz v6, :cond_3b

    .line 944
    .line 945
    goto :goto_20

    .line 946
    :cond_3b
    const/4 v2, 0x1

    .line 947
    aget-object v6, v4, v2

    .line 948
    .line 949
    :goto_20
    aget-object v2, v4, v11

    .line 950
    .line 951
    if-eqz v8, :cond_3c

    .line 952
    .line 953
    goto :goto_21

    .line 954
    :cond_3c
    const/4 v7, 0x3

    .line 955
    aget-object v8, v4, v7

    .line 956
    .line 957
    :goto_21
    invoke-static {v9, v12, v6, v2, v8}, Ll/W;->b(Landroid/widget/TextView;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 958
    .line 959
    .line 960
    goto :goto_26

    .line 961
    :cond_3d
    invoke-virtual {v9}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    .line 962
    .line 963
    .line 964
    move-result-object v4

    .line 965
    if-eqz v2, :cond_3e

    .line 966
    .line 967
    goto :goto_22

    .line 968
    :cond_3e
    const/4 v2, 0x0

    .line 969
    aget-object v11, v4, v2

    .line 970
    .line 971
    move-object v2, v11

    .line 972
    :goto_22
    if-eqz v6, :cond_3f

    .line 973
    .line 974
    goto :goto_23

    .line 975
    :cond_3f
    const/4 v6, 0x1

    .line 976
    aget-object v6, v4, v6

    .line 977
    .line 978
    :goto_23
    if-eqz v7, :cond_40

    .line 979
    .line 980
    goto :goto_24

    .line 981
    :cond_40
    const/4 v7, 0x2

    .line 982
    aget-object v7, v4, v7

    .line 983
    .line 984
    :goto_24
    if-eqz v8, :cond_41

    .line 985
    .line 986
    goto :goto_25

    .line 987
    :cond_41
    const/4 v8, 0x3

    .line 988
    aget-object v8, v4, v8

    .line 989
    .line 990
    :goto_25
    invoke-virtual {v9, v2, v6, v7, v8}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 991
    .line 992
    .line 993
    :cond_42
    :goto_26
    const/16 v2, 0xb

    .line 994
    .line 995
    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 996
    .line 997
    .line 998
    move-result v4

    .line 999
    if-eqz v4, :cond_45

    .line 1000
    .line 1001
    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 1002
    .line 1003
    .line 1004
    move-result v4

    .line 1005
    if-eqz v4, :cond_43

    .line 1006
    .line 1007
    const/4 v4, 0x0

    .line 1008
    invoke-virtual {v1, v2, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 1009
    .line 1010
    .line 1011
    move-result v4

    .line 1012
    if-eqz v4, :cond_43

    .line 1013
    .line 1014
    invoke-static {v10, v4}, LB/d;->d(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    .line 1015
    .line 1016
    .line 1017
    move-result-object v4

    .line 1018
    if-eqz v4, :cond_43

    .line 1019
    .line 1020
    :goto_27
    const/16 v2, 0x18

    .line 1021
    .line 1022
    goto :goto_28

    .line 1023
    :cond_43
    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    .line 1024
    .line 1025
    .line 1026
    move-result-object v4

    .line 1027
    goto :goto_27

    .line 1028
    :goto_28
    if-lt v5, v2, :cond_44

    .line 1029
    .line 1030
    invoke-static {v9, v4}, LP/v;->f(Landroid/widget/TextView;Landroid/content/res/ColorStateList;)V

    .line 1031
    .line 1032
    .line 1033
    goto :goto_29

    .line 1034
    :cond_44
    instance-of v2, v9, LP/B;

    .line 1035
    .line 1036
    if-eqz v2, :cond_45

    .line 1037
    .line 1038
    move-object v2, v9

    .line 1039
    check-cast v2, LP/B;

    .line 1040
    .line 1041
    invoke-interface {v2, v4}, LP/B;->setSupportCompoundDrawablesTintList(Landroid/content/res/ColorStateList;)V

    .line 1042
    .line 1043
    .line 1044
    :cond_45
    :goto_29
    const/16 v2, 0xc

    .line 1045
    .line 1046
    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 1047
    .line 1048
    .line 1049
    move-result v4

    .line 1050
    if-eqz v4, :cond_47

    .line 1051
    .line 1052
    const/4 v4, -0x1

    .line 1053
    invoke-virtual {v1, v2, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 1054
    .line 1055
    .line 1056
    move-result v2

    .line 1057
    const/4 v4, 0x0

    .line 1058
    invoke-static {v2, v4}, Ll/t0;->d(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;

    .line 1059
    .line 1060
    .line 1061
    move-result-object v2

    .line 1062
    const/16 v4, 0x18

    .line 1063
    .line 1064
    if-lt v5, v4, :cond_46

    .line 1065
    .line 1066
    invoke-static {v9, v2}, LP/v;->g(Landroid/widget/TextView;Landroid/graphics/PorterDuff$Mode;)V

    .line 1067
    .line 1068
    .line 1069
    goto :goto_2a

    .line 1070
    :cond_46
    instance-of v4, v9, LP/B;

    .line 1071
    .line 1072
    if-eqz v4, :cond_47

    .line 1073
    .line 1074
    move-object v4, v9

    .line 1075
    check-cast v4, LP/B;

    .line 1076
    .line 1077
    invoke-interface {v4, v2}, LP/B;->setSupportCompoundDrawablesTintMode(Landroid/graphics/PorterDuff$Mode;)V

    .line 1078
    .line 1079
    .line 1080
    :cond_47
    :goto_2a
    const/4 v2, -0x1

    .line 1081
    const/16 v4, 0xf

    .line 1082
    .line 1083
    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 1084
    .line 1085
    .line 1086
    move-result v4

    .line 1087
    const/16 v5, 0x12

    .line 1088
    .line 1089
    invoke-virtual {v1, v5, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 1090
    .line 1091
    .line 1092
    move-result v5

    .line 1093
    const/16 v6, 0x13

    .line 1094
    .line 1095
    invoke-virtual {v1, v6, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 1096
    .line 1097
    .line 1098
    move-result v6

    .line 1099
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 1100
    .line 1101
    .line 1102
    if-eq v4, v2, :cond_48

    .line 1103
    .line 1104
    invoke-static {v9, v4}, LP/i;->Y(Landroid/widget/TextView;I)V

    .line 1105
    .line 1106
    .line 1107
    :cond_48
    if-eq v5, v2, :cond_49

    .line 1108
    .line 1109
    invoke-static {v9, v5}, LP/i;->Z(Landroid/widget/TextView;I)V

    .line 1110
    .line 1111
    .line 1112
    :cond_49
    if-eq v6, v2, :cond_4a

    .line 1113
    .line 1114
    invoke-static {v6}, LA0/a;->e(I)V

    .line 1115
    .line 1116
    .line 1117
    invoke-virtual {v9}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    .line 1118
    .line 1119
    .line 1120
    move-result-object v1

    .line 1121
    const/4 v2, 0x0

    .line 1122
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    .line 1123
    .line 1124
    .line 1125
    move-result v1

    .line 1126
    if-eq v6, v1, :cond_4a

    .line 1127
    .line 1128
    sub-int/2addr v6, v1

    .line 1129
    int-to-float v1, v6

    .line 1130
    invoke-virtual {v9, v1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1131
    .line 1132
    .line 1133
    :cond_4a
    return-void
.end method

.method public final g(Landroid/content/Context;I)V
    .locals 6

    .line 1
    sget-object v0, Ld/a;->x:[I

    .line 2
    .line 3
    new-instance v1, LO/g;

    .line 4
    .line 5
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    .line 6
    .line 7
    .line 8
    move-result-object p2

    .line 9
    invoke-direct {v1, p1, p2}, LO/g;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    .line 10
    .line 11
    .line 12
    const/16 v0, 0xe

    .line 13
    .line 14
    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    iget-object v3, p0, Ll/b0;->a:Landroid/widget/TextView;

    .line 19
    .line 20
    const/4 v4, 0x0

    .line 21
    if-eqz v2, :cond_0

    .line 22
    .line 23
    invoke-virtual {p2, v0, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 28
    .line 29
    .line 30
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 31
    .line 32
    const/16 v2, 0x17

    .line 33
    .line 34
    if-ge v0, v2, :cond_3

    .line 35
    .line 36
    const/4 v2, 0x3

    .line 37
    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 38
    .line 39
    .line 40
    move-result v5

    .line 41
    if-eqz v5, :cond_1

    .line 42
    .line 43
    invoke-virtual {v1, v2}, LO/g;->p(I)Landroid/content/res/ColorStateList;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    if-eqz v2, :cond_1

    .line 48
    .line 49
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 50
    .line 51
    .line 52
    :cond_1
    const/4 v2, 0x5

    .line 53
    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 54
    .line 55
    .line 56
    move-result v5

    .line 57
    if-eqz v5, :cond_2

    .line 58
    .line 59
    invoke-virtual {v1, v2}, LO/g;->p(I)Landroid/content/res/ColorStateList;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    if-eqz v2, :cond_2

    .line 64
    .line 65
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setLinkTextColor(Landroid/content/res/ColorStateList;)V

    .line 66
    .line 67
    .line 68
    :cond_2
    const/4 v2, 0x4

    .line 69
    invoke-virtual {p2, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 70
    .line 71
    .line 72
    move-result v5

    .line 73
    if-eqz v5, :cond_3

    .line 74
    .line 75
    invoke-virtual {v1, v2}, LO/g;->p(I)Landroid/content/res/ColorStateList;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    if-eqz v2, :cond_3

    .line 80
    .line 81
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setHintTextColor(Landroid/content/res/ColorStateList;)V

    .line 82
    .line 83
    .line 84
    :cond_3
    invoke-virtual {p2, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 85
    .line 86
    .line 87
    move-result v2

    .line 88
    if-eqz v2, :cond_4

    .line 89
    .line 90
    const/4 v2, -0x1

    .line 91
    invoke-virtual {p2, v4, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 92
    .line 93
    .line 94
    move-result v2

    .line 95
    if-nez v2, :cond_4

    .line 96
    .line 97
    const/4 v2, 0x0

    .line 98
    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 99
    .line 100
    .line 101
    :cond_4
    invoke-virtual {p0, p1, v1}, Ll/b0;->n(Landroid/content/Context;LO/g;)V

    .line 102
    .line 103
    .line 104
    const/16 p1, 0x1a

    .line 105
    .line 106
    if-lt v0, p1, :cond_5

    .line 107
    .line 108
    const/16 p1, 0xd

    .line 109
    .line 110
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 111
    .line 112
    .line 113
    move-result v0

    .line 114
    if-eqz v0, :cond_5

    .line 115
    .line 116
    invoke-virtual {p2, p1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object p1

    .line 120
    if-eqz p1, :cond_5

    .line 121
    .line 122
    invoke-static {v3, p1}, Ll/Z;->d(Landroid/widget/TextView;Ljava/lang/String;)Z

    .line 123
    .line 124
    .line 125
    :cond_5
    invoke-virtual {v1}, LO/g;->D()V

    .line 126
    .line 127
    .line 128
    iget-object p1, p0, Ll/b0;->l:Landroid/graphics/Typeface;

    .line 129
    .line 130
    if-eqz p1, :cond_6

    .line 131
    .line 132
    iget p2, p0, Ll/b0;->j:I

    .line 133
    .line 134
    invoke-virtual {v3, p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 135
    .line 136
    .line 137
    :cond_6
    return-void
.end method

.method public final i(IIII)V
    .locals 2

    .line 1
    iget-object v0, p0, Ll/b0;->i:Ll/m0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ll/m0;->l()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    iget-object v1, v0, Ll/m0;->j:Landroid/content/Context;

    .line 10
    .line 11
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    int-to-float p1, p1

    .line 20
    invoke-static {p4, p1, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    int-to-float p2, p2

    .line 25
    invoke-static {p4, p2, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 26
    .line 27
    .line 28
    move-result p2

    .line 29
    int-to-float p3, p3

    .line 30
    invoke-static {p4, p3, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 31
    .line 32
    .line 33
    move-result p3

    .line 34
    invoke-virtual {v0, p1, p2, p3}, Ll/m0;->m(FFF)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0}, Ll/m0;->j()Z

    .line 38
    .line 39
    .line 40
    move-result p1

    .line 41
    if-eqz p1, :cond_0

    .line 42
    .line 43
    invoke-virtual {v0}, Ll/m0;->b()V

    .line 44
    .line 45
    .line 46
    :cond_0
    return-void
.end method

.method public final j([II)V
    .locals 6

    .line 1
    iget-object v0, p0, Ll/b0;->i:Ll/m0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ll/m0;->l()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_4

    .line 8
    .line 9
    array-length v1, p1

    .line 10
    const/4 v2, 0x0

    .line 11
    if-lez v1, :cond_3

    .line 12
    .line 13
    new-array v3, v1, [I

    .line 14
    .line 15
    if-nez p2, :cond_0

    .line 16
    .line 17
    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([II)[I

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    goto :goto_1

    .line 22
    :cond_0
    iget-object v4, v0, Ll/m0;->j:Landroid/content/Context;

    .line 23
    .line 24
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 29
    .line 30
    .line 31
    move-result-object v4

    .line 32
    :goto_0
    if-ge v2, v1, :cond_1

    .line 33
    .line 34
    aget v5, p1, v2

    .line 35
    .line 36
    int-to-float v5, v5

    .line 37
    invoke-static {p2, v5, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 38
    .line 39
    .line 40
    move-result v5

    .line 41
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    .line 42
    .line 43
    .line 44
    move-result v5

    .line 45
    aput v5, v3, v2

    .line 46
    .line 47
    add-int/lit8 v2, v2, 0x1

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    :goto_1
    invoke-static {v3}, Ll/m0;->c([I)[I

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    iput-object p2, v0, Ll/m0;->f:[I

    .line 55
    .line 56
    invoke-virtual {v0}, Ll/m0;->k()Z

    .line 57
    .line 58
    .line 59
    move-result p2

    .line 60
    if-eqz p2, :cond_2

    .line 61
    .line 62
    goto :goto_2

    .line 63
    :cond_2
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 64
    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    .line 66
    .line 67
    const-string v1, "None of the preset sizes is valid: "

    .line 68
    .line 69
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    throw p2

    .line 87
    :cond_3
    iput-boolean v2, v0, Ll/m0;->g:Z

    .line 88
    .line 89
    :goto_2
    invoke-virtual {v0}, Ll/m0;->j()Z

    .line 90
    .line 91
    .line 92
    move-result p1

    .line 93
    if-eqz p1, :cond_4

    .line 94
    .line 95
    invoke-virtual {v0}, Ll/m0;->b()V

    .line 96
    .line 97
    .line 98
    :cond_4
    return-void
.end method

.method public final k(I)V
    .locals 4

    .line 1
    iget-object v0, p0, Ll/b0;->i:Ll/m0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ll/m0;->l()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_2

    .line 8
    .line 9
    if-eqz p1, :cond_1

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    if-ne p1, v1, :cond_0

    .line 13
    .line 14
    iget-object p1, v0, Ll/m0;->j:Landroid/content/Context;

    .line 15
    .line 16
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    const/high16 v1, 0x41400000    # 12.0f

    .line 25
    .line 26
    const/4 v2, 0x2

    .line 27
    invoke-static {v2, v1, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    const/high16 v3, 0x42e00000    # 112.0f

    .line 32
    .line 33
    invoke-static {v2, v3, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    const/high16 v2, 0x3f800000    # 1.0f

    .line 38
    .line 39
    invoke-virtual {v0, v1, p1, v2}, Ll/m0;->m(FFF)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0}, Ll/m0;->j()Z

    .line 43
    .line 44
    .line 45
    move-result p1

    .line 46
    if-eqz p1, :cond_2

    .line 47
    .line 48
    invoke-virtual {v0}, Ll/m0;->b()V

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 53
    .line 54
    new-instance v1, Ljava/lang/StringBuilder;

    .line 55
    .line 56
    const-string v2, "Unknown auto-size text type: "

    .line 57
    .line 58
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    throw v0

    .line 72
    :cond_1
    const/4 p1, 0x0

    .line 73
    iput p1, v0, Ll/m0;->a:I

    .line 74
    .line 75
    const/high16 v1, -0x40800000    # -1.0f

    .line 76
    .line 77
    iput v1, v0, Ll/m0;->d:F

    .line 78
    .line 79
    iput v1, v0, Ll/m0;->e:F

    .line 80
    .line 81
    iput v1, v0, Ll/m0;->c:F

    .line 82
    .line 83
    new-array v1, p1, [I

    .line 84
    .line 85
    iput-object v1, v0, Ll/m0;->f:[I

    .line 86
    .line 87
    iput-boolean p1, v0, Ll/m0;->b:Z

    .line 88
    .line 89
    :cond_2
    :goto_0
    return-void
.end method

.method public final l(Landroid/content/res/ColorStateList;)V
    .locals 1

    .line 1
    iget-object v0, p0, Ll/b0;->h:Ll/l1;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ll/l1;

    .line 6
    .line 7
    invoke-direct {v0}, Ll/l1;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Ll/b0;->h:Ll/l1;

    .line 11
    .line 12
    :cond_0
    iget-object v0, p0, Ll/b0;->h:Ll/l1;

    .line 13
    .line 14
    iput-object p1, v0, Ll/l1;->a:Landroid/content/res/ColorStateList;

    .line 15
    .line 16
    if-eqz p1, :cond_1

    .line 17
    .line 18
    const/4 p1, 0x1

    .line 19
    goto :goto_0

    .line 20
    :cond_1
    const/4 p1, 0x0

    .line 21
    :goto_0
    iput-boolean p1, v0, Ll/l1;->d:Z

    .line 22
    .line 23
    iput-object v0, p0, Ll/b0;->b:Ll/l1;

    .line 24
    .line 25
    iput-object v0, p0, Ll/b0;->c:Ll/l1;

    .line 26
    .line 27
    iput-object v0, p0, Ll/b0;->d:Ll/l1;

    .line 28
    .line 29
    iput-object v0, p0, Ll/b0;->e:Ll/l1;

    .line 30
    .line 31
    iput-object v0, p0, Ll/b0;->f:Ll/l1;

    .line 32
    .line 33
    iput-object v0, p0, Ll/b0;->g:Ll/l1;

    .line 34
    .line 35
    return-void
.end method

.method public final m(Landroid/graphics/PorterDuff$Mode;)V
    .locals 1

    .line 1
    iget-object v0, p0, Ll/b0;->h:Ll/l1;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ll/l1;

    .line 6
    .line 7
    invoke-direct {v0}, Ll/l1;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Ll/b0;->h:Ll/l1;

    .line 11
    .line 12
    :cond_0
    iget-object v0, p0, Ll/b0;->h:Ll/l1;

    .line 13
    .line 14
    iput-object p1, v0, Ll/l1;->b:Landroid/graphics/PorterDuff$Mode;

    .line 15
    .line 16
    if-eqz p1, :cond_1

    .line 17
    .line 18
    const/4 p1, 0x1

    .line 19
    goto :goto_0

    .line 20
    :cond_1
    const/4 p1, 0x0

    .line 21
    :goto_0
    iput-boolean p1, v0, Ll/l1;->c:Z

    .line 22
    .line 23
    iput-object v0, p0, Ll/b0;->b:Ll/l1;

    .line 24
    .line 25
    iput-object v0, p0, Ll/b0;->c:Ll/l1;

    .line 26
    .line 27
    iput-object v0, p0, Ll/b0;->d:Ll/l1;

    .line 28
    .line 29
    iput-object v0, p0, Ll/b0;->e:Ll/l1;

    .line 30
    .line 31
    iput-object v0, p0, Ll/b0;->f:Ll/l1;

    .line 32
    .line 33
    iput-object v0, p0, Ll/b0;->g:Ll/l1;

    .line 34
    .line 35
    return-void
.end method

.method public final n(Landroid/content/Context;LO/g;)V
    .locals 11

    .line 1
    iget v0, p0, Ll/b0;->j:I

    .line 2
    .line 3
    iget-object v1, p2, LO/g;->c:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Landroid/content/res/TypedArray;

    .line 6
    .line 7
    const/4 v2, 0x2

    .line 8
    invoke-virtual {v1, v2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    iput v0, p0, Ll/b0;->j:I

    .line 13
    .line 14
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 15
    .line 16
    const/16 v3, 0x1c

    .line 17
    .line 18
    const/4 v4, -0x1

    .line 19
    if-lt v0, v3, :cond_0

    .line 20
    .line 21
    const/16 v5, 0xb

    .line 22
    .line 23
    invoke-virtual {v1, v5, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    iput v5, p0, Ll/b0;->k:I

    .line 28
    .line 29
    if-eq v5, v4, :cond_0

    .line 30
    .line 31
    iget v5, p0, Ll/b0;->j:I

    .line 32
    .line 33
    and-int/2addr v5, v2

    .line 34
    iput v5, p0, Ll/b0;->j:I

    .line 35
    .line 36
    :cond_0
    const/16 v5, 0xa

    .line 37
    .line 38
    invoke-virtual {v1, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 39
    .line 40
    .line 41
    move-result v6

    .line 42
    const/16 v7, 0xc

    .line 43
    .line 44
    const/4 v8, 0x0

    .line 45
    const/4 v9, 0x1

    .line 46
    if-nez v6, :cond_6

    .line 47
    .line 48
    invoke-virtual {v1, v7}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 49
    .line 50
    .line 51
    move-result v6

    .line 52
    if-eqz v6, :cond_1

    .line 53
    .line 54
    goto :goto_1

    .line 55
    :cond_1
    invoke-virtual {v1, v9}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 56
    .line 57
    .line 58
    move-result p1

    .line 59
    if-eqz p1, :cond_5

    .line 60
    .line 61
    iput-boolean v8, p0, Ll/b0;->m:Z

    .line 62
    .line 63
    invoke-virtual {v1, v9, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 64
    .line 65
    .line 66
    move-result p1

    .line 67
    if-eq p1, v9, :cond_4

    .line 68
    .line 69
    if-eq p1, v2, :cond_3

    .line 70
    .line 71
    const/4 p2, 0x3

    .line 72
    if-eq p1, p2, :cond_2

    .line 73
    .line 74
    goto :goto_0

    .line 75
    :cond_2
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    .line 76
    .line 77
    iput-object p1, p0, Ll/b0;->l:Landroid/graphics/Typeface;

    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_3
    sget-object p1, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    .line 81
    .line 82
    iput-object p1, p0, Ll/b0;->l:Landroid/graphics/Typeface;

    .line 83
    .line 84
    goto :goto_0

    .line 85
    :cond_4
    sget-object p1, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    .line 86
    .line 87
    iput-object p1, p0, Ll/b0;->l:Landroid/graphics/Typeface;

    .line 88
    .line 89
    :cond_5
    :goto_0
    return-void

    .line 90
    :cond_6
    :goto_1
    const/4 v6, 0x0

    .line 91
    iput-object v6, p0, Ll/b0;->l:Landroid/graphics/Typeface;

    .line 92
    .line 93
    invoke-virtual {v1, v7}, Landroid/content/res/TypedArray;->hasValue(I)Z

    .line 94
    .line 95
    .line 96
    move-result v6

    .line 97
    if-eqz v6, :cond_7

    .line 98
    .line 99
    const/16 v5, 0xc

    .line 100
    .line 101
    :cond_7
    iget v6, p0, Ll/b0;->k:I

    .line 102
    .line 103
    iget v7, p0, Ll/b0;->j:I

    .line 104
    .line 105
    invoke-virtual {p1}, Landroid/content/Context;->isRestricted()Z

    .line 106
    .line 107
    .line 108
    move-result p1

    .line 109
    if-nez p1, :cond_c

    .line 110
    .line 111
    new-instance p1, Ljava/lang/ref/WeakReference;

    .line 112
    .line 113
    iget-object v10, p0, Ll/b0;->a:Landroid/widget/TextView;

    .line 114
    .line 115
    invoke-direct {p1, v10}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 116
    .line 117
    .line 118
    new-instance v10, Ll/V;

    .line 119
    .line 120
    invoke-direct {v10, p0, v6, v7, p1}, Ll/V;-><init>(Ll/b0;IILjava/lang/ref/WeakReference;)V

    .line 121
    .line 122
    .line 123
    :try_start_0
    iget p1, p0, Ll/b0;->j:I

    .line 124
    .line 125
    invoke-virtual {p2, v5, p1, v10}, LO/g;->s(IILl/V;)Landroid/graphics/Typeface;

    .line 126
    .line 127
    .line 128
    move-result-object p1

    .line 129
    if-eqz p1, :cond_a

    .line 130
    .line 131
    if-lt v0, v3, :cond_9

    .line 132
    .line 133
    iget p2, p0, Ll/b0;->k:I

    .line 134
    .line 135
    if-eq p2, v4, :cond_9

    .line 136
    .line 137
    invoke-static {p1, v8}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    .line 138
    .line 139
    .line 140
    move-result-object p1

    .line 141
    iget p2, p0, Ll/b0;->k:I

    .line 142
    .line 143
    iget v0, p0, Ll/b0;->j:I

    .line 144
    .line 145
    and-int/2addr v0, v2

    .line 146
    if-eqz v0, :cond_8

    .line 147
    .line 148
    const/4 v0, 0x1

    .line 149
    goto :goto_2

    .line 150
    :cond_8
    const/4 v0, 0x0

    .line 151
    :goto_2
    invoke-static {p1, p2, v0}, Ll/a0;->a(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    iput-object p1, p0, Ll/b0;->l:Landroid/graphics/Typeface;

    .line 156
    .line 157
    goto :goto_3

    .line 158
    :catch_0
    nop

    .line 159
    goto :goto_5

    .line 160
    :cond_9
    iput-object p1, p0, Ll/b0;->l:Landroid/graphics/Typeface;

    .line 161
    .line 162
    :cond_a
    :goto_3
    iget-object p1, p0, Ll/b0;->l:Landroid/graphics/Typeface;

    .line 163
    .line 164
    if-nez p1, :cond_b

    .line 165
    .line 166
    const/4 p1, 0x1

    .line 167
    goto :goto_4

    .line 168
    :cond_b
    const/4 p1, 0x0

    .line 169
    :goto_4
    iput-boolean p1, p0, Ll/b0;->m:Z
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 170
    .line 171
    :cond_c
    :goto_5
    iget-object p1, p0, Ll/b0;->l:Landroid/graphics/Typeface;

    .line 172
    .line 173
    if-nez p1, :cond_f

    .line 174
    .line 175
    invoke-virtual {v1, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object p1

    .line 179
    if-eqz p1, :cond_f

    .line 180
    .line 181
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 182
    .line 183
    if-lt p2, v3, :cond_e

    .line 184
    .line 185
    iget p2, p0, Ll/b0;->k:I

    .line 186
    .line 187
    if-eq p2, v4, :cond_e

    .line 188
    .line 189
    invoke-static {p1, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    .line 190
    .line 191
    .line 192
    move-result-object p1

    .line 193
    iget p2, p0, Ll/b0;->k:I

    .line 194
    .line 195
    iget v0, p0, Ll/b0;->j:I

    .line 196
    .line 197
    and-int/2addr v0, v2

    .line 198
    if-eqz v0, :cond_d

    .line 199
    .line 200
    const/4 v8, 0x1

    .line 201
    :cond_d
    invoke-static {p1, p2, v8}, Ll/a0;->a(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    .line 202
    .line 203
    .line 204
    move-result-object p1

    .line 205
    iput-object p1, p0, Ll/b0;->l:Landroid/graphics/Typeface;

    .line 206
    .line 207
    goto :goto_6

    .line 208
    :cond_e
    iget p2, p0, Ll/b0;->j:I

    .line 209
    .line 210
    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    .line 211
    .line 212
    .line 213
    move-result-object p1

    .line 214
    iput-object p1, p0, Ll/b0;->l:Landroid/graphics/Typeface;

    .line 215
    .line 216
    :cond_f
    :goto_6
    return-void
.end method
