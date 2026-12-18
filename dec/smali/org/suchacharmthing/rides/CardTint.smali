.class public final Lorg/suchacharmthing/rides/CardTint;
.super Ljava/lang/Object;
.source "CardTint.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyBalance(Landroid/widget/LinearLayout;J)V
    .registers 6

    .line 17
    if-nez p0, :cond_3

    return-void

    .line 18
    :cond_3
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 19
    const-wide/16 v1, 0x41

    div-long/2addr p1, v1

    const-wide/16 v1, 0x0

    invoke-static {v1, v2, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    .line 22
    cmp-long v1, p1, v1

    if-gtz v1, :cond_27

    .line 23
    const-string p1, "colorErrorContainer"

    const p2, -0x62124

    invoke-static {v0, p1, p2}, Lorg/suchacharmthing/rides/CardTint;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    .line 24
    const-string p2, "colorOnErrorContainer"

    const v1, -0xbef1f5

    invoke-static {v0, p2, v1}, Lorg/suchacharmthing/rides/CardTint;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p2

    goto :goto_52

    .line 25
    :cond_27
    const-wide/16 v1, 0x2

    cmp-long p1, p1, v1

    if-gtz p1, :cond_40

    .line 26
    const-string p1, "colorTertiaryContainer"

    const p2, -0x172108

    invoke-static {v0, p1, p2}, Lorg/suchacharmthing/rides/CardTint;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    .line 27
    const-string p2, "colorOnTertiaryContainer"

    const v1, -0xe2e6d5

    invoke-static {v0, p2, v1}, Lorg/suchacharmthing/rides/CardTint;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p2

    goto :goto_52

    .line 29
    :cond_40
    const-string p1, "colorPrimaryContainer"

    const p2, -0x270a2e

    invoke-static {v0, p1, p2}, Lorg/suchacharmthing/rides/CardTint;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    .line 30
    const-string p2, "colorOnPrimaryContainer"

    const v1, -0xffddfc

    invoke-static {v0, p2, v1}, Lorg/suchacharmthing/rides/CardTint;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p2

    .line 32
    :goto_52
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 33
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 34
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 35
    const/high16 p1, 0x41e00000    # 28.0f

    invoke-static {v0, p1}, Lorg/suchacharmthing/rides/CardTint;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 36
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 37
    invoke-static {p0, p2}, Lorg/suchacharmthing/rides/CardTint;->tintText(Landroid/view/View;I)V

    .line 38
    return-void
.end method

.method static color(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 6

    .line 54
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 55
    const-string v1, "attr"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 56
    if-nez p1, :cond_11

    return p2

    .line 57
    :cond_11
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 58
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v1, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-nez p0, :cond_22

    return p2

    .line 59
    :cond_22
    iget p0, v1, Landroid/util/TypedValue;->resourceId:I

    if-eqz p0, :cond_2d

    iget p0, v1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    return p0

    .line 60
    :cond_2d
    iget p0, v1, Landroid/util/TypedValue;->data:I
    :try_end_2f
    .catchall {:try_start_0 .. :try_end_2f} :catchall_30

    return p0

    .line 61
    :catchall_30
    move-exception p0

    .line 62
    return p2
.end method

.method private static dp(Landroid/content/Context;F)F
    .registers 2

    .line 67
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private static tintText(Landroid/view/View;I)V
    .registers 4

    .line 41
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_a

    .line 42
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 44
    :cond_a
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_21

    .line 45
    check-cast p0, Landroid/view/ViewGroup;

    .line 46
    const/4 v0, 0x0

    :goto_11
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_21

    .line 47
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lorg/suchacharmthing/rides/CardTint;->tintText(Landroid/view/View;I)V

    .line 46
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 50
    :cond_21
    return-void
.end method
