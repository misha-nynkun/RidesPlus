.class public final Lorg/suchacharmthing/rides/ThemeManager;
.super Ljava/lang/Object;
.source "ThemeManager.java"


# static fields
.field public static final ACCENT_STEPS:I = 0x18

.field public static final DEFAULT_ACCENT:I = -0xd182ce

.field public static final PREFS_SUFFIX:Ljava/lang/String; = "_preferences"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/app/Activity;)V
    .registers 6

    .line 36
    if-nez p0, :cond_3

    return-void

    .line 38
    :cond_3
    :try_start_3
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 39
    const-string v1, "accentSeed"

    const v2, -0xd182ce

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 40
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->isNight(Landroid/content/Context;)Z

    move-result v2

    .line 41
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ThemeOverlay_Rides_Accent"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Lorg/suchacharmthing/rides/ThemeManager;->nearestHue(I)I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lorg/suchacharmthing/rides/ThemeManager;->style(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    .line 42
    const/4 v3, 0x1

    if-eqz v1, :cond_39

    .line 43
    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v4

    invoke-virtual {v4, v1, v3}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    .line 45
    :cond_39
    if-eqz v2, :cond_52

    const-string v1, "amoled"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 46
    const-string v0, "ThemeOverlay_Rides_Amoled"

    invoke-static {p0, v0}, Lorg/suchacharmthing/rides/ThemeManager;->style(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 47
    if-eqz v0, :cond_52

    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    invoke-virtual {v1, v0, v3}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    .line 49
    :cond_52
    invoke-static {p0, v2}, Lorg/suchacharmthing/rides/ThemeManager;->applyBars(Landroid/app/Activity;Z)V

    .line 50
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_5d

    const/4 v0, 0x0

    goto :goto_65

    :cond_5d
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 51
    :goto_65
    if-eqz v0, :cond_70

    .line 52
    nop

    .line 53
    new-instance v1, Lorg/suchacharmthing/rides/ThemeManager$0;

    invoke-direct {v1, p0, v2}, Lorg/suchacharmthing/rides/ThemeManager$0;-><init>(Landroid/app/Activity;Z)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_70
    .catchall {:try_start_3 .. :try_end_70} :catchall_71

    .line 62
    :cond_70
    goto :goto_79

    .line 60
    :catchall_71
    move-exception p0

    .line 61
    const-string v0, "RidesTheme"

    const-string v1, "apply failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 63
    :goto_79
    return-void
.end method

.method public static applyBars(Landroid/app/Activity;Z)V
    .registers 6

    .line 103
    nop

    .line 104
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 105
    if-nez v0, :cond_8

    return-void

    .line 106
    :cond_8
    const v1, -0xeeebef

    if-eqz p1, :cond_f

    move v2, v1

    goto :goto_12

    :cond_f
    const v2, -0x3020a

    :goto_12
    const-string v3, "colorSurface"

    invoke-static {p0, v3, v2}, Lorg/suchacharmthing/rides/ThemeManager;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p0

    .line 107
    const/high16 v2, -0x80000000

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 108
    invoke-virtual {v0, p0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 111
    const/16 v2, 0x1a

    if-nez p1, :cond_29

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v3, v2, :cond_29

    goto :goto_2a

    :cond_29
    move v1, p0

    .line 112
    :goto_2a
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 113
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, p0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 114
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 115
    if-eqz v1, :cond_3e

    invoke-virtual {v1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 116
    :cond_3e
    nop

    .line 117
    if-nez p1, :cond_4c

    .line 118
    nop

    .line 119
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p0, v2, :cond_49

    const/16 p0, 0x2110

    goto :goto_4e

    :cond_49
    const/16 p0, 0x2100

    goto :goto_4e

    .line 117
    :cond_4c
    const/16 p0, 0x100

    .line 121
    :goto_4e
    if-eqz v1, :cond_53

    invoke-virtual {v1, p0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 122
    :cond_53
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt p0, v1, :cond_6a

    .line 123
    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    .line 124
    if-eqz p0, :cond_6a

    .line 125
    nop

    .line 127
    const/16 v0, 0x18

    if-eqz p1, :cond_66

    const/4 p1, 0x0

    goto :goto_67

    :cond_66
    move p1, v0

    :goto_67
    invoke-interface {p0, p1, v0}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 130
    :cond_6a
    return-void
.end method

.method public static applyNightMode(Landroid/content/Context;)V
    .registers 7

    .line 80
    :try_start_0
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "themePref"

    const-string v1, "default"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 81
    const-string v0, "P.i"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 82
    const-string v1, "e"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 83
    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v5

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_29

    .line 85
    goto :goto_2a

    .line 84
    :catchall_29
    move-exception p0

    .line 86
    :goto_2a
    return-void
.end method

.method public static color(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 6

    .line 90
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 91
    const-string v1, "attr"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 92
    if-nez p1, :cond_11

    return p2

    .line 93
    :cond_11
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 94
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v1, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-nez p0, :cond_22

    return p2

    .line 95
    :cond_22
    iget p0, v1, Landroid/util/TypedValue;->resourceId:I

    if-eqz p0, :cond_2d

    iget p0, v1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    return p0

    .line 96
    :cond_2d
    iget p0, v1, Landroid/util/TypedValue;->data:I
    :try_end_2f
    .catchall {:try_start_0 .. :try_end_2f} :catchall_30

    return p0

    .line 97
    :catchall_30
    move-exception p0

    .line 98
    return p2
.end method

.method public static isNight(Landroid/content/Context;)Z
    .registers 2

    .line 74
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    .line 75
    const/16 v0, 0x20

    if-ne p0, v0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method static synthetic lambda$apply$0(Landroid/app/Activity;Z)V
    .registers 2

    .line 55
    :try_start_0
    invoke-static {p0, p1}, Lorg/suchacharmthing/rides/ThemeManager;->applyBars(Landroid/app/Activity;Z)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 57
    goto :goto_5

    .line 56
    :catchall_4
    move-exception p0

    .line 58
    :goto_5
    return-void
.end method

.method public static nearestHue(I)I
    .registers 3

    .line 66
    const/4 v0, 0x3

    new-array v0, v0, [F

    .line 67
    invoke-static {p0, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 68
    const/4 p0, 0x1

    aget p0, v0, p0

    const v1, 0x3da3d70a    # 0.08f

    cmpg-float p0, p0, v1

    if-gez p0, :cond_13

    const/16 p0, 0x8

    return p0

    .line 69
    :cond_13
    const/4 p0, 0x0

    aget p0, v0, p0

    const/high16 v0, 0x41700000    # 15.0f

    div-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 70
    rem-int/lit8 p0, p0, 0x18

    add-int/lit8 p0, p0, 0x18

    rem-int/lit8 p0, p0, 0x18

    return p0
.end method

.method public static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_preferences"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 32
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static style(Landroid/content/Context;Ljava/lang/String;)I
    .registers 6

    .line 133
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "style"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 134
    if-nez v0, :cond_24

    .line 135
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 136
    const/16 v1, 0x5f

    const/16 v3, 0x2e

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 135
    invoke-virtual {v0, p1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 138
    :cond_24
    return v0
.end method
