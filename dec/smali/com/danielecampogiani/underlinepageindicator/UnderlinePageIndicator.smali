.class public final Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;
.super Landroid/view/View;
.source "SourceFile"

# interfaces
.implements Li0/e;


# instance fields
.field public final a:Landroid/graphics/Paint;

.field public b:Li0/g;

.field public c:I

.field public d:F

.field public final e:[I

.field public final f:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 1
    const-string v0, "context"

    .line 2
    .line 3
    invoke-static {p1, v0}, LU0/c;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    invoke-direct {p0, p1, p2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 8
    .line 9
    .line 10
    new-instance p2, Landroid/graphics/Paint;

    .line 11
    .line 12
    const/4 v0, 0x1

    .line 13
    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 14
    .line 15
    .line 16
    iput-object p2, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->a:Landroid/graphics/Paint;

    .line 17
    .line 18
    const/4 p2, 0x2

    .line 19
    new-array p2, p2, [I

    .line 20
    .line 21
    iput-object p2, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->e:[I

    .line 22
    .line 23
    new-instance p2, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object p2, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->f:Ljava/util/ArrayList;

    .line 29
    .line 30
    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    .line 31
    .line 32
    .line 33
    move-result p2

    .line 34
    if-nez p2, :cond_0

    .line 35
    .line 36
    new-instance p2, Landroid/util/TypedValue;

    .line 37
    .line 38
    invoke-direct {p2}, Landroid/util/TypedValue;-><init>()V

    .line 39
    .line 40
    .line 41
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    const v1, 0x7f0400f6

    .line 46
    .line 47
    .line 48
    invoke-virtual {p1, v1, p2, v0}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 49
    .line 50
    .line 51
    iget p1, p2, Landroid/util/TypedValue;->data:I

    .line 52
    .line 53
    invoke-direct {p0, p1}, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->setSelectedColor(I)V

    .line 54
    .line 55
    .line 56
    :cond_0
    return-void
.end method

.method private final getCurrentLeft()F
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->f:Ljava/util/ArrayList;

    .line 2
    .line 3
    iget v1, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->c:I

    .line 4
    .line 5
    invoke-static {v0, v1}, LN0/a;->k0(Ljava/util/ArrayList;I)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    check-cast v1, Landroid/view/View;

    .line 10
    .line 11
    iget v2, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->c:I

    .line 12
    .line 13
    add-int/lit8 v2, v2, 0x1

    .line 14
    .line 15
    invoke-static {v0, v2}, LN0/a;->k0(Ljava/util/ArrayList;I)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    check-cast v0, Landroid/view/View;

    .line 20
    .line 21
    iget-object v2, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->e:[I

    .line 22
    .line 23
    if-eqz v1, :cond_0

    .line 24
    .line 25
    invoke-virtual {v1, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 26
    .line 27
    .line 28
    :cond_0
    const/4 v1, 0x0

    .line 29
    aget v3, v2, v1

    .line 30
    .line 31
    if-eqz v0, :cond_1

    .line 32
    .line 33
    invoke-virtual {v0, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 34
    .line 35
    .line 36
    :cond_1
    aget v0, v2, v1

    .line 37
    .line 38
    int-to-float v1, v3

    .line 39
    int-to-float v0, v0

    .line 40
    sub-float/2addr v0, v1

    .line 41
    iget v2, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->d:F

    .line 42
    .line 43
    mul-float v0, v0, v2

    .line 44
    .line 45
    add-float/2addr v0, v1

    .line 46
    return v0
.end method

.method private final getCurrentWidth()F
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->f:Ljava/util/ArrayList;

    .line 2
    .line 3
    iget v1, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->c:I

    .line 4
    .line 5
    invoke-static {v0, v1}, LN0/a;->k0(Ljava/util/ArrayList;I)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    check-cast v1, Landroid/view/View;

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    goto :goto_0

    .line 23
    :cond_0
    move-object v1, v2

    .line 24
    :goto_0
    iget v3, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->c:I

    .line 25
    .line 26
    const/4 v4, 0x1

    .line 27
    add-int/2addr v3, v4

    .line 28
    invoke-static {v0, v3}, LN0/a;->k0(Ljava/util/ArrayList;I)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    check-cast v0, Landroid/view/View;

    .line 33
    .line 34
    if-eqz v0, :cond_1

    .line 35
    .line 36
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    :cond_1
    if-nez v1, :cond_2

    .line 45
    .line 46
    const/4 v0, 0x0

    .line 47
    goto :goto_1

    .line 48
    :cond_2
    if-nez v2, :cond_3

    .line 49
    .line 50
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 51
    .line 52
    .line 53
    move-result v0

    .line 54
    int-to-float v0, v0

    .line 55
    goto :goto_1

    .line 56
    :cond_3
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    int-to-float v0, v0

    .line 61
    int-to-float v1, v4

    .line 62
    iget v3, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->d:F

    .line 63
    .line 64
    sub-float/2addr v1, v3

    .line 65
    mul-float v1, v1, v0

    .line 66
    .line 67
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    int-to-float v0, v0

    .line 72
    iget v2, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->d:F

    .line 73
    .line 74
    mul-float v0, v0, v2

    .line 75
    .line 76
    add-float/2addr v0, v1

    .line 77
    :goto_1
    return v0
.end method

.method private final setCurrentItem(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->b:Li0/g;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    if-eqz v0, :cond_1

    .line 7
    .line 8
    invoke-virtual {v0, p1}, Li0/g;->setCurrentItem(I)V

    .line 9
    .line 10
    .line 11
    :cond_1
    iput p1, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->c:I

    .line 12
    .line 13
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method private final setSelectedColor(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->a:Landroid/graphics/Paint;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private final setViewPager(Li0/g;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->b:Li0/g;

    .line 2
    .line 3
    invoke-static {v0, p1}, LU0/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    iget-object v0, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->b:Li0/g;

    .line 11
    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    iget-object v0, v0, Li0/g;->P:Ljava/util/ArrayList;

    .line 15
    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    :cond_1
    invoke-virtual {p1}, Li0/g;->getAdapter()Li0/a;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    if-nez v0, :cond_2

    .line 26
    .line 27
    return-void

    .line 28
    :cond_2
    iput-object p1, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->b:Li0/g;

    .line 29
    .line 30
    iget-object v0, p1, Li0/g;->P:Ljava/util/ArrayList;

    .line 31
    .line 32
    if-nez v0, :cond_3

    .line 33
    .line 34
    new-instance v0, Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 37
    .line 38
    .line 39
    iput-object v0, p1, Li0/g;->P:Ljava/util/ArrayList;

    .line 40
    .line 41
    :cond_3
    iget-object v0, p1, Li0/g;->P:Ljava/util/ArrayList;

    .line 42
    .line 43
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    invoke-virtual {p1}, Li0/g;->getCurrentItem()I

    .line 47
    .line 48
    .line 49
    move-result p1

    .line 50
    iput p1, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->c:I

    .line 51
    .line 52
    return-void
.end method


# virtual methods
.method public final a(IF)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->c:I

    .line 2
    .line 3
    iput p2, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->d:F

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final b(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public final c(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public final d(Lcom/google/android/material/tabs/TabLayout;Li0/g;)V
    .locals 5

    .line 1
    const-string v0, "tabLayout"

    .line 2
    .line 3
    invoke-static {p1, v0}, LU0/c;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "viewPager"

    .line 7
    .line 8
    invoke-static {p2, v0}, LU0/c;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1, p2}, Lcom/google/android/material/tabs/TabLayout;->setupWithViewPager(Li0/g;)V

    .line 12
    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    instance-of v1, p1, Landroid/view/ViewGroup;

    .line 20
    .line 21
    if-eqz v1, :cond_5

    .line 22
    .line 23
    check-cast p1, Landroid/view/ViewGroup;

    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    const/high16 v2, -0x80000000

    .line 30
    .line 31
    if-gt v1, v2, :cond_0

    .line 32
    .line 33
    sget-object v0, LX0/c;->d:LX0/c;

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_0
    new-instance v2, LX0/c;

    .line 37
    .line 38
    add-int/lit8 v1, v1, -0x1

    .line 39
    .line 40
    invoke-direct {v2, v0, v1}, LX0/c;-><init>(II)V

    .line 41
    .line 42
    .line 43
    move-object v0, v2

    .line 44
    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    .line 45
    .line 46
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0}, LX0/a;->iterator()Ljava/util/Iterator;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    :cond_1
    :goto_1
    move-object v2, v0

    .line 54
    check-cast v2, LX0/b;

    .line 55
    .line 56
    iget-boolean v2, v2, LX0/b;->c:Z

    .line 57
    .line 58
    if-eqz v2, :cond_4

    .line 59
    .line 60
    move-object v2, v0

    .line 61
    check-cast v2, LX0/b;

    .line 62
    .line 63
    invoke-virtual {v2}, LX0/b;->a()I

    .line 64
    .line 65
    .line 66
    move-result v2

    .line 67
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 68
    .line 69
    .line 70
    move-result-object v2

    .line 71
    instance-of v3, v2, Landroid/view/ViewGroup;

    .line 72
    .line 73
    const/4 v4, 0x0

    .line 74
    if-nez v3, :cond_2

    .line 75
    .line 76
    move-object v2, v4

    .line 77
    :cond_2
    check-cast v2, Landroid/view/ViewGroup;

    .line 78
    .line 79
    if-eqz v2, :cond_3

    .line 80
    .line 81
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    .line 82
    .line 83
    .line 84
    move-result v3

    .line 85
    add-int/lit8 v3, v3, -0x1

    .line 86
    .line 87
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    :cond_3
    if-eqz v4, :cond_1

    .line 92
    .line 93
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    goto :goto_1

    .line 97
    :cond_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 102
    .line 103
    .line 104
    move-result v0

    .line 105
    if-eqz v0, :cond_5

    .line 106
    .line 107
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    check-cast v0, Landroid/view/View;

    .line 112
    .line 113
    iget-object v1, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->f:Ljava/util/ArrayList;

    .line 114
    .line 115
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    goto :goto_2

    .line 119
    :cond_5
    invoke-direct {p0, p2}, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->setViewPager(Li0/g;)V

    .line 120
    .line 121
    .line 122
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 123
    .line 124
    .line 125
    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 1
    const-string v0, "canvas"

    .line 2
    .line 3
    invoke-static {p1, v0}, LU0/c;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->b:Li0/g;

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    if-eqz v0, :cond_1

    .line 15
    .line 16
    invoke-virtual {v0}, Li0/g;->getAdapter()Li0/a;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    if-eqz v0, :cond_1

    .line 21
    .line 22
    const/4 v0, 0x3

    .line 23
    goto :goto_0

    .line 24
    :cond_1
    const/4 v0, 0x0

    .line 25
    :goto_0
    if-nez v0, :cond_2

    .line 26
    .line 27
    return-void

    .line 28
    :cond_2
    iget v1, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->c:I

    .line 29
    .line 30
    if-lt v1, v0, :cond_3

    .line 31
    .line 32
    add-int/lit8 v0, v0, -0x1

    .line 33
    .line 34
    invoke-direct {p0, v0}, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->setCurrentItem(I)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    int-to-float v5, v0

    .line 43
    invoke-direct {p0}, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->getCurrentLeft()F

    .line 44
    .line 45
    .line 46
    move-result v2

    .line 47
    invoke-direct {p0}, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->getCurrentWidth()F

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    add-float v4, v2, v0

    .line 52
    .line 53
    iget-object v6, p0, Lcom/danielecampogiani/underlinepageindicator/UnderlinePageIndicator;->a:Landroid/graphics/Paint;

    .line 54
    .line 55
    const/4 v3, 0x0

    .line 56
    move-object v1, p1

    .line 57
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 58
    .line 59
    .line 60
    return-void
.end method
