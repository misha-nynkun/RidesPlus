.class public final Lorg/suchacharmthing/rides/UiScale;
.super Ljava/lang/Object;
.source "UiScale.java"


# static fields
.field public static final DEFAULT_PERCENT:I = 0x64

.field public static final DEFAULT_TEXT_PERCENT:I = 0x64

.field public static final KEY:Ljava/lang/String; = "uiScale"

.field private static final SIGNATURES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final TEXT_KEY:Ljava/lang/String; = "textScale"

.field public static final TEXT_VALUES:[I

.field public static final VALUES:[I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 15
    const/16 v0, 0x5f

    const/16 v1, 0x64

    const/16 v2, 0x69

    const/16 v3, 0x6e

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v0

    sput-object v0, Lorg/suchacharmthing/rides/UiScale;->VALUES:[I

    .line 18
    const/16 v0, 0x78

    const/16 v2, 0x82

    filled-new-array {v1, v3, v0, v2}, [I

    move-result-object v0

    sput-object v0, Lorg/suchacharmthing/rides/UiScale;->TEXT_VALUES:[I

    .line 20
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lorg/suchacharmthing/rides/UiScale;->SIGNATURES:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkAndRecreate(Landroid/app/Activity;)V
    .registers 3

    .line 72
    if-eqz p0, :cond_29

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_29

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_29

    .line 74
    :cond_f
    :try_start_f
    sget-object v0, Lorg/suchacharmthing/rides/UiScale;->SIGNATURES:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 75
    invoke-static {p0}, Lorg/suchacharmthing/rides/UiScale;->signature(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 76
    if-eqz v0, :cond_26

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    .line 77
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V
    :try_end_26
    .catchall {:try_start_f .. :try_end_26} :catchall_27

    .line 80
    :cond_26
    goto :goto_28

    .line 79
    :catchall_27
    move-exception p0

    .line 81
    :goto_28
    return-void

    .line 72
    :cond_29
    :goto_29
    return-void
.end method

.method public static getPercent(Landroid/content/Context;)I
    .registers 3

    .line 32
    const/16 v0, 0x64

    if-nez p0, :cond_5

    return v0

    .line 34
    :cond_5
    :try_start_5
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "uiScale"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Lorg/suchacharmthing/rides/UiScale;->normalize(I)I

    move-result p0
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_14

    return p0

    .line 35
    :catchall_14
    move-exception p0

    .line 36
    return v0
.end method

.method public static getTextPercent(Landroid/content/Context;)I
    .registers 3

    .line 48
    const/16 v0, 0x64

    if-nez p0, :cond_5

    return v0

    .line 50
    :cond_5
    :try_start_5
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "textScale"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Lorg/suchacharmthing/rides/UiScale;->normalizeText(I)I

    move-result p0
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_14

    return p0

    .line 52
    :catchall_14
    move-exception p0

    .line 53
    return v0
.end method

.method public static normalize(I)I
    .registers 5

    .line 25
    sget-object v0, Lorg/suchacharmthing/rides/UiScale;->VALUES:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_e

    aget v3, v0, v2

    .line 26
    if-ne v3, p0, :cond_b

    return v3

    .line 25
    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 28
    :cond_e
    const/16 p0, 0x64

    return p0
.end method

.method public static normalizeText(I)I
    .registers 5

    .line 41
    sget-object v0, Lorg/suchacharmthing/rides/UiScale;->TEXT_VALUES:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_e

    aget v3, v0, v2

    .line 42
    if-ne v3, p0, :cond_b

    return v3

    .line 41
    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 44
    :cond_e
    const/16 p0, 0x64

    return p0
.end method

.method private static signature(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    .line 59
    const-string v0, "|"

    :try_start_2
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 60
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "themePref"

    const-string v3, "default"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "amoled"

    .line 61
    const/4 v3, 0x1

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "accentSeed"

    .line 62
    const v3, -0xd182ce

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "uiScale"

    .line 63
    const/16 v3, 0x64

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Lorg/suchacharmthing/rides/UiScale;->normalize(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "textScale"

    .line 64
    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Lorg/suchacharmthing/rides/UiScale;->normalizeText(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_61
    .catchall {:try_start_2 .. :try_end_61} :catchall_62

    .line 60
    return-object p0

    .line 65
    :catchall_62
    move-exception p0

    .line 66
    const-string p0, ""

    return-object p0
.end method

.method public static wrap(Landroid/app/Activity;Landroid/content/Context;)Landroid/content/Context;
    .registers 9

    .line 88
    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 90
    :cond_4
    if-eqz p0, :cond_f

    :try_start_6
    sget-object v0, Lorg/suchacharmthing/rides/UiScale;->SIGNATURES:Ljava/util/WeakHashMap;

    invoke-static {p1}, Lorg/suchacharmthing/rides/UiScale;->signature(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    :cond_f
    invoke-static {p1}, Lorg/suchacharmthing/rides/UiScale;->getPercent(Landroid/content/Context;)I

    move-result p0

    .line 92
    invoke-static {p1}, Lorg/suchacharmthing/rides/UiScale;->getTextPercent(Landroid/content/Context;)I

    move-result v0

    .line 93
    const/4 v1, 0x0

    const/16 v2, 0x64

    const/4 v3, 0x1

    if-eq p0, v2, :cond_1f

    move v4, v3

    goto :goto_20

    :cond_1f
    move v4, v1

    .line 94
    :goto_20
    if-eq v0, v2, :cond_23

    move v1, v3

    .line 95
    :cond_23
    if-nez v4, :cond_28

    if-nez v1, :cond_28

    return-object p1

    .line 96
    :cond_28
    new-instance v2, Landroid/content/res/Configuration;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    invoke-direct {v2, v5}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 97
    const/high16 v5, 0x42c80000    # 100.0f

    if-eqz v4, :cond_93

    .line 98
    int-to-float p0, p0

    div-float/2addr p0, v5

    .line 99
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    .line 100
    iget v6, v2, Landroid/content/res/Configuration;->densityDpi:I

    if-lez v6, :cond_4a

    iget v4, v2, Landroid/content/res/Configuration;->densityDpi:I

    goto :goto_4c

    :cond_4a
    iget v4, v4, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 101
    :goto_4c
    if-gtz v4, :cond_4f

    return-object p1

    .line 102
    :cond_4f
    int-to-float v4, v4

    mul-float/2addr v4, p0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/16 v6, 0x48

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v2, Landroid/content/res/Configuration;->densityDpi:I

    .line 103
    iget v4, v2, Landroid/content/res/Configuration;->screenWidthDp:I

    if-lez v4, :cond_6f

    .line 104
    iget v4, v2, Landroid/content/res/Configuration;->screenWidthDp:I

    int-to-float v4, v4

    div-float/2addr v4, p0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v2, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 106
    :cond_6f
    iget v4, v2, Landroid/content/res/Configuration;->screenHeightDp:I

    if-lez v4, :cond_81

    .line 107
    iget v4, v2, Landroid/content/res/Configuration;->screenHeightDp:I

    int-to-float v4, v4

    div-float/2addr v4, p0

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v2, Landroid/content/res/Configuration;->screenHeightDp:I

    .line 109
    :cond_81
    iget v4, v2, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    if-lez v4, :cond_93

    .line 110
    iget v4, v2, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    int-to-float v4, v4

    div-float/2addr v4, p0

    .line 111
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 110
    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, v2, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    .line 114
    :cond_93
    if-eqz v1, :cond_a6

    .line 115
    iget p0, v2, Landroid/content/res/Configuration;->fontScale:F

    const/4 v1, 0x0

    cmpl-float p0, p0, v1

    if-lez p0, :cond_9f

    iget p0, v2, Landroid/content/res/Configuration;->fontScale:F

    goto :goto_a1

    :cond_9f
    const/high16 p0, 0x3f800000    # 1.0f

    .line 116
    :goto_a1
    int-to-float v0, v0

    div-float/2addr v0, v5

    mul-float/2addr p0, v0

    iput p0, v2, Landroid/content/res/Configuration;->fontScale:F

    .line 118
    :cond_a6
    invoke-virtual {p1, v2}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p0
    :try_end_aa
    .catchall {:try_start_6 .. :try_end_aa} :catchall_ab

    return-object p0

    .line 119
    :catchall_ab
    move-exception p0

    .line 120
    return-object p1
.end method
