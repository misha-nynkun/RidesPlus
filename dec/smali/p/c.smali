.class public Lp/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lp/f;
.implements Lp/d;
.implements Lq0/a;
.implements LL/u;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lp/c;->a:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lp/c;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(LC/i;Landroid/content/Context;Landroid/content/res/ColorStateList;FFF)V
    .locals 7

    .line 1
    new-instance v6, Lp/g;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    move-object v0, v6

    .line 8
    move-object v2, p3

    .line 9
    move v3, p4

    .line 10
    move v4, p5

    .line 11
    move v5, p6

    .line 12
    invoke-direct/range {v0 .. v5}, Lp/g;-><init>(Landroid/content/res/Resources;Landroid/content/res/ColorStateList;FFF)V

    .line 13
    .line 14
    .line 15
    iget-object p2, p1, LC/i;->c:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast p2, Landroidx/cardview/widget/CardView;

    .line 18
    .line 19
    invoke-virtual {p2}, Landroidx/cardview/widget/CardView;->getPreventCornerOverlap()Z

    .line 20
    .line 21
    .line 22
    move-result p3

    .line 23
    iput-boolean p3, v6, Lp/g;->o:Z

    .line 24
    .line 25
    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 26
    .line 27
    .line 28
    iput-object v6, p1, LC/i;->b:Ljava/lang/Object;

    .line 29
    .line 30
    invoke-virtual {p2, v6}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0, p1}, Lp/c;->q(LC/i;)V

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public b(LC/i;F)V
    .locals 1

    .line 1
    iget-object p1, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast p1, Lp/g;

    .line 6
    .line 7
    iget v0, p1, Lp/g;->h:F

    .line 8
    .line 9
    invoke-virtual {p1, p2, v0}, Lp/g;->c(FF)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public c(LC/i;)F
    .locals 0

    .line 1
    iget-object p1, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast p1, Lp/g;

    .line 6
    .line 7
    iget p1, p1, Lp/g;->h:F

    .line 8
    .line 9
    return p1
.end method

.method public d(LC/i;)F
    .locals 0

    .line 1
    iget-object p1, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast p1, Lp/g;

    .line 6
    .line 7
    iget p1, p1, Lp/g;->f:F

    .line 8
    .line 9
    return p1
.end method

.method public e(LC/i;)F
    .locals 5

    .line 1
    iget-object p1, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast p1, Lp/g;

    .line 6
    .line 7
    iget v0, p1, Lp/g;->h:F

    .line 8
    .line 9
    iget v1, p1, Lp/g;->f:F

    .line 10
    .line 11
    iget v2, p1, Lp/g;->a:I

    .line 12
    .line 13
    int-to-float v2, v2

    .line 14
    add-float/2addr v1, v2

    .line 15
    const/high16 v3, 0x40000000    # 2.0f

    .line 16
    .line 17
    div-float v4, v0, v3

    .line 18
    .line 19
    add-float/2addr v4, v1

    .line 20
    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    mul-float v0, v0, v3

    .line 25
    .line 26
    iget p1, p1, Lp/g;->h:F

    .line 27
    .line 28
    add-float/2addr p1, v2

    .line 29
    mul-float p1, p1, v3

    .line 30
    .line 31
    add-float/2addr p1, v0

    .line 32
    return p1
.end method

.method public f(Landroid/graphics/Canvas;Landroid/graphics/RectF;FLandroid/graphics/Paint;)V
    .locals 16

    .line 1
    move-object/from16 v6, p1

    .line 2
    .line 3
    move-object/from16 v7, p2

    .line 4
    .line 5
    const/high16 v0, 0x40000000    # 2.0f

    .line 6
    .line 7
    mul-float v0, v0, p3

    .line 8
    .line 9
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    sub-float/2addr v1, v0

    .line 14
    const/high16 v8, 0x3f800000    # 1.0f

    .line 15
    .line 16
    sub-float v9, v1, v8

    .line 17
    .line 18
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    sub-float/2addr v1, v0

    .line 23
    sub-float v10, v1, v8

    .line 24
    .line 25
    cmpl-float v0, p3, v8

    .line 26
    .line 27
    if-ltz v0, :cond_0

    .line 28
    .line 29
    const/high16 v0, 0x3f000000    # 0.5f

    .line 30
    .line 31
    add-float v11, p3, v0

    .line 32
    .line 33
    move-object/from16 v12, p0

    .line 34
    .line 35
    iget-object v0, v12, Lp/c;->a:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v0, Lp/c;

    .line 38
    .line 39
    iget-object v1, v0, Lp/c;->a:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast v1, Landroid/graphics/RectF;

    .line 42
    .line 43
    neg-float v2, v11

    .line 44
    invoke-virtual {v1, v2, v2, v11, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 45
    .line 46
    .line 47
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 48
    .line 49
    .line 50
    move-result v13

    .line 51
    iget v1, v7, Landroid/graphics/RectF;->left:F

    .line 52
    .line 53
    add-float/2addr v1, v11

    .line 54
    iget v2, v7, Landroid/graphics/RectF;->top:F

    .line 55
    .line 56
    add-float/2addr v2, v11

    .line 57
    invoke-virtual {v6, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 58
    .line 59
    .line 60
    iget-object v0, v0, Lp/c;->a:Ljava/lang/Object;

    .line 61
    .line 62
    move-object v14, v0

    .line 63
    check-cast v14, Landroid/graphics/RectF;

    .line 64
    .line 65
    const/4 v4, 0x1

    .line 66
    const/high16 v2, 0x43340000    # 180.0f

    .line 67
    .line 68
    const/high16 v3, 0x42b40000    # 90.0f

    .line 69
    .line 70
    move-object/from16 v0, p1

    .line 71
    .line 72
    move-object v1, v14

    .line 73
    move-object/from16 v5, p4

    .line 74
    .line 75
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 76
    .line 77
    .line 78
    const/4 v15, 0x0

    .line 79
    invoke-virtual {v6, v9, v15}, Landroid/graphics/Canvas;->translate(FF)V

    .line 80
    .line 81
    .line 82
    const/high16 v5, 0x42b40000    # 90.0f

    .line 83
    .line 84
    invoke-virtual {v6, v5}, Landroid/graphics/Canvas;->rotate(F)V

    .line 85
    .line 86
    .line 87
    const/high16 v8, 0x42b40000    # 90.0f

    .line 88
    .line 89
    move-object/from16 v5, p4

    .line 90
    .line 91
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v6, v10, v15}, Landroid/graphics/Canvas;->translate(FF)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v6, v8}, Landroid/graphics/Canvas;->rotate(F)V

    .line 98
    .line 99
    .line 100
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {v6, v9, v15}, Landroid/graphics/Canvas;->translate(FF)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v6, v8}, Landroid/graphics/Canvas;->rotate(F)V

    .line 107
    .line 108
    .line 109
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v6, v13}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 113
    .line 114
    .line 115
    iget v0, v7, Landroid/graphics/RectF;->left:F

    .line 116
    .line 117
    add-float/2addr v0, v11

    .line 118
    const/high16 v8, 0x3f800000    # 1.0f

    .line 119
    .line 120
    sub-float v1, v0, v8

    .line 121
    .line 122
    iget v2, v7, Landroid/graphics/RectF;->top:F

    .line 123
    .line 124
    iget v0, v7, Landroid/graphics/RectF;->right:F

    .line 125
    .line 126
    sub-float/2addr v0, v11

    .line 127
    add-float v3, v0, v8

    .line 128
    .line 129
    add-float v4, v2, v11

    .line 130
    .line 131
    move-object/from16 v0, p1

    .line 132
    .line 133
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 134
    .line 135
    .line 136
    iget v0, v7, Landroid/graphics/RectF;->left:F

    .line 137
    .line 138
    add-float/2addr v0, v11

    .line 139
    sub-float v1, v0, v8

    .line 140
    .line 141
    iget v4, v7, Landroid/graphics/RectF;->bottom:F

    .line 142
    .line 143
    sub-float v2, v4, v11

    .line 144
    .line 145
    iget v0, v7, Landroid/graphics/RectF;->right:F

    .line 146
    .line 147
    sub-float/2addr v0, v11

    .line 148
    add-float v3, v0, v8

    .line 149
    .line 150
    move-object/from16 v0, p1

    .line 151
    .line 152
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 153
    .line 154
    .line 155
    goto :goto_0

    .line 156
    :cond_0
    move-object/from16 v12, p0

    .line 157
    .line 158
    :goto_0
    iget v1, v7, Landroid/graphics/RectF;->left:F

    .line 159
    .line 160
    iget v0, v7, Landroid/graphics/RectF;->top:F

    .line 161
    .line 162
    add-float v2, v0, p3

    .line 163
    .line 164
    iget v3, v7, Landroid/graphics/RectF;->right:F

    .line 165
    .line 166
    iget v0, v7, Landroid/graphics/RectF;->bottom:F

    .line 167
    .line 168
    sub-float v4, v0, p3

    .line 169
    .line 170
    move-object/from16 v0, p1

    .line 171
    .line 172
    move-object/from16 v5, p4

    .line 173
    .line 174
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 175
    .line 176
    .line 177
    return-void
.end method

.method public g(LC/i;)V
    .locals 0

    .line 1
    return-void
.end method

.method public h(LC/i;Landroid/content/res/ColorStateList;)V
    .locals 2

    .line 1
    iget-object p1, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast p1, Lp/g;

    .line 6
    .line 7
    if-nez p2, :cond_0

    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    const/4 p2, 0x0

    .line 13
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    :cond_0
    iput-object p2, p1, Lp/g;->k:Landroid/content/res/ColorStateList;

    .line 18
    .line 19
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getState()[I

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    iget-object v1, p1, Lp/g;->k:Landroid/content/res/ColorStateList;

    .line 24
    .line 25
    invoke-virtual {v1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    invoke-virtual {p2, v0, v1}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    .line 30
    .line 31
    .line 32
    move-result p2

    .line 33
    iget-object v0, p1, Lp/g;->b:Landroid/graphics/Paint;

    .line 34
    .line 35
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public i(LC/i;F)V
    .locals 2

    .line 1
    iget-object v0, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast v0, Lp/g;

    .line 6
    .line 7
    iget v1, v0, Lp/g;->j:F

    .line 8
    .line 9
    invoke-virtual {v0, v1, p2}, Lp/g;->c(FF)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0, p1}, Lp/c;->q(LC/i;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public j(LC/i;)F
    .locals 6

    .line 1
    iget-object p1, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast p1, Lp/g;

    .line 6
    .line 7
    iget v0, p1, Lp/g;->h:F

    .line 8
    .line 9
    iget v1, p1, Lp/g;->f:F

    .line 10
    .line 11
    iget v2, p1, Lp/g;->a:I

    .line 12
    .line 13
    int-to-float v2, v2

    .line 14
    add-float/2addr v1, v2

    .line 15
    const/high16 v3, 0x3fc00000    # 1.5f

    .line 16
    .line 17
    mul-float v4, v0, v3

    .line 18
    .line 19
    const/high16 v5, 0x40000000    # 2.0f

    .line 20
    .line 21
    div-float/2addr v4, v5

    .line 22
    add-float/2addr v4, v1

    .line 23
    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    mul-float v0, v0, v5

    .line 28
    .line 29
    iget p1, p1, Lp/g;->h:F

    .line 30
    .line 31
    mul-float p1, p1, v3

    .line 32
    .line 33
    add-float/2addr p1, v2

    .line 34
    mul-float p1, p1, v5

    .line 35
    .line 36
    add-float/2addr p1, v0

    .line 37
    return p1
.end method

.method public k(LC/i;)V
    .locals 2

    .line 1
    iget-object v0, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast v0, Lp/g;

    .line 6
    .line 7
    iget-object v1, p1, LC/i;->c:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v1, Landroidx/cardview/widget/CardView;

    .line 10
    .line 11
    invoke-virtual {v1}, Landroidx/cardview/widget/CardView;->getPreventCornerOverlap()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    iput-boolean v1, v0, Lp/g;->o:Z

    .line 16
    .line 17
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, p1}, Lp/c;->q(LC/i;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public l()V
    .locals 1

    .line 1
    new-instance v0, Lp/c;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lp/c;-><init>(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lp/g;->r:Lp/f;

    .line 7
    .line 8
    return-void
.end method

.method public m(LC/i;F)V
    .locals 2

    .line 1
    iget-object v0, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast v0, Lp/g;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    cmpg-float v1, p2, v1

    .line 9
    .line 10
    if-ltz v1, :cond_1

    .line 11
    .line 12
    const/high16 v1, 0x3f000000    # 0.5f

    .line 13
    .line 14
    add-float/2addr p2, v1

    .line 15
    float-to-int p2, p2

    .line 16
    int-to-float p2, p2

    .line 17
    iget v1, v0, Lp/g;->f:F

    .line 18
    .line 19
    cmpl-float v1, v1, p2

    .line 20
    .line 21
    if-nez v1, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    iput p2, v0, Lp/g;->f:F

    .line 25
    .line 26
    const/4 p2, 0x1

    .line 27
    iput-boolean p2, v0, Lp/g;->l:Z

    .line 28
    .line 29
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 30
    .line 31
    .line 32
    :goto_0
    invoke-virtual {p0, p1}, Lp/c;->q(LC/i;)V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 37
    .line 38
    .line 39
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 40
    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string v1, "Invalid radius "

    .line 44
    .line 45
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    const-string p2, ". Must be >= 0"

    .line 52
    .line 53
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p2

    .line 60
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    throw p1
.end method

.method public n(LC/i;)F
    .locals 0

    .line 1
    iget-object p1, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast p1, Lp/g;

    .line 6
    .line 7
    iget p1, p1, Lp/g;->j:F

    .line 8
    .line 9
    return p1
.end method

.method public o(Landroid/view/View;LL/G0;)LL/G0;
    .locals 5

    .line 1
    iget-object p1, p0, Lp/c;->a:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    .line 4
    .line 5
    iget-object v0, p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->n:LL/G0;

    .line 6
    .line 7
    invoke-static {v0, p2}, LA0/a;->t(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-nez v0, :cond_5

    .line 12
    .line 13
    iput-object p2, p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->n:LL/G0;

    .line 14
    .line 15
    invoke-virtual {p2}, LL/G0;->d()I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    const/4 v1, 0x1

    .line 20
    const/4 v2, 0x0

    .line 21
    if-lez v0, :cond_0

    .line 22
    .line 23
    const/4 v0, 0x1

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    const/4 v0, 0x0

    .line 26
    :goto_0
    iput-boolean v0, p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->o:Z

    .line 27
    .line 28
    if-nez v0, :cond_1

    .line 29
    .line 30
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    if-nez v0, :cond_1

    .line 35
    .line 36
    goto :goto_1

    .line 37
    :cond_1
    const/4 v1, 0x0

    .line 38
    :goto_1
    invoke-virtual {p1, v1}, Landroid/view/View;->setWillNotDraw(Z)V

    .line 39
    .line 40
    .line 41
    iget-object v0, p2, LL/G0;->a:LL/E0;

    .line 42
    .line 43
    invoke-virtual {v0}, LL/E0;->m()Z

    .line 44
    .line 45
    .line 46
    move-result v1

    .line 47
    if-eqz v1, :cond_2

    .line 48
    .line 49
    goto :goto_3

    .line 50
    :cond_2
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    :goto_2
    if-ge v2, v1, :cond_4

    .line 55
    .line 56
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    invoke-static {v3}, LL/Z;->j(Landroid/view/View;)Z

    .line 61
    .line 62
    .line 63
    move-result v4

    .line 64
    if-eqz v4, :cond_3

    .line 65
    .line 66
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 67
    .line 68
    .line 69
    move-result-object v3

    .line 70
    check-cast v3, Ly/d;

    .line 71
    .line 72
    iget-object v3, v3, Ly/d;->a:Ly/a;

    .line 73
    .line 74
    if-eqz v3, :cond_3

    .line 75
    .line 76
    invoke-virtual {v0}, LL/E0;->m()Z

    .line 77
    .line 78
    .line 79
    move-result v3

    .line 80
    if-eqz v3, :cond_3

    .line 81
    .line 82
    goto :goto_3

    .line 83
    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 84
    .line 85
    goto :goto_2

    .line 86
    :cond_4
    :goto_3
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 87
    .line 88
    .line 89
    :cond_5
    return-object p2
.end method

.method public p(LC/i;)Landroid/content/res/ColorStateList;
    .locals 0

    .line 1
    iget-object p1, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast p1, Lp/g;

    .line 6
    .line 7
    iget-object p1, p1, Lp/g;->k:Landroid/content/res/ColorStateList;

    .line 8
    .line 9
    return-object p1
.end method

.method public q(LC/i;)V
    .locals 5

    .line 1
    new-instance v0, Landroid/graphics/Rect;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p1, LC/i;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v1, Landroid/graphics/drawable/Drawable;

    .line 9
    .line 10
    check-cast v1, Lp/g;

    .line 11
    .line 12
    invoke-virtual {v1, v0}, Lp/g;->getPadding(Landroid/graphics/Rect;)Z

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lp/c;->e(LC/i;)F

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    float-to-double v1, v1

    .line 20
    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    .line 21
    .line 22
    .line 23
    move-result-wide v1

    .line 24
    double-to-int v1, v1

    .line 25
    invoke-virtual {p0, p1}, Lp/c;->j(LC/i;)F

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    float-to-double v2, v2

    .line 30
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    .line 31
    .line 32
    .line 33
    move-result-wide v2

    .line 34
    double-to-int v2, v2

    .line 35
    iget-object v3, p1, LC/i;->c:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v3, Landroidx/cardview/widget/CardView;

    .line 38
    .line 39
    iget v4, v3, Landroidx/cardview/widget/CardView;->c:I

    .line 40
    .line 41
    if-le v1, v4, :cond_0

    .line 42
    .line 43
    invoke-static {v3, v1}, Landroidx/cardview/widget/CardView;->b(Landroidx/cardview/widget/CardView;I)V

    .line 44
    .line 45
    .line 46
    :cond_0
    iget v1, v3, Landroidx/cardview/widget/CardView;->d:I

    .line 47
    .line 48
    if-le v2, v1, :cond_1

    .line 49
    .line 50
    invoke-static {v3, v2}, Landroidx/cardview/widget/CardView;->c(Landroidx/cardview/widget/CardView;I)V

    .line 51
    .line 52
    .line 53
    :cond_1
    iget v1, v0, Landroid/graphics/Rect;->left:I

    .line 54
    .line 55
    iget v2, v0, Landroid/graphics/Rect;->top:I

    .line 56
    .line 57
    iget v3, v0, Landroid/graphics/Rect;->right:I

    .line 58
    .line 59
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    .line 60
    .line 61
    invoke-virtual {p1, v1, v2, v3, v0}, LC/i;->J(IIII)V

    .line 62
    .line 63
    .line 64
    return-void
.end method
