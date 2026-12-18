.class public Lcom/google/android/material/carousel/CarouselLayoutManager;
.super Lb0/L;
.source "SourceFile"


# instance fields
.field public p:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lb0/L;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ls0/a;

    .line 5
    .line 6
    invoke-direct {v0}, Ls0/a;-><init>()V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Lb0/L;->h0()V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public static w0(Ljava/util/List;FZ)LF0/e;
    .locals 13

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, -0x1

    .line 3
    const v2, 0x7f7fffff    # Float.MAX_VALUE

    .line 4
    .line 5
    .line 6
    const v3, -0x800001

    .line 7
    .line 8
    .line 9
    const/4 v4, 0x0

    .line 10
    const v3, 0x7f7fffff    # Float.MAX_VALUE

    .line 11
    .line 12
    .line 13
    const v4, 0x7f7fffff    # Float.MAX_VALUE

    .line 14
    .line 15
    .line 16
    const v5, -0x800001

    .line 17
    .line 18
    .line 19
    const/4 v6, 0x0

    .line 20
    const/4 v7, -0x1

    .line 21
    const/4 v8, -0x1

    .line 22
    const/4 v9, -0x1

    .line 23
    const/4 v10, -0x1

    .line 24
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 25
    .line 26
    .line 27
    move-result v11

    .line 28
    if-ge v6, v11, :cond_4

    .line 29
    .line 30
    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v11

    .line 34
    check-cast v11, Ls0/b;

    .line 35
    .line 36
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 37
    .line 38
    .line 39
    sub-float v11, v0, p1

    .line 40
    .line 41
    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    .line 42
    .line 43
    .line 44
    move-result v11

    .line 45
    cmpg-float v12, v0, p1

    .line 46
    .line 47
    if-gtz v12, :cond_0

    .line 48
    .line 49
    cmpg-float v12, v11, v2

    .line 50
    .line 51
    if-gtz v12, :cond_0

    .line 52
    .line 53
    move v7, v6

    .line 54
    move v2, v11

    .line 55
    :cond_0
    cmpl-float v12, v0, p1

    .line 56
    .line 57
    if-lez v12, :cond_1

    .line 58
    .line 59
    cmpg-float v12, v11, v3

    .line 60
    .line 61
    if-gtz v12, :cond_1

    .line 62
    .line 63
    move v9, v6

    .line 64
    move v3, v11

    .line 65
    :cond_1
    cmpg-float v11, v0, v4

    .line 66
    .line 67
    if-gtz v11, :cond_2

    .line 68
    .line 69
    move v8, v6

    .line 70
    const/4 v4, 0x0

    .line 71
    :cond_2
    cmpl-float v11, v0, v5

    .line 72
    .line 73
    if-lez v11, :cond_3

    .line 74
    .line 75
    move v10, v6

    .line 76
    const/4 v5, 0x0

    .line 77
    :cond_3
    add-int/lit8 v6, v6, 0x1

    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_4
    if-ne v7, v1, :cond_5

    .line 81
    .line 82
    move v7, v8

    .line 83
    :cond_5
    if-ne v9, v1, :cond_6

    .line 84
    .line 85
    move v9, v10

    .line 86
    :cond_6
    new-instance p1, LF0/e;

    .line 87
    .line 88
    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object p2

    .line 92
    check-cast p2, Ls0/b;

    .line 93
    .line 94
    invoke-interface {p0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    check-cast p0, Ls0/b;

    .line 99
    .line 100
    invoke-direct {p1, p2, p0}, LF0/e;-><init>(Ls0/b;Ls0/b;)V

    .line 101
    .line 102
    .line 103
    return-object p1
.end method


# virtual methods
.method public final P(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Lb0/L;->P(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lb0/L;->v()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-lez v0, :cond_0

    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    invoke-virtual {p0, v0}, Lb0/L;->u(I)Landroid/view/View;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-static {v0}, Lb0/L;->E(Landroid/view/View;)I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Lb0/L;->v()I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    add-int/lit8 v0, v0, -0x1

    .line 27
    .line 28
    invoke-virtual {p0, v0}, Lb0/L;->u(I)Landroid/view/View;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-static {v0}, Lb0/L;->E(Landroid/view/View;)I

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setToIndex(I)V

    .line 37
    .line 38
    .line 39
    :cond_0
    return-void
.end method

.method public final X(Lb0/S;Lb0/Y;)V
    .locals 3

    .line 1
    invoke-virtual {p2}, Lb0/Y;->b()I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    const/4 v0, 0x0

    .line 6
    if-gtz p2, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Lb0/L;->c0(Lb0/S;)V

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->x0()Z

    .line 13
    .line 14
    .line 15
    const-wide v1, 0x7fffffffffffffffL

    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    invoke-virtual {p1, v0, v1, v2}, Lb0/S;->j(IJ)Lb0/b0;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    iget-object p1, p1, Lb0/b0;->a:Landroid/view/View;

    .line 25
    .line 26
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 27
    .line 28
    const-string p2, "All children of a RecyclerView using CarouselLayoutManager must use MaskableFrameLayout as their root ViewGroup."

    .line 29
    .line 30
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    throw p1
.end method

.method public final Y(Lb0/Y;)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lb0/L;->v()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    const/4 v0, 0x0

    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    invoke-virtual {p0, v0}, Lb0/L;->u(I)Landroid/view/View;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-static {p1}, Lb0/L;->E(Landroid/view/View;)I

    .line 14
    .line 15
    .line 16
    :goto_0
    return-void
.end method

.method public final d()Z
    .locals 1

    .line 1
    const/4 v0, 0x1

    return v0
.end method

.method public final g0(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Landroid/graphics/Rect;ZZ)Z
    .locals 0

    .line 1
    const/4 p1, 0x0

    return p1
.end method

.method public final i0(ILb0/S;Lb0/Y;)I
    .locals 0

    .line 1
    invoke-virtual {p0}, Lb0/L;->v()I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    if-eqz p2, :cond_3

    .line 6
    .line 7
    if-nez p1, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    iget p2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    .line 11
    .line 12
    add-int p3, p2, p1

    .line 13
    .line 14
    if-ltz p3, :cond_1

    .line 15
    .line 16
    if-lez p3, :cond_2

    .line 17
    .line 18
    :cond_1
    rsub-int/lit8 p1, p2, 0x0

    .line 19
    .line 20
    :cond_2
    add-int/2addr p2, p1

    .line 21
    iput p2, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    .line 22
    .line 23
    const/4 p1, 0x0

    .line 24
    invoke-virtual {p0}, Lcom/google/android/material/carousel/CarouselLayoutManager;->x0()Z

    .line 25
    .line 26
    .line 27
    move-result p2

    .line 28
    throw p1

    .line 29
    :cond_3
    :goto_0
    const/4 p1, 0x0

    .line 30
    return p1
.end method

.method public final j(Lb0/Y;)I
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    throw p1
.end method

.method public final j0(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public final k(Lb0/Y;)I
    .locals 0

    .line 1
    iget p1, p0, Lcom/google/android/material/carousel/CarouselLayoutManager;->p:I

    .line 2
    .line 3
    return p1
.end method

.method public final l(Lb0/Y;)I
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    rsub-int/lit8 p1, p1, 0x0

    .line 3
    .line 4
    return p1
.end method

.method public final r()Lb0/M;
    .locals 2

    .line 1
    new-instance v0, Lb0/M;

    .line 2
    .line 3
    const/4 v1, -0x2

    .line 4
    invoke-direct {v0, v1, v1}, Lb0/M;-><init>(II)V

    .line 5
    .line 6
    .line 7
    return-object v0
.end method

.method public final t0(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 2

    .line 1
    new-instance v0, Lb0/z;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    const/4 v1, 0x1

    .line 8
    invoke-direct {v0, p0, p1, v1}, Lb0/z;-><init>(Ljava/lang/Object;Landroid/content/Context;I)V

    .line 9
    .line 10
    .line 11
    iput p2, v0, Lb0/x;->a:I

    .line 12
    .line 13
    invoke-virtual {p0, v0}, Lb0/L;->u0(Lb0/x;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final x0()Z
    .locals 2

    .line 1
    iget-object v0, p0, Lb0/L;->b:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    invoke-static {v0}, LL/Z;->l(Landroid/view/View;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x1

    .line 8
    if-ne v0, v1, :cond_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/4 v1, 0x0

    .line 12
    :goto_0
    return v1
.end method

.method public final y(Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2}, Lb0/L;->y(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    .line 5
    .line 6
    .line 7
    const/4 p1, 0x0

    .line 8
    throw p1
.end method
