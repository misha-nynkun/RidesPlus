.class public final Lm/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile b:Lm/a;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>(B)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    .line 2
    invoke-direct {p0, p1}, Lm/a;-><init>(B)V

    .line 3
    new-instance p1, Lm/a;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Lm/a;-><init>(I)V

    .line 4
    iput-object p1, p0, Lm/a;->a:Ljava/lang/Object;

    return-void

    :pswitch_0
    const/4 p1, 0x0

    .line 5
    invoke-direct {p0, p1}, Lm/a;-><init>(B)V

    .line 6
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm/a;->a:Ljava/lang/Object;

    .line 7
    new-instance p1, Lm/b;

    invoke-direct {p1}, Lm/b;-><init>()V

    const/4 v0, 0x4

    invoke-static {v0, p1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public static a(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x17

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v0, 0x0

    .line 10
    :goto_0
    if-nez p0, :cond_1

    .line 11
    .line 12
    const/4 p0, 0x0

    .line 13
    goto :goto_1

    .line 14
    :cond_1
    if-eqz p1, :cond_2

    .line 15
    .line 16
    invoke-static {p0}, LA0/a;->j0(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    if-eqz p2, :cond_3

    .line 25
    .line 26
    invoke-static {p0, p2}, LA0/a;->i0(Landroid/graphics/drawable/Drawable;Landroid/graphics/PorterDuff$Mode;)V

    .line 27
    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_2
    if-eqz v0, :cond_3

    .line 31
    .line 32
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 33
    .line 34
    .line 35
    :cond_3
    :goto_1
    return-object p0
.end method

.method public static b(Landroid/content/Context;II)I
    .locals 0

    .line 1
    invoke-static {p0, p1}, LA0/a;->R(Landroid/content/Context;I)Landroid/util/TypedValue;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-eqz p1, :cond_1

    .line 6
    .line 7
    iget p2, p1, Landroid/util/TypedValue;->resourceId:I

    .line 8
    .line 9
    if-eqz p2, :cond_0

    .line 10
    .line 11
    invoke-static {p0, p2}, LB/d;->c(Landroid/content/Context;I)I

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    iget p0, p1, Landroid/util/TypedValue;->data:I

    .line 17
    .line 18
    :goto_0
    return p0

    .line 19
    :cond_1
    return p2
.end method

.method public static c(Landroid/view/View;I)I
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-virtual {p0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-static {v1, p1, p0}, LA0/a;->V(Landroid/content/Context;ILjava/lang/String;)Landroid/util/TypedValue;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    iget p1, p0, Landroid/util/TypedValue;->resourceId:I

    .line 22
    .line 23
    if-eqz p1, :cond_0

    .line 24
    .line 25
    invoke-static {v0, p1}, LB/d;->c(Landroid/content/Context;I)I

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    goto :goto_0

    .line 30
    :cond_0
    iget p0, p0, Landroid/util/TypedValue;->data:I

    .line 31
    .line 32
    :goto_0
    return p0
.end method

.method public static d()Lm/a;
    .locals 3

    .line 1
    sget-object v0, Lm/a;->b:Lm/a;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-object v0, Lm/a;->b:Lm/a;

    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_0
    const-class v0, Lm/a;

    .line 9
    .line 10
    monitor-enter v0

    .line 11
    :try_start_0
    sget-object v1, Lm/a;->b:Lm/a;

    .line 12
    .line 13
    if-nez v1, :cond_1

    .line 14
    .line 15
    new-instance v1, Lm/a;

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    invoke-direct {v1, v2}, Lm/a;-><init>(I)V

    .line 19
    .line 20
    .line 21
    sput-object v1, Lm/a;->b:Lm/a;

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catchall_0
    move-exception v1

    .line 25
    goto :goto_1

    .line 26
    :cond_1
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    sget-object v0, Lm/a;->b:Lm/a;

    .line 28
    .line 29
    return-object v0

    .line 30
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 31
    throw v1
.end method

.method public static e(I)Z
    .locals 20

    .line 1
    if-eqz p0, :cond_5

    .line 2
    .line 3
    sget-object v1, LD/a;->a:Ljava/lang/ThreadLocal;

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    check-cast v2, [D

    .line 10
    .line 11
    const/4 v3, 0x3

    .line 12
    if-nez v2, :cond_0

    .line 13
    .line 14
    new-array v2, v3, [D

    .line 15
    .line 16
    invoke-virtual {v1, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    :cond_0
    invoke-static/range {p0 .. p0}, Landroid/graphics/Color;->red(I)I

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    invoke-static/range {p0 .. p0}, Landroid/graphics/Color;->green(I)I

    .line 24
    .line 25
    .line 26
    move-result v4

    .line 27
    invoke-static/range {p0 .. p0}, Landroid/graphics/Color;->blue(I)I

    .line 28
    .line 29
    .line 30
    move-result v5

    .line 31
    array-length v6, v2

    .line 32
    if-ne v6, v3, :cond_4

    .line 33
    .line 34
    int-to-double v6, v1

    .line 35
    const-wide v8, 0x406fe00000000000L    # 255.0

    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    .line 41
    .line 42
    .line 43
    div-double/2addr v6, v8

    .line 44
    const-wide v10, 0x4003333333333333L    # 2.4

    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    const-wide v12, 0x3ff0e147ae147ae1L    # 1.055

    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    const-wide v14, 0x3fac28f5c28f5c29L    # 0.055

    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    const-wide v16, 0x4029d70a3d70a3d7L    # 12.92

    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    const-wide v18, 0x3fa4b5dcc63f1412L    # 0.04045

    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    cmpg-double v1, v6, v18

    .line 70
    .line 71
    if-gez v1, :cond_1

    .line 72
    .line 73
    div-double v6, v6, v16

    .line 74
    .line 75
    goto :goto_0

    .line 76
    :cond_1
    add-double/2addr v6, v14

    .line 77
    div-double/2addr v6, v12

    .line 78
    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->pow(DD)D

    .line 79
    .line 80
    .line 81
    move-result-wide v6

    .line 82
    :goto_0
    int-to-double v3, v4

    .line 83
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    .line 84
    .line 85
    .line 86
    div-double/2addr v3, v8

    .line 87
    cmpg-double v1, v3, v18

    .line 88
    .line 89
    if-gez v1, :cond_2

    .line 90
    .line 91
    div-double v3, v3, v16

    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_2
    add-double/2addr v3, v14

    .line 95
    div-double/2addr v3, v12

    .line 96
    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->pow(DD)D

    .line 97
    .line 98
    .line 99
    move-result-wide v3

    .line 100
    :goto_1
    int-to-double v0, v5

    .line 101
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    .line 102
    .line 103
    .line 104
    div-double/2addr v0, v8

    .line 105
    cmpg-double v5, v0, v18

    .line 106
    .line 107
    if-gez v5, :cond_3

    .line 108
    .line 109
    div-double v0, v0, v16

    .line 110
    .line 111
    goto :goto_2

    .line 112
    :cond_3
    add-double/2addr v0, v14

    .line 113
    div-double/2addr v0, v12

    .line 114
    invoke-static {v0, v1, v10, v11}, Ljava/lang/Math;->pow(DD)D

    .line 115
    .line 116
    .line 117
    move-result-wide v0

    .line 118
    :goto_2
    const-wide v8, 0x3fda64c2f837b4a2L    # 0.4124

    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    mul-double v8, v8, v6

    .line 124
    .line 125
    const-wide v10, 0x3fd6e2eb1c432ca5L    # 0.3576

    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    mul-double v10, v10, v3

    .line 131
    .line 132
    add-double/2addr v10, v8

    .line 133
    const-wide v8, 0x3fc71a9fbe76c8b4L    # 0.1805

    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    mul-double v8, v8, v0

    .line 139
    .line 140
    add-double/2addr v8, v10

    .line 141
    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    .line 142
    .line 143
    mul-double v8, v8, v10

    .line 144
    .line 145
    const/4 v5, 0x0

    .line 146
    aput-wide v8, v2, v5

    .line 147
    .line 148
    const-wide v8, 0x3fcb367a0f9096bcL    # 0.2126

    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    mul-double v8, v8, v6

    .line 154
    .line 155
    const-wide v12, 0x3fe6e2eb1c432ca5L    # 0.7152

    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    mul-double v12, v12, v3

    .line 161
    .line 162
    add-double/2addr v12, v8

    .line 163
    const-wide v8, 0x3fb27bb2fec56d5dL    # 0.0722

    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    mul-double v8, v8, v0

    .line 169
    .line 170
    add-double/2addr v8, v12

    .line 171
    mul-double v8, v8, v10

    .line 172
    .line 173
    const/4 v12, 0x1

    .line 174
    aput-wide v8, v2, v12

    .line 175
    .line 176
    const-wide v13, 0x3f93c36113404ea5L    # 0.0193

    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    mul-double v6, v6, v13

    .line 182
    .line 183
    const-wide v13, 0x3fbe83e425aee632L    # 0.1192

    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    mul-double v3, v3, v13

    .line 189
    .line 190
    add-double/2addr v3, v6

    .line 191
    const-wide v6, 0x3fee6a7ef9db22d1L    # 0.9505

    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    mul-double v0, v0, v6

    .line 197
    .line 198
    add-double/2addr v0, v3

    .line 199
    mul-double v0, v0, v10

    .line 200
    .line 201
    const/4 v3, 0x2

    .line 202
    aput-wide v0, v2, v3

    .line 203
    .line 204
    div-double/2addr v8, v10

    .line 205
    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    .line 206
    .line 207
    cmpl-double v2, v8, v0

    .line 208
    .line 209
    if-lez v2, :cond_6

    .line 210
    .line 211
    const/4 v0, 0x1

    .line 212
    goto :goto_3

    .line 213
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 214
    .line 215
    const-string v1, "outXyz must have a length of 3."

    .line 216
    .line 217
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 218
    .line 219
    .line 220
    throw v0

    .line 221
    :cond_5
    const/4 v5, 0x0

    .line 222
    :cond_6
    const/4 v0, 0x0

    .line 223
    :goto_3
    return v0
.end method

.method public static f(FII)I
    .locals 1

    .line 1
    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    int-to-float v0, v0

    .line 6
    mul-float v0, v0, p0

    .line 7
    .line 8
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    invoke-static {p2, p0}, LD/a;->d(II)I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    invoke-static {p0, p1}, LD/a;->b(II)I

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    return p0
.end method

.method public static g(Landroid/graphics/drawable/Drawable;I)V
    .locals 4

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    goto :goto_0

    .line 5
    :cond_0
    const/4 v0, 0x0

    .line 6
    :goto_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 7
    .line 8
    const/16 v2, 0x15

    .line 9
    .line 10
    const/4 v3, 0x0

    .line 11
    if-ne v1, v2, :cond_2

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    .line 16
    .line 17
    invoke-virtual {p0, p1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 18
    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_1
    invoke-virtual {p0, v3}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 22
    .line 23
    .line 24
    goto :goto_1

    .line 25
    :cond_2
    if-eqz v0, :cond_3

    .line 26
    .line 27
    invoke-static {p0, p1}, LA0/a;->g0(Landroid/graphics/drawable/Drawable;I)V

    .line 28
    .line 29
    .line 30
    goto :goto_1

    .line 31
    :cond_3
    invoke-static {p0, v3}, LA0/a;->h0(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;)V

    .line 32
    .line 33
    .line 34
    :goto_1
    return-void
.end method

.method public static h(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;
    .locals 1

    .line 1
    if-eqz p1, :cond_1

    .line 2
    .line 3
    if-nez p2, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    const/4 v0, 0x0

    .line 11
    invoke-virtual {p1, p0, v0}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    new-instance p1, Landroid/graphics/PorterDuffColorFilter;

    .line 16
    .line 17
    invoke-direct {p1, p0, p2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    .line 18
    .line 19
    .line 20
    return-object p1

    .line 21
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method
