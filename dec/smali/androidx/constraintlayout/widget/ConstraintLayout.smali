.class public Landroidx/constraintlayout/widget/ConstraintLayout;
.super Landroid/view/ViewGroup;
.source "SourceFile"


# static fields
.field public static r:Lw/r;


# instance fields
.field public final a:Landroid/util/SparseArray;

.field public final b:Ljava/util/ArrayList;

.field public final c:Lt/e;

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:Z

.field public i:I

.field public j:Lw/m;

.field public k:LC/i;

.field public l:I

.field public m:Ljava/util/HashMap;

.field public final n:Landroid/util/SparseArray;

.field public final o:Lw/e;

.field public p:I

.field public q:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 1
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 2
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    .line 3
    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    .line 4
    new-instance p1, Lt/e;

    invoke-direct {p1}, Lt/e;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:Lt/e;

    const/4 p1, 0x0

    .line 5
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    .line 6
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    const v0, 0x7fffffff

    .line 7
    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    .line 8
    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    const/4 v0, 0x1

    .line 9
    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    const/16 v0, 0x101

    .line 10
    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Lw/m;

    .line 12
    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->k:LC/i;

    const/4 v0, -0x1

    .line 13
    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->l:I

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Ljava/util/HashMap;

    .line 15
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->n:Landroid/util/SparseArray;

    .line 16
    new-instance v0, Lw/e;

    invoke-direct {v0, p0, p0}, Lw/e;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;)V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->o:Lw/e;

    .line 17
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->p:I

    .line 18
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->q:I

    .line 19
    invoke-virtual {p0, p2, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->h(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 20
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 21
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    .line 22
    new-instance p1, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    .line 23
    new-instance p1, Lt/e;

    invoke-direct {p1}, Lt/e;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:Lt/e;

    const/4 p1, 0x0

    .line 24
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    .line 25
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    const v0, 0x7fffffff

    .line 26
    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    .line 27
    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    const/4 v0, 0x1

    .line 28
    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    const/16 v0, 0x101

    .line 29
    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Lw/m;

    .line 31
    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->k:LC/i;

    const/4 v0, -0x1

    .line 32
    iput v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->l:I

    .line 33
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Ljava/util/HashMap;

    .line 34
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->n:Landroid/util/SparseArray;

    .line 35
    new-instance v0, Lw/e;

    invoke-direct {v0, p0, p0}, Lw/e;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;)V

    iput-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->o:Lw/e;

    .line 36
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->p:I

    .line 37
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->q:I

    .line 38
    invoke-virtual {p0, p2, p3}, Landroidx/constraintlayout/widget/ConstraintLayout;->h(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private getPaddingWidth()I
    .locals 4

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    .line 11
    .line 12
    .line 13
    move-result v2

    .line 14
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    add-int/2addr v2, v0

    .line 19
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 20
    .line 21
    const/16 v3, 0x11

    .line 22
    .line 23
    if-lt v0, v3, :cond_0

    .line 24
    .line 25
    invoke-static {p0}, LJ/f;->b(Landroidx/constraintlayout/widget/ConstraintLayout;)I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    invoke-static {p0}, LJ/f;->r(Landroidx/constraintlayout/widget/ConstraintLayout;)I

    .line 34
    .line 35
    .line 36
    move-result v3

    .line 37
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    add-int/2addr v1, v0

    .line 42
    :cond_0
    if-lez v1, :cond_1

    .line 43
    .line 44
    move v2, v1

    .line 45
    :cond_1
    return v2
.end method

.method public static getSharedValues()Lw/r;
    .locals 1

    .line 1
    sget-object v0, Landroidx/constraintlayout/widget/ConstraintLayout;->r:Lw/r;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lw/r;

    .line 6
    .line 7
    invoke-direct {v0}, Lw/r;-><init>()V

    .line 8
    .line 9
    .line 10
    sput-object v0, Landroidx/constraintlayout/widget/ConstraintLayout;->r:Lw/r;

    .line 11
    .line 12
    :cond_0
    sget-object v0, Landroidx/constraintlayout/widget/ConstraintLayout;->r:Lw/r;

    .line 13
    .line 14
    return-object v0
.end method


# virtual methods
.method public final checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 0

    .line 1
    instance-of p1, p1, Lw/d;

    .line 2
    .line 3
    return p1
.end method

.method public final dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iget-object v2, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    .line 5
    .line 6
    if-eqz v2, :cond_0

    .line 7
    .line 8
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 9
    .line 10
    .line 11
    move-result v3

    .line 12
    if-lez v3, :cond_0

    .line 13
    .line 14
    const/4 v4, 0x0

    .line 15
    :goto_0
    if-ge v4, v3, :cond_0

    .line 16
    .line 17
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    check-cast v5, Lw/b;

    .line 22
    .line 23
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    add-int/lit8 v4, v4, 0x1

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    invoke-super/range {p0 .. p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isInEditMode()Z

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    if-eqz v2, :cond_3

    .line 37
    .line 38
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    int-to-float v2, v2

    .line 43
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    .line 44
    .line 45
    .line 46
    move-result v3

    .line 47
    int-to-float v3, v3

    .line 48
    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 49
    .line 50
    .line 51
    move-result v4

    .line 52
    const/4 v5, 0x0

    .line 53
    :goto_1
    if-ge v5, v4, :cond_3

    .line 54
    .line 55
    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 56
    .line 57
    .line 58
    move-result-object v6

    .line 59
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    .line 60
    .line 61
    .line 62
    move-result v7

    .line 63
    const/16 v8, 0x8

    .line 64
    .line 65
    if-ne v7, v8, :cond_1

    .line 66
    .line 67
    goto/16 :goto_2

    .line 68
    .line 69
    :cond_1
    invoke-virtual {v6}, Landroid/view/View;->getTag()Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v6

    .line 73
    if-eqz v6, :cond_2

    .line 74
    .line 75
    instance-of v7, v6, Ljava/lang/String;

    .line 76
    .line 77
    if-eqz v7, :cond_2

    .line 78
    .line 79
    check-cast v6, Ljava/lang/String;

    .line 80
    .line 81
    const-string v7, ","

    .line 82
    .line 83
    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v6

    .line 87
    array-length v7, v6

    .line 88
    const/4 v8, 0x4

    .line 89
    if-ne v7, v8, :cond_2

    .line 90
    .line 91
    aget-object v7, v6, v1

    .line 92
    .line 93
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 94
    .line 95
    .line 96
    move-result v7

    .line 97
    const/4 v8, 0x1

    .line 98
    aget-object v8, v6, v8

    .line 99
    .line 100
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 101
    .line 102
    .line 103
    move-result v8

    .line 104
    const/4 v9, 0x2

    .line 105
    aget-object v9, v6, v9

    .line 106
    .line 107
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 108
    .line 109
    .line 110
    move-result v9

    .line 111
    const/4 v10, 0x3

    .line 112
    aget-object v6, v6, v10

    .line 113
    .line 114
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 115
    .line 116
    .line 117
    move-result v6

    .line 118
    int-to-float v7, v7

    .line 119
    const/high16 v10, 0x44870000    # 1080.0f

    .line 120
    .line 121
    div-float/2addr v7, v10

    .line 122
    mul-float v7, v7, v2

    .line 123
    .line 124
    float-to-int v7, v7

    .line 125
    int-to-float v8, v8

    .line 126
    const/high16 v11, 0x44f00000    # 1920.0f

    .line 127
    .line 128
    div-float/2addr v8, v11

    .line 129
    mul-float v8, v8, v3

    .line 130
    .line 131
    float-to-int v8, v8

    .line 132
    int-to-float v9, v9

    .line 133
    div-float/2addr v9, v10

    .line 134
    mul-float v9, v9, v2

    .line 135
    .line 136
    float-to-int v9, v9

    .line 137
    int-to-float v6, v6

    .line 138
    div-float/2addr v6, v11

    .line 139
    mul-float v6, v6, v3

    .line 140
    .line 141
    float-to-int v6, v6

    .line 142
    new-instance v15, Landroid/graphics/Paint;

    .line 143
    .line 144
    invoke-direct {v15}, Landroid/graphics/Paint;-><init>()V

    .line 145
    .line 146
    .line 147
    const/high16 v10, -0x10000

    .line 148
    .line 149
    invoke-virtual {v15, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 150
    .line 151
    .line 152
    int-to-float v14, v7

    .line 153
    int-to-float v13, v8

    .line 154
    add-int/2addr v7, v9

    .line 155
    int-to-float v7, v7

    .line 156
    move-object/from16 v10, p1

    .line 157
    .line 158
    move v11, v14

    .line 159
    move v12, v13

    .line 160
    move v9, v13

    .line 161
    move v13, v7

    .line 162
    move/from16 v16, v14

    .line 163
    .line 164
    move v14, v9

    .line 165
    move-object/from16 v17, v15

    .line 166
    .line 167
    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 168
    .line 169
    .line 170
    add-int/2addr v8, v6

    .line 171
    int-to-float v6, v8

    .line 172
    move v11, v7

    .line 173
    move v12, v9

    .line 174
    move v14, v6

    .line 175
    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 176
    .line 177
    .line 178
    move v12, v6

    .line 179
    move/from16 v13, v16

    .line 180
    .line 181
    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 182
    .line 183
    .line 184
    move/from16 v11, v16

    .line 185
    .line 186
    move v14, v9

    .line 187
    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 188
    .line 189
    .line 190
    const v8, -0xff0100

    .line 191
    .line 192
    .line 193
    invoke-virtual {v15, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 194
    .line 195
    .line 196
    move v12, v9

    .line 197
    move v13, v7

    .line 198
    move v14, v6

    .line 199
    move-object v8, v15

    .line 200
    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 201
    .line 202
    .line 203
    move v12, v6

    .line 204
    move v14, v9

    .line 205
    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 206
    .line 207
    .line 208
    :cond_2
    :goto_2
    add-int/lit8 v5, v5, 0x1

    .line 209
    .line 210
    goto/16 :goto_1

    .line 211
    .line 212
    :cond_3
    return-void
.end method

.method public final forceLayout()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    .line 3
    .line 4
    invoke-super {p0}, Landroid/view/ViewGroup;->forceLayout()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final g(Landroid/view/View;)Lt/d;
    .locals 2

    .line 1
    if-ne p1, p0, :cond_0

    .line 2
    .line 3
    iget-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:Lt/e;

    .line 4
    .line 5
    return-object p1

    .line 6
    :cond_0
    if-eqz p1, :cond_2

    .line 7
    .line 8
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    instance-of v0, v0, Lw/d;

    .line 13
    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    check-cast p1, Lw/d;

    .line 21
    .line 22
    iget-object p1, p1, Lw/d;->p0:Lt/d;

    .line 23
    .line 24
    return-object p1

    .line 25
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    new-instance v1, Lw/d;

    .line 30
    .line 31
    invoke-direct {v1, v0}, Lw/d;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    instance-of v0, v0, Lw/d;

    .line 42
    .line 43
    if-eqz v0, :cond_2

    .line 44
    .line 45
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    check-cast p1, Lw/d;

    .line 50
    .line 51
    iget-object p1, p1, Lw/d;->p0:Lt/d;

    .line 52
    .line 53
    return-object p1

    .line 54
    :cond_2
    const/4 p1, 0x0

    .line 55
    return-object p1
.end method

.method public final generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 1
    new-instance v0, Lw/d;

    .line 2
    .line 3
    invoke-direct {v0}, Lw/d;-><init>()V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method public final generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 2

    .line 1
    new-instance v0, Lw/d;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lw/d;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method public final generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 2
    new-instance v0, Lw/d;

    invoke-direct {v0, p1}, Lw/d;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public getMaxHeight()I
    .locals 1

    .line 1
    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    .line 2
    .line 3
    return v0
.end method

.method public getMaxWidth()I
    .locals 1

    .line 1
    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    .line 2
    .line 3
    return v0
.end method

.method public getMinHeight()I
    .locals 1

    .line 1
    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    .line 2
    .line 3
    return v0
.end method

.method public getMinWidth()I
    .locals 1

    .line 1
    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    .line 2
    .line 3
    return v0
.end method

.method public getOptimizationLevel()I
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:Lt/e;

    .line 2
    .line 3
    iget v0, v0, Lt/e;->D0:I

    .line 4
    .line 5
    return v0
.end method

.method public getSceneString()Ljava/lang/String;
    .locals 9

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:Lt/e;

    .line 7
    .line 8
    iget-object v2, v1, Lt/d;->j:Ljava/lang/String;

    .line 9
    .line 10
    const/4 v3, -0x1

    .line 11
    if-nez v2, :cond_1

    .line 12
    .line 13
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    if-eq v2, v3, :cond_0

    .line 18
    .line 19
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 20
    .line 21
    .line 22
    move-result-object v4

    .line 23
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    iput-object v2, v1, Lt/d;->j:Ljava/lang/String;

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    const-string v2, "parent"

    .line 35
    .line 36
    iput-object v2, v1, Lt/d;->j:Ljava/lang/String;

    .line 37
    .line 38
    :cond_1
    :goto_0
    iget-object v2, v1, Lt/d;->h0:Ljava/lang/String;

    .line 39
    .line 40
    const-string v4, " setDebugName "

    .line 41
    .line 42
    const-string v5, "ConstraintLayout"

    .line 43
    .line 44
    if-nez v2, :cond_2

    .line 45
    .line 46
    iget-object v2, v1, Lt/d;->j:Ljava/lang/String;

    .line 47
    .line 48
    iput-object v2, v1, Lt/d;->h0:Ljava/lang/String;

    .line 49
    .line 50
    new-instance v2, Ljava/lang/StringBuilder;

    .line 51
    .line 52
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    iget-object v6, v1, Lt/d;->h0:Ljava/lang/String;

    .line 56
    .line 57
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v2

    .line 64
    invoke-static {v5, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    .line 66
    .line 67
    :cond_2
    iget-object v2, v1, Lt/e;->q0:Ljava/util/ArrayList;

    .line 68
    .line 69
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 74
    .line 75
    .line 76
    move-result v6

    .line 77
    if-eqz v6, :cond_5

    .line 78
    .line 79
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v6

    .line 83
    check-cast v6, Lt/d;

    .line 84
    .line 85
    iget-object v7, v6, Lt/d;->f0:Landroid/view/View;

    .line 86
    .line 87
    if-eqz v7, :cond_3

    .line 88
    .line 89
    iget-object v8, v6, Lt/d;->j:Ljava/lang/String;

    .line 90
    .line 91
    if-nez v8, :cond_4

    .line 92
    .line 93
    invoke-virtual {v7}, Landroid/view/View;->getId()I

    .line 94
    .line 95
    .line 96
    move-result v7

    .line 97
    if-eq v7, v3, :cond_4

    .line 98
    .line 99
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 100
    .line 101
    .line 102
    move-result-object v8

    .line 103
    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 104
    .line 105
    .line 106
    move-result-object v8

    .line 107
    invoke-virtual {v8, v7}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v7

    .line 111
    iput-object v7, v6, Lt/d;->j:Ljava/lang/String;

    .line 112
    .line 113
    :cond_4
    iget-object v7, v6, Lt/d;->h0:Ljava/lang/String;

    .line 114
    .line 115
    if-nez v7, :cond_3

    .line 116
    .line 117
    iget-object v7, v6, Lt/d;->j:Ljava/lang/String;

    .line 118
    .line 119
    iput-object v7, v6, Lt/d;->h0:Ljava/lang/String;

    .line 120
    .line 121
    new-instance v7, Ljava/lang/StringBuilder;

    .line 122
    .line 123
    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    iget-object v6, v6, Lt/d;->h0:Ljava/lang/String;

    .line 127
    .line 128
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v6

    .line 135
    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    .line 137
    .line 138
    goto :goto_1

    .line 139
    :cond_5
    invoke-virtual {v1, v0}, Lt/e;->n(Ljava/lang/StringBuilder;)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v0

    .line 146
    return-object v0
.end method

.method public final h(Landroid/util/AttributeSet;I)V
    .locals 7

    .line 1
    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:Lt/e;

    .line 2
    .line 3
    iput-object p0, v0, Lt/d;->f0:Landroid/view/View;

    .line 4
    .line 5
    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->o:Lw/e;

    .line 6
    .line 7
    iput-object v1, v0, Lt/e;->u0:Lw/e;

    .line 8
    .line 9
    iget-object v2, v0, Lt/e;->s0:Lu/e;

    .line 10
    .line 11
    iput-object v1, v2, Lu/e;->f:Lw/e;

    .line 12
    .line 13
    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    .line 14
    .line 15
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    invoke-virtual {v1, v2, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    const/4 v1, 0x0

    .line 23
    iput-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Lw/m;

    .line 24
    .line 25
    if-eqz p1, :cond_8

    .line 26
    .line 27
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    sget-object v3, Lw/q;->b:[I

    .line 32
    .line 33
    const/4 v4, 0x0

    .line 34
    invoke-virtual {v2, p1, v3, p2, v4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    .line 39
    .line 40
    .line 41
    move-result p2

    .line 42
    const/4 v2, 0x0

    .line 43
    :goto_0
    if-ge v2, p2, :cond_7

    .line 44
    .line 45
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getIndex(I)I

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    const/16 v5, 0x10

    .line 50
    .line 51
    if-ne v3, v5, :cond_0

    .line 52
    .line 53
    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    .line 54
    .line 55
    invoke-virtual {p1, v3, v5}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    .line 56
    .line 57
    .line 58
    move-result v3

    .line 59
    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    .line 60
    .line 61
    goto/16 :goto_2

    .line 62
    .line 63
    :cond_0
    const/16 v5, 0x11

    .line 64
    .line 65
    if-ne v3, v5, :cond_1

    .line 66
    .line 67
    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    .line 68
    .line 69
    invoke-virtual {p1, v3, v5}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    .line 74
    .line 75
    goto :goto_2

    .line 76
    :cond_1
    const/16 v5, 0xe

    .line 77
    .line 78
    if-ne v3, v5, :cond_2

    .line 79
    .line 80
    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    .line 81
    .line 82
    invoke-virtual {p1, v3, v5}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    .line 83
    .line 84
    .line 85
    move-result v3

    .line 86
    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    .line 87
    .line 88
    goto :goto_2

    .line 89
    :cond_2
    const/16 v5, 0xf

    .line 90
    .line 91
    if-ne v3, v5, :cond_3

    .line 92
    .line 93
    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    .line 94
    .line 95
    invoke-virtual {p1, v3, v5}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    .line 96
    .line 97
    .line 98
    move-result v3

    .line 99
    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    .line 100
    .line 101
    goto :goto_2

    .line 102
    :cond_3
    const/16 v5, 0x71

    .line 103
    .line 104
    if-ne v3, v5, :cond_4

    .line 105
    .line 106
    iget v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    .line 107
    .line 108
    invoke-virtual {p1, v3, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    .line 109
    .line 110
    .line 111
    move-result v3

    .line 112
    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    .line 113
    .line 114
    goto :goto_2

    .line 115
    :cond_4
    const/16 v5, 0x38

    .line 116
    .line 117
    if-ne v3, v5, :cond_5

    .line 118
    .line 119
    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 120
    .line 121
    .line 122
    move-result v3

    .line 123
    if-eqz v3, :cond_6

    .line 124
    .line 125
    :try_start_0
    new-instance v5, LC/i;

    .line 126
    .line 127
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 128
    .line 129
    .line 130
    move-result-object v6

    .line 131
    invoke-direct {v5, v6, v3}, LC/i;-><init>(Landroid/content/Context;I)V

    .line 132
    .line 133
    .line 134
    iput-object v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->k:LC/i;
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    .line 136
    goto :goto_2

    .line 137
    :catch_0
    iput-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->k:LC/i;

    .line 138
    .line 139
    goto :goto_2

    .line 140
    :cond_5
    const/16 v5, 0x22

    .line 141
    .line 142
    if-ne v3, v5, :cond_6

    .line 143
    .line 144
    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    .line 145
    .line 146
    .line 147
    move-result v3

    .line 148
    :try_start_1
    new-instance v5, Lw/m;

    .line 149
    .line 150
    invoke-direct {v5}, Lw/m;-><init>()V

    .line 151
    .line 152
    .line 153
    iput-object v5, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Lw/m;

    .line 154
    .line 155
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 156
    .line 157
    .line 158
    move-result-object v6

    .line 159
    invoke-virtual {v5, v6, v3}, Lw/m;->e(Landroid/content/Context;I)V
    :try_end_1
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    .line 160
    .line 161
    .line 162
    goto :goto_1

    .line 163
    :catch_1
    iput-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Lw/m;

    .line 164
    .line 165
    :goto_1
    iput v3, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->l:I

    .line 166
    .line 167
    :cond_6
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 168
    .line 169
    goto :goto_0

    .line 170
    :cond_7
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 171
    .line 172
    .line 173
    :cond_8
    iget p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    .line 174
    .line 175
    iput p1, v0, Lt/e;->D0:I

    .line 176
    .line 177
    const/16 p1, 0x200

    .line 178
    .line 179
    invoke-virtual {v0, p1}, Lt/e;->W(I)Z

    .line 180
    .line 181
    .line 182
    move-result p1

    .line 183
    sput-boolean p1, Lr/c;->p:Z

    .line 184
    .line 185
    return-void
.end method

.method public final i()Z
    .locals 3

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x11

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    if-lt v0, v1, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    .line 17
    .line 18
    const/high16 v1, 0x400000

    .line 19
    .line 20
    and-int/2addr v0, v1

    .line 21
    if-eqz v0, :cond_0

    .line 22
    .line 23
    invoke-static {p0}, LJ/f;->v(Landroidx/constraintlayout/widget/ConstraintLayout;)I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    const/4 v1, 0x1

    .line 28
    if-ne v1, v0, :cond_0

    .line 29
    .line 30
    const/4 v2, 0x1

    .line 31
    :cond_0
    return v2
.end method

.method public final j(Lt/e;III)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 1
    invoke-static/range {p3 .. p3}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v3

    .line 2
    invoke-static/range {p3 .. p3}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v4

    .line 3
    invoke-static/range {p4 .. p4}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v5

    .line 4
    invoke-static/range {p4 .. p4}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v6

    .line 5
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    const/4 v8, 0x0

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 6
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    add-int v10, v7, v9

    .line 7
    invoke-direct/range {p0 .. p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->getPaddingWidth()I

    move-result v11

    .line 8
    iget-object v12, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->o:Lw/e;

    iput v7, v12, Lw/e;->b:I

    .line 9
    iput v9, v12, Lw/e;->c:I

    .line 10
    iput v11, v12, Lw/e;->d:I

    .line 11
    iput v10, v12, Lw/e;->e:I

    move/from16 v9, p3

    .line 12
    iput v9, v12, Lw/e;->f:I

    move/from16 v9, p4

    .line 13
    iput v9, v12, Lw/e;->g:I

    .line 14
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v13, 0x11

    if-lt v9, v13, :cond_2

    .line 15
    invoke-static/range {p0 .. p0}, LJ/f;->b(Landroidx/constraintlayout/widget/ConstraintLayout;)I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 16
    invoke-static/range {p0 .. p0}, LJ/f;->r(Landroidx/constraintlayout/widget/ConstraintLayout;)I

    move-result v13

    invoke-static {v8, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    if-gtz v9, :cond_1

    if-lez v13, :cond_0

    goto :goto_0

    .line 17
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    goto :goto_1

    .line 18
    :cond_1
    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->i()Z

    move-result v14

    if-eqz v14, :cond_3

    move v9, v13

    goto :goto_1

    .line 19
    :cond_2
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    :cond_3
    :goto_1
    sub-int/2addr v4, v11

    sub-int/2addr v6, v10

    .line 20
    iget v10, v12, Lw/e;->e:I

    .line 21
    iget v11, v12, Lw/e;->d:I

    .line 22
    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v12

    const/high16 v15, 0x40000000    # 2.0f

    const/high16 v13, -0x80000000

    if-eq v3, v13, :cond_7

    if-eqz v3, :cond_5

    if-eq v3, v15, :cond_4

    const/4 v14, 0x1

    :goto_2
    const/16 v16, 0x0

    goto :goto_5

    .line 23
    :cond_4
    iget v14, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    sub-int/2addr v14, v11

    invoke-static {v14, v4}, Ljava/lang/Math;->min(II)I

    move-result v14

    move/from16 v16, v14

    const/4 v14, 0x1

    goto :goto_5

    :cond_5
    if-nez v12, :cond_6

    .line 24
    iget v14, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    invoke-static {v8, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    :goto_3
    move/from16 v16, v14

    :goto_4
    const/4 v14, 0x2

    goto :goto_5

    :cond_6
    const/4 v14, 0x2

    goto :goto_2

    :cond_7
    if-nez v12, :cond_8

    .line 25
    iget v14, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    invoke-static {v8, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    goto :goto_3

    :cond_8
    move/from16 v16, v4

    goto :goto_4

    :goto_5
    if-eq v5, v13, :cond_c

    if-eqz v5, :cond_a

    if-eq v5, v15, :cond_9

    const/4 v12, 0x1

    :goto_6
    const/4 v13, 0x0

    goto :goto_9

    .line 26
    :cond_9
    iget v12, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    sub-int/2addr v12, v10

    invoke-static {v12, v6}, Ljava/lang/Math;->min(II)I

    move-result v12

    move v13, v12

    const/4 v12, 0x1

    goto :goto_9

    :cond_a
    if-nez v12, :cond_b

    .line 27
    iget v12, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    invoke-static {v8, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    :goto_7
    move v13, v12

    :goto_8
    const/4 v12, 0x2

    goto :goto_9

    :cond_b
    const/4 v12, 0x2

    goto :goto_6

    :cond_c
    if-nez v12, :cond_d

    .line 28
    iget v12, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    invoke-static {v8, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    goto :goto_7

    :cond_d
    move v13, v6

    goto :goto_8

    .line 29
    :goto_9
    invoke-virtual/range {p1 .. p1}, Lt/d;->q()I

    move-result v15

    iget-object v8, v1, Lt/e;->s0:Lu/e;

    move/from16 v19, v6

    move/from16 v6, v16

    if-ne v6, v15, :cond_e

    invoke-virtual/range {p1 .. p1}, Lt/d;->k()I

    move-result v15

    if-eq v13, v15, :cond_f

    :cond_e
    const/4 v15, 0x1

    goto :goto_b

    :cond_f
    :goto_a
    const/4 v15, 0x0

    goto :goto_c

    .line 30
    :goto_b
    iput-boolean v15, v8, Lu/e;->c:Z

    goto :goto_a

    .line 31
    :goto_c
    iput v15, v1, Lt/d;->Y:I

    .line 32
    iput v15, v1, Lt/d;->Z:I

    .line 33
    iget v15, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    sub-int/2addr v15, v11

    move-object/from16 v16, v8

    .line 34
    iget-object v8, v1, Lt/d;->C:[I

    move/from16 v20, v4

    const/4 v4, 0x0

    aput v15, v8, v4

    .line 35
    iget v15, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    sub-int/2addr v15, v10

    const/16 v18, 0x1

    .line 36
    aput v15, v8, v18

    .line 37
    iput v4, v1, Lt/d;->b0:I

    .line 38
    iput v4, v1, Lt/d;->c0:I

    .line 39
    invoke-virtual {v1, v14}, Lt/d;->M(I)V

    .line 40
    invoke-virtual {v1, v6}, Lt/d;->O(I)V

    .line 41
    invoke-virtual {v1, v12}, Lt/d;->N(I)V

    .line 42
    invoke-virtual {v1, v13}, Lt/d;->L(I)V

    .line 43
    iget v6, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    sub-int/2addr v6, v11

    if-gez v6, :cond_10

    .line 44
    iput v4, v1, Lt/d;->b0:I

    goto :goto_d

    .line 45
    :cond_10
    iput v6, v1, Lt/d;->b0:I

    .line 46
    :goto_d
    iget v6, v0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    sub-int/2addr v6, v10

    if-gez v6, :cond_11

    .line 47
    iput v4, v1, Lt/d;->c0:I

    goto :goto_e

    .line 48
    :cond_11
    iput v6, v1, Lt/d;->c0:I

    .line 49
    :goto_e
    iput v9, v1, Lt/e;->x0:I

    .line 50
    iput v7, v1, Lt/e;->y0:I

    .line 51
    iget-object v4, v1, Lt/e;->r0:LO/g;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 52
    iget-object v6, v1, Lt/e;->u0:Lw/e;

    .line 53
    iget-object v7, v1, Lt/e;->q0:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    .line 54
    invoke-virtual/range {p1 .. p1}, Lt/d;->q()I

    move-result v9

    .line 55
    invoke-virtual/range {p1 .. p1}, Lt/d;->k()I

    move-result v10

    const/16 v11, 0x80

    .line 56
    invoke-static {v2, v11}, Lt/j;->c(II)Z

    move-result v11

    const/16 v12, 0x40

    if-nez v11, :cond_13

    .line 57
    invoke-static {v2, v12}, Lt/j;->c(II)Z

    move-result v2

    if-eqz v2, :cond_12

    goto :goto_f

    :cond_12
    const/4 v2, 0x0

    goto :goto_10

    :cond_13
    :goto_f
    const/4 v2, 0x1

    :goto_10
    const/4 v13, 0x3

    if-eqz v2, :cond_1c

    const/4 v15, 0x0

    :goto_11
    if-ge v15, v7, :cond_1c

    .line 58
    iget-object v12, v1, Lt/e;->q0:Ljava/util/ArrayList;

    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lt/d;

    .line 59
    iget-object v14, v12, Lt/d;->p0:[I

    const/16 v18, 0x0

    .line 60
    aget v0, v14, v18

    if-ne v0, v13, :cond_14

    const/4 v0, 0x1

    :goto_12
    const/16 v22, 0x1

    goto :goto_13

    :cond_14
    const/4 v0, 0x0

    goto :goto_12

    .line 61
    :goto_13
    aget v14, v14, v22

    if-ne v14, v13, :cond_15

    const/4 v14, 0x1

    goto :goto_14

    :cond_15
    const/4 v14, 0x0

    :goto_14
    if-eqz v0, :cond_16

    if-eqz v14, :cond_16

    .line 62
    iget v0, v12, Lt/d;->W:F

    const/4 v14, 0x0

    cmpl-float v0, v0, v14

    if-lez v0, :cond_16

    const/4 v0, 0x1

    goto :goto_15

    :cond_16
    const/4 v0, 0x0

    .line 63
    :goto_15
    invoke-virtual {v12}, Lt/d;->x()Z

    move-result v14

    if-eqz v14, :cond_18

    if-eqz v0, :cond_18

    :cond_17
    :goto_16
    const/high16 v0, 0x40000000    # 2.0f

    const/4 v2, 0x0

    goto :goto_17

    .line 64
    :cond_18
    invoke-virtual {v12}, Lt/d;->y()Z

    move-result v14

    if-eqz v14, :cond_19

    if-eqz v0, :cond_19

    goto :goto_16

    .line 65
    :cond_19
    instance-of v0, v12, Lt/g;

    if-eqz v0, :cond_1a

    goto :goto_16

    .line 66
    :cond_1a
    invoke-virtual {v12}, Lt/d;->x()Z

    move-result v0

    if-nez v0, :cond_17

    .line 67
    invoke-virtual {v12}, Lt/d;->y()Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_16

    :cond_1b
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p0

    const/16 v12, 0x40

    goto :goto_11

    :cond_1c
    const/high16 v0, 0x40000000    # 2.0f

    :goto_17
    if-ne v3, v0, :cond_1d

    if-eq v5, v0, :cond_1e

    :cond_1d
    if-eqz v11, :cond_1f

    :cond_1e
    const/4 v0, 0x1

    goto :goto_18

    :cond_1f
    const/4 v0, 0x0

    :goto_18
    and-int/2addr v0, v2

    if-eqz v0, :cond_3e

    const/4 v12, 0x0

    .line 68
    aget v14, v8, v12

    move/from16 v12, v20

    .line 69
    invoke-static {v14, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    const/4 v14, 0x1

    .line 70
    aget v8, v8, v14

    move/from16 v15, v19

    .line 71
    invoke-static {v8, v15}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/high16 v15, 0x40000000    # 2.0f

    if-ne v3, v15, :cond_20

    .line 72
    invoke-virtual/range {p1 .. p1}, Lt/d;->q()I

    move-result v13

    if-eq v13, v12, :cond_20

    .line 73
    invoke-virtual {v1, v12}, Lt/d;->O(I)V

    .line 74
    iget-object v12, v1, Lt/e;->s0:Lu/e;

    iput-boolean v14, v12, Lu/e;->b:Z

    :cond_20
    if-ne v5, v15, :cond_21

    .line 75
    invoke-virtual/range {p1 .. p1}, Lt/d;->k()I

    move-result v12

    if-eq v12, v8, :cond_21

    .line 76
    invoke-virtual {v1, v8}, Lt/d;->L(I)V

    .line 77
    iget-object v8, v1, Lt/e;->s0:Lu/e;

    iput-boolean v14, v8, Lu/e;->b:Z

    :cond_21
    if-ne v3, v15, :cond_37

    if-ne v5, v15, :cond_37

    move-object/from16 v8, v16

    .line 78
    iget-boolean v12, v8, Lu/e;->b:Z

    .line 79
    iget-object v13, v8, Lu/e;->a:Lt/e;

    if-nez v12, :cond_23

    iget-boolean v12, v8, Lu/e;->c:Z

    if-eqz v12, :cond_22

    goto :goto_19

    :cond_22
    const/4 v15, 0x0

    goto :goto_1b

    .line 80
    :cond_23
    :goto_19
    iget-object v12, v13, Lt/e;->q0:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1a
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_24

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lt/d;

    .line 81
    invoke-virtual {v14}, Lt/d;->h()V

    const/4 v15, 0x0

    .line 82
    iput-boolean v15, v14, Lt/d;->a:Z

    .line 83
    iget-object v2, v14, Lt/d;->d:Lu/k;

    invoke-virtual {v2}, Lu/k;->n()V

    .line 84
    iget-object v2, v14, Lt/d;->e:Lu/m;

    invoke-virtual {v2}, Lu/m;->m()V

    goto :goto_1a

    :cond_24
    const/4 v15, 0x0

    .line 85
    invoke-virtual {v13}, Lt/d;->h()V

    .line 86
    iput-boolean v15, v13, Lt/d;->a:Z

    .line 87
    iget-object v2, v13, Lt/d;->d:Lu/k;

    invoke-virtual {v2}, Lu/k;->n()V

    .line 88
    iget-object v2, v13, Lt/d;->e:Lu/m;

    invoke-virtual {v2}, Lu/m;->m()V

    .line 89
    iput-boolean v15, v8, Lu/e;->c:Z

    .line 90
    :goto_1b
    iget-object v2, v8, Lu/e;->d:Lt/e;

    invoke-virtual {v8, v2}, Lu/e;->b(Lt/e;)V

    .line 91
    iput v15, v13, Lt/d;->Y:I

    .line 92
    iput v15, v13, Lt/d;->Z:I

    .line 93
    invoke-virtual {v13, v15}, Lt/d;->j(I)I

    move-result v2

    const/4 v12, 0x1

    .line 94
    invoke-virtual {v13, v12}, Lt/d;->j(I)I

    move-result v14

    .line 95
    iget-boolean v12, v8, Lu/e;->b:Z

    if-eqz v12, :cond_25

    .line 96
    invoke-virtual {v8}, Lu/e;->c()V

    .line 97
    :cond_25
    invoke-virtual {v13}, Lt/d;->r()I

    move-result v12

    .line 98
    invoke-virtual {v13}, Lt/d;->s()I

    move-result v15

    move/from16 v20, v0

    .line 99
    iget-object v0, v13, Lt/d;->d:Lu/k;

    iget-object v0, v0, Lu/o;->h:Lu/f;

    invoke-virtual {v0, v12}, Lu/f;->d(I)V

    .line 100
    iget-object v0, v13, Lt/d;->e:Lu/m;

    iget-object v0, v0, Lu/o;->h:Lu/f;

    invoke-virtual {v0, v15}, Lu/f;->d(I)V

    .line 101
    invoke-virtual {v8}, Lu/e;->g()V

    .line 102
    iget-object v0, v8, Lu/e;->e:Ljava/util/ArrayList;

    move-object/from16 v22, v6

    const/4 v6, 0x2

    if-eq v2, v6, :cond_28

    if-ne v14, v6, :cond_26

    goto :goto_1c

    :cond_26
    move/from16 v23, v9

    :cond_27
    const/4 v6, 0x1

    goto :goto_1e

    :cond_28
    :goto_1c
    if-eqz v11, :cond_2a

    .line 103
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_29
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_2a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Lu/o;

    .line 104
    invoke-virtual/range {v23 .. v23}, Lu/o;->k()Z

    move-result v23

    if-nez v23, :cond_29

    const/4 v11, 0x0

    :cond_2a
    if-eqz v11, :cond_2b

    const/4 v6, 0x2

    if-ne v2, v6, :cond_2b

    const/4 v6, 0x1

    .line 105
    invoke-virtual {v13, v6}, Lt/d;->M(I)V

    move/from16 v23, v9

    const/4 v6, 0x0

    .line 106
    invoke-virtual {v8, v13, v6}, Lu/e;->d(Lt/e;I)I

    move-result v9

    invoke-virtual {v13, v9}, Lt/d;->O(I)V

    .line 107
    iget-object v6, v13, Lt/d;->d:Lu/k;

    iget-object v6, v6, Lu/o;->e:Lu/g;

    invoke-virtual {v13}, Lt/d;->q()I

    move-result v9

    invoke-virtual {v6, v9}, Lu/g;->d(I)V

    goto :goto_1d

    :cond_2b
    move/from16 v23, v9

    :goto_1d
    if-eqz v11, :cond_27

    const/4 v6, 0x2

    if-ne v14, v6, :cond_27

    const/4 v6, 0x1

    .line 108
    invoke-virtual {v13, v6}, Lt/d;->N(I)V

    .line 109
    invoke-virtual {v8, v13, v6}, Lu/e;->d(Lt/e;I)I

    move-result v9

    invoke-virtual {v13, v9}, Lt/d;->L(I)V

    .line 110
    iget-object v9, v13, Lt/d;->e:Lu/m;

    iget-object v9, v9, Lu/o;->e:Lu/g;

    invoke-virtual {v13}, Lt/d;->k()I

    move-result v11

    invoke-virtual {v9, v11}, Lu/g;->d(I)V

    .line 111
    :goto_1e
    iget-object v9, v13, Lt/d;->p0:[I

    move/from16 v24, v10

    const/4 v11, 0x0

    aget v10, v9, v11

    if-eq v10, v6, :cond_2d

    const/4 v6, 0x4

    if-ne v10, v6, :cond_2c

    goto :goto_1f

    :cond_2c
    const/4 v6, 0x0

    goto :goto_20

    .line 112
    :cond_2d
    :goto_1f
    invoke-virtual {v13}, Lt/d;->q()I

    move-result v6

    add-int/2addr v6, v12

    .line 113
    iget-object v10, v13, Lt/d;->d:Lu/k;

    iget-object v10, v10, Lu/o;->i:Lu/f;

    invoke-virtual {v10, v6}, Lu/f;->d(I)V

    .line 114
    iget-object v10, v13, Lt/d;->d:Lu/k;

    iget-object v10, v10, Lu/o;->e:Lu/g;

    sub-int/2addr v6, v12

    invoke-virtual {v10, v6}, Lu/g;->d(I)V

    .line 115
    invoke-virtual {v8}, Lu/e;->g()V

    const/4 v6, 0x1

    .line 116
    aget v9, v9, v6

    if-eq v9, v6, :cond_2e

    const/4 v6, 0x4

    if-ne v9, v6, :cond_2f

    .line 117
    :cond_2e
    invoke-virtual {v13}, Lt/d;->k()I

    move-result v6

    add-int/2addr v6, v15

    .line 118
    iget-object v9, v13, Lt/d;->e:Lu/m;

    iget-object v9, v9, Lu/o;->i:Lu/f;

    invoke-virtual {v9, v6}, Lu/f;->d(I)V

    .line 119
    iget-object v9, v13, Lt/d;->e:Lu/m;

    iget-object v9, v9, Lu/o;->e:Lu/g;

    sub-int/2addr v6, v15

    invoke-virtual {v9, v6}, Lu/g;->d(I)V

    .line 120
    :cond_2f
    invoke-virtual {v8}, Lu/e;->g()V

    const/4 v6, 0x1

    .line 121
    :goto_20
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_21
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_31

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lu/o;

    .line 122
    iget-object v10, v9, Lu/o;->b:Lt/d;

    if-ne v10, v13, :cond_30

    iget-boolean v10, v9, Lu/o;->g:Z

    if-nez v10, :cond_30

    goto :goto_21

    .line 123
    :cond_30
    invoke-virtual {v9}, Lu/o;->e()V

    goto :goto_21

    .line 124
    :cond_31
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_32
    :goto_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lu/o;

    if-nez v6, :cond_33

    .line 125
    iget-object v9, v8, Lu/o;->b:Lt/d;

    if-ne v9, v13, :cond_33

    goto :goto_22

    .line 126
    :cond_33
    iget-object v9, v8, Lu/o;->h:Lu/f;

    iget-boolean v9, v9, Lu/f;->j:Z

    if-nez v9, :cond_34

    :goto_23
    const/4 v0, 0x0

    goto :goto_24

    .line 127
    :cond_34
    iget-object v9, v8, Lu/o;->i:Lu/f;

    iget-boolean v9, v9, Lu/f;->j:Z

    if-nez v9, :cond_35

    instance-of v9, v8, Lu/i;

    if-nez v9, :cond_35

    goto :goto_23

    .line 128
    :cond_35
    iget-object v9, v8, Lu/o;->e:Lu/g;

    iget-boolean v9, v9, Lu/f;->j:Z

    if-nez v9, :cond_32

    instance-of v9, v8, Lu/c;

    if-nez v9, :cond_32

    instance-of v8, v8, Lu/i;

    if-nez v8, :cond_32

    goto :goto_23

    :cond_36
    const/4 v0, 0x1

    .line 129
    :goto_24
    invoke-virtual {v13, v2}, Lt/d;->M(I)V

    .line 130
    invoke-virtual {v13, v14}, Lt/d;->N(I)V

    move v6, v0

    const/high16 v0, 0x40000000    # 2.0f

    const/4 v2, 0x2

    goto/16 :goto_28

    :cond_37
    move/from16 v20, v0

    move-object/from16 v22, v6

    move/from16 v23, v9

    move/from16 v24, v10

    move-object/from16 v8, v16

    .line 131
    iget-boolean v0, v8, Lu/e;->b:Z

    .line 132
    iget-object v2, v8, Lu/e;->a:Lt/e;

    if-eqz v0, :cond_39

    .line 133
    iget-object v0, v2, Lt/e;->q0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_25
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lt/d;

    .line 134
    invoke-virtual {v6}, Lt/d;->h()V

    const/4 v9, 0x0

    .line 135
    iput-boolean v9, v6, Lt/d;->a:Z

    .line 136
    iget-object v10, v6, Lt/d;->d:Lu/k;

    iget-object v12, v10, Lu/o;->e:Lu/g;

    iput-boolean v9, v12, Lu/f;->j:Z

    .line 137
    iput-boolean v9, v10, Lu/o;->g:Z

    .line 138
    invoke-virtual {v10}, Lu/k;->n()V

    .line 139
    iget-object v6, v6, Lt/d;->e:Lu/m;

    iget-object v10, v6, Lu/o;->e:Lu/g;

    iput-boolean v9, v10, Lu/f;->j:Z

    .line 140
    iput-boolean v9, v6, Lu/o;->g:Z

    .line 141
    invoke-virtual {v6}, Lu/m;->m()V

    goto :goto_25

    :cond_38
    const/4 v9, 0x0

    .line 142
    invoke-virtual {v2}, Lt/d;->h()V

    .line 143
    iput-boolean v9, v2, Lt/d;->a:Z

    .line 144
    iget-object v0, v2, Lt/d;->d:Lu/k;

    iget-object v6, v0, Lu/o;->e:Lu/g;

    iput-boolean v9, v6, Lu/f;->j:Z

    .line 145
    iput-boolean v9, v0, Lu/o;->g:Z

    .line 146
    invoke-virtual {v0}, Lu/k;->n()V

    .line 147
    iget-object v0, v2, Lt/d;->e:Lu/m;

    iget-object v6, v0, Lu/o;->e:Lu/g;

    iput-boolean v9, v6, Lu/f;->j:Z

    .line 148
    iput-boolean v9, v0, Lu/o;->g:Z

    .line 149
    invoke-virtual {v0}, Lu/m;->m()V

    .line 150
    invoke-virtual {v8}, Lu/e;->c()V

    goto :goto_26

    :cond_39
    const/4 v9, 0x0

    .line 151
    :goto_26
    iget-object v0, v8, Lu/e;->d:Lt/e;

    invoke-virtual {v8, v0}, Lu/e;->b(Lt/e;)V

    .line 152
    iput v9, v2, Lt/d;->Y:I

    .line 153
    iput v9, v2, Lt/d;->Z:I

    .line 154
    iget-object v0, v2, Lt/d;->d:Lu/k;

    iget-object v0, v0, Lu/o;->h:Lu/f;

    invoke-virtual {v0, v9}, Lu/f;->d(I)V

    .line 155
    iget-object v0, v2, Lt/d;->e:Lu/m;

    iget-object v0, v0, Lu/o;->h:Lu/f;

    invoke-virtual {v0, v9}, Lu/f;->d(I)V

    const/high16 v0, 0x40000000    # 2.0f

    if-ne v3, v0, :cond_3a

    .line 156
    invoke-virtual {v1, v9, v11}, Lt/e;->T(IZ)Z

    move-result v2

    move v6, v2

    const/4 v2, 0x1

    goto :goto_27

    :cond_3a
    const/4 v2, 0x0

    const/4 v6, 0x1

    :goto_27
    if-ne v5, v0, :cond_3b

    const/4 v8, 0x1

    .line 157
    invoke-virtual {v1, v8, v11}, Lt/e;->T(IZ)Z

    move-result v9

    and-int/2addr v6, v9

    add-int/lit8 v2, v2, 0x1

    :cond_3b
    :goto_28
    if-eqz v6, :cond_3f

    if-ne v3, v0, :cond_3c

    const/4 v3, 0x1

    goto :goto_29

    :cond_3c
    const/4 v3, 0x0

    :goto_29
    if-ne v5, v0, :cond_3d

    const/4 v0, 0x1

    goto :goto_2a

    :cond_3d
    const/4 v0, 0x0

    .line 158
    :goto_2a
    invoke-virtual {v1, v3, v0}, Lt/e;->P(ZZ)V

    goto :goto_2b

    :cond_3e
    move/from16 v20, v0

    move-object/from16 v22, v6

    move/from16 v23, v9

    move/from16 v24, v10

    const/4 v2, 0x0

    const/4 v6, 0x0

    :cond_3f
    :goto_2b
    if-eqz v6, :cond_40

    const/4 v0, 0x2

    if-eq v2, v0, :cond_68

    .line 159
    :cond_40
    iget v0, v1, Lt/e;->D0:I

    if-lez v7, :cond_4f

    .line 160
    iget-object v2, v1, Lt/e;->q0:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0x40

    .line 161
    invoke-virtual {v1, v3}, Lt/e;->W(I)Z

    move-result v3

    .line 162
    iget-object v5, v1, Lt/e;->u0:Lw/e;

    const/4 v15, 0x0

    :goto_2c
    if-ge v15, v2, :cond_4d

    .line 163
    iget-object v6, v1, Lt/e;->q0:Ljava/util/ArrayList;

    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lt/d;

    .line 164
    instance-of v8, v6, Lt/h;

    if-eqz v8, :cond_41

    :goto_2d
    const/4 v8, 0x3

    const/4 v10, 0x0

    goto/16 :goto_32

    .line 165
    :cond_41
    instance-of v8, v6, Lt/a;

    if-eqz v8, :cond_42

    goto :goto_2d

    .line 166
    :cond_42
    iget-boolean v8, v6, Lt/d;->F:Z

    if-eqz v8, :cond_43

    goto :goto_2d

    :cond_43
    if-eqz v3, :cond_44

    .line 167
    iget-object v8, v6, Lt/d;->d:Lu/k;

    if-eqz v8, :cond_44

    iget-object v9, v6, Lt/d;->e:Lu/m;

    if-eqz v9, :cond_44

    iget-object v8, v8, Lu/o;->e:Lu/g;

    iget-boolean v8, v8, Lu/f;->j:Z

    if-eqz v8, :cond_44

    iget-object v8, v9, Lu/o;->e:Lu/g;

    iget-boolean v8, v8, Lu/f;->j:Z

    if-eqz v8, :cond_44

    goto :goto_2d

    :cond_44
    const/4 v8, 0x0

    .line 168
    invoke-virtual {v6, v8}, Lt/d;->j(I)I

    move-result v9

    const/4 v8, 0x1

    .line 169
    invoke-virtual {v6, v8}, Lt/d;->j(I)I

    move-result v10

    const/4 v11, 0x3

    if-ne v9, v11, :cond_45

    .line 170
    iget v12, v6, Lt/d;->r:I

    if-eq v12, v8, :cond_45

    if-ne v10, v11, :cond_45

    iget v11, v6, Lt/d;->s:I

    if-eq v11, v8, :cond_45

    const/4 v11, 0x1

    goto :goto_2e

    :cond_45
    const/4 v11, 0x0

    :goto_2e
    if-nez v11, :cond_4a

    .line 171
    invoke-virtual {v1, v8}, Lt/e;->W(I)Z

    move-result v12

    if-eqz v12, :cond_4a

    instance-of v8, v6, Lt/g;

    if-nez v8, :cond_4a

    const/4 v8, 0x3

    if-ne v9, v8, :cond_46

    .line 172
    iget v12, v6, Lt/d;->r:I

    if-nez v12, :cond_46

    if-eq v10, v8, :cond_46

    .line 173
    invoke-virtual {v6}, Lt/d;->x()Z

    move-result v12

    if-nez v12, :cond_46

    const/4 v11, 0x1

    :cond_46
    if-ne v10, v8, :cond_47

    .line 174
    iget v12, v6, Lt/d;->s:I

    if-nez v12, :cond_47

    if-eq v9, v8, :cond_47

    .line 175
    invoke-virtual {v6}, Lt/d;->x()Z

    move-result v12

    if-nez v12, :cond_47

    const/4 v11, 0x1

    :cond_47
    if-eq v9, v8, :cond_49

    if-ne v10, v8, :cond_48

    goto :goto_30

    :cond_48
    :goto_2f
    const/4 v10, 0x0

    goto :goto_31

    .line 176
    :cond_49
    :goto_30
    iget v9, v6, Lt/d;->W:F

    const/4 v10, 0x0

    cmpl-float v9, v9, v10

    if-lez v9, :cond_4b

    const/4 v11, 0x1

    goto :goto_31

    :cond_4a
    const/4 v8, 0x3

    goto :goto_2f

    :cond_4b
    :goto_31
    if-eqz v11, :cond_4c

    goto :goto_32

    :cond_4c
    const/4 v9, 0x0

    .line 177
    invoke-virtual {v4, v9, v6, v5}, LO/g;->A(ILt/d;Lw/e;)Z

    :goto_32
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_2c

    .line 178
    :cond_4d
    iget-object v2, v5, Lw/e;->a:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 179
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    const/4 v15, 0x0

    :goto_33
    if-ge v15, v3, :cond_4e

    .line 180
    invoke-virtual {v2, v15}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    add-int/lit8 v15, v15, 0x1

    goto :goto_33

    .line 181
    :cond_4e
    iget-object v2, v2, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_4f

    const/4 v15, 0x0

    :goto_34
    if-ge v15, v3, :cond_4f

    .line 182
    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lw/b;

    .line 183
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v15, v15, 0x1

    goto :goto_34

    .line 184
    :cond_4f
    invoke-virtual {v4, v1}, LO/g;->G(Lt/e;)V

    .line 185
    iget-object v2, v4, LO/g;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    move/from16 v5, v23

    move/from16 v6, v24

    const/4 v15, 0x0

    if-lez v7, :cond_50

    .line 186
    invoke-virtual {v4, v1, v15, v5, v6}, LO/g;->E(Lt/e;III)V

    :cond_50
    if-lez v3, :cond_67

    .line 187
    iget-object v7, v1, Lt/d;->p0:[I

    aget v8, v7, v15

    const/4 v9, 0x2

    if-ne v8, v9, :cond_51

    const/4 v8, 0x1

    :goto_35
    const/4 v10, 0x1

    goto :goto_36

    :cond_51
    const/4 v8, 0x0

    goto :goto_35

    .line 188
    :goto_36
    aget v7, v7, v10

    if-ne v7, v9, :cond_52

    const/4 v7, 0x1

    goto :goto_37

    :cond_52
    const/4 v7, 0x0

    .line 189
    :goto_37
    invoke-virtual/range {p1 .. p1}, Lt/d;->q()I

    move-result v9

    .line 190
    iget-object v10, v4, LO/g;->d:Ljava/lang/Object;

    check-cast v10, Lt/e;

    iget v11, v10, Lt/d;->b0:I

    .line 191
    invoke-static {v9, v11}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 192
    invoke-virtual/range {p1 .. p1}, Lt/d;->k()I

    move-result v11

    .line 193
    iget v10, v10, Lt/d;->c0:I

    .line 194
    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_38
    if-ge v11, v3, :cond_58

    .line 195
    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lt/d;

    .line 196
    instance-of v15, v14, Lt/g;

    if-nez v15, :cond_53

    move/from16 v17, v0

    move-object/from16 v1, v22

    goto/16 :goto_3a

    .line 197
    :cond_53
    invoke-virtual {v14}, Lt/d;->q()I

    move-result v15

    .line 198
    invoke-virtual {v14}, Lt/d;->k()I

    move-result v13

    move/from16 v17, v0

    move-object/from16 v1, v22

    const/4 v0, 0x1

    .line 199
    invoke-virtual {v4, v0, v14, v1}, LO/g;->A(ILt/d;Lw/e;)Z

    move-result v19

    or-int v0, v12, v19

    .line 200
    invoke-virtual {v14}, Lt/d;->q()I

    move-result v12

    move/from16 v19, v0

    .line 201
    invoke-virtual {v14}, Lt/d;->k()I

    move-result v0

    if-eq v12, v15, :cond_55

    .line 202
    invoke-virtual {v14, v12}, Lt/d;->O(I)V

    if-eqz v8, :cond_54

    .line 203
    invoke-virtual {v14}, Lt/d;->r()I

    move-result v12

    .line 204
    iget v15, v14, Lt/d;->U:I

    add-int/2addr v12, v15

    if-le v12, v9, :cond_54

    .line 205
    invoke-virtual {v14}, Lt/d;->r()I

    move-result v12

    iget v15, v14, Lt/d;->U:I

    add-int/2addr v12, v15

    const/4 v15, 0x4

    .line 206
    invoke-virtual {v14, v15}, Lt/d;->i(I)Lt/c;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lt/c;->e()I

    move-result v15

    add-int/2addr v15, v12

    .line 207
    invoke-static {v9, v15}, Ljava/lang/Math;->max(II)I

    move-result v9

    :cond_54
    const/4 v15, 0x1

    goto :goto_39

    :cond_55
    move/from16 v15, v19

    :goto_39
    if-eq v0, v13, :cond_57

    .line 208
    invoke-virtual {v14, v0}, Lt/d;->L(I)V

    if-eqz v7, :cond_56

    .line 209
    invoke-virtual {v14}, Lt/d;->s()I

    move-result v0

    .line 210
    iget v12, v14, Lt/d;->V:I

    add-int/2addr v0, v12

    if-le v0, v10, :cond_56

    .line 211
    invoke-virtual {v14}, Lt/d;->s()I

    move-result v0

    iget v12, v14, Lt/d;->V:I

    add-int/2addr v0, v12

    const/4 v12, 0x5

    .line 212
    invoke-virtual {v14, v12}, Lt/d;->i(I)Lt/c;

    move-result-object v12

    invoke-virtual {v12}, Lt/c;->e()I

    move-result v12

    add-int/2addr v12, v0

    .line 213
    invoke-static {v10, v12}, Ljava/lang/Math;->max(II)I

    move-result v10

    :cond_56
    const/4 v15, 0x1

    .line 214
    :cond_57
    check-cast v14, Lt/g;

    .line 215
    iget-boolean v0, v14, Lt/g;->y0:Z

    or-int/2addr v0, v15

    move v12, v0

    :goto_3a
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v22, v1

    move/from16 v0, v17

    const/4 v15, 0x0

    move-object/from16 v1, p1

    goto/16 :goto_38

    :cond_58
    move/from16 v17, v0

    move-object/from16 v1, v22

    const/4 v0, 0x0

    :goto_3b
    const/4 v15, 0x2

    if-ge v0, v15, :cond_66

    const/4 v11, 0x0

    :goto_3c
    if-ge v11, v3, :cond_65

    .line 216
    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lt/d;

    .line 217
    instance-of v14, v13, Lt/i;

    if-eqz v14, :cond_59

    instance-of v14, v13, Lt/g;

    if-eqz v14, :cond_5d

    :cond_59
    instance-of v14, v13, Lt/h;

    if-eqz v14, :cond_5a

    goto :goto_3d

    .line 218
    :cond_5a
    iget v14, v13, Lt/d;->g0:I

    const/16 v15, 0x8

    if-ne v14, v15, :cond_5b

    goto :goto_3d

    :cond_5b
    if-eqz v20, :cond_5c

    .line 219
    iget-object v14, v13, Lt/d;->d:Lu/k;

    iget-object v14, v14, Lu/o;->e:Lu/g;

    iget-boolean v14, v14, Lu/f;->j:Z

    if-eqz v14, :cond_5c

    iget-object v14, v13, Lt/d;->e:Lu/m;

    iget-object v14, v14, Lu/o;->e:Lu/g;

    iget-boolean v14, v14, Lu/f;->j:Z

    if-eqz v14, :cond_5c

    goto :goto_3d

    .line 220
    :cond_5c
    instance-of v14, v13, Lt/g;

    if-eqz v14, :cond_5e

    :cond_5d
    :goto_3d
    move-object/from16 v22, v1

    move-object/from16 v19, v2

    move/from16 v21, v3

    const/4 v14, 0x4

    const/4 v15, 0x5

    goto/16 :goto_42

    .line 221
    :cond_5e
    invoke-virtual {v13}, Lt/d;->q()I

    move-result v14

    .line 222
    invoke-virtual {v13}, Lt/d;->k()I

    move-result v15

    move-object/from16 v19, v2

    .line 223
    iget v2, v13, Lt/d;->a0:I

    move/from16 v21, v3

    const/4 v3, 0x1

    if-ne v0, v3, :cond_5f

    const/4 v3, 0x2

    .line 224
    :cond_5f
    invoke-virtual {v4, v3, v13, v1}, LO/g;->A(ILt/d;Lw/e;)Z

    move-result v3

    or-int/2addr v3, v12

    .line 225
    invoke-virtual {v13}, Lt/d;->q()I

    move-result v12

    move-object/from16 v22, v1

    .line 226
    invoke-virtual {v13}, Lt/d;->k()I

    move-result v1

    if-eq v12, v14, :cond_61

    .line 227
    invoke-virtual {v13, v12}, Lt/d;->O(I)V

    if-eqz v8, :cond_60

    .line 228
    invoke-virtual {v13}, Lt/d;->r()I

    move-result v3

    iget v12, v13, Lt/d;->U:I

    add-int/2addr v3, v12

    if-le v3, v9, :cond_60

    .line 229
    invoke-virtual {v13}, Lt/d;->r()I

    move-result v3

    iget v12, v13, Lt/d;->U:I

    add-int/2addr v3, v12

    const/4 v14, 0x4

    .line 230
    invoke-virtual {v13, v14}, Lt/d;->i(I)Lt/c;

    move-result-object v12

    invoke-virtual {v12}, Lt/c;->e()I

    move-result v12

    add-int/2addr v12, v3

    .line 231
    invoke-static {v9, v12}, Ljava/lang/Math;->max(II)I

    move-result v9

    goto :goto_3e

    :cond_60
    const/4 v14, 0x4

    :goto_3e
    const/4 v3, 0x1

    goto :goto_3f

    :cond_61
    const/4 v14, 0x4

    :goto_3f
    if-eq v1, v15, :cond_63

    .line 232
    invoke-virtual {v13, v1}, Lt/d;->L(I)V

    if-eqz v7, :cond_62

    .line 233
    invoke-virtual {v13}, Lt/d;->s()I

    move-result v1

    iget v3, v13, Lt/d;->V:I

    add-int/2addr v1, v3

    if-le v1, v10, :cond_62

    .line 234
    invoke-virtual {v13}, Lt/d;->s()I

    move-result v1

    iget v3, v13, Lt/d;->V:I

    add-int/2addr v1, v3

    const/4 v15, 0x5

    .line 235
    invoke-virtual {v13, v15}, Lt/d;->i(I)Lt/c;

    move-result-object v3

    invoke-virtual {v3}, Lt/c;->e()I

    move-result v3

    add-int/2addr v3, v1

    .line 236
    invoke-static {v10, v3}, Ljava/lang/Math;->max(II)I

    move-result v10

    goto :goto_40

    :cond_62
    const/4 v15, 0x5

    :goto_40
    const/4 v3, 0x1

    goto :goto_41

    :cond_63
    const/4 v15, 0x5

    .line 237
    :goto_41
    iget-boolean v1, v13, Lt/d;->E:Z

    if-eqz v1, :cond_64

    .line 238
    iget v1, v13, Lt/d;->a0:I

    if-eq v2, v1, :cond_64

    const/4 v12, 0x1

    goto :goto_42

    :cond_64
    move v12, v3

    :goto_42
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, v19

    move/from16 v3, v21

    move-object/from16 v1, v22

    const/4 v15, 0x2

    goto/16 :goto_3c

    :cond_65
    move-object/from16 v22, v1

    move-object/from16 v19, v2

    move/from16 v21, v3

    const/4 v14, 0x4

    const/4 v15, 0x5

    if-eqz v12, :cond_66

    add-int/lit8 v0, v0, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, v22

    .line 239
    invoke-virtual {v4, v1, v0, v5, v6}, LO/g;->E(Lt/e;III)V

    move-object v1, v2

    move-object/from16 v2, v19

    move/from16 v3, v21

    const/4 v12, 0x0

    goto/16 :goto_3b

    :cond_66
    move-object/from16 v1, p1

    move/from16 v0, v17

    .line 240
    :cond_67
    iput v0, v1, Lt/e;->D0:I

    const/16 v0, 0x200

    .line 241
    invoke-virtual {v1, v0}, Lt/e;->W(I)Z

    move-result v0

    sput-boolean v0, Lr/c;->p:Z

    :cond_68
    return-void
.end method

.method public final k(Lt/d;Lw/d;Landroid/util/SparseArray;II)V
    .locals 2

    .line 1
    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    .line 2
    .line 3
    invoke-virtual {v0, p4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Landroid/view/View;

    .line 8
    .line 9
    invoke-virtual {p3, p4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p3

    .line 13
    check-cast p3, Lt/d;

    .line 14
    .line 15
    if-eqz p3, :cond_1

    .line 16
    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 20
    .line 21
    .line 22
    move-result-object p4

    .line 23
    instance-of p4, p4, Lw/d;

    .line 24
    .line 25
    if-eqz p4, :cond_1

    .line 26
    .line 27
    const/4 p4, 0x1

    .line 28
    iput-boolean p4, p2, Lw/d;->c0:Z

    .line 29
    .line 30
    const/4 v1, 0x6

    .line 31
    if-ne p5, v1, :cond_0

    .line 32
    .line 33
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    check-cast v0, Lw/d;

    .line 38
    .line 39
    iput-boolean p4, v0, Lw/d;->c0:Z

    .line 40
    .line 41
    iget-object v0, v0, Lw/d;->p0:Lt/d;

    .line 42
    .line 43
    iput-boolean p4, v0, Lt/d;->E:Z

    .line 44
    .line 45
    :cond_0
    invoke-virtual {p1, v1}, Lt/d;->i(I)Lt/c;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-virtual {p3, p5}, Lt/d;->i(I)Lt/c;

    .line 50
    .line 51
    .line 52
    move-result-object p3

    .line 53
    iget p5, p2, Lw/d;->D:I

    .line 54
    .line 55
    iget p2, p2, Lw/d;->C:I

    .line 56
    .line 57
    invoke-virtual {v0, p3, p5, p2, p4}, Lt/c;->b(Lt/c;IIZ)Z

    .line 58
    .line 59
    .line 60
    iput-boolean p4, p1, Lt/d;->E:Z

    .line 61
    .line 62
    const/4 p2, 0x3

    .line 63
    invoke-virtual {p1, p2}, Lt/d;->i(I)Lt/c;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    invoke-virtual {p2}, Lt/c;->j()V

    .line 68
    .line 69
    .line 70
    const/4 p2, 0x5

    .line 71
    invoke-virtual {p1, p2}, Lt/d;->i(I)Lt/c;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    invoke-virtual {p1}, Lt/c;->j()V

    .line 76
    .line 77
    .line 78
    :cond_1
    return-void
.end method

.method public onLayout(ZIIII)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    .line 6
    .line 7
    .line 8
    move-result p2

    .line 9
    const/4 p3, 0x0

    .line 10
    const/4 p4, 0x0

    .line 11
    :goto_0
    if-ge p4, p1, :cond_1

    .line 12
    .line 13
    invoke-virtual {p0, p4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 14
    .line 15
    .line 16
    move-result-object p5

    .line 17
    invoke-virtual {p5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Lw/d;

    .line 22
    .line 23
    iget-object v1, v0, Lw/d;->p0:Lt/d;

    .line 24
    .line 25
    invoke-virtual {p5}, Landroid/view/View;->getVisibility()I

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    const/16 v3, 0x8

    .line 30
    .line 31
    if-ne v2, v3, :cond_0

    .line 32
    .line 33
    iget-boolean v2, v0, Lw/d;->d0:Z

    .line 34
    .line 35
    if-nez v2, :cond_0

    .line 36
    .line 37
    iget-boolean v0, v0, Lw/d;->e0:Z

    .line 38
    .line 39
    if-nez v0, :cond_0

    .line 40
    .line 41
    if-nez p2, :cond_0

    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_0
    invoke-virtual {v1}, Lt/d;->r()I

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    invoke-virtual {v1}, Lt/d;->s()I

    .line 49
    .line 50
    .line 51
    move-result v2

    .line 52
    invoke-virtual {v1}, Lt/d;->q()I

    .line 53
    .line 54
    .line 55
    move-result v3

    .line 56
    add-int/2addr v3, v0

    .line 57
    invoke-virtual {v1}, Lt/d;->k()I

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    add-int/2addr v1, v2

    .line 62
    invoke-virtual {p5, v0, v2, v3, v1}, Landroid/view/View;->layout(IIII)V

    .line 63
    .line 64
    .line 65
    :goto_1
    add-int/lit8 p4, p4, 0x1

    .line 66
    .line 67
    goto :goto_0

    .line 68
    :cond_1
    iget-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    .line 69
    .line 70
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 71
    .line 72
    .line 73
    move-result p2

    .line 74
    if-lez p2, :cond_2

    .line 75
    .line 76
    :goto_2
    if-ge p3, p2, :cond_2

    .line 77
    .line 78
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object p4

    .line 82
    check-cast p4, Lw/b;

    .line 83
    .line 84
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    add-int/lit8 p3, p3, 0x1

    .line 88
    .line 89
    goto :goto_2

    .line 90
    :cond_2
    return-void
.end method

.method public onMeasure(II)V
    .locals 28

    .line 1
    move-object/from16 v6, p0

    .line 2
    .line 3
    move/from16 v7, p1

    .line 4
    .line 5
    move/from16 v8, p2

    .line 6
    .line 7
    iget v0, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->p:I

    .line 8
    .line 9
    if-ne v0, v7, :cond_0

    .line 10
    .line 11
    iget v0, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->q:I

    .line 12
    .line 13
    :cond_0
    iget-boolean v0, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    .line 14
    .line 15
    const/4 v9, 0x0

    .line 16
    const/4 v10, 0x1

    .line 17
    if-nez v0, :cond_2

    .line 18
    .line 19
    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    const/4 v1, 0x0

    .line 24
    :goto_0
    if-ge v1, v0, :cond_2

    .line 25
    .line 26
    invoke-virtual {v6, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-virtual {v2}, Landroid/view/View;->isLayoutRequested()Z

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    if-eqz v2, :cond_1

    .line 35
    .line 36
    iput-boolean v10, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    .line 37
    .line 38
    goto :goto_1

    .line 39
    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_2
    :goto_1
    iput v7, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->p:I

    .line 43
    .line 44
    iput v8, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->q:I

    .line 45
    .line 46
    invoke-virtual/range {p0 .. p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->i()Z

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    iget-object v11, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->c:Lt/e;

    .line 51
    .line 52
    iput-boolean v0, v11, Lt/e;->v0:Z

    .line 53
    .line 54
    iget-boolean v0, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    .line 55
    .line 56
    if-eqz v0, :cond_55

    .line 57
    .line 58
    iput-boolean v9, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    .line 59
    .line 60
    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    const/4 v1, 0x0

    .line 65
    :goto_2
    if-ge v1, v0, :cond_4

    .line 66
    .line 67
    invoke-virtual {v6, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 68
    .line 69
    .line 70
    move-result-object v2

    .line 71
    invoke-virtual {v2}, Landroid/view/View;->isLayoutRequested()Z

    .line 72
    .line 73
    .line 74
    move-result v2

    .line 75
    if-eqz v2, :cond_3

    .line 76
    .line 77
    const/4 v12, 0x1

    .line 78
    goto :goto_3

    .line 79
    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 80
    .line 81
    goto :goto_2

    .line 82
    :cond_4
    const/4 v12, 0x0

    .line 83
    :goto_3
    if-eqz v12, :cond_54

    .line 84
    .line 85
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->isInEditMode()Z

    .line 86
    .line 87
    .line 88
    move-result v13

    .line 89
    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 90
    .line 91
    .line 92
    move-result v14

    .line 93
    const/4 v0, 0x0

    .line 94
    :goto_4
    if-ge v0, v14, :cond_6

    .line 95
    .line 96
    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-virtual {v6, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->g(Landroid/view/View;)Lt/d;

    .line 101
    .line 102
    .line 103
    move-result-object v1

    .line 104
    if-nez v1, :cond_5

    .line 105
    .line 106
    goto :goto_5

    .line 107
    :cond_5
    invoke-virtual {v1}, Lt/d;->C()V

    .line 108
    .line 109
    .line 110
    :goto_5
    add-int/lit8 v0, v0, 0x1

    .line 111
    .line 112
    goto :goto_4

    .line 113
    :cond_6
    const/4 v0, 0x0

    .line 114
    const/4 v15, -0x1

    .line 115
    if-eqz v13, :cond_f

    .line 116
    .line 117
    const/4 v1, 0x0

    .line 118
    :goto_6
    if-ge v1, v14, :cond_f

    .line 119
    .line 120
    invoke-virtual {v6, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 121
    .line 122
    .line 123
    move-result-object v2

    .line 124
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 125
    .line 126
    .line 127
    move-result-object v3

    .line 128
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    .line 129
    .line 130
    .line 131
    move-result v4

    .line 132
    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v3

    .line 136
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    .line 137
    .line 138
    .line 139
    move-result v4

    .line 140
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 141
    .line 142
    .line 143
    move-result-object v4

    .line 144
    instance-of v5, v3, Ljava/lang/String;

    .line 145
    .line 146
    if-eqz v5, :cond_9

    .line 147
    .line 148
    iget-object v5, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Ljava/util/HashMap;

    .line 149
    .line 150
    if-nez v5, :cond_7

    .line 151
    .line 152
    new-instance v5, Ljava/util/HashMap;

    .line 153
    .line 154
    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 155
    .line 156
    .line 157
    iput-object v5, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Ljava/util/HashMap;

    .line 158
    .line 159
    :cond_7
    const-string v5, "/"

    .line 160
    .line 161
    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 162
    .line 163
    .line 164
    move-result v5

    .line 165
    if-eq v5, v15, :cond_8

    .line 166
    .line 167
    add-int/lit8 v5, v5, 0x1

    .line 168
    .line 169
    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object v5

    .line 173
    goto :goto_7

    .line 174
    :cond_8
    move-object v5, v3

    .line 175
    :goto_7
    iget-object v10, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->m:Ljava/util/HashMap;

    .line 176
    .line 177
    invoke-virtual {v10, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    :cond_9
    const/16 v4, 0x2f

    .line 181
    .line 182
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    .line 183
    .line 184
    .line 185
    move-result v4

    .line 186
    if-eq v4, v15, :cond_a

    .line 187
    .line 188
    add-int/lit8 v4, v4, 0x1

    .line 189
    .line 190
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object v3

    .line 194
    :cond_a
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    .line 195
    .line 196
    .line 197
    move-result v2

    .line 198
    if-nez v2, :cond_b

    .line 199
    .line 200
    :goto_8
    move-object v2, v11

    .line 201
    goto :goto_9

    .line 202
    :cond_b
    iget-object v4, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    .line 203
    .line 204
    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 205
    .line 206
    .line 207
    move-result-object v4

    .line 208
    check-cast v4, Landroid/view/View;

    .line 209
    .line 210
    if-nez v4, :cond_c

    .line 211
    .line 212
    invoke-virtual {v6, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 213
    .line 214
    .line 215
    move-result-object v4

    .line 216
    if-eqz v4, :cond_c

    .line 217
    .line 218
    if-eq v4, v6, :cond_c

    .line 219
    .line 220
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 221
    .line 222
    .line 223
    move-result-object v2

    .line 224
    if-ne v2, v6, :cond_c

    .line 225
    .line 226
    invoke-virtual {v6, v4}, Landroidx/constraintlayout/widget/ConstraintLayout;->onViewAdded(Landroid/view/View;)V

    .line 227
    .line 228
    .line 229
    :cond_c
    if-ne v4, v6, :cond_d

    .line 230
    .line 231
    goto :goto_8

    .line 232
    :cond_d
    if-nez v4, :cond_e

    .line 233
    .line 234
    move-object v2, v0

    .line 235
    goto :goto_9

    .line 236
    :cond_e
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 237
    .line 238
    .line 239
    move-result-object v2

    .line 240
    check-cast v2, Lw/d;

    .line 241
    .line 242
    iget-object v2, v2, Lw/d;->p0:Lt/d;

    .line 243
    .line 244
    :goto_9
    iput-object v3, v2, Lt/d;->h0:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 245
    .line 246
    :catch_0
    add-int/lit8 v1, v1, 0x1

    .line 247
    .line 248
    const/4 v10, 0x1

    .line 249
    goto/16 :goto_6

    .line 250
    .line 251
    :cond_f
    iget v1, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->l:I

    .line 252
    .line 253
    if-eq v1, v15, :cond_10

    .line 254
    .line 255
    const/4 v1, 0x0

    .line 256
    :goto_a
    if-ge v1, v14, :cond_10

    .line 257
    .line 258
    invoke-virtual {v6, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 259
    .line 260
    .line 261
    move-result-object v2

    .line 262
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    .line 263
    .line 264
    .line 265
    add-int/lit8 v1, v1, 0x1

    .line 266
    .line 267
    goto :goto_a

    .line 268
    :cond_10
    iget-object v1, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Lw/m;

    .line 269
    .line 270
    if-eqz v1, :cond_11

    .line 271
    .line 272
    invoke-virtual {v1, v6}, Lw/m;->a(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    .line 273
    .line 274
    .line 275
    :cond_11
    iget-object v1, v11, Lt/e;->q0:Ljava/util/ArrayList;

    .line 276
    .line 277
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 278
    .line 279
    .line 280
    iget-object v1, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    .line 281
    .line 282
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 283
    .line 284
    .line 285
    move-result v2

    .line 286
    if-lez v2, :cond_19

    .line 287
    .line 288
    const/4 v3, 0x0

    .line 289
    :goto_b
    if-ge v3, v2, :cond_19

    .line 290
    .line 291
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 292
    .line 293
    .line 294
    move-result-object v4

    .line 295
    check-cast v4, Lw/b;

    .line 296
    .line 297
    invoke-virtual {v4}, Landroid/view/View;->isInEditMode()Z

    .line 298
    .line 299
    .line 300
    move-result v5

    .line 301
    if-eqz v5, :cond_12

    .line 302
    .line 303
    iget-object v5, v4, Lw/b;->e:Ljava/lang/String;

    .line 304
    .line 305
    invoke-virtual {v4, v5}, Lw/b;->setIds(Ljava/lang/String;)V

    .line 306
    .line 307
    .line 308
    :cond_12
    iget-object v5, v4, Lw/b;->d:Lt/i;

    .line 309
    .line 310
    if-nez v5, :cond_13

    .line 311
    .line 312
    move-object/from16 v19, v1

    .line 313
    .line 314
    goto/16 :goto_f

    .line 315
    .line 316
    :cond_13
    iput v9, v5, Lt/i;->r0:I

    .line 317
    .line 318
    iget-object v5, v5, Lt/i;->q0:[Lt/d;

    .line 319
    .line 320
    invoke-static {v5, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    .line 321
    .line 322
    .line 323
    const/4 v5, 0x0

    .line 324
    :goto_c
    iget v0, v4, Lw/b;->b:I

    .line 325
    .line 326
    if-ge v5, v0, :cond_18

    .line 327
    .line 328
    iget-object v0, v4, Lw/b;->a:[I

    .line 329
    .line 330
    aget v0, v0, v5

    .line 331
    .line 332
    iget-object v15, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    .line 333
    .line 334
    invoke-virtual {v15, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 335
    .line 336
    .line 337
    move-result-object v15

    .line 338
    check-cast v15, Landroid/view/View;

    .line 339
    .line 340
    if-nez v15, :cond_14

    .line 341
    .line 342
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 343
    .line 344
    .line 345
    move-result-object v0

    .line 346
    iget-object v9, v4, Lw/b;->g:Ljava/util/HashMap;

    .line 347
    .line 348
    invoke-virtual {v9, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 349
    .line 350
    .line 351
    move-result-object v0

    .line 352
    check-cast v0, Ljava/lang/String;

    .line 353
    .line 354
    invoke-virtual {v4, v6, v0}, Lw/b;->f(Landroidx/constraintlayout/widget/ConstraintLayout;Ljava/lang/String;)I

    .line 355
    .line 356
    .line 357
    move-result v10

    .line 358
    if-eqz v10, :cond_14

    .line 359
    .line 360
    iget-object v15, v4, Lw/b;->a:[I

    .line 361
    .line 362
    aput v10, v15, v5

    .line 363
    .line 364
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 365
    .line 366
    .line 367
    move-result-object v15

    .line 368
    invoke-virtual {v9, v15, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    .line 370
    .line 371
    iget-object v0, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    .line 372
    .line 373
    invoke-virtual {v0, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 374
    .line 375
    .line 376
    move-result-object v0

    .line 377
    move-object v15, v0

    .line 378
    check-cast v15, Landroid/view/View;

    .line 379
    .line 380
    :cond_14
    if-eqz v15, :cond_17

    .line 381
    .line 382
    iget-object v0, v4, Lw/b;->d:Lt/i;

    .line 383
    .line 384
    invoke-virtual {v6, v15}, Landroidx/constraintlayout/widget/ConstraintLayout;->g(Landroid/view/View;)Lt/d;

    .line 385
    .line 386
    .line 387
    move-result-object v9

    .line 388
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 389
    .line 390
    .line 391
    if-eq v9, v0, :cond_17

    .line 392
    .line 393
    if-nez v9, :cond_15

    .line 394
    .line 395
    goto :goto_d

    .line 396
    :cond_15
    iget v10, v0, Lt/i;->r0:I

    .line 397
    .line 398
    const/4 v15, 0x1

    .line 399
    add-int/2addr v10, v15

    .line 400
    iget-object v15, v0, Lt/i;->q0:[Lt/d;

    .line 401
    .line 402
    move-object/from16 v19, v1

    .line 403
    .line 404
    array-length v1, v15

    .line 405
    if-le v10, v1, :cond_16

    .line 406
    .line 407
    array-length v1, v15

    .line 408
    const/4 v10, 0x2

    .line 409
    mul-int/lit8 v1, v1, 0x2

    .line 410
    .line 411
    invoke-static {v15, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 412
    .line 413
    .line 414
    move-result-object v1

    .line 415
    check-cast v1, [Lt/d;

    .line 416
    .line 417
    iput-object v1, v0, Lt/i;->q0:[Lt/d;

    .line 418
    .line 419
    :cond_16
    iget-object v1, v0, Lt/i;->q0:[Lt/d;

    .line 420
    .line 421
    iget v10, v0, Lt/i;->r0:I

    .line 422
    .line 423
    aput-object v9, v1, v10

    .line 424
    .line 425
    const/4 v1, 0x1

    .line 426
    add-int/2addr v10, v1

    .line 427
    iput v10, v0, Lt/i;->r0:I

    .line 428
    .line 429
    goto :goto_e

    .line 430
    :cond_17
    :goto_d
    move-object/from16 v19, v1

    .line 431
    .line 432
    :goto_e
    add-int/lit8 v5, v5, 0x1

    .line 433
    .line 434
    move-object/from16 v1, v19

    .line 435
    .line 436
    const/4 v9, 0x0

    .line 437
    const/4 v15, -0x1

    .line 438
    goto :goto_c

    .line 439
    :cond_18
    move-object/from16 v19, v1

    .line 440
    .line 441
    iget-object v0, v4, Lw/b;->d:Lt/i;

    .line 442
    .line 443
    invoke-virtual {v0}, Lt/i;->S()V

    .line 444
    .line 445
    .line 446
    :goto_f
    add-int/lit8 v3, v3, 0x1

    .line 447
    .line 448
    move-object/from16 v1, v19

    .line 449
    .line 450
    const/4 v0, 0x0

    .line 451
    const/4 v9, 0x0

    .line 452
    const/4 v15, -0x1

    .line 453
    goto/16 :goto_b

    .line 454
    .line 455
    :cond_19
    const/4 v0, 0x0

    .line 456
    :goto_10
    if-ge v0, v14, :cond_1a

    .line 457
    .line 458
    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 459
    .line 460
    .line 461
    add-int/lit8 v0, v0, 0x1

    .line 462
    .line 463
    goto :goto_10

    .line 464
    :cond_1a
    iget-object v9, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->n:Landroid/util/SparseArray;

    .line 465
    .line 466
    invoke-virtual {v9}, Landroid/util/SparseArray;->clear()V

    .line 467
    .line 468
    .line 469
    const/4 v0, 0x0

    .line 470
    invoke-virtual {v9, v0, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 471
    .line 472
    .line 473
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getId()I

    .line 474
    .line 475
    .line 476
    move-result v0

    .line 477
    invoke-virtual {v9, v0, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 478
    .line 479
    .line 480
    const/4 v0, 0x0

    .line 481
    :goto_11
    if-ge v0, v14, :cond_1b

    .line 482
    .line 483
    invoke-virtual {v6, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 484
    .line 485
    .line 486
    move-result-object v1

    .line 487
    invoke-virtual {v6, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->g(Landroid/view/View;)Lt/d;

    .line 488
    .line 489
    .line 490
    move-result-object v2

    .line 491
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    .line 492
    .line 493
    .line 494
    move-result v1

    .line 495
    invoke-virtual {v9, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 496
    .line 497
    .line 498
    add-int/lit8 v0, v0, 0x1

    .line 499
    .line 500
    goto :goto_11

    .line 501
    :cond_1b
    const/4 v10, 0x0

    .line 502
    :goto_12
    if-ge v10, v14, :cond_54

    .line 503
    .line 504
    invoke-virtual {v6, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 505
    .line 506
    .line 507
    move-result-object v0

    .line 508
    invoke-virtual {v6, v0}, Landroidx/constraintlayout/widget/ConstraintLayout;->g(Landroid/view/View;)Lt/d;

    .line 509
    .line 510
    .line 511
    move-result-object v15

    .line 512
    if-nez v15, :cond_1d

    .line 513
    .line 514
    :cond_1c
    :goto_13
    move/from16 v25, v14

    .line 515
    .line 516
    const/4 v0, 0x2

    .line 517
    const/4 v3, 0x1

    .line 518
    const/4 v4, -0x1

    .line 519
    goto/16 :goto_2d

    .line 520
    .line 521
    :cond_1d
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 522
    .line 523
    .line 524
    move-result-object v1

    .line 525
    move-object v5, v1

    .line 526
    check-cast v5, Lw/d;

    .line 527
    .line 528
    iget-object v1, v11, Lt/e;->q0:Ljava/util/ArrayList;

    .line 529
    .line 530
    invoke-virtual {v1, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 531
    .line 532
    .line 533
    iget-object v1, v15, Lt/d;->T:Lt/d;

    .line 534
    .line 535
    if-eqz v1, :cond_1e

    .line 536
    .line 537
    check-cast v1, Lt/e;

    .line 538
    .line 539
    iget-object v1, v1, Lt/e;->q0:Ljava/util/ArrayList;

    .line 540
    .line 541
    invoke-virtual {v1, v15}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 542
    .line 543
    .line 544
    invoke-virtual {v15}, Lt/d;->C()V

    .line 545
    .line 546
    .line 547
    :cond_1e
    iput-object v11, v15, Lt/d;->T:Lt/d;

    .line 548
    .line 549
    invoke-virtual {v5}, Lw/d;->a()V

    .line 550
    .line 551
    .line 552
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 553
    .line 554
    .line 555
    move-result v1

    .line 556
    iput v1, v15, Lt/d;->g0:I

    .line 557
    .line 558
    iput-object v0, v15, Lt/d;->f0:Landroid/view/View;

    .line 559
    .line 560
    instance-of v1, v0, Lw/b;

    .line 561
    .line 562
    if-eqz v1, :cond_1f

    .line 563
    .line 564
    check-cast v0, Lw/b;

    .line 565
    .line 566
    iget-boolean v1, v11, Lt/e;->v0:Z

    .line 567
    .line 568
    invoke-virtual {v0, v15, v1}, Lw/b;->h(Lt/d;Z)V

    .line 569
    .line 570
    .line 571
    :cond_1f
    iget-boolean v0, v5, Lw/d;->d0:Z

    .line 572
    .line 573
    const/16 v1, 0x11

    .line 574
    .line 575
    if-eqz v0, :cond_24

    .line 576
    .line 577
    check-cast v15, Lt/h;

    .line 578
    .line 579
    iget v0, v5, Lw/d;->m0:I

    .line 580
    .line 581
    iget v2, v5, Lw/d;->n0:I

    .line 582
    .line 583
    iget v3, v5, Lw/d;->o0:F

    .line 584
    .line 585
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 586
    .line 587
    if-ge v4, v1, :cond_20

    .line 588
    .line 589
    iget v0, v5, Lw/d;->a:I

    .line 590
    .line 591
    iget v2, v5, Lw/d;->b:I

    .line 592
    .line 593
    iget v3, v5, Lw/d;->c:F

    .line 594
    .line 595
    :cond_20
    const/high16 v1, -0x40800000    # -1.0f

    .line 596
    .line 597
    cmpl-float v4, v3, v1

    .line 598
    .line 599
    if-eqz v4, :cond_22

    .line 600
    .line 601
    cmpl-float v0, v3, v1

    .line 602
    .line 603
    if-lez v0, :cond_21

    .line 604
    .line 605
    iput v3, v15, Lt/h;->q0:F

    .line 606
    .line 607
    const/4 v3, -0x1

    .line 608
    iput v3, v15, Lt/h;->r0:I

    .line 609
    .line 610
    iput v3, v15, Lt/h;->s0:I

    .line 611
    .line 612
    goto :goto_13

    .line 613
    :cond_21
    const/4 v3, -0x1

    .line 614
    goto :goto_13

    .line 615
    :cond_22
    const/4 v3, -0x1

    .line 616
    if-eq v0, v3, :cond_23

    .line 617
    .line 618
    if-le v0, v3, :cond_1c

    .line 619
    .line 620
    iput v1, v15, Lt/h;->q0:F

    .line 621
    .line 622
    iput v0, v15, Lt/h;->r0:I

    .line 623
    .line 624
    iput v3, v15, Lt/h;->s0:I

    .line 625
    .line 626
    goto :goto_13

    .line 627
    :cond_23
    if-eq v2, v3, :cond_1c

    .line 628
    .line 629
    if-le v2, v3, :cond_1c

    .line 630
    .line 631
    iput v1, v15, Lt/h;->q0:F

    .line 632
    .line 633
    iput v3, v15, Lt/h;->r0:I

    .line 634
    .line 635
    iput v2, v15, Lt/h;->s0:I

    .line 636
    .line 637
    goto :goto_13

    .line 638
    :cond_24
    iget v0, v5, Lw/d;->f0:I

    .line 639
    .line 640
    iget v2, v5, Lw/d;->g0:I

    .line 641
    .line 642
    iget v3, v5, Lw/d;->h0:I

    .line 643
    .line 644
    iget v4, v5, Lw/d;->i0:I

    .line 645
    .line 646
    iget v1, v5, Lw/d;->j0:I

    .line 647
    .line 648
    move/from16 v19, v0

    .line 649
    .line 650
    iget v0, v5, Lw/d;->k0:I

    .line 651
    .line 652
    move/from16 v20, v0

    .line 653
    .line 654
    iget v0, v5, Lw/d;->l0:F

    .line 655
    .line 656
    move/from16 v21, v0

    .line 657
    .line 658
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 659
    .line 660
    move/from16 v22, v1

    .line 661
    .line 662
    const/16 v1, 0x11

    .line 663
    .line 664
    if-ge v0, v1, :cond_2b

    .line 665
    .line 666
    iget v0, v5, Lw/d;->e:I

    .line 667
    .line 668
    iget v1, v5, Lw/d;->f:I

    .line 669
    .line 670
    iget v3, v5, Lw/d;->g:I

    .line 671
    .line 672
    iget v4, v5, Lw/d;->h:I

    .line 673
    .line 674
    iget v2, v5, Lw/d;->E:F

    .line 675
    .line 676
    move/from16 v17, v2

    .line 677
    .line 678
    const/4 v2, -0x1

    .line 679
    if-ne v0, v2, :cond_27

    .line 680
    .line 681
    if-ne v1, v2, :cond_27

    .line 682
    .line 683
    move/from16 v18, v0

    .line 684
    .line 685
    iget v0, v5, Lw/d;->t:I

    .line 686
    .line 687
    if-eq v0, v2, :cond_25

    .line 688
    .line 689
    move/from16 v19, v0

    .line 690
    .line 691
    goto :goto_15

    .line 692
    :cond_25
    iget v0, v5, Lw/d;->s:I

    .line 693
    .line 694
    if-eq v0, v2, :cond_26

    .line 695
    .line 696
    move v1, v0

    .line 697
    :cond_26
    :goto_14
    move/from16 v19, v18

    .line 698
    .line 699
    goto :goto_15

    .line 700
    :cond_27
    move/from16 v18, v0

    .line 701
    .line 702
    goto :goto_14

    .line 703
    :goto_15
    iget v0, v5, Lw/d;->w:I

    .line 704
    .line 705
    move/from16 v20, v0

    .line 706
    .line 707
    iget v0, v5, Lw/d;->y:I

    .line 708
    .line 709
    if-ne v3, v2, :cond_2a

    .line 710
    .line 711
    if-ne v4, v2, :cond_2a

    .line 712
    .line 713
    move/from16 v21, v0

    .line 714
    .line 715
    iget v0, v5, Lw/d;->u:I

    .line 716
    .line 717
    if-eq v0, v2, :cond_29

    .line 718
    .line 719
    move v3, v0

    .line 720
    :cond_28
    :goto_16
    move v2, v1

    .line 721
    move/from16 v25, v14

    .line 722
    .line 723
    move/from16 v0, v19

    .line 724
    .line 725
    move/from16 v23, v20

    .line 726
    .line 727
    move/from16 v1, v21

    .line 728
    .line 729
    goto :goto_17

    .line 730
    :cond_29
    iget v0, v5, Lw/d;->v:I

    .line 731
    .line 732
    if-eq v0, v2, :cond_28

    .line 733
    .line 734
    move v4, v0

    .line 735
    goto :goto_16

    .line 736
    :cond_2a
    move/from16 v21, v0

    .line 737
    .line 738
    goto :goto_16

    .line 739
    :cond_2b
    move/from16 v25, v14

    .line 740
    .line 741
    move/from16 v0, v19

    .line 742
    .line 743
    move/from16 v1, v20

    .line 744
    .line 745
    move/from16 v17, v21

    .line 746
    .line 747
    move/from16 v23, v22

    .line 748
    .line 749
    :goto_17
    iget v14, v5, Lw/d;->p:I

    .line 750
    .line 751
    const/4 v7, -0x1

    .line 752
    if-eq v14, v7, :cond_2d

    .line 753
    .line 754
    invoke-virtual {v9, v14}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 755
    .line 756
    .line 757
    move-result-object v0

    .line 758
    move-object/from16 v24, v0

    .line 759
    .line 760
    check-cast v24, Lt/d;

    .line 761
    .line 762
    if-eqz v24, :cond_2c

    .line 763
    .line 764
    iget v0, v5, Lw/d;->r:F

    .line 765
    .line 766
    iget v1, v5, Lw/d;->q:I

    .line 767
    .line 768
    const/16 v21, 0x7

    .line 769
    .line 770
    const/16 v23, 0x0

    .line 771
    .line 772
    move-object/from16 v19, v15

    .line 773
    .line 774
    move/from16 v20, v21

    .line 775
    .line 776
    move/from16 v22, v1

    .line 777
    .line 778
    invoke-virtual/range {v19 .. v24}, Lt/d;->v(IIIILt/d;)V

    .line 779
    .line 780
    .line 781
    iput v0, v15, Lt/d;->D:F

    .line 782
    .line 783
    :cond_2c
    move-object v7, v5

    .line 784
    goto/16 :goto_1f

    .line 785
    .line 786
    :cond_2d
    if-eq v0, v7, :cond_2f

    .line 787
    .line 788
    invoke-virtual {v9, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 789
    .line 790
    .line 791
    move-result-object v0

    .line 792
    move-object/from16 v24, v0

    .line 793
    .line 794
    check-cast v24, Lt/d;

    .line 795
    .line 796
    if-eqz v24, :cond_2e

    .line 797
    .line 798
    iget v0, v5, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 799
    .line 800
    move-object/from16 v19, v15

    .line 801
    .line 802
    const/4 v2, 0x2

    .line 803
    move/from16 v20, v2

    .line 804
    .line 805
    move/from16 v21, v2

    .line 806
    .line 807
    move/from16 v22, v0

    .line 808
    .line 809
    invoke-virtual/range {v19 .. v24}, Lt/d;->v(IIIILt/d;)V

    .line 810
    .line 811
    .line 812
    :cond_2e
    :goto_18
    const/4 v0, -0x1

    .line 813
    goto :goto_19

    .line 814
    :cond_2f
    const/4 v0, -0x1

    .line 815
    if-eq v2, v0, :cond_30

    .line 816
    .line 817
    invoke-virtual {v9, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 818
    .line 819
    .line 820
    move-result-object v0

    .line 821
    move-object/from16 v24, v0

    .line 822
    .line 823
    check-cast v24, Lt/d;

    .line 824
    .line 825
    if-eqz v24, :cond_2e

    .line 826
    .line 827
    iget v0, v5, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 828
    .line 829
    move-object/from16 v19, v15

    .line 830
    .line 831
    const/4 v2, 0x2

    .line 832
    move/from16 v20, v2

    .line 833
    .line 834
    const/4 v2, 0x4

    .line 835
    move/from16 v21, v2

    .line 836
    .line 837
    move/from16 v22, v0

    .line 838
    .line 839
    invoke-virtual/range {v19 .. v24}, Lt/d;->v(IIIILt/d;)V

    .line 840
    .line 841
    .line 842
    goto :goto_18

    .line 843
    :cond_30
    :goto_19
    if-eq v3, v0, :cond_31

    .line 844
    .line 845
    invoke-virtual {v9, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 846
    .line 847
    .line 848
    move-result-object v0

    .line 849
    move-object/from16 v24, v0

    .line 850
    .line 851
    check-cast v24, Lt/d;

    .line 852
    .line 853
    if-eqz v24, :cond_32

    .line 854
    .line 855
    iget v0, v5, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 856
    .line 857
    move-object/from16 v19, v15

    .line 858
    .line 859
    const/4 v2, 0x4

    .line 860
    move/from16 v20, v2

    .line 861
    .line 862
    const/4 v2, 0x2

    .line 863
    move/from16 v21, v2

    .line 864
    .line 865
    move/from16 v22, v0

    .line 866
    .line 867
    move/from16 v23, v1

    .line 868
    .line 869
    invoke-virtual/range {v19 .. v24}, Lt/d;->v(IIIILt/d;)V

    .line 870
    .line 871
    .line 872
    goto :goto_1a

    .line 873
    :cond_31
    if-eq v4, v0, :cond_32

    .line 874
    .line 875
    invoke-virtual {v9, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 876
    .line 877
    .line 878
    move-result-object v0

    .line 879
    move-object/from16 v24, v0

    .line 880
    .line 881
    check-cast v24, Lt/d;

    .line 882
    .line 883
    if-eqz v24, :cond_32

    .line 884
    .line 885
    iget v0, v5, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 886
    .line 887
    move-object/from16 v19, v15

    .line 888
    .line 889
    const/4 v2, 0x4

    .line 890
    move/from16 v20, v2

    .line 891
    .line 892
    move/from16 v21, v2

    .line 893
    .line 894
    move/from16 v22, v0

    .line 895
    .line 896
    move/from16 v23, v1

    .line 897
    .line 898
    invoke-virtual/range {v19 .. v24}, Lt/d;->v(IIIILt/d;)V

    .line 899
    .line 900
    .line 901
    :cond_32
    :goto_1a
    iget v0, v5, Lw/d;->i:I

    .line 902
    .line 903
    const/4 v1, -0x1

    .line 904
    if-eq v0, v1, :cond_33

    .line 905
    .line 906
    invoke-virtual {v9, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 907
    .line 908
    .line 909
    move-result-object v0

    .line 910
    move-object/from16 v24, v0

    .line 911
    .line 912
    check-cast v24, Lt/d;

    .line 913
    .line 914
    if-eqz v24, :cond_34

    .line 915
    .line 916
    iget v0, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 917
    .line 918
    iget v1, v5, Lw/d;->x:I

    .line 919
    .line 920
    move-object/from16 v19, v15

    .line 921
    .line 922
    const/4 v2, 0x3

    .line 923
    move/from16 v20, v2

    .line 924
    .line 925
    move/from16 v21, v2

    .line 926
    .line 927
    move/from16 v22, v0

    .line 928
    .line 929
    move/from16 v23, v1

    .line 930
    .line 931
    invoke-virtual/range {v19 .. v24}, Lt/d;->v(IIIILt/d;)V

    .line 932
    .line 933
    .line 934
    goto :goto_1b

    .line 935
    :cond_33
    iget v0, v5, Lw/d;->j:I

    .line 936
    .line 937
    const/4 v1, -0x1

    .line 938
    if-eq v0, v1, :cond_34

    .line 939
    .line 940
    invoke-virtual {v9, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 941
    .line 942
    .line 943
    move-result-object v0

    .line 944
    move-object/from16 v24, v0

    .line 945
    .line 946
    check-cast v24, Lt/d;

    .line 947
    .line 948
    if-eqz v24, :cond_34

    .line 949
    .line 950
    iget v0, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 951
    .line 952
    iget v1, v5, Lw/d;->x:I

    .line 953
    .line 954
    move-object/from16 v19, v15

    .line 955
    .line 956
    const/4 v2, 0x3

    .line 957
    move/from16 v20, v2

    .line 958
    .line 959
    const/4 v2, 0x5

    .line 960
    move/from16 v21, v2

    .line 961
    .line 962
    move/from16 v22, v0

    .line 963
    .line 964
    move/from16 v23, v1

    .line 965
    .line 966
    invoke-virtual/range {v19 .. v24}, Lt/d;->v(IIIILt/d;)V

    .line 967
    .line 968
    .line 969
    :cond_34
    :goto_1b
    iget v0, v5, Lw/d;->k:I

    .line 970
    .line 971
    const/4 v1, -0x1

    .line 972
    if-eq v0, v1, :cond_35

    .line 973
    .line 974
    invoke-virtual {v9, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 975
    .line 976
    .line 977
    move-result-object v0

    .line 978
    move-object/from16 v24, v0

    .line 979
    .line 980
    check-cast v24, Lt/d;

    .line 981
    .line 982
    if-eqz v24, :cond_36

    .line 983
    .line 984
    iget v0, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 985
    .line 986
    iget v1, v5, Lw/d;->z:I

    .line 987
    .line 988
    move-object/from16 v19, v15

    .line 989
    .line 990
    const/4 v2, 0x5

    .line 991
    move/from16 v20, v2

    .line 992
    .line 993
    const/4 v2, 0x3

    .line 994
    move/from16 v21, v2

    .line 995
    .line 996
    move/from16 v22, v0

    .line 997
    .line 998
    move/from16 v23, v1

    .line 999
    .line 1000
    invoke-virtual/range {v19 .. v24}, Lt/d;->v(IIIILt/d;)V

    .line 1001
    .line 1002
    .line 1003
    goto :goto_1c

    .line 1004
    :cond_35
    iget v0, v5, Lw/d;->l:I

    .line 1005
    .line 1006
    const/4 v1, -0x1

    .line 1007
    if-eq v0, v1, :cond_36

    .line 1008
    .line 1009
    invoke-virtual {v9, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 1010
    .line 1011
    .line 1012
    move-result-object v0

    .line 1013
    move-object/from16 v24, v0

    .line 1014
    .line 1015
    check-cast v24, Lt/d;

    .line 1016
    .line 1017
    if-eqz v24, :cond_36

    .line 1018
    .line 1019
    iget v0, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1020
    .line 1021
    iget v1, v5, Lw/d;->z:I

    .line 1022
    .line 1023
    move-object/from16 v19, v15

    .line 1024
    .line 1025
    const/4 v2, 0x5

    .line 1026
    move/from16 v20, v2

    .line 1027
    .line 1028
    move/from16 v21, v2

    .line 1029
    .line 1030
    move/from16 v22, v0

    .line 1031
    .line 1032
    move/from16 v23, v1

    .line 1033
    .line 1034
    invoke-virtual/range {v19 .. v24}, Lt/d;->v(IIIILt/d;)V

    .line 1035
    .line 1036
    .line 1037
    :cond_36
    :goto_1c
    iget v4, v5, Lw/d;->m:I

    .line 1038
    .line 1039
    const/4 v7, -0x1

    .line 1040
    if-eq v4, v7, :cond_38

    .line 1041
    .line 1042
    const/4 v14, 0x6

    .line 1043
    move-object/from16 v0, p0

    .line 1044
    .line 1045
    move-object v1, v15

    .line 1046
    move-object v2, v5

    .line 1047
    move-object v3, v9

    .line 1048
    move/from16 v26, v17

    .line 1049
    .line 1050
    move-object v7, v5

    .line 1051
    move v5, v14

    .line 1052
    invoke-virtual/range {v0 .. v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->k(Lt/d;Lw/d;Landroid/util/SparseArray;II)V

    .line 1053
    .line 1054
    .line 1055
    :cond_37
    :goto_1d
    move/from16 v0, v26

    .line 1056
    .line 1057
    const/4 v1, 0x0

    .line 1058
    goto :goto_1e

    .line 1059
    :cond_38
    move-object v7, v5

    .line 1060
    move/from16 v26, v17

    .line 1061
    .line 1062
    iget v4, v7, Lw/d;->n:I

    .line 1063
    .line 1064
    const/4 v14, -0x1

    .line 1065
    if-eq v4, v14, :cond_39

    .line 1066
    .line 1067
    move-object/from16 v0, p0

    .line 1068
    .line 1069
    move-object v1, v15

    .line 1070
    move-object v2, v7

    .line 1071
    move-object v3, v9

    .line 1072
    const/16 v17, 0x3

    .line 1073
    .line 1074
    move/from16 v5, v17

    .line 1075
    .line 1076
    invoke-virtual/range {v0 .. v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->k(Lt/d;Lw/d;Landroid/util/SparseArray;II)V

    .line 1077
    .line 1078
    .line 1079
    goto :goto_1d

    .line 1080
    :cond_39
    iget v4, v7, Lw/d;->o:I

    .line 1081
    .line 1082
    if-eq v4, v14, :cond_37

    .line 1083
    .line 1084
    move-object/from16 v0, p0

    .line 1085
    .line 1086
    move-object v1, v15

    .line 1087
    move-object v2, v7

    .line 1088
    move-object v3, v9

    .line 1089
    const/4 v14, 0x5

    .line 1090
    move v5, v14

    .line 1091
    invoke-virtual/range {v0 .. v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->k(Lt/d;Lw/d;Landroid/util/SparseArray;II)V

    .line 1092
    .line 1093
    .line 1094
    goto :goto_1d

    .line 1095
    :goto_1e
    cmpl-float v2, v0, v1

    .line 1096
    .line 1097
    if-ltz v2, :cond_3a

    .line 1098
    .line 1099
    iput v0, v15, Lt/d;->d0:F

    .line 1100
    .line 1101
    :cond_3a
    iget v0, v7, Lw/d;->F:F

    .line 1102
    .line 1103
    cmpl-float v2, v0, v1

    .line 1104
    .line 1105
    if-ltz v2, :cond_3b

    .line 1106
    .line 1107
    iput v0, v15, Lt/d;->e0:F

    .line 1108
    .line 1109
    :cond_3b
    :goto_1f
    if-eqz v13, :cond_3d

    .line 1110
    .line 1111
    iget v0, v7, Lw/d;->T:I

    .line 1112
    .line 1113
    const/4 v1, -0x1

    .line 1114
    if-ne v0, v1, :cond_3c

    .line 1115
    .line 1116
    iget v2, v7, Lw/d;->U:I

    .line 1117
    .line 1118
    if-eq v2, v1, :cond_3d

    .line 1119
    .line 1120
    :cond_3c
    iget v1, v7, Lw/d;->U:I

    .line 1121
    .line 1122
    iput v0, v15, Lt/d;->Y:I

    .line 1123
    .line 1124
    iput v1, v15, Lt/d;->Z:I

    .line 1125
    .line 1126
    :cond_3d
    iget-boolean v0, v7, Lw/d;->a0:Z

    .line 1127
    .line 1128
    const/4 v1, 0x3

    .line 1129
    const/4 v2, 0x4

    .line 1130
    const/4 v3, -0x2

    .line 1131
    if-nez v0, :cond_40

    .line 1132
    .line 1133
    iget v0, v7, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 1134
    .line 1135
    const/4 v4, -0x1

    .line 1136
    if-ne v0, v4, :cond_3f

    .line 1137
    .line 1138
    iget-boolean v0, v7, Lw/d;->W:Z

    .line 1139
    .line 1140
    if-eqz v0, :cond_3e

    .line 1141
    .line 1142
    invoke-virtual {v15, v1}, Lt/d;->M(I)V

    .line 1143
    .line 1144
    .line 1145
    :goto_20
    const/4 v0, 0x2

    .line 1146
    goto :goto_21

    .line 1147
    :cond_3e
    invoke-virtual {v15, v2}, Lt/d;->M(I)V

    .line 1148
    .line 1149
    .line 1150
    goto :goto_20

    .line 1151
    :goto_21
    invoke-virtual {v15, v0}, Lt/d;->i(I)Lt/c;

    .line 1152
    .line 1153
    .line 1154
    move-result-object v0

    .line 1155
    iget v4, v7, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1156
    .line 1157
    iput v4, v0, Lt/c;->g:I

    .line 1158
    .line 1159
    const/4 v0, 0x4

    .line 1160
    invoke-virtual {v15, v0}, Lt/d;->i(I)Lt/c;

    .line 1161
    .line 1162
    .line 1163
    move-result-object v0

    .line 1164
    iget v4, v7, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1165
    .line 1166
    iput v4, v0, Lt/c;->g:I

    .line 1167
    .line 1168
    goto :goto_22

    .line 1169
    :cond_3f
    invoke-virtual {v15, v1}, Lt/d;->M(I)V

    .line 1170
    .line 1171
    .line 1172
    const/4 v0, 0x0

    .line 1173
    invoke-virtual {v15, v0}, Lt/d;->O(I)V

    .line 1174
    .line 1175
    .line 1176
    goto :goto_22

    .line 1177
    :cond_40
    const/4 v0, 0x1

    .line 1178
    invoke-virtual {v15, v0}, Lt/d;->M(I)V

    .line 1179
    .line 1180
    .line 1181
    iget v0, v7, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 1182
    .line 1183
    invoke-virtual {v15, v0}, Lt/d;->O(I)V

    .line 1184
    .line 1185
    .line 1186
    iget v0, v7, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    .line 1187
    .line 1188
    if-ne v0, v3, :cond_41

    .line 1189
    .line 1190
    const/4 v0, 0x2

    .line 1191
    invoke-virtual {v15, v0}, Lt/d;->M(I)V

    .line 1192
    .line 1193
    .line 1194
    :cond_41
    :goto_22
    iget-boolean v0, v7, Lw/d;->b0:Z

    .line 1195
    .line 1196
    if-nez v0, :cond_44

    .line 1197
    .line 1198
    iget v0, v7, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 1199
    .line 1200
    const/4 v4, -0x1

    .line 1201
    if-ne v0, v4, :cond_43

    .line 1202
    .line 1203
    iget-boolean v0, v7, Lw/d;->X:Z

    .line 1204
    .line 1205
    if-eqz v0, :cond_42

    .line 1206
    .line 1207
    invoke-virtual {v15, v1}, Lt/d;->N(I)V

    .line 1208
    .line 1209
    .line 1210
    :goto_23
    const/4 v0, 0x3

    .line 1211
    goto :goto_24

    .line 1212
    :cond_42
    invoke-virtual {v15, v2}, Lt/d;->N(I)V

    .line 1213
    .line 1214
    .line 1215
    goto :goto_23

    .line 1216
    :goto_24
    invoke-virtual {v15, v0}, Lt/d;->i(I)Lt/c;

    .line 1217
    .line 1218
    .line 1219
    move-result-object v0

    .line 1220
    iget v2, v7, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1221
    .line 1222
    iput v2, v0, Lt/c;->g:I

    .line 1223
    .line 1224
    const/4 v0, 0x5

    .line 1225
    invoke-virtual {v15, v0}, Lt/d;->i(I)Lt/c;

    .line 1226
    .line 1227
    .line 1228
    move-result-object v0

    .line 1229
    iget v2, v7, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1230
    .line 1231
    iput v2, v0, Lt/c;->g:I

    .line 1232
    .line 1233
    goto :goto_25

    .line 1234
    :cond_43
    invoke-virtual {v15, v1}, Lt/d;->N(I)V

    .line 1235
    .line 1236
    .line 1237
    const/4 v0, 0x0

    .line 1238
    invoke-virtual {v15, v0}, Lt/d;->L(I)V

    .line 1239
    .line 1240
    .line 1241
    goto :goto_25

    .line 1242
    :cond_44
    const/4 v0, 0x1

    .line 1243
    const/4 v4, -0x1

    .line 1244
    invoke-virtual {v15, v0}, Lt/d;->N(I)V

    .line 1245
    .line 1246
    .line 1247
    iget v0, v7, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 1248
    .line 1249
    invoke-virtual {v15, v0}, Lt/d;->L(I)V

    .line 1250
    .line 1251
    .line 1252
    iget v0, v7, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 1253
    .line 1254
    if-ne v0, v3, :cond_45

    .line 1255
    .line 1256
    const/4 v0, 0x2

    .line 1257
    invoke-virtual {v15, v0}, Lt/d;->N(I)V

    .line 1258
    .line 1259
    .line 1260
    :cond_45
    :goto_25
    iget-object v0, v7, Lw/d;->G:Ljava/lang/String;

    .line 1261
    .line 1262
    if-eqz v0, :cond_46

    .line 1263
    .line 1264
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 1265
    .line 1266
    .line 1267
    move-result v2

    .line 1268
    if-nez v2, :cond_47

    .line 1269
    .line 1270
    :cond_46
    const/4 v2, 0x0

    .line 1271
    goto/16 :goto_2b

    .line 1272
    .line 1273
    :cond_47
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 1274
    .line 1275
    .line 1276
    move-result v2

    .line 1277
    const/16 v3, 0x2c

    .line 1278
    .line 1279
    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    .line 1280
    .line 1281
    .line 1282
    move-result v3

    .line 1283
    if-lez v3, :cond_4a

    .line 1284
    .line 1285
    add-int/lit8 v5, v2, -0x1

    .line 1286
    .line 1287
    if-ge v3, v5, :cond_4a

    .line 1288
    .line 1289
    const/4 v5, 0x0

    .line 1290
    invoke-virtual {v0, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 1291
    .line 1292
    .line 1293
    move-result-object v14

    .line 1294
    const-string v5, "W"

    .line 1295
    .line 1296
    invoke-virtual {v14, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1297
    .line 1298
    .line 1299
    move-result v5

    .line 1300
    if-eqz v5, :cond_48

    .line 1301
    .line 1302
    const/4 v5, 0x0

    .line 1303
    goto :goto_26

    .line 1304
    :cond_48
    const-string v5, "H"

    .line 1305
    .line 1306
    invoke-virtual {v14, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1307
    .line 1308
    .line 1309
    move-result v5

    .line 1310
    if-eqz v5, :cond_49

    .line 1311
    .line 1312
    const/4 v5, 0x1

    .line 1313
    goto :goto_26

    .line 1314
    :cond_49
    const/4 v5, -0x1

    .line 1315
    :goto_26
    add-int/lit8 v3, v3, 0x1

    .line 1316
    .line 1317
    move/from16 v27, v5

    .line 1318
    .line 1319
    move v5, v3

    .line 1320
    move/from16 v3, v27

    .line 1321
    .line 1322
    goto :goto_27

    .line 1323
    :cond_4a
    const/4 v3, -0x1

    .line 1324
    const/4 v5, 0x0

    .line 1325
    :goto_27
    const/16 v14, 0x3a

    .line 1326
    .line 1327
    invoke-virtual {v0, v14}, Ljava/lang/String;->indexOf(I)I

    .line 1328
    .line 1329
    .line 1330
    move-result v14

    .line 1331
    if-ltz v14, :cond_4c

    .line 1332
    .line 1333
    add-int/lit8 v2, v2, -0x1

    .line 1334
    .line 1335
    if-ge v14, v2, :cond_4c

    .line 1336
    .line 1337
    invoke-virtual {v0, v5, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 1338
    .line 1339
    .line 1340
    move-result-object v2

    .line 1341
    add-int/lit8 v14, v14, 0x1

    .line 1342
    .line 1343
    invoke-virtual {v0, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 1344
    .line 1345
    .line 1346
    move-result-object v0

    .line 1347
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 1348
    .line 1349
    .line 1350
    move-result v5

    .line 1351
    if-lez v5, :cond_4d

    .line 1352
    .line 1353
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 1354
    .line 1355
    .line 1356
    move-result v5

    .line 1357
    if-lez v5, :cond_4d

    .line 1358
    .line 1359
    :try_start_1
    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 1360
    .line 1361
    .line 1362
    move-result v2

    .line 1363
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 1364
    .line 1365
    .line 1366
    move-result v0

    .line 1367
    const/4 v5, 0x0

    .line 1368
    cmpl-float v14, v2, v5

    .line 1369
    .line 1370
    if-lez v14, :cond_4d

    .line 1371
    .line 1372
    cmpl-float v14, v0, v5

    .line 1373
    .line 1374
    if-lez v14, :cond_4d

    .line 1375
    .line 1376
    const/4 v5, 0x1

    .line 1377
    if-ne v3, v5, :cond_4b

    .line 1378
    .line 1379
    div-float/2addr v0, v2

    .line 1380
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    .line 1381
    .line 1382
    .line 1383
    move-result v0

    .line 1384
    goto :goto_28

    .line 1385
    :catch_1
    nop

    .line 1386
    goto :goto_29

    .line 1387
    :cond_4b
    div-float/2addr v2, v0

    .line 1388
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    .line 1389
    .line 1390
    .line 1391
    move-result v0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1392
    :goto_28
    const/4 v2, 0x0

    .line 1393
    goto :goto_2a

    .line 1394
    :cond_4c
    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 1395
    .line 1396
    .line 1397
    move-result-object v0

    .line 1398
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 1399
    .line 1400
    .line 1401
    move-result v2

    .line 1402
    if-lez v2, :cond_4d

    .line 1403
    .line 1404
    :try_start_2
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 1405
    .line 1406
    .line 1407
    move-result v0
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    .line 1408
    goto :goto_28

    .line 1409
    :catch_2
    nop

    .line 1410
    :cond_4d
    :goto_29
    const/4 v0, 0x0

    .line 1411
    goto :goto_28

    .line 1412
    :goto_2a
    cmpl-float v5, v0, v2

    .line 1413
    .line 1414
    if-lez v5, :cond_4e

    .line 1415
    .line 1416
    iput v0, v15, Lt/d;->W:F

    .line 1417
    .line 1418
    iput v3, v15, Lt/d;->X:I

    .line 1419
    .line 1420
    goto :goto_2c

    .line 1421
    :goto_2b
    iput v2, v15, Lt/d;->W:F

    .line 1422
    .line 1423
    :cond_4e
    :goto_2c
    iget v0, v7, Lw/d;->H:F

    .line 1424
    .line 1425
    iget-object v2, v15, Lt/d;->k0:[F

    .line 1426
    .line 1427
    const/4 v3, 0x0

    .line 1428
    aput v0, v2, v3

    .line 1429
    .line 1430
    iget v0, v7, Lw/d;->I:F

    .line 1431
    .line 1432
    const/4 v3, 0x1

    .line 1433
    aput v0, v2, v3

    .line 1434
    .line 1435
    iget v0, v7, Lw/d;->J:I

    .line 1436
    .line 1437
    iput v0, v15, Lt/d;->i0:I

    .line 1438
    .line 1439
    iget v0, v7, Lw/d;->K:I

    .line 1440
    .line 1441
    iput v0, v15, Lt/d;->j0:I

    .line 1442
    .line 1443
    iget v0, v7, Lw/d;->Z:I

    .line 1444
    .line 1445
    if-ltz v0, :cond_4f

    .line 1446
    .line 1447
    if-gt v0, v1, :cond_4f

    .line 1448
    .line 1449
    iput v0, v15, Lt/d;->q:I

    .line 1450
    .line 1451
    :cond_4f
    iget v0, v7, Lw/d;->L:I

    .line 1452
    .line 1453
    iget v1, v7, Lw/d;->N:I

    .line 1454
    .line 1455
    iget v2, v7, Lw/d;->P:I

    .line 1456
    .line 1457
    iget v5, v7, Lw/d;->R:F

    .line 1458
    .line 1459
    iput v0, v15, Lt/d;->r:I

    .line 1460
    .line 1461
    iput v1, v15, Lt/d;->u:I

    .line 1462
    .line 1463
    const v1, 0x7fffffff

    .line 1464
    .line 1465
    .line 1466
    if-ne v2, v1, :cond_50

    .line 1467
    .line 1468
    const/4 v2, 0x0

    .line 1469
    :cond_50
    iput v2, v15, Lt/d;->v:I

    .line 1470
    .line 1471
    iput v5, v15, Lt/d;->w:F

    .line 1472
    .line 1473
    const/high16 v2, 0x3f800000    # 1.0f

    .line 1474
    .line 1475
    const/4 v14, 0x0

    .line 1476
    cmpl-float v16, v5, v14

    .line 1477
    .line 1478
    if-lez v16, :cond_51

    .line 1479
    .line 1480
    cmpg-float v5, v5, v2

    .line 1481
    .line 1482
    if-gez v5, :cond_51

    .line 1483
    .line 1484
    if-nez v0, :cond_51

    .line 1485
    .line 1486
    const/4 v0, 0x2

    .line 1487
    iput v0, v15, Lt/d;->r:I

    .line 1488
    .line 1489
    :cond_51
    iget v0, v7, Lw/d;->M:I

    .line 1490
    .line 1491
    iget v5, v7, Lw/d;->O:I

    .line 1492
    .line 1493
    iget v14, v7, Lw/d;->Q:I

    .line 1494
    .line 1495
    iget v7, v7, Lw/d;->S:F

    .line 1496
    .line 1497
    iput v0, v15, Lt/d;->s:I

    .line 1498
    .line 1499
    iput v5, v15, Lt/d;->x:I

    .line 1500
    .line 1501
    if-ne v14, v1, :cond_52

    .line 1502
    .line 1503
    const/4 v14, 0x0

    .line 1504
    :cond_52
    iput v14, v15, Lt/d;->y:I

    .line 1505
    .line 1506
    iput v7, v15, Lt/d;->z:F

    .line 1507
    .line 1508
    const/4 v1, 0x0

    .line 1509
    cmpl-float v1, v7, v1

    .line 1510
    .line 1511
    if-lez v1, :cond_53

    .line 1512
    .line 1513
    cmpg-float v1, v7, v2

    .line 1514
    .line 1515
    if-gez v1, :cond_53

    .line 1516
    .line 1517
    if-nez v0, :cond_53

    .line 1518
    .line 1519
    const/4 v0, 0x2

    .line 1520
    iput v0, v15, Lt/d;->s:I

    .line 1521
    .line 1522
    goto :goto_2d

    .line 1523
    :cond_53
    const/4 v0, 0x2

    .line 1524
    :goto_2d
    add-int/lit8 v10, v10, 0x1

    .line 1525
    .line 1526
    move/from16 v7, p1

    .line 1527
    .line 1528
    move/from16 v14, v25

    .line 1529
    .line 1530
    goto/16 :goto_12

    .line 1531
    .line 1532
    :cond_54
    if-eqz v12, :cond_55

    .line 1533
    .line 1534
    iget-object v0, v11, Lt/e;->r0:LO/g;

    .line 1535
    .line 1536
    invoke-virtual {v0, v11}, LO/g;->G(Lt/e;)V

    .line 1537
    .line 1538
    .line 1539
    :cond_55
    iget v0, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    .line 1540
    .line 1541
    move/from16 v1, p1

    .line 1542
    .line 1543
    invoke-virtual {v6, v11, v0, v1, v8}, Landroidx/constraintlayout/widget/ConstraintLayout;->j(Lt/e;III)V

    .line 1544
    .line 1545
    .line 1546
    invoke-virtual {v11}, Lt/d;->q()I

    .line 1547
    .line 1548
    .line 1549
    move-result v0

    .line 1550
    invoke-virtual {v11}, Lt/d;->k()I

    .line 1551
    .line 1552
    .line 1553
    move-result v2

    .line 1554
    iget-boolean v3, v11, Lt/e;->E0:Z

    .line 1555
    .line 1556
    iget-boolean v4, v11, Lt/e;->F0:Z

    .line 1557
    .line 1558
    iget-object v5, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->o:Lw/e;

    .line 1559
    .line 1560
    iget v7, v5, Lw/e;->e:I

    .line 1561
    .line 1562
    iget v5, v5, Lw/e;->d:I

    .line 1563
    .line 1564
    add-int/2addr v0, v5

    .line 1565
    add-int/2addr v2, v7

    .line 1566
    const/4 v5, 0x0

    .line 1567
    invoke-static {v0, v1, v5}, Landroid/view/View;->resolveSizeAndState(III)I

    .line 1568
    .line 1569
    .line 1570
    move-result v0

    .line 1571
    invoke-static {v2, v8, v5}, Landroid/view/View;->resolveSizeAndState(III)I

    .line 1572
    .line 1573
    .line 1574
    move-result v1

    .line 1575
    const v2, 0xffffff

    .line 1576
    .line 1577
    .line 1578
    and-int/2addr v0, v2

    .line 1579
    and-int/2addr v1, v2

    .line 1580
    iget v2, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    .line 1581
    .line 1582
    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    .line 1583
    .line 1584
    .line 1585
    move-result v0

    .line 1586
    iget v2, v6, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    .line 1587
    .line 1588
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    .line 1589
    .line 1590
    .line 1591
    move-result v1

    .line 1592
    const/high16 v2, 0x1000000

    .line 1593
    .line 1594
    if-eqz v3, :cond_56

    .line 1595
    .line 1596
    or-int/2addr v0, v2

    .line 1597
    :cond_56
    if-eqz v4, :cond_57

    .line 1598
    .line 1599
    or-int/2addr v1, v2

    .line 1600
    :cond_57
    invoke-virtual {v6, v0, v1}, Landroid/view/View;->setMeasuredDimension(II)V

    .line 1601
    .line 1602
    .line 1603
    return-void
.end method

.method public final onViewAdded(Landroid/view/View;)V
    .locals 4

    .line 1
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onViewAdded(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->g(Landroid/view/View;)Lt/d;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    instance-of v1, p1, Lw/o;

    .line 9
    .line 10
    const/4 v2, 0x1

    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    instance-of v0, v0, Lt/h;

    .line 14
    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Lw/d;

    .line 22
    .line 23
    new-instance v1, Lt/h;

    .line 24
    .line 25
    invoke-direct {v1}, Lt/h;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object v1, v0, Lw/d;->p0:Lt/d;

    .line 29
    .line 30
    iput-boolean v2, v0, Lw/d;->d0:Z

    .line 31
    .line 32
    iget v0, v0, Lw/d;->V:I

    .line 33
    .line 34
    invoke-virtual {v1, v0}, Lt/h;->S(I)V

    .line 35
    .line 36
    .line 37
    :cond_0
    instance-of v0, p1, Lw/b;

    .line 38
    .line 39
    if-eqz v0, :cond_1

    .line 40
    .line 41
    move-object v0, p1

    .line 42
    check-cast v0, Lw/b;

    .line 43
    .line 44
    invoke-virtual {v0}, Lw/b;->i()V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    check-cast v1, Lw/d;

    .line 52
    .line 53
    iput-boolean v2, v1, Lw/d;->e0:Z

    .line 54
    .line 55
    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    .line 56
    .line 57
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    if-nez v3, :cond_1

    .line 62
    .line 63
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    .line 71
    .line 72
    invoke-virtual {v1, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    iput-boolean v2, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    .line 76
    .line 77
    return-void
.end method

.method public onViewRemoved(Landroid/view/View;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onViewRemoved(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    .line 9
    .line 10
    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->g(Landroid/view/View;)Lt/d;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:Lt/e;

    .line 18
    .line 19
    iget-object v1, v1, Lt/e;->q0:Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Lt/d;->C()V

    .line 25
    .line 26
    .line 27
    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->b:Ljava/util/ArrayList;

    .line 28
    .line 29
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    const/4 p1, 0x1

    .line 33
    iput-boolean p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    .line 34
    .line 35
    return-void
.end method

.method public final requestLayout()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->h:Z

    .line 3
    .line 4
    invoke-super {p0}, Landroid/view/ViewGroup;->requestLayout()V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public setConstraintSet(Lw/m;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->j:Lw/m;

    .line 2
    .line 3
    return-void
.end method

.method public setId(I)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->a:Landroid/util/SparseArray;

    .line 6
    .line 7
    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 8
    .line 9
    .line 10
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setId(I)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0}, Landroid/view/View;->getId()I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    invoke-virtual {v1, p1, p0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public setMaxHeight(I)V
    .locals 1

    .line 1
    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    .line 2
    .line 3
    if-ne p1, v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->g:I

    .line 7
    .line 8
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public setMaxWidth(I)V
    .locals 1

    .line 1
    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    .line 2
    .line 3
    if-ne p1, v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->f:I

    .line 7
    .line 8
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public setMinHeight(I)V
    .locals 1

    .line 1
    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    .line 2
    .line 3
    if-ne p1, v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->e:I

    .line 7
    .line 8
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public setMinWidth(I)V
    .locals 1

    .line 1
    iget v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    .line 2
    .line 3
    if-ne p1, v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->d:I

    .line 7
    .line 8
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->requestLayout()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public setOnConstraintsChanged(Lw/n;)V
    .locals 0

    .line 1
    iget-object p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->k:LC/i;

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public setOptimizationLevel(I)V
    .locals 1

    .line 1
    iput p1, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->i:I

    .line 2
    .line 3
    iget-object v0, p0, Landroidx/constraintlayout/widget/ConstraintLayout;->c:Lt/e;

    .line 4
    .line 5
    iput p1, v0, Lt/e;->D0:I

    .line 6
    .line 7
    const/16 p1, 0x200

    .line 8
    .line 9
    invoke-virtual {v0, p1}, Lt/e;->W(I)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    sput-boolean p1, Lr/c;->p:Z

    .line 14
    .line 15
    return-void
.end method

.method public final shouldDelayChildPressedState()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
