.class public final Lp/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lp/d;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final a(LC/i;Landroid/content/Context;Landroid/content/res/ColorStateList;FFF)V
    .locals 0

    .line 1
    new-instance p2, Lp/e;

    .line 2
    .line 3
    invoke-direct {p2, p3, p4}, Lp/e;-><init>(Landroid/content/res/ColorStateList;F)V

    .line 4
    .line 5
    .line 6
    iput-object p2, p1, LC/i;->b:Ljava/lang/Object;

    .line 7
    .line 8
    iget-object p3, p1, LC/i;->c:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p3, Landroidx/cardview/widget/CardView;

    .line 11
    .line 12
    invoke-virtual {p3, p2}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 13
    .line 14
    .line 15
    const/4 p2, 0x1

    .line 16
    invoke-virtual {p3, p2}, Landroid/view/View;->setClipToOutline(Z)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p3, p5}, Landroid/view/View;->setElevation(F)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0, p1, p6}, Lp/b;->i(LC/i;F)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final b(LC/i;F)V
    .locals 0

    .line 1
    iget-object p1, p1, LC/i;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroidx/cardview/widget/CardView;

    .line 4
    .line 5
    invoke-virtual {p1, p2}, Landroid/view/View;->setElevation(F)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final c(LC/i;)F
    .locals 0

    .line 1
    iget-object p1, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast p1, Lp/e;

    .line 6
    .line 7
    iget p1, p1, Lp/e;->e:F

    .line 8
    .line 9
    return p1
.end method

.method public final d(LC/i;)F
    .locals 0

    .line 1
    iget-object p1, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast p1, Lp/e;

    .line 6
    .line 7
    iget p1, p1, Lp/e;->a:F

    .line 8
    .line 9
    return p1
.end method

.method public final e(LC/i;)F
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Lp/b;->d(LC/i;)F

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    const/high16 v0, 0x40000000    # 2.0f

    .line 6
    .line 7
    mul-float p1, p1, v0

    .line 8
    .line 9
    return p1
.end method

.method public final g(LC/i;)V
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Lp/b;->c(LC/i;)F

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p0, p1, v0}, Lp/b;->i(LC/i;F)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final h(LC/i;Landroid/content/res/ColorStateList;)V
    .locals 2

    .line 1
    iget-object p1, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast p1, Lp/e;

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
    iput-object p2, p1, Lp/e;->h:Landroid/content/res/ColorStateList;

    .line 18
    .line 19
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getState()[I

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    iget-object v1, p1, Lp/e;->h:Landroid/content/res/ColorStateList;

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
    iget-object v0, p1, Lp/e;->b:Landroid/graphics/Paint;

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

.method public final i(LC/i;F)V
    .locals 5

    .line 1
    iget-object v0, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast v0, Lp/e;

    .line 6
    .line 7
    iget-object v1, p1, LC/i;->c:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v1, Landroidx/cardview/widget/CardView;

    .line 10
    .line 11
    invoke-virtual {v1}, Landroidx/cardview/widget/CardView;->getUseCompatPadding()Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    invoke-virtual {v1}, Landroidx/cardview/widget/CardView;->getPreventCornerOverlap()Z

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    iget v4, v0, Lp/e;->e:F

    .line 20
    .line 21
    cmpl-float v4, p2, v4

    .line 22
    .line 23
    if-nez v4, :cond_0

    .line 24
    .line 25
    iget-boolean v4, v0, Lp/e;->f:Z

    .line 26
    .line 27
    if-ne v4, v2, :cond_0

    .line 28
    .line 29
    iget-boolean v4, v0, Lp/e;->g:Z

    .line 30
    .line 31
    if-ne v4, v3, :cond_0

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    iput p2, v0, Lp/e;->e:F

    .line 35
    .line 36
    iput-boolean v2, v0, Lp/e;->f:Z

    .line 37
    .line 38
    iput-boolean v3, v0, Lp/e;->g:Z

    .line 39
    .line 40
    const/4 p2, 0x0

    .line 41
    invoke-virtual {v0, p2}, Lp/e;->b(Landroid/graphics/Rect;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 45
    .line 46
    .line 47
    :goto_0
    invoke-virtual {v1}, Landroidx/cardview/widget/CardView;->getUseCompatPadding()Z

    .line 48
    .line 49
    .line 50
    move-result p2

    .line 51
    if-nez p2, :cond_1

    .line 52
    .line 53
    const/4 p2, 0x0

    .line 54
    invoke-virtual {p1, p2, p2, p2, p2}, LC/i;->J(IIII)V

    .line 55
    .line 56
    .line 57
    goto :goto_1

    .line 58
    :cond_1
    iget-object p2, p1, LC/i;->b:Ljava/lang/Object;

    .line 59
    .line 60
    check-cast p2, Landroid/graphics/drawable/Drawable;

    .line 61
    .line 62
    check-cast p2, Lp/e;

    .line 63
    .line 64
    iget v0, p2, Lp/e;->e:F

    .line 65
    .line 66
    iget p2, p2, Lp/e;->a:F

    .line 67
    .line 68
    invoke-virtual {v1}, Landroidx/cardview/widget/CardView;->getPreventCornerOverlap()Z

    .line 69
    .line 70
    .line 71
    move-result v2

    .line 72
    invoke-static {v0, p2, v2}, Lp/g;->a(FFZ)F

    .line 73
    .line 74
    .line 75
    move-result v2

    .line 76
    float-to-double v2, v2

    .line 77
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    .line 78
    .line 79
    .line 80
    move-result-wide v2

    .line 81
    double-to-int v2, v2

    .line 82
    invoke-virtual {v1}, Landroidx/cardview/widget/CardView;->getPreventCornerOverlap()Z

    .line 83
    .line 84
    .line 85
    move-result v1

    .line 86
    invoke-static {v0, p2, v1}, Lp/g;->b(FFZ)F

    .line 87
    .line 88
    .line 89
    move-result p2

    .line 90
    float-to-double v0, p2

    .line 91
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    .line 92
    .line 93
    .line 94
    move-result-wide v0

    .line 95
    double-to-int p2, v0

    .line 96
    invoke-virtual {p1, v2, p2, v2, p2}, LC/i;->J(IIII)V

    .line 97
    .line 98
    .line 99
    :goto_1
    return-void
.end method

.method public final j(LC/i;)F
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Lp/b;->d(LC/i;)F

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    const/high16 v0, 0x40000000    # 2.0f

    .line 6
    .line 7
    mul-float p1, p1, v0

    .line 8
    .line 9
    return p1
.end method

.method public final k(LC/i;)V
    .locals 1

    .line 1
    invoke-virtual {p0, p1}, Lp/b;->c(LC/i;)F

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p0, p1, v0}, Lp/b;->i(LC/i;F)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final l()V
    .locals 0

    .line 1
    return-void
.end method

.method public final m(LC/i;F)V
    .locals 1

    .line 1
    iget-object p1, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast p1, Lp/e;

    .line 6
    .line 7
    iget v0, p1, Lp/e;->a:F

    .line 8
    .line 9
    cmpl-float v0, p2, v0

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    iput p2, p1, Lp/e;->a:F

    .line 15
    .line 16
    const/4 p2, 0x0

    .line 17
    invoke-virtual {p1, p2}, Lp/e;->b(Landroid/graphics/Rect;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 21
    .line 22
    .line 23
    :goto_0
    return-void
.end method

.method public final n(LC/i;)F
    .locals 0

    .line 1
    iget-object p1, p1, LC/i;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroidx/cardview/widget/CardView;

    .line 4
    .line 5
    invoke-virtual {p1}, Landroid/view/View;->getElevation()F

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    return p1
.end method

.method public final p(LC/i;)Landroid/content/res/ColorStateList;
    .locals 0

    .line 1
    iget-object p1, p1, LC/i;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroid/graphics/drawable/Drawable;

    .line 4
    .line 5
    check-cast p1, Lp/e;

    .line 6
    .line 7
    iget-object p1, p1, Lp/e;->h:Landroid/content/res/ColorStateList;

    .line 8
    .line 9
    return-object p1
.end method
