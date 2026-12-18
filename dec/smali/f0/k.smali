.class public final Lf0/k;
.super Lf0/o;
.source "SourceFile"


# static fields
.field public static final x:[Ljava/lang/String;


# instance fields
.field public final w:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    const/4 v0, 0x2

    .line 2
    new-array v0, v0, [Ljava/lang/String;

    .line 3
    .line 4
    const-string v1, "android:visibility:visibility"

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    aput-object v1, v0, v2

    .line 8
    .line 9
    const-string v1, "android:visibility:parent"

    .line 10
    .line 11
    const/4 v2, 0x1

    .line 12
    aput-object v1, v0, v2

    .line 13
    .line 14
    sput-object v0, Lf0/k;->x:[Ljava/lang/String;

    .line 15
    .line 16
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Lf0/o;-><init>()V

    const/4 v0, 0x3

    .line 4
    iput v0, p0, Lf0/k;->w:I

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lf0/k;-><init>()V

    .line 2
    iput p1, p0, Lf0/k;->w:I

    return-void
.end method

.method public static G(Lf0/u;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lf0/u;->b:Landroid/view/View;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget-object v1, p0, Lf0/u;->a:Ljava/util/HashMap;

    .line 8
    .line 9
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const-string v2, "android:visibility:visibility"

    .line 14
    .line 15
    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    iget-object p0, p0, Lf0/u;->b:Landroid/view/View;

    .line 19
    .line 20
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    const-string v2, "android:visibility:parent"

    .line 25
    .line 26
    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    const/4 v0, 0x2

    .line 30
    new-array v0, v0, [I

    .line 31
    .line 32
    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 33
    .line 34
    .line 35
    const-string p0, "android:visibility:screenLocation"

    .line 36
    .line 37
    invoke-virtual {v1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    return-void
.end method

.method public static I(Lf0/u;Lf0/u;)Lf0/F;
    .locals 8

    .line 1
    new-instance v0, Lf0/F;

    .line 2
    .line 3
    invoke-direct {v0}, Lf0/F;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iput-boolean v1, v0, Lf0/F;->a:Z

    .line 8
    .line 9
    iput-boolean v1, v0, Lf0/F;->b:Z

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    const/4 v3, -0x1

    .line 13
    const-string v4, "android:visibility:parent"

    .line 14
    .line 15
    const-string v5, "android:visibility:visibility"

    .line 16
    .line 17
    if-eqz p0, :cond_0

    .line 18
    .line 19
    iget-object v6, p0, Lf0/u;->a:Ljava/util/HashMap;

    .line 20
    .line 21
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v7

    .line 25
    if-eqz v7, :cond_0

    .line 26
    .line 27
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v7

    .line 31
    check-cast v7, Ljava/lang/Integer;

    .line 32
    .line 33
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 34
    .line 35
    .line 36
    move-result v7

    .line 37
    iput v7, v0, Lf0/F;->c:I

    .line 38
    .line 39
    invoke-virtual {v6, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v6

    .line 43
    check-cast v6, Landroid/view/ViewGroup;

    .line 44
    .line 45
    iput-object v6, v0, Lf0/F;->e:Landroid/view/ViewGroup;

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_0
    iput v3, v0, Lf0/F;->c:I

    .line 49
    .line 50
    iput-object v2, v0, Lf0/F;->e:Landroid/view/ViewGroup;

    .line 51
    .line 52
    :goto_0
    if-eqz p1, :cond_1

    .line 53
    .line 54
    iget-object v6, p1, Lf0/u;->a:Ljava/util/HashMap;

    .line 55
    .line 56
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v7

    .line 60
    if-eqz v7, :cond_1

    .line 61
    .line 62
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v2

    .line 66
    check-cast v2, Ljava/lang/Integer;

    .line 67
    .line 68
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 69
    .line 70
    .line 71
    move-result v2

    .line 72
    iput v2, v0, Lf0/F;->d:I

    .line 73
    .line 74
    invoke-virtual {v6, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v2

    .line 78
    check-cast v2, Landroid/view/ViewGroup;

    .line 79
    .line 80
    iput-object v2, v0, Lf0/F;->f:Landroid/view/ViewGroup;

    .line 81
    .line 82
    goto :goto_1

    .line 83
    :cond_1
    iput v3, v0, Lf0/F;->d:I

    .line 84
    .line 85
    iput-object v2, v0, Lf0/F;->f:Landroid/view/ViewGroup;

    .line 86
    .line 87
    :goto_1
    const/4 v2, 0x1

    .line 88
    if-eqz p0, :cond_6

    .line 89
    .line 90
    if-eqz p1, :cond_6

    .line 91
    .line 92
    iget p0, v0, Lf0/F;->c:I

    .line 93
    .line 94
    iget p1, v0, Lf0/F;->d:I

    .line 95
    .line 96
    if-ne p0, p1, :cond_2

    .line 97
    .line 98
    iget-object v3, v0, Lf0/F;->e:Landroid/view/ViewGroup;

    .line 99
    .line 100
    iget-object v4, v0, Lf0/F;->f:Landroid/view/ViewGroup;

    .line 101
    .line 102
    if-ne v3, v4, :cond_2

    .line 103
    .line 104
    return-object v0

    .line 105
    :cond_2
    if-eq p0, p1, :cond_4

    .line 106
    .line 107
    if-nez p0, :cond_3

    .line 108
    .line 109
    iput-boolean v1, v0, Lf0/F;->b:Z

    .line 110
    .line 111
    iput-boolean v2, v0, Lf0/F;->a:Z

    .line 112
    .line 113
    goto :goto_2

    .line 114
    :cond_3
    if-nez p1, :cond_8

    .line 115
    .line 116
    iput-boolean v2, v0, Lf0/F;->b:Z

    .line 117
    .line 118
    iput-boolean v2, v0, Lf0/F;->a:Z

    .line 119
    .line 120
    goto :goto_2

    .line 121
    :cond_4
    iget-object p0, v0, Lf0/F;->f:Landroid/view/ViewGroup;

    .line 122
    .line 123
    if-nez p0, :cond_5

    .line 124
    .line 125
    iput-boolean v1, v0, Lf0/F;->b:Z

    .line 126
    .line 127
    iput-boolean v2, v0, Lf0/F;->a:Z

    .line 128
    .line 129
    goto :goto_2

    .line 130
    :cond_5
    iget-object p0, v0, Lf0/F;->e:Landroid/view/ViewGroup;

    .line 131
    .line 132
    if-nez p0, :cond_8

    .line 133
    .line 134
    iput-boolean v2, v0, Lf0/F;->b:Z

    .line 135
    .line 136
    iput-boolean v2, v0, Lf0/F;->a:Z

    .line 137
    .line 138
    goto :goto_2

    .line 139
    :cond_6
    if-nez p0, :cond_7

    .line 140
    .line 141
    iget p0, v0, Lf0/F;->d:I

    .line 142
    .line 143
    if-nez p0, :cond_7

    .line 144
    .line 145
    iput-boolean v2, v0, Lf0/F;->b:Z

    .line 146
    .line 147
    iput-boolean v2, v0, Lf0/F;->a:Z

    .line 148
    .line 149
    goto :goto_2

    .line 150
    :cond_7
    if-nez p1, :cond_8

    .line 151
    .line 152
    iget p0, v0, Lf0/F;->c:I

    .line 153
    .line 154
    if-nez p0, :cond_8

    .line 155
    .line 156
    iput-boolean v1, v0, Lf0/F;->b:Z

    .line 157
    .line 158
    iput-boolean v2, v0, Lf0/F;->a:Z

    .line 159
    .line 160
    :cond_8
    :goto_2
    return-object v0
.end method


# virtual methods
.method public final H(Landroid/view/View;FF)Landroid/animation/ObjectAnimator;
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    cmpl-float v1, p2, p3

    .line 3
    .line 4
    if-nez v1, :cond_0

    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    return-object p1

    .line 8
    :cond_0
    sget-object v1, Lf0/x;->a:LF0/e;

    .line 9
    .line 10
    invoke-virtual {v1, p1, p2}, LF0/e;->A(Landroid/view/View;F)V

    .line 11
    .line 12
    .line 13
    sget-object p2, Lf0/x;->b:Lf0/e;

    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    new-array v1, v1, [F

    .line 17
    .line 18
    aput p3, v1, v0

    .line 19
    .line 20
    invoke-static {p1, p2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    new-instance p3, Lb0/l;

    .line 25
    .line 26
    invoke-direct {p3, p1}, Lb0/l;-><init>(Landroid/view/View;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p2, p3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 30
    .line 31
    .line 32
    new-instance p3, Lf0/j;

    .line 33
    .line 34
    invoke-direct {p3, v0, p1}, Lf0/j;-><init>(ILjava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0, p3}, Lf0/o;->a(Lf0/n;)V

    .line 38
    .line 39
    .line 40
    return-object p2
.end method

.method public final d(Lf0/u;)V
    .locals 0

    .line 1
    invoke-static {p1}, Lf0/k;->G(Lf0/u;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final g(Lf0/u;)V
    .locals 2

    .line 1
    invoke-static {p1}, Lf0/k;->G(Lf0/u;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lf0/u;->a:Ljava/util/HashMap;

    .line 5
    .line 6
    sget-object v1, Lf0/x;->a:LF0/e;

    .line 7
    .line 8
    iget-object p1, p1, Lf0/u;->b:Landroid/view/View;

    .line 9
    .line 10
    invoke-virtual {v1, p1}, LF0/e;->l(Landroid/view/View;)F

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    const-string v1, "android:fade:transitionAlpha"

    .line 19
    .line 20
    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final k(Landroid/view/ViewGroup;Lf0/u;Lf0/u;)Landroid/animation/Animator;
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    iget v4, v0, Lf0/k;->w:I

    .line 10
    .line 11
    invoke-static/range {p2 .. p3}, Lf0/k;->I(Lf0/u;Lf0/u;)Lf0/F;

    .line 12
    .line 13
    .line 14
    move-result-object v5

    .line 15
    iget-boolean v6, v5, Lf0/F;->a:Z

    .line 16
    .line 17
    if-eqz v6, :cond_0

    .line 18
    .line 19
    iget-object v6, v5, Lf0/F;->e:Landroid/view/ViewGroup;

    .line 20
    .line 21
    if-nez v6, :cond_1

    .line 22
    .line 23
    iget-object v6, v5, Lf0/F;->f:Landroid/view/ViewGroup;

    .line 24
    .line 25
    if-eqz v6, :cond_0

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    move-object v5, v0

    .line 29
    const/4 v0, 0x0

    .line 30
    goto/16 :goto_18

    .line 31
    .line 32
    :cond_1
    :goto_0
    iget-boolean v6, v5, Lf0/F;->b:Z

    .line 33
    .line 34
    const-string v8, "android:fade:transitionAlpha"

    .line 35
    .line 36
    const/4 v9, 0x0

    .line 37
    const/high16 v10, 0x3f800000    # 1.0f

    .line 38
    .line 39
    const/4 v11, 0x0

    .line 40
    const/4 v12, 0x1

    .line 41
    if-eqz v6, :cond_7

    .line 42
    .line 43
    and-int/lit8 v1, v4, 0x1

    .line 44
    .line 45
    if-ne v1, v12, :cond_3

    .line 46
    .line 47
    if-nez v3, :cond_2

    .line 48
    .line 49
    goto :goto_1

    .line 50
    :cond_2
    iget-object v1, v3, Lf0/u;->b:Landroid/view/View;

    .line 51
    .line 52
    if-nez v2, :cond_4

    .line 53
    .line 54
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 55
    .line 56
    .line 57
    move-result-object v3

    .line 58
    check-cast v3, Landroid/view/View;

    .line 59
    .line 60
    invoke-virtual {v0, v3, v11}, Lf0/o;->n(Landroid/view/View;Z)Lf0/u;

    .line 61
    .line 62
    .line 63
    move-result-object v4

    .line 64
    invoke-virtual {v0, v3, v11}, Lf0/o;->q(Landroid/view/View;Z)Lf0/u;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    invoke-static {v4, v3}, Lf0/k;->I(Lf0/u;Lf0/u;)Lf0/F;

    .line 69
    .line 70
    .line 71
    move-result-object v3

    .line 72
    iget-boolean v3, v3, Lf0/F;->a:Z

    .line 73
    .line 74
    if-eqz v3, :cond_4

    .line 75
    .line 76
    :cond_3
    :goto_1
    const/4 v7, 0x0

    .line 77
    goto :goto_4

    .line 78
    :cond_4
    if-eqz v2, :cond_5

    .line 79
    .line 80
    iget-object v2, v2, Lf0/u;->a:Ljava/util/HashMap;

    .line 81
    .line 82
    invoke-virtual {v2, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v2

    .line 86
    check-cast v2, Ljava/lang/Float;

    .line 87
    .line 88
    if-eqz v2, :cond_5

    .line 89
    .line 90
    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    .line 91
    .line 92
    .line 93
    move-result v2

    .line 94
    goto :goto_2

    .line 95
    :cond_5
    const/4 v2, 0x0

    .line 96
    :goto_2
    cmpl-float v3, v2, v10

    .line 97
    .line 98
    if-nez v3, :cond_6

    .line 99
    .line 100
    goto :goto_3

    .line 101
    :cond_6
    move v9, v2

    .line 102
    :goto_3
    invoke-virtual {v0, v1, v9, v10}, Lf0/k;->H(Landroid/view/View;FF)Landroid/animation/ObjectAnimator;

    .line 103
    .line 104
    .line 105
    move-result-object v7

    .line 106
    :goto_4
    return-object v7

    .line 107
    :cond_7
    iget v5, v5, Lf0/F;->d:I

    .line 108
    .line 109
    const/4 v6, 0x2

    .line 110
    and-int/2addr v4, v6

    .line 111
    if-eq v4, v6, :cond_9

    .line 112
    .line 113
    :goto_5
    move-object v5, v0

    .line 114
    :cond_8
    const/4 v7, 0x0

    .line 115
    goto/16 :goto_17

    .line 116
    .line 117
    :cond_9
    if-nez v2, :cond_a

    .line 118
    .line 119
    goto :goto_5

    .line 120
    :cond_a
    if-eqz v3, :cond_b

    .line 121
    .line 122
    iget-object v3, v3, Lf0/u;->b:Landroid/view/View;

    .line 123
    .line 124
    goto :goto_6

    .line 125
    :cond_b
    const/4 v3, 0x0

    .line 126
    :goto_6
    iget-object v4, v2, Lf0/u;->b:Landroid/view/View;

    .line 127
    .line 128
    const v13, 0x7f09017f

    .line 129
    .line 130
    .line 131
    invoke-virtual {v4, v13}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object v14

    .line 135
    check-cast v14, Landroid/view/View;

    .line 136
    .line 137
    if-eqz v14, :cond_c

    .line 138
    .line 139
    move-object v0, v2

    .line 140
    move/from16 v19, v5

    .line 141
    .line 142
    move-object/from16 v18, v8

    .line 143
    .line 144
    const/high16 v2, 0x3f800000    # 1.0f

    .line 145
    .line 146
    const/4 v7, 0x0

    .line 147
    goto/16 :goto_12

    .line 148
    .line 149
    :cond_c
    if-eqz v3, :cond_10

    .line 150
    .line 151
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 152
    .line 153
    .line 154
    move-result-object v14

    .line 155
    if-nez v14, :cond_d

    .line 156
    .line 157
    goto :goto_9

    .line 158
    :cond_d
    const/4 v14, 0x4

    .line 159
    if-ne v5, v14, :cond_e

    .line 160
    .line 161
    goto :goto_7

    .line 162
    :cond_e
    if-ne v4, v3, :cond_f

    .line 163
    .line 164
    :goto_7
    move-object v14, v3

    .line 165
    const/4 v3, 0x0

    .line 166
    :goto_8
    const/4 v15, 0x0

    .line 167
    goto :goto_a

    .line 168
    :cond_f
    const/4 v3, 0x0

    .line 169
    const/4 v14, 0x0

    .line 170
    const/4 v15, 0x1

    .line 171
    goto :goto_a

    .line 172
    :cond_10
    :goto_9
    if-eqz v3, :cond_f

    .line 173
    .line 174
    const/4 v14, 0x0

    .line 175
    goto :goto_8

    .line 176
    :goto_a
    if-eqz v15, :cond_1b

    .line 177
    .line 178
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 179
    .line 180
    .line 181
    move-result-object v15

    .line 182
    if-nez v15, :cond_11

    .line 183
    .line 184
    move-object v0, v2

    .line 185
    move/from16 v19, v5

    .line 186
    .line 187
    move-object/from16 v18, v8

    .line 188
    .line 189
    move-object v7, v14

    .line 190
    const/high16 v2, 0x3f800000    # 1.0f

    .line 191
    .line 192
    const/4 v12, 0x0

    .line 193
    move-object v14, v4

    .line 194
    goto/16 :goto_12

    .line 195
    .line 196
    :cond_11
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 197
    .line 198
    .line 199
    move-result-object v15

    .line 200
    instance-of v15, v15, Landroid/view/View;

    .line 201
    .line 202
    if-eqz v15, :cond_1b

    .line 203
    .line 204
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 205
    .line 206
    .line 207
    move-result-object v15

    .line 208
    check-cast v15, Landroid/view/View;

    .line 209
    .line 210
    invoke-virtual {v0, v15, v12}, Lf0/o;->q(Landroid/view/View;Z)Lf0/u;

    .line 211
    .line 212
    .line 213
    move-result-object v7

    .line 214
    invoke-virtual {v0, v15, v12}, Lf0/o;->n(Landroid/view/View;Z)Lf0/u;

    .line 215
    .line 216
    .line 217
    move-result-object v13

    .line 218
    invoke-static {v7, v13}, Lf0/k;->I(Lf0/u;Lf0/u;)Lf0/F;

    .line 219
    .line 220
    .line 221
    move-result-object v7

    .line 222
    iget-boolean v7, v7, Lf0/F;->a:Z

    .line 223
    .line 224
    if-nez v7, :cond_1a

    .line 225
    .line 226
    sget-boolean v3, Lf0/t;->a:Z

    .line 227
    .line 228
    new-instance v3, Landroid/graphics/Matrix;

    .line 229
    .line 230
    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    .line 231
    .line 232
    .line 233
    invoke-virtual {v15}, Landroid/view/View;->getScrollX()I

    .line 234
    .line 235
    .line 236
    move-result v7

    .line 237
    neg-int v7, v7

    .line 238
    int-to-float v7, v7

    .line 239
    invoke-virtual {v15}, Landroid/view/View;->getScrollY()I

    .line 240
    .line 241
    .line 242
    move-result v13

    .line 243
    neg-int v13, v13

    .line 244
    int-to-float v13, v13

    .line 245
    invoke-virtual {v3, v7, v13}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 246
    .line 247
    .line 248
    sget-object v7, Lf0/x;->a:LF0/e;

    .line 249
    .line 250
    invoke-virtual {v7, v4, v3}, LF0/e;->C(Landroid/view/View;Landroid/graphics/Matrix;)V

    .line 251
    .line 252
    .line 253
    invoke-virtual {v7, v1, v3}, LF0/e;->D(Landroid/view/View;Landroid/graphics/Matrix;)V

    .line 254
    .line 255
    .line 256
    new-instance v7, Landroid/graphics/RectF;

    .line 257
    .line 258
    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    .line 259
    .line 260
    .line 261
    move-result v13

    .line 262
    int-to-float v13, v13

    .line 263
    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    .line 264
    .line 265
    .line 266
    move-result v15

    .line 267
    int-to-float v15, v15

    .line 268
    invoke-direct {v7, v9, v9, v13, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 269
    .line 270
    .line 271
    invoke-virtual {v3, v7}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 272
    .line 273
    .line 274
    iget v13, v7, Landroid/graphics/RectF;->left:F

    .line 275
    .line 276
    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    .line 277
    .line 278
    .line 279
    move-result v13

    .line 280
    iget v15, v7, Landroid/graphics/RectF;->top:F

    .line 281
    .line 282
    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    .line 283
    .line 284
    .line 285
    move-result v15

    .line 286
    iget v9, v7, Landroid/graphics/RectF;->right:F

    .line 287
    .line 288
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    .line 289
    .line 290
    .line 291
    move-result v9

    .line 292
    iget v6, v7, Landroid/graphics/RectF;->bottom:F

    .line 293
    .line 294
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    .line 295
    .line 296
    .line 297
    move-result v6

    .line 298
    new-instance v11, Landroid/widget/ImageView;

    .line 299
    .line 300
    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 301
    .line 302
    .line 303
    move-result-object v10

    .line 304
    invoke-direct {v11, v10}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 305
    .line 306
    .line 307
    sget-object v10, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    .line 308
    .line 309
    invoke-virtual {v11, v10}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 310
    .line 311
    .line 312
    sget-boolean v10, Lf0/t;->a:Z

    .line 313
    .line 314
    if-eqz v10, :cond_13

    .line 315
    .line 316
    invoke-static {v4}, LA/g;->C(Landroid/view/View;)Z

    .line 317
    .line 318
    .line 319
    move-result v10

    .line 320
    xor-int/2addr v10, v12

    .line 321
    if-nez v1, :cond_12

    .line 322
    .line 323
    goto :goto_b

    .line 324
    :cond_12
    invoke-static/range {p1 .. p1}, Lf0/a;->c(Landroid/view/ViewGroup;)Z

    .line 325
    .line 326
    .line 327
    move-result v16

    .line 328
    goto :goto_c

    .line 329
    :cond_13
    const/4 v10, 0x0

    .line 330
    :goto_b
    const/16 v16, 0x0

    .line 331
    .line 332
    :goto_c
    sget-boolean v17, Lf0/t;->b:Z

    .line 333
    .line 334
    if-eqz v17, :cond_15

    .line 335
    .line 336
    if-eqz v10, :cond_15

    .line 337
    .line 338
    if-nez v16, :cond_14

    .line 339
    .line 340
    move/from16 v19, v5

    .line 341
    .line 342
    move-object/from16 v18, v8

    .line 343
    .line 344
    move-object/from16 v16, v14

    .line 345
    .line 346
    const/4 v0, 0x0

    .line 347
    goto/16 :goto_f

    .line 348
    .line 349
    :cond_14
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 350
    .line 351
    .line 352
    move-result-object v16

    .line 353
    move-object/from16 v12, v16

    .line 354
    .line 355
    check-cast v12, Landroid/view/ViewGroup;

    .line 356
    .line 357
    invoke-virtual {v12, v4}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    .line 358
    .line 359
    .line 360
    move-result v16

    .line 361
    move-object/from16 v18, v12

    .line 362
    .line 363
    invoke-static/range {p1 .. p1}, LH/i;->d(Landroid/view/ViewGroup;)Landroid/view/ViewGroupOverlay;

    .line 364
    .line 365
    .line 366
    move-result-object v12

    .line 367
    invoke-static {v12, v4}, LH/i;->i(Landroid/view/ViewGroupOverlay;Landroid/view/View;)V

    .line 368
    .line 369
    .line 370
    move-object/from16 v12, v18

    .line 371
    .line 372
    move/from16 v21, v16

    .line 373
    .line 374
    move-object/from16 v16, v14

    .line 375
    .line 376
    move/from16 v14, v21

    .line 377
    .line 378
    goto :goto_d

    .line 379
    :cond_15
    move-object/from16 v16, v14

    .line 380
    .line 381
    const/4 v12, 0x0

    .line 382
    const/4 v14, 0x0

    .line 383
    :goto_d
    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    .line 384
    .line 385
    .line 386
    move-result v18

    .line 387
    move/from16 v19, v5

    .line 388
    .line 389
    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    .line 390
    .line 391
    .line 392
    move-result v5

    .line 393
    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    .line 394
    .line 395
    .line 396
    move-result v18

    .line 397
    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->round(F)I

    .line 398
    .line 399
    .line 400
    move-result v0

    .line 401
    if-lez v5, :cond_17

    .line 402
    .line 403
    if-lez v0, :cond_17

    .line 404
    .line 405
    move-object/from16 v18, v8

    .line 406
    .line 407
    mul-int v8, v5, v0

    .line 408
    .line 409
    int-to-float v8, v8

    .line 410
    const/high16 v20, 0x49800000    # 1048576.0f

    .line 411
    .line 412
    div-float v8, v20, v8

    .line 413
    .line 414
    const/high16 v2, 0x3f800000    # 1.0f

    .line 415
    .line 416
    invoke-static {v2, v8}, Ljava/lang/Math;->min(FF)F

    .line 417
    .line 418
    .line 419
    move-result v8

    .line 420
    int-to-float v5, v5

    .line 421
    mul-float v5, v5, v8

    .line 422
    .line 423
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    .line 424
    .line 425
    .line 426
    move-result v5

    .line 427
    int-to-float v0, v0

    .line 428
    mul-float v0, v0, v8

    .line 429
    .line 430
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    .line 431
    .line 432
    .line 433
    move-result v0

    .line 434
    iget v2, v7, Landroid/graphics/RectF;->left:F

    .line 435
    .line 436
    neg-float v2, v2

    .line 437
    iget v7, v7, Landroid/graphics/RectF;->top:F

    .line 438
    .line 439
    neg-float v7, v7

    .line 440
    invoke-virtual {v3, v2, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 441
    .line 442
    .line 443
    invoke-virtual {v3, v8, v8}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 444
    .line 445
    .line 446
    sget-boolean v2, Lf0/t;->c:Z

    .line 447
    .line 448
    if-eqz v2, :cond_16

    .line 449
    .line 450
    new-instance v2, Landroid/graphics/Picture;

    .line 451
    .line 452
    invoke-direct {v2}, Landroid/graphics/Picture;-><init>()V

    .line 453
    .line 454
    .line 455
    invoke-virtual {v2, v5, v0}, Landroid/graphics/Picture;->beginRecording(II)Landroid/graphics/Canvas;

    .line 456
    .line 457
    .line 458
    move-result-object v0

    .line 459
    invoke-virtual {v0, v3}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 460
    .line 461
    .line 462
    invoke-virtual {v4, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 463
    .line 464
    .line 465
    invoke-virtual {v2}, Landroid/graphics/Picture;->endRecording()V

    .line 466
    .line 467
    .line 468
    invoke-static {v2}, LC0/f;->d(Landroid/graphics/Picture;)Landroid/graphics/Bitmap;

    .line 469
    .line 470
    .line 471
    move-result-object v0

    .line 472
    goto :goto_e

    .line 473
    :cond_16
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 474
    .line 475
    invoke-static {v5, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 476
    .line 477
    .line 478
    move-result-object v0

    .line 479
    new-instance v2, Landroid/graphics/Canvas;

    .line 480
    .line 481
    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 482
    .line 483
    .line 484
    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 485
    .line 486
    .line 487
    invoke-virtual {v4, v2}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 488
    .line 489
    .line 490
    goto :goto_e

    .line 491
    :cond_17
    move-object/from16 v18, v8

    .line 492
    .line 493
    const/4 v0, 0x0

    .line 494
    :goto_e
    if-eqz v17, :cond_18

    .line 495
    .line 496
    if-eqz v10, :cond_18

    .line 497
    .line 498
    invoke-static/range {p1 .. p1}, LH/i;->d(Landroid/view/ViewGroup;)Landroid/view/ViewGroupOverlay;

    .line 499
    .line 500
    .line 501
    move-result-object v2

    .line 502
    invoke-static {v2, v4}, LH/i;->n(Landroid/view/ViewGroupOverlay;Landroid/view/View;)V

    .line 503
    .line 504
    .line 505
    invoke-virtual {v12, v4, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 506
    .line 507
    .line 508
    :cond_18
    :goto_f
    if-eqz v0, :cond_19

    .line 509
    .line 510
    invoke-virtual {v11, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 511
    .line 512
    .line 513
    :cond_19
    sub-int v0, v9, v13

    .line 514
    .line 515
    const/high16 v2, 0x40000000    # 2.0f

    .line 516
    .line 517
    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 518
    .line 519
    .line 520
    move-result v0

    .line 521
    sub-int v3, v6, v15

    .line 522
    .line 523
    invoke-static {v3, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 524
    .line 525
    .line 526
    move-result v2

    .line 527
    invoke-virtual {v11, v0, v2}, Landroid/view/View;->measure(II)V

    .line 528
    .line 529
    .line 530
    invoke-virtual {v11, v13, v15, v9, v6}, Landroid/view/View;->layout(IIII)V

    .line 531
    .line 532
    .line 533
    move-object/from16 v0, p2

    .line 534
    .line 535
    move-object v14, v11

    .line 536
    :goto_10
    move-object/from16 v7, v16

    .line 537
    .line 538
    const/high16 v2, 0x3f800000    # 1.0f

    .line 539
    .line 540
    const/4 v12, 0x0

    .line 541
    goto :goto_12

    .line 542
    :cond_1a
    move/from16 v19, v5

    .line 543
    .line 544
    move-object/from16 v18, v8

    .line 545
    .line 546
    move-object/from16 v16, v14

    .line 547
    .line 548
    invoke-virtual {v15}, Landroid/view/View;->getId()I

    .line 549
    .line 550
    .line 551
    move-result v0

    .line 552
    invoke-virtual {v15}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 553
    .line 554
    .line 555
    move-result-object v2

    .line 556
    if-nez v2, :cond_1c

    .line 557
    .line 558
    const/4 v2, -0x1

    .line 559
    if-eq v0, v2, :cond_1c

    .line 560
    .line 561
    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 562
    .line 563
    .line 564
    goto :goto_11

    .line 565
    :cond_1b
    move/from16 v19, v5

    .line 566
    .line 567
    move-object/from16 v18, v8

    .line 568
    .line 569
    move-object/from16 v16, v14

    .line 570
    .line 571
    :cond_1c
    :goto_11
    move-object/from16 v0, p2

    .line 572
    .line 573
    move-object v14, v3

    .line 574
    goto :goto_10

    .line 575
    :goto_12
    iget-object v0, v0, Lf0/u;->a:Ljava/util/HashMap;

    .line 576
    .line 577
    if-eqz v14, :cond_20

    .line 578
    .line 579
    if-nez v12, :cond_1d

    .line 580
    .line 581
    const-string v3, "android:visibility:screenLocation"

    .line 582
    .line 583
    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 584
    .line 585
    .line 586
    move-result-object v3

    .line 587
    check-cast v3, [I

    .line 588
    .line 589
    const/4 v5, 0x0

    .line 590
    aget v6, v3, v5

    .line 591
    .line 592
    const/4 v7, 0x1

    .line 593
    aget v3, v3, v7

    .line 594
    .line 595
    const/4 v8, 0x2

    .line 596
    new-array v8, v8, [I

    .line 597
    .line 598
    invoke-virtual {v1, v8}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 599
    .line 600
    .line 601
    aget v5, v8, v5

    .line 602
    .line 603
    sub-int/2addr v6, v5

    .line 604
    invoke-virtual {v14}, Landroid/view/View;->getLeft()I

    .line 605
    .line 606
    .line 607
    move-result v5

    .line 608
    sub-int/2addr v6, v5

    .line 609
    invoke-virtual {v14, v6}, Landroid/view/View;->offsetLeftAndRight(I)V

    .line 610
    .line 611
    .line 612
    aget v5, v8, v7

    .line 613
    .line 614
    sub-int/2addr v3, v5

    .line 615
    invoke-virtual {v14}, Landroid/view/View;->getTop()I

    .line 616
    .line 617
    .line 618
    move-result v5

    .line 619
    sub-int/2addr v3, v5

    .line 620
    invoke-virtual {v14, v3}, Landroid/view/View;->offsetTopAndBottom(I)V

    .line 621
    .line 622
    .line 623
    invoke-static/range {p1 .. p1}, LP/i;->v(Landroid/view/ViewGroup;)LD/g;

    .line 624
    .line 625
    .line 626
    move-result-object v3

    .line 627
    invoke-virtual {v3, v14}, LD/g;->p(Landroid/view/View;)V

    .line 628
    .line 629
    .line 630
    :cond_1d
    sget-object v3, Lf0/x;->a:LF0/e;

    .line 631
    .line 632
    invoke-virtual {v3, v14}, LF0/e;->s(Landroid/view/View;)V

    .line 633
    .line 634
    .line 635
    move-object/from16 v3, v18

    .line 636
    .line 637
    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 638
    .line 639
    .line 640
    move-result-object v0

    .line 641
    check-cast v0, Ljava/lang/Float;

    .line 642
    .line 643
    if-eqz v0, :cond_1e

    .line 644
    .line 645
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    .line 646
    .line 647
    .line 648
    move-result v10

    .line 649
    const/4 v0, 0x0

    .line 650
    :goto_13
    move-object/from16 v5, p0

    .line 651
    .line 652
    goto :goto_14

    .line 653
    :cond_1e
    const/4 v0, 0x0

    .line 654
    const/high16 v10, 0x3f800000    # 1.0f

    .line 655
    .line 656
    goto :goto_13

    .line 657
    :goto_14
    invoke-virtual {v5, v14, v10, v0}, Lf0/k;->H(Landroid/view/View;FF)Landroid/animation/ObjectAnimator;

    .line 658
    .line 659
    .line 660
    move-result-object v7

    .line 661
    if-nez v12, :cond_24

    .line 662
    .line 663
    if-nez v7, :cond_1f

    .line 664
    .line 665
    invoke-static/range {p1 .. p1}, LP/i;->v(Landroid/view/ViewGroup;)LD/g;

    .line 666
    .line 667
    .line 668
    move-result-object v0

    .line 669
    invoke-virtual {v0, v14}, LD/g;->B(Landroid/view/View;)V

    .line 670
    .line 671
    .line 672
    goto :goto_17

    .line 673
    :cond_1f
    const v0, 0x7f09017f

    .line 674
    .line 675
    .line 676
    invoke-virtual {v4, v0, v14}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 677
    .line 678
    .line 679
    new-instance v0, Lf0/D;

    .line 680
    .line 681
    invoke-direct {v0, v5, v1, v14, v4}, Lf0/D;-><init>(Lf0/k;Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)V

    .line 682
    .line 683
    .line 684
    invoke-virtual {v5, v0}, Lf0/o;->a(Lf0/n;)V

    .line 685
    .line 686
    .line 687
    goto :goto_17

    .line 688
    :cond_20
    move-object/from16 v5, p0

    .line 689
    .line 690
    move-object/from16 v3, v18

    .line 691
    .line 692
    if-eqz v7, :cond_8

    .line 693
    .line 694
    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    .line 695
    .line 696
    .line 697
    move-result v1

    .line 698
    sget-object v4, Lf0/x;->a:LF0/e;

    .line 699
    .line 700
    const/4 v6, 0x0

    .line 701
    invoke-virtual {v4, v7, v6}, LF0/e;->B(Landroid/view/View;I)V

    .line 702
    .line 703
    .line 704
    invoke-virtual {v4, v7}, LF0/e;->s(Landroid/view/View;)V

    .line 705
    .line 706
    .line 707
    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 708
    .line 709
    .line 710
    move-result-object v0

    .line 711
    check-cast v0, Ljava/lang/Float;

    .line 712
    .line 713
    if-eqz v0, :cond_21

    .line 714
    .line 715
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    .line 716
    .line 717
    .line 718
    move-result v10

    .line 719
    const/4 v0, 0x0

    .line 720
    goto :goto_15

    .line 721
    :cond_21
    const/4 v0, 0x0

    .line 722
    const/high16 v10, 0x3f800000    # 1.0f

    .line 723
    .line 724
    :goto_15
    invoke-virtual {v5, v7, v10, v0}, Lf0/k;->H(Landroid/view/View;FF)Landroid/animation/ObjectAnimator;

    .line 725
    .line 726
    .line 727
    move-result-object v0

    .line 728
    if-eqz v0, :cond_23

    .line 729
    .line 730
    new-instance v1, Lf0/E;

    .line 731
    .line 732
    move/from16 v2, v19

    .line 733
    .line 734
    invoke-direct {v1, v7, v2}, Lf0/E;-><init>(Landroid/view/View;I)V

    .line 735
    .line 736
    .line 737
    invoke-virtual {v0, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 738
    .line 739
    .line 740
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 741
    .line 742
    const/16 v3, 0x13

    .line 743
    .line 744
    if-lt v2, v3, :cond_22

    .line 745
    .line 746
    invoke-static {v0, v1}, LA/g;->m(Landroid/animation/ObjectAnimator;Lf0/E;)V

    .line 747
    .line 748
    .line 749
    :cond_22
    invoke-virtual {v5, v1}, Lf0/o;->a(Lf0/n;)V

    .line 750
    .line 751
    .line 752
    goto :goto_16

    .line 753
    :cond_23
    invoke-virtual {v4, v7, v1}, LF0/e;->B(Landroid/view/View;I)V

    .line 754
    .line 755
    .line 756
    :goto_16
    move-object v7, v0

    .line 757
    :cond_24
    :goto_17
    return-object v7

    .line 758
    :goto_18
    return-object v0
.end method

.method public final p()[Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lf0/k;->x:[Ljava/lang/String;

    .line 2
    .line 3
    return-object v0
.end method

.method public final r(Lf0/u;Lf0/u;)Z
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    if-nez p2, :cond_0

    .line 5
    .line 6
    return v0

    .line 7
    :cond_0
    if-eqz p1, :cond_1

    .line 8
    .line 9
    if-eqz p2, :cond_1

    .line 10
    .line 11
    iget-object v1, p2, Lf0/u;->a:Ljava/util/HashMap;

    .line 12
    .line 13
    const-string v2, "android:visibility:visibility"

    .line 14
    .line 15
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    iget-object v3, p1, Lf0/u;->a:Ljava/util/HashMap;

    .line 20
    .line 21
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-eq v1, v2, :cond_1

    .line 26
    .line 27
    return v0

    .line 28
    :cond_1
    invoke-static {p1, p2}, Lf0/k;->I(Lf0/u;Lf0/u;)Lf0/F;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    iget-boolean p2, p1, Lf0/F;->a:Z

    .line 33
    .line 34
    if-eqz p2, :cond_3

    .line 35
    .line 36
    iget p2, p1, Lf0/F;->c:I

    .line 37
    .line 38
    if-eqz p2, :cond_2

    .line 39
    .line 40
    iget p1, p1, Lf0/F;->d:I

    .line 41
    .line 42
    if-nez p1, :cond_3

    .line 43
    .line 44
    :cond_2
    const/4 v0, 0x1

    .line 45
    :cond_3
    return v0
.end method
