.class public Lk/y;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lk/m;

.field public final c:Z

.field public final d:I

.field public e:Landroid/view/View;

.field public f:I

.field public g:Z

.field public h:Lk/z;

.field public i:Lk/v;

.field public j:Lk/w;

.field public final k:Lk/w;


# direct methods
.method public constructor <init>(ILandroid/content/Context;Landroid/view/View;Lk/m;Z)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const v0, 0x800003

    .line 5
    .line 6
    .line 7
    iput v0, p0, Lk/y;->f:I

    .line 8
    .line 9
    new-instance v0, Lk/w;

    .line 10
    .line 11
    invoke-direct {v0, p0}, Lk/w;-><init>(Lk/y;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lk/y;->k:Lk/w;

    .line 15
    .line 16
    iput-object p2, p0, Lk/y;->a:Landroid/content/Context;

    .line 17
    .line 18
    iput-object p4, p0, Lk/y;->b:Lk/m;

    .line 19
    .line 20
    iput-object p3, p0, Lk/y;->e:Landroid/view/View;

    .line 21
    .line 22
    iput-boolean p5, p0, Lk/y;->c:Z

    .line 23
    .line 24
    iput p1, p0, Lk/y;->d:I

    .line 25
    .line 26
    return-void
.end method


# virtual methods
.method public final a()Lk/v;
    .locals 11

    .line 1
    iget-object v0, p0, Lk/y;->i:Lk/v;

    .line 2
    .line 3
    if-nez v0, :cond_2

    .line 4
    .line 5
    const-string v0, "window"

    .line 6
    .line 7
    iget-object v1, p0, Lk/y;->a:Landroid/content/Context;

    .line 8
    .line 9
    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    check-cast v0, Landroid/view/WindowManager;

    .line 14
    .line 15
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    new-instance v2, Landroid/graphics/Point;

    .line 20
    .line 21
    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 22
    .line 23
    .line 24
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 25
    .line 26
    const/16 v4, 0x11

    .line 27
    .line 28
    if-lt v3, v4, :cond_0

    .line 29
    .line 30
    invoke-static {v0, v2}, Lk/x;->a(Landroid/view/Display;Landroid/graphics/Point;)V

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    invoke-virtual {v0, v2}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 35
    .line 36
    .line 37
    :goto_0
    iget v0, v2, Landroid/graphics/Point;->x:I

    .line 38
    .line 39
    iget v2, v2, Landroid/graphics/Point;->y:I

    .line 40
    .line 41
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    const v3, 0x7f070016

    .line 50
    .line 51
    .line 52
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 53
    .line 54
    .line 55
    move-result v2

    .line 56
    if-lt v0, v2, :cond_1

    .line 57
    .line 58
    new-instance v0, Lk/g;

    .line 59
    .line 60
    iget-object v2, p0, Lk/y;->e:Landroid/view/View;

    .line 61
    .line 62
    iget v3, p0, Lk/y;->d:I

    .line 63
    .line 64
    iget-boolean v4, p0, Lk/y;->c:Z

    .line 65
    .line 66
    invoke-direct {v0, v1, v2, v3, v4}, Lk/g;-><init>(Landroid/content/Context;Landroid/view/View;IZ)V

    .line 67
    .line 68
    .line 69
    goto :goto_1

    .line 70
    :cond_1
    new-instance v0, Lk/F;

    .line 71
    .line 72
    iget-object v8, p0, Lk/y;->e:Landroid/view/View;

    .line 73
    .line 74
    iget-object v7, p0, Lk/y;->a:Landroid/content/Context;

    .line 75
    .line 76
    iget-boolean v10, p0, Lk/y;->c:Z

    .line 77
    .line 78
    iget-object v9, p0, Lk/y;->b:Lk/m;

    .line 79
    .line 80
    iget v6, p0, Lk/y;->d:I

    .line 81
    .line 82
    move-object v5, v0

    .line 83
    invoke-direct/range {v5 .. v10}, Lk/F;-><init>(ILandroid/content/Context;Landroid/view/View;Lk/m;Z)V

    .line 84
    .line 85
    .line 86
    :goto_1
    iget-object v1, p0, Lk/y;->b:Lk/m;

    .line 87
    .line 88
    invoke-virtual {v0, v1}, Lk/v;->l(Lk/m;)V

    .line 89
    .line 90
    .line 91
    iget-object v1, p0, Lk/y;->k:Lk/w;

    .line 92
    .line 93
    invoke-virtual {v0, v1}, Lk/v;->r(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 94
    .line 95
    .line 96
    iget-object v1, p0, Lk/y;->e:Landroid/view/View;

    .line 97
    .line 98
    invoke-virtual {v0, v1}, Lk/v;->n(Landroid/view/View;)V

    .line 99
    .line 100
    .line 101
    iget-object v1, p0, Lk/y;->h:Lk/z;

    .line 102
    .line 103
    invoke-interface {v0, v1}, Lk/A;->g(Lk/z;)V

    .line 104
    .line 105
    .line 106
    iget-boolean v1, p0, Lk/y;->g:Z

    .line 107
    .line 108
    invoke-virtual {v0, v1}, Lk/v;->o(Z)V

    .line 109
    .line 110
    .line 111
    iget v1, p0, Lk/y;->f:I

    .line 112
    .line 113
    invoke-virtual {v0, v1}, Lk/v;->p(I)V

    .line 114
    .line 115
    .line 116
    iput-object v0, p0, Lk/y;->i:Lk/v;

    .line 117
    .line 118
    :cond_2
    iget-object v0, p0, Lk/y;->i:Lk/v;

    .line 119
    .line 120
    return-object v0
.end method

.method public final b()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lk/y;->i:Lk/v;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-interface {v0}, Lk/E;->a()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const/4 v0, 0x0

    .line 14
    :goto_0
    return v0
.end method

.method public c()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lk/y;->i:Lk/v;

    .line 3
    .line 4
    iget-object v0, p0, Lk/y;->j:Lk/w;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {v0}, Lk/w;->onDismiss()V

    .line 9
    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public final d(IIZZ)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lk/y;->a()Lk/v;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p4}, Lk/v;->s(Z)V

    .line 6
    .line 7
    .line 8
    if-eqz p3, :cond_1

    .line 9
    .line 10
    iget p3, p0, Lk/y;->f:I

    .line 11
    .line 12
    iget-object p4, p0, Lk/y;->e:Landroid/view/View;

    .line 13
    .line 14
    invoke-static {p4}, LL/Z;->l(Landroid/view/View;)I

    .line 15
    .line 16
    .line 17
    move-result p4

    .line 18
    invoke-static {p3, p4}, LA0/a;->v(II)I

    .line 19
    .line 20
    .line 21
    move-result p3

    .line 22
    and-int/lit8 p3, p3, 0x7

    .line 23
    .line 24
    const/4 p4, 0x5

    .line 25
    if-ne p3, p4, :cond_0

    .line 26
    .line 27
    iget-object p3, p0, Lk/y;->e:Landroid/view/View;

    .line 28
    .line 29
    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    .line 30
    .line 31
    .line 32
    move-result p3

    .line 33
    sub-int/2addr p1, p3

    .line 34
    :cond_0
    invoke-virtual {v0, p1}, Lk/v;->q(I)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, p2}, Lk/v;->t(I)V

    .line 38
    .line 39
    .line 40
    iget-object p3, p0, Lk/y;->a:Landroid/content/Context;

    .line 41
    .line 42
    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 43
    .line 44
    .line 45
    move-result-object p3

    .line 46
    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 47
    .line 48
    .line 49
    move-result-object p3

    .line 50
    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    .line 51
    .line 52
    const/high16 p4, 0x42400000    # 48.0f

    .line 53
    .line 54
    mul-float p3, p3, p4

    .line 55
    .line 56
    const/high16 p4, 0x40000000    # 2.0f

    .line 57
    .line 58
    div-float/2addr p3, p4

    .line 59
    float-to-int p3, p3

    .line 60
    new-instance p4, Landroid/graphics/Rect;

    .line 61
    .line 62
    sub-int v1, p1, p3

    .line 63
    .line 64
    sub-int v2, p2, p3

    .line 65
    .line 66
    add-int/2addr p1, p3

    .line 67
    add-int/2addr p2, p3

    .line 68
    invoke-direct {p4, v1, v2, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 69
    .line 70
    .line 71
    iput-object p4, v0, Lk/v;->a:Landroid/graphics/Rect;

    .line 72
    .line 73
    :cond_1
    invoke-interface {v0}, Lk/E;->i()V

    .line 74
    .line 75
    .line 76
    return-void
.end method
