.class public final Lq0/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final u:Z

.field public static final v:Z


# instance fields
.field public final a:Lcom/google/android/material/button/MaterialButton;

.field public b:LF0/k;

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field public i:Landroid/graphics/PorterDuff$Mode;

.field public j:Landroid/content/res/ColorStateList;

.field public k:Landroid/content/res/ColorStateList;

.field public l:Landroid/content/res/ColorStateList;

.field public m:Landroid/graphics/drawable/Drawable;

.field public n:Z

.field public o:Z

.field public p:Z

.field public q:Z

.field public r:Z

.field public s:Landroid/graphics/drawable/LayerDrawable;

.field public t:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    const/16 v3, 0x15

    .line 6
    .line 7
    if-lt v0, v3, :cond_0

    .line 8
    .line 9
    const/4 v4, 0x1

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/4 v4, 0x0

    .line 12
    :goto_0
    sput-boolean v4, Lq0/c;->u:Z

    .line 13
    .line 14
    if-lt v0, v3, :cond_1

    .line 15
    .line 16
    const/16 v3, 0x16

    .line 17
    .line 18
    if-gt v0, v3, :cond_1

    .line 19
    .line 20
    const/4 v1, 0x1

    .line 21
    :cond_1
    sput-boolean v1, Lq0/c;->v:Z

    .line 22
    .line 23
    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/button/MaterialButton;LF0/k;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lq0/c;->n:Z

    .line 6
    .line 7
    iput-boolean v0, p0, Lq0/c;->o:Z

    .line 8
    .line 9
    iput-boolean v0, p0, Lq0/c;->p:Z

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    iput-boolean v0, p0, Lq0/c;->r:Z

    .line 13
    .line 14
    iput-object p1, p0, Lq0/c;->a:Lcom/google/android/material/button/MaterialButton;

    .line 15
    .line 16
    iput-object p2, p0, Lq0/c;->b:LF0/k;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final a()LF0/v;
    .locals 3

    .line 1
    iget-object v0, p0, Lq0/c;->s:Landroid/graphics/drawable/LayerDrawable;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x1

    .line 10
    if-le v0, v1, :cond_1

    .line 11
    .line 12
    iget-object v0, p0, Lq0/c;->s:Landroid/graphics/drawable/LayerDrawable;

    .line 13
    .line 14
    invoke-virtual {v0}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    const/4 v2, 0x2

    .line 19
    if-le v0, v2, :cond_0

    .line 20
    .line 21
    iget-object v0, p0, Lq0/c;->s:Landroid/graphics/drawable/LayerDrawable;

    .line 22
    .line 23
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    check-cast v0, LF0/v;

    .line 28
    .line 29
    return-object v0

    .line 30
    :cond_0
    iget-object v0, p0, Lq0/c;->s:Landroid/graphics/drawable/LayerDrawable;

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    check-cast v0, LF0/v;

    .line 37
    .line 38
    return-object v0

    .line 39
    :cond_1
    const/4 v0, 0x0

    .line 40
    return-object v0
.end method

.method public final b(Z)LF0/g;
    .locals 2

    .line 1
    iget-object v0, p0, Lq0/c;->s:Landroid/graphics/drawable/LayerDrawable;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-lez v0, :cond_1

    .line 10
    .line 11
    sget-boolean v0, Lq0/c;->u:Z

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-object v0, p0, Lq0/c;->s:Landroid/graphics/drawable/LayerDrawable;

    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    check-cast v0, Landroid/graphics/drawable/InsetDrawable;

    .line 23
    .line 24
    invoke-static {v0}, Lf0/a;->a(Landroid/graphics/drawable/InsetDrawable;)Landroid/graphics/drawable/Drawable;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    check-cast v0, Landroid/graphics/drawable/LayerDrawable;

    .line 29
    .line 30
    xor-int/lit8 p1, p1, 0x1

    .line 31
    .line 32
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    check-cast p1, LF0/g;

    .line 37
    .line 38
    return-object p1

    .line 39
    :cond_0
    iget-object v0, p0, Lq0/c;->s:Landroid/graphics/drawable/LayerDrawable;

    .line 40
    .line 41
    xor-int/lit8 p1, p1, 0x1

    .line 42
    .line 43
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    check-cast p1, LF0/g;

    .line 48
    .line 49
    return-object p1

    .line 50
    :cond_1
    const/4 p1, 0x0

    .line 51
    return-object p1
.end method

.method public final c(LF0/k;)V
    .locals 4

    .line 1
    iput-object p1, p0, Lq0/c;->b:LF0/k;

    .line 2
    .line 3
    sget-boolean v0, Lq0/c;->v:Z

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-boolean v0, p0, Lq0/c;->o:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    iget-object p1, p0, Lq0/c;->a:Lcom/google/android/material/button/MaterialButton;

    .line 12
    .line 13
    invoke-static {p1}, LL/Z;->q(Landroid/view/View;)I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    invoke-static {p1}, LL/Z;->p(Landroid/view/View;)I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    invoke-virtual {p0}, Lq0/c;->e()V

    .line 30
    .line 31
    .line 32
    invoke-static {p1, v0, v1, v2, v3}, LL/Z;->P(Landroid/view/View;IIII)V

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_0
    const/4 v0, 0x0

    .line 37
    invoke-virtual {p0, v0}, Lq0/c;->b(Z)LF0/g;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    if-eqz v1, :cond_1

    .line 42
    .line 43
    invoke-virtual {p0, v0}, Lq0/c;->b(Z)LF0/g;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-virtual {v0, p1}, LF0/g;->setShapeAppearanceModel(LF0/k;)V

    .line 48
    .line 49
    .line 50
    :cond_1
    const/4 v0, 0x1

    .line 51
    invoke-virtual {p0, v0}, Lq0/c;->b(Z)LF0/g;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    if-eqz v1, :cond_2

    .line 56
    .line 57
    invoke-virtual {p0, v0}, Lq0/c;->b(Z)LF0/g;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    invoke-virtual {v0, p1}, LF0/g;->setShapeAppearanceModel(LF0/k;)V

    .line 62
    .line 63
    .line 64
    :cond_2
    invoke-virtual {p0}, Lq0/c;->a()LF0/v;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    if-eqz v0, :cond_3

    .line 69
    .line 70
    invoke-virtual {p0}, Lq0/c;->a()LF0/v;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    invoke-interface {v0, p1}, LF0/v;->setShapeAppearanceModel(LF0/k;)V

    .line 75
    .line 76
    .line 77
    :cond_3
    :goto_0
    return-void
.end method

.method public final d(II)V
    .locals 8

    .line 1
    iget-object v0, p0, Lq0/c;->a:Lcom/google/android/material/button/MaterialButton;

    .line 2
    .line 3
    invoke-static {v0}, LL/Z;->q(Landroid/view/View;)I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    invoke-static {v0}, LL/Z;->p(Landroid/view/View;)I

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    .line 16
    .line 17
    .line 18
    move-result v4

    .line 19
    iget v5, p0, Lq0/c;->e:I

    .line 20
    .line 21
    iget v6, p0, Lq0/c;->f:I

    .line 22
    .line 23
    iput p2, p0, Lq0/c;->f:I

    .line 24
    .line 25
    iput p1, p0, Lq0/c;->e:I

    .line 26
    .line 27
    iget-boolean v7, p0, Lq0/c;->o:Z

    .line 28
    .line 29
    if-nez v7, :cond_0

    .line 30
    .line 31
    invoke-virtual {p0}, Lq0/c;->e()V

    .line 32
    .line 33
    .line 34
    :cond_0
    add-int/2addr v2, p1

    .line 35
    sub-int/2addr v2, v5

    .line 36
    add-int/2addr v4, p2

    .line 37
    sub-int/2addr v4, v6

    .line 38
    invoke-static {v0, v1, v2, v3, v4}, LL/Z;->P(Landroid/view/View;IIII)V

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public final e()V
    .locals 14

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x2

    .line 3
    const/4 v2, 0x0

    .line 4
    new-instance v3, LF0/g;

    .line 5
    .line 6
    iget-object v4, p0, Lq0/c;->b:LF0/k;

    .line 7
    .line 8
    invoke-direct {v3, v4}, LF0/g;-><init>(LF0/k;)V

    .line 9
    .line 10
    .line 11
    iget-object v4, p0, Lq0/c;->a:Lcom/google/android/material/button/MaterialButton;

    .line 12
    .line 13
    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 14
    .line 15
    .line 16
    move-result-object v5

    .line 17
    invoke-virtual {v3, v5}, LF0/g;->i(Landroid/content/Context;)V

    .line 18
    .line 19
    .line 20
    iget-object v5, p0, Lq0/c;->j:Landroid/content/res/ColorStateList;

    .line 21
    .line 22
    invoke-static {v3, v5}, LA0/a;->h0(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;)V

    .line 23
    .line 24
    .line 25
    iget-object v5, p0, Lq0/c;->i:Landroid/graphics/PorterDuff$Mode;

    .line 26
    .line 27
    if-eqz v5, :cond_0

    .line 28
    .line 29
    invoke-static {v3, v5}, LA0/a;->i0(Landroid/graphics/drawable/Drawable;Landroid/graphics/PorterDuff$Mode;)V

    .line 30
    .line 31
    .line 32
    :cond_0
    iget v5, p0, Lq0/c;->h:I

    .line 33
    .line 34
    int-to-float v5, v5

    .line 35
    iget-object v6, p0, Lq0/c;->k:Landroid/content/res/ColorStateList;

    .line 36
    .line 37
    iget-object v7, v3, LF0/g;->a:LF0/f;

    .line 38
    .line 39
    iput v5, v7, LF0/f;->j:F

    .line 40
    .line 41
    invoke-virtual {v3}, LF0/g;->invalidateSelf()V

    .line 42
    .line 43
    .line 44
    iget-object v5, v3, LF0/g;->a:LF0/f;

    .line 45
    .line 46
    iget-object v7, v5, LF0/f;->d:Landroid/content/res/ColorStateList;

    .line 47
    .line 48
    if-eq v7, v6, :cond_1

    .line 49
    .line 50
    iput-object v6, v5, LF0/f;->d:Landroid/content/res/ColorStateList;

    .line 51
    .line 52
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getState()[I

    .line 53
    .line 54
    .line 55
    move-result-object v5

    .line 56
    invoke-virtual {v3, v5}, LF0/g;->onStateChange([I)Z

    .line 57
    .line 58
    .line 59
    :cond_1
    new-instance v5, LF0/g;

    .line 60
    .line 61
    iget-object v6, p0, Lq0/c;->b:LF0/k;

    .line 62
    .line 63
    invoke-direct {v5, v6}, LF0/g;-><init>(LF0/k;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v5, v2}, LF0/g;->setTint(I)V

    .line 67
    .line 68
    .line 69
    iget v6, p0, Lq0/c;->h:I

    .line 70
    .line 71
    int-to-float v6, v6

    .line 72
    iget-boolean v7, p0, Lq0/c;->n:Z

    .line 73
    .line 74
    if-eqz v7, :cond_2

    .line 75
    .line 76
    const v7, 0x7f040123

    .line 77
    .line 78
    .line 79
    invoke-static {v4, v7}, Lm/a;->c(Landroid/view/View;I)I

    .line 80
    .line 81
    .line 82
    move-result v7

    .line 83
    goto :goto_0

    .line 84
    :cond_2
    const/4 v7, 0x0

    .line 85
    :goto_0
    iget-object v8, v5, LF0/g;->a:LF0/f;

    .line 86
    .line 87
    iput v6, v8, LF0/f;->j:F

    .line 88
    .line 89
    invoke-virtual {v5}, LF0/g;->invalidateSelf()V

    .line 90
    .line 91
    .line 92
    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    .line 93
    .line 94
    .line 95
    move-result-object v6

    .line 96
    iget-object v7, v5, LF0/g;->a:LF0/f;

    .line 97
    .line 98
    iget-object v8, v7, LF0/f;->d:Landroid/content/res/ColorStateList;

    .line 99
    .line 100
    if-eq v8, v6, :cond_3

    .line 101
    .line 102
    iput-object v6, v7, LF0/f;->d:Landroid/content/res/ColorStateList;

    .line 103
    .line 104
    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getState()[I

    .line 105
    .line 106
    .line 107
    move-result-object v6

    .line 108
    invoke-virtual {v5, v6}, LF0/g;->onStateChange([I)Z

    .line 109
    .line 110
    .line 111
    :cond_3
    sget-boolean v6, Lq0/c;->u:Z

    .line 112
    .line 113
    if-eqz v6, :cond_4

    .line 114
    .line 115
    new-instance v6, LF0/g;

    .line 116
    .line 117
    iget-object v7, p0, Lq0/c;->b:LF0/k;

    .line 118
    .line 119
    invoke-direct {v6, v7}, LF0/g;-><init>(LF0/k;)V

    .line 120
    .line 121
    .line 122
    iput-object v6, p0, Lq0/c;->m:Landroid/graphics/drawable/Drawable;

    .line 123
    .line 124
    const/4 v7, -0x1

    .line 125
    invoke-static {v6, v7}, LA0/a;->g0(Landroid/graphics/drawable/Drawable;I)V

    .line 126
    .line 127
    .line 128
    new-instance v6, Landroid/graphics/drawable/RippleDrawable;

    .line 129
    .line 130
    iget-object v7, p0, Lq0/c;->l:Landroid/content/res/ColorStateList;

    .line 131
    .line 132
    invoke-static {v7}, LD0/d;->b(Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;

    .line 133
    .line 134
    .line 135
    move-result-object v7

    .line 136
    new-instance v9, Landroid/graphics/drawable/LayerDrawable;

    .line 137
    .line 138
    new-array v1, v1, [Landroid/graphics/drawable/Drawable;

    .line 139
    .line 140
    aput-object v5, v1, v2

    .line 141
    .line 142
    aput-object v3, v1, v0

    .line 143
    .line 144
    invoke-direct {v9, v1}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 145
    .line 146
    .line 147
    new-instance v0, Landroid/graphics/drawable/InsetDrawable;

    .line 148
    .line 149
    iget v10, p0, Lq0/c;->c:I

    .line 150
    .line 151
    iget v11, p0, Lq0/c;->e:I

    .line 152
    .line 153
    iget v12, p0, Lq0/c;->d:I

    .line 154
    .line 155
    iget v13, p0, Lq0/c;->f:I

    .line 156
    .line 157
    move-object v8, v0

    .line 158
    invoke-direct/range {v8 .. v13}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    .line 159
    .line 160
    .line 161
    iget-object v1, p0, Lq0/c;->m:Landroid/graphics/drawable/Drawable;

    .line 162
    .line 163
    invoke-direct {v6, v7, v0, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 164
    .line 165
    .line 166
    iput-object v6, p0, Lq0/c;->s:Landroid/graphics/drawable/LayerDrawable;

    .line 167
    .line 168
    goto :goto_1

    .line 169
    :cond_4
    new-instance v6, LD0/b;

    .line 170
    .line 171
    iget-object v7, p0, Lq0/c;->b:LF0/k;

    .line 172
    .line 173
    new-instance v8, LD0/a;

    .line 174
    .line 175
    new-instance v9, LF0/g;

    .line 176
    .line 177
    invoke-direct {v9, v7}, LF0/g;-><init>(LF0/k;)V

    .line 178
    .line 179
    .line 180
    invoke-direct {v8, v9}, LD0/a;-><init>(LF0/g;)V

    .line 181
    .line 182
    .line 183
    invoke-direct {v6, v8}, LD0/b;-><init>(LD0/a;)V

    .line 184
    .line 185
    .line 186
    iput-object v6, p0, Lq0/c;->m:Landroid/graphics/drawable/Drawable;

    .line 187
    .line 188
    iget-object v7, p0, Lq0/c;->l:Landroid/content/res/ColorStateList;

    .line 189
    .line 190
    invoke-static {v7}, LD0/d;->b(Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;

    .line 191
    .line 192
    .line 193
    move-result-object v7

    .line 194
    invoke-static {v6, v7}, LA0/a;->h0(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;)V

    .line 195
    .line 196
    .line 197
    new-instance v9, Landroid/graphics/drawable/LayerDrawable;

    .line 198
    .line 199
    iget-object v6, p0, Lq0/c;->m:Landroid/graphics/drawable/Drawable;

    .line 200
    .line 201
    const/4 v7, 0x3

    .line 202
    new-array v7, v7, [Landroid/graphics/drawable/Drawable;

    .line 203
    .line 204
    aput-object v5, v7, v2

    .line 205
    .line 206
    aput-object v3, v7, v0

    .line 207
    .line 208
    aput-object v6, v7, v1

    .line 209
    .line 210
    invoke-direct {v9, v7}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 211
    .line 212
    .line 213
    iput-object v9, p0, Lq0/c;->s:Landroid/graphics/drawable/LayerDrawable;

    .line 214
    .line 215
    new-instance v6, Landroid/graphics/drawable/InsetDrawable;

    .line 216
    .line 217
    iget v10, p0, Lq0/c;->c:I

    .line 218
    .line 219
    iget v11, p0, Lq0/c;->e:I

    .line 220
    .line 221
    iget v12, p0, Lq0/c;->d:I

    .line 222
    .line 223
    iget v13, p0, Lq0/c;->f:I

    .line 224
    .line 225
    move-object v8, v6

    .line 226
    invoke-direct/range {v8 .. v13}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    .line 227
    .line 228
    .line 229
    :goto_1
    invoke-virtual {v4, v6}, Lcom/google/android/material/button/MaterialButton;->setInternalBackground(Landroid/graphics/drawable/Drawable;)V

    .line 230
    .line 231
    .line 232
    invoke-virtual {p0, v2}, Lq0/c;->b(Z)LF0/g;

    .line 233
    .line 234
    .line 235
    move-result-object v0

    .line 236
    if-eqz v0, :cond_5

    .line 237
    .line 238
    iget v1, p0, Lq0/c;->t:I

    .line 239
    .line 240
    int-to-float v1, v1

    .line 241
    invoke-virtual {v0, v1}, LF0/g;->j(F)V

    .line 242
    .line 243
    .line 244
    invoke-virtual {v4}, Landroid/view/View;->getDrawableState()[I

    .line 245
    .line 246
    .line 247
    move-result-object v1

    .line 248
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 249
    .line 250
    .line 251
    :cond_5
    return-void
.end method

.method public final f()V
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Lq0/c;->b(Z)LF0/g;

    .line 3
    .line 4
    .line 5
    move-result-object v1

    .line 6
    const/4 v2, 0x1

    .line 7
    invoke-virtual {p0, v2}, Lq0/c;->b(Z)LF0/g;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    if-eqz v1, :cond_2

    .line 12
    .line 13
    iget v3, p0, Lq0/c;->h:I

    .line 14
    .line 15
    int-to-float v3, v3

    .line 16
    iget-object v4, p0, Lq0/c;->k:Landroid/content/res/ColorStateList;

    .line 17
    .line 18
    iget-object v5, v1, LF0/g;->a:LF0/f;

    .line 19
    .line 20
    iput v3, v5, LF0/f;->j:F

    .line 21
    .line 22
    invoke-virtual {v1}, LF0/g;->invalidateSelf()V

    .line 23
    .line 24
    .line 25
    iget-object v3, v1, LF0/g;->a:LF0/f;

    .line 26
    .line 27
    iget-object v5, v3, LF0/f;->d:Landroid/content/res/ColorStateList;

    .line 28
    .line 29
    if-eq v5, v4, :cond_0

    .line 30
    .line 31
    iput-object v4, v3, LF0/f;->d:Landroid/content/res/ColorStateList;

    .line 32
    .line 33
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getState()[I

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    invoke-virtual {v1, v3}, LF0/g;->onStateChange([I)Z

    .line 38
    .line 39
    .line 40
    :cond_0
    if-eqz v2, :cond_2

    .line 41
    .line 42
    iget v1, p0, Lq0/c;->h:I

    .line 43
    .line 44
    int-to-float v1, v1

    .line 45
    iget-boolean v3, p0, Lq0/c;->n:Z

    .line 46
    .line 47
    if-eqz v3, :cond_1

    .line 48
    .line 49
    iget-object v0, p0, Lq0/c;->a:Lcom/google/android/material/button/MaterialButton;

    .line 50
    .line 51
    const v3, 0x7f040123

    .line 52
    .line 53
    .line 54
    invoke-static {v0, v3}, Lm/a;->c(Landroid/view/View;I)I

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    :cond_1
    iget-object v3, v2, LF0/g;->a:LF0/f;

    .line 59
    .line 60
    iput v1, v3, LF0/f;->j:F

    .line 61
    .line 62
    invoke-virtual {v2}, LF0/g;->invalidateSelf()V

    .line 63
    .line 64
    .line 65
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    iget-object v1, v2, LF0/g;->a:LF0/f;

    .line 70
    .line 71
    iget-object v3, v1, LF0/f;->d:Landroid/content/res/ColorStateList;

    .line 72
    .line 73
    if-eq v3, v0, :cond_2

    .line 74
    .line 75
    iput-object v0, v1, LF0/f;->d:Landroid/content/res/ColorStateList;

    .line 76
    .line 77
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getState()[I

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    invoke-virtual {v2, v0}, LF0/g;->onStateChange([I)Z

    .line 82
    .line 83
    .line 84
    :cond_2
    return-void
.end method
