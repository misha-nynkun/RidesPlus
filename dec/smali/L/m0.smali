.class public final LL/m0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic a:LL/t0;

.field public final synthetic b:LL/G0;

.field public final synthetic c:LL/G0;

.field public final synthetic d:I

.field public final synthetic e:Landroid/view/View;


# direct methods
.method public constructor <init>(LL/t0;LL/G0;LL/G0;ILandroid/view/View;)V
    .locals 0

    .line 1
    iput-object p1, p0, LL/m0;->a:LL/t0;

    .line 2
    .line 3
    iput-object p2, p0, LL/m0;->b:LL/G0;

    .line 4
    .line 5
    iput-object p3, p0, LL/m0;->c:LL/G0;

    .line 6
    .line 7
    iput p4, p0, LL/m0;->d:I

    .line 8
    .line 9
    iput-object p5, p0, LL/m0;->e:Landroid/view/View;

    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 14

    .line 1
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    iget-object v0, p0, LL/m0;->a:LL/t0;

    .line 6
    .line 7
    iget-object v1, v0, LL/t0;->a:LL/s0;

    .line 8
    .line 9
    invoke-virtual {v1, p1}, LL/s0;->d(F)V

    .line 10
    .line 11
    .line 12
    iget-object p1, v0, LL/t0;->a:LL/s0;

    .line 13
    .line 14
    invoke-virtual {p1}, LL/s0;->b()F

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 19
    .line 20
    iget-object v2, p0, LL/m0;->b:LL/G0;

    .line 21
    .line 22
    const/16 v3, 0x1e

    .line 23
    .line 24
    if-lt v1, v3, :cond_0

    .line 25
    .line 26
    new-instance v1, LL/x0;

    .line 27
    .line 28
    invoke-direct {v1, v2}, LL/x0;-><init>(LL/G0;)V

    .line 29
    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    const/16 v3, 0x1d

    .line 33
    .line 34
    if-lt v1, v3, :cond_1

    .line 35
    .line 36
    new-instance v1, LL/w0;

    .line 37
    .line 38
    invoke-direct {v1, v2}, LL/w0;-><init>(LL/G0;)V

    .line 39
    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_1
    const/16 v3, 0x14

    .line 43
    .line 44
    if-lt v1, v3, :cond_2

    .line 45
    .line 46
    new-instance v1, LL/v0;

    .line 47
    .line 48
    invoke-direct {v1, v2}, LL/v0;-><init>(LL/G0;)V

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_2
    new-instance v1, LL/y0;

    .line 53
    .line 54
    invoke-direct {v1, v2}, LL/y0;-><init>(LL/G0;)V

    .line 55
    .line 56
    .line 57
    :goto_0
    const/4 v3, 0x1

    .line 58
    :goto_1
    const/16 v4, 0x100

    .line 59
    .line 60
    if-gt v3, v4, :cond_4

    .line 61
    .line 62
    iget v4, p0, LL/m0;->d:I

    .line 63
    .line 64
    and-int/2addr v4, v3

    .line 65
    iget-object v5, v2, LL/G0;->a:LL/E0;

    .line 66
    .line 67
    if-nez v4, :cond_3

    .line 68
    .line 69
    invoke-virtual {v5, v3}, LL/E0;->f(I)LD/c;

    .line 70
    .line 71
    .line 72
    move-result-object v4

    .line 73
    invoke-virtual {v1, v3, v4}, LL/y0;->c(ILD/c;)V

    .line 74
    .line 75
    .line 76
    goto :goto_2

    .line 77
    :cond_3
    invoke-virtual {v5, v3}, LL/E0;->f(I)LD/c;

    .line 78
    .line 79
    .line 80
    move-result-object v4

    .line 81
    iget-object v5, p0, LL/m0;->c:LL/G0;

    .line 82
    .line 83
    iget-object v5, v5, LL/G0;->a:LL/E0;

    .line 84
    .line 85
    invoke-virtual {v5, v3}, LL/E0;->f(I)LD/c;

    .line 86
    .line 87
    .line 88
    move-result-object v5

    .line 89
    iget v6, v4, LD/c;->a:I

    .line 90
    .line 91
    iget v7, v5, LD/c;->a:I

    .line 92
    .line 93
    sub-int/2addr v6, v7

    .line 94
    int-to-float v6, v6

    .line 95
    const/high16 v7, 0x3f800000    # 1.0f

    .line 96
    .line 97
    sub-float/2addr v7, p1

    .line 98
    mul-float v6, v6, v7

    .line 99
    .line 100
    float-to-double v8, v6

    .line 101
    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    .line 102
    .line 103
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    .line 104
    .line 105
    .line 106
    add-double/2addr v8, v10

    .line 107
    double-to-int v6, v8

    .line 108
    iget v8, v4, LD/c;->b:I

    .line 109
    .line 110
    iget v9, v5, LD/c;->b:I

    .line 111
    .line 112
    sub-int/2addr v8, v9

    .line 113
    int-to-float v8, v8

    .line 114
    mul-float v8, v8, v7

    .line 115
    .line 116
    float-to-double v8, v8

    .line 117
    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    .line 118
    .line 119
    .line 120
    add-double/2addr v8, v10

    .line 121
    double-to-int v8, v8

    .line 122
    iget v9, v4, LD/c;->c:I

    .line 123
    .line 124
    iget v12, v5, LD/c;->c:I

    .line 125
    .line 126
    sub-int/2addr v9, v12

    .line 127
    int-to-float v9, v9

    .line 128
    mul-float v9, v9, v7

    .line 129
    .line 130
    float-to-double v12, v9

    .line 131
    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    .line 132
    .line 133
    .line 134
    add-double/2addr v12, v10

    .line 135
    double-to-int v9, v12

    .line 136
    iget v12, v4, LD/c;->d:I

    .line 137
    .line 138
    iget v5, v5, LD/c;->d:I

    .line 139
    .line 140
    sub-int/2addr v12, v5

    .line 141
    int-to-float v5, v12

    .line 142
    mul-float v5, v5, v7

    .line 143
    .line 144
    float-to-double v12, v5

    .line 145
    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    .line 146
    .line 147
    .line 148
    add-double/2addr v12, v10

    .line 149
    double-to-int v5, v12

    .line 150
    invoke-static {v4, v6, v8, v9, v5}, LL/G0;->e(LD/c;IIII)LD/c;

    .line 151
    .line 152
    .line 153
    move-result-object v4

    .line 154
    invoke-virtual {v1, v3, v4}, LL/y0;->c(ILD/c;)V

    .line 155
    .line 156
    .line 157
    :goto_2
    shl-int/lit8 v3, v3, 0x1

    .line 158
    .line 159
    goto :goto_1

    .line 160
    :cond_4
    invoke-virtual {v1}, LL/y0;->b()LL/G0;

    .line 161
    .line 162
    .line 163
    move-result-object p1

    .line 164
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 165
    .line 166
    .line 167
    move-result-object v0

    .line 168
    iget-object v1, p0, LL/m0;->e:Landroid/view/View;

    .line 169
    .line 170
    invoke-static {v1, p1, v0}, LL/o0;->g(Landroid/view/View;LL/G0;Ljava/util/List;)V

    .line 171
    .line 172
    .line 173
    return-void
.end method
