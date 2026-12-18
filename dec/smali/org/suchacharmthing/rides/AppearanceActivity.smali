.class public final Lorg/suchacharmthing/rides/AppearanceActivity;
.super Le/j;
.source "AppearanceActivity.java"


# static fields
.field private static final DEFAULT_ACCENT:I = -0xd182ce

.field private static final GRID_COLUMNS:I = 0x4

.field private static final PRESET_INDEX:[I

.field private static final PRESET_NAMES:[Ljava/lang/String;


# instance fields
.field private accent:I

.field private accentHex:Landroid/widget/TextView;

.field private accentPreview:Landroid/widget/ImageView;

.field private amoled:Z

.field private grid:Landroid/widget/GridLayout;

.field private prefs:Landroid/content/SharedPreferences;

.field private textScale:I

.field private themePref:Ljava/lang/String;

.field private uiScale:I


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 36
    const/16 v0, 0xc

    new-array v0, v0, [I

    fill-array-data v0, :array_28

    sput-object v0, Lorg/suchacharmthing/rides/AppearanceActivity;->PRESET_INDEX:[I

    .line 37
    const-string v11, "\u041f\u0443\u0440\u043f\u0443\u0440\u043d\u044b\u0439"

    const-string v12, "\u0420\u043e\u0437\u043e\u0432\u044b\u0439"

    const-string v1, "\u041a\u0440\u0430\u0441\u043d\u044b\u0439"

    const-string v2, "\u041e\u0440\u0430\u043d\u0436\u0435\u0432\u044b\u0439"

    const-string v3, "\u0416\u0451\u043b\u0442\u044b\u0439"

    const-string v4, "\u0421\u0430\u043b\u0430\u0442\u043e\u0432\u044b\u0439"

    const-string v5, "\u0417\u0435\u043b\u0451\u043d\u044b\u0439"

    const-string v6, "\u0418\u0437\u0443\u043c\u0440\u0443\u0434\u043d\u044b\u0439"

    const-string v7, "\u0411\u0438\u0440\u044e\u0437\u043e\u0432\u044b\u0439"

    const-string v8, "\u0413\u043e\u043b\u0443\u0431\u043e\u0439"

    const-string v9, "\u0421\u0438\u043d\u0438\u0439"

    const-string v10, "\u0424\u0438\u043e\u043b\u0435\u0442\u043e\u0432\u044b\u0439"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/suchacharmthing/rides/AppearanceActivity;->PRESET_NAMES:[Ljava/lang/String;

    return-void

    :array_28
    .array-data 4
        0x0
        0x2
        0x4
        0x6
        0x8
        0xa
        0xc
        0xe
        0x10
        0x12
        0x14
        0x16
    .end array-data
.end method

.method public constructor <init>()V
    .registers 2

    .line 25
    invoke-direct {p0}, Le/j;-><init>()V

    .line 28
    const v0, -0xd182ce

    iput v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accent:I

    .line 29
    const-string v0, "default"

    iput-object v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->themePref:Ljava/lang/String;

    .line 31
    const/16 v0, 0x64

    iput v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->uiScale:I

    .line 32
    iput v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->textScale:I

    return-void
.end method

.method private applyNow()V
    .registers 4

    .line 275
    :try_start_0
    iget-object v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 276
    const-string v1, "themePref"

    iget-object v2, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->themePref:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 277
    const-string v1, "amoled"

    iget-boolean v2, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->amoled:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 278
    const-string v1, "accentSeed"

    iget v2, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accent:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 279
    const-string v1, "uiScale"

    iget v2, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->uiScale:I

    invoke-static {v2}, Lorg/suchacharmthing/rides/UiScale;->normalize(I)I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 280
    const-string v1, "textScale"

    iget v2, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->textScale:I

    invoke-static {v2}, Lorg/suchacharmthing/rides/UiScale;->normalizeText(I)I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 281
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 282
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->applyNightMode(Landroid/content/Context;)V

    .line 283
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->recreate()V
    :try_end_3a
    .catchall {:try_start_0 .. :try_end_3a} :catchall_3b

    .line 285
    goto :goto_3c

    .line 284
    :catchall_3b
    move-exception v0

    .line 286
    :goto_3c
    return-void
.end method

.method private bindCustomColor()V
    .registers 3

    .line 253
    const-string v0, "btnCustomColor"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 254
    if-eqz v0, :cond_14

    .line 255
    new-instance v1, Lorg/suchacharmthing/rides/AppearanceActivity$7;

    invoke-direct {v1, p0}, Lorg/suchacharmthing/rides/AppearanceActivity$7;-><init>(Lorg/suchacharmthing/rides/AppearanceActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 270
    :cond_14
    return-void
.end method

.method private bindScale()V
    .registers 9

    .line 116
    nop

    .line 117
    const-string v0, "btnScale95"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x5f

    filled-new-array {v0, v1}, [I

    move-result-object v0

    .line 118
    const-string v1, "btnScale100"

    invoke-direct {p0, v1}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x64

    filled-new-array {v1, v2}, [I

    move-result-object v1

    .line 119
    const-string v2, "btnScale105"

    invoke-direct {p0, v2}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0x69

    filled-new-array {v2, v3}, [I

    move-result-object v2

    .line 120
    const-string v3, "btnScale110"

    invoke-direct {p0, v3}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v3

    const/16 v4, 0x6e

    filled-new-array {v3, v4}, [I

    move-result-object v3

    const/4 v4, 0x4

    new-array v5, v4, [[I

    const/4 v6, 0x0

    aput-object v0, v5, v6

    const/4 v0, 0x1

    aput-object v1, v5, v0

    const/4 v1, 0x2

    aput-object v2, v5, v1

    const/4 v1, 0x3

    aput-object v3, v5, v1

    .line 122
    move v1, v6

    :goto_41
    if-ge v1, v4, :cond_69

    aget-object v2, v5, v1

    .line 123
    aget v3, v2, v6

    invoke-virtual {p0, v3}, Lorg/suchacharmthing/rides/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 124
    instance-of v7, v3, Lcom/google/android/material/button/MaterialButton;

    if-nez v7, :cond_50

    goto :goto_66

    .line 125
    :cond_50
    check-cast v3, Lcom/google/android/material/button/MaterialButton;

    .line 126
    aget v2, v2, v0

    .line 127
    iget v7, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->uiScale:I

    if-ne v7, v2, :cond_5a

    move v7, v0

    goto :goto_5b

    :cond_5a
    move v7, v6

    :goto_5b
    invoke-virtual {v3, v7}, Lcom/google/android/material/button/MaterialButton;->setChecked(Z)V

    .line 128
    new-instance v7, Lorg/suchacharmthing/rides/AppearanceActivity$0;

    invoke-direct {v7, p0, v2, v3}, Lorg/suchacharmthing/rides/AppearanceActivity$0;-><init>(Lorg/suchacharmthing/rides/AppearanceActivity;ILcom/google/android/material/button/MaterialButton;)V

    invoke-virtual {v3, v7}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    :goto_66
    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    .line 135
    :cond_69
    return-void
.end method

.method private bindSwitches()V
    .registers 3

    .line 103
    const-string v0, "switchAmoled"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 104
    instance-of v1, v0, Landroid/widget/CompoundButton;

    if-eqz v1, :cond_1d

    .line 105
    check-cast v0, Landroid/widget/CompoundButton;

    .line 106
    iget-boolean v1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->amoled:Z

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 107
    new-instance v1, Lorg/suchacharmthing/rides/AppearanceActivity$5;

    invoke-direct {v1, p0}, Lorg/suchacharmthing/rides/AppearanceActivity$5;-><init>(Lorg/suchacharmthing/rides/AppearanceActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 113
    :cond_1d
    return-void
.end method

.method private bindTextScale()V
    .registers 9

    .line 138
    nop

    .line 139
    const-string v0, "btnText100"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x64

    filled-new-array {v0, v1}, [I

    move-result-object v0

    .line 140
    const-string v1, "btnText110"

    invoke-direct {p0, v1}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x6e

    filled-new-array {v1, v2}, [I

    move-result-object v1

    .line 141
    const-string v2, "btnText120"

    invoke-direct {p0, v2}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0x78

    filled-new-array {v2, v3}, [I

    move-result-object v2

    .line 142
    const-string v3, "btnText130"

    invoke-direct {p0, v3}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v3

    const/16 v4, 0x82

    filled-new-array {v3, v4}, [I

    move-result-object v3

    const/4 v4, 0x4

    new-array v5, v4, [[I

    const/4 v6, 0x0

    aput-object v0, v5, v6

    const/4 v0, 0x1

    aput-object v1, v5, v0

    const/4 v1, 0x2

    aput-object v2, v5, v1

    const/4 v1, 0x3

    aput-object v3, v5, v1

    .line 144
    move v1, v6

    :goto_41
    if-ge v1, v4, :cond_69

    aget-object v2, v5, v1

    .line 145
    aget v3, v2, v6

    invoke-virtual {p0, v3}, Lorg/suchacharmthing/rides/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 146
    instance-of v7, v3, Lcom/google/android/material/button/MaterialButton;

    if-nez v7, :cond_50

    goto :goto_66

    .line 147
    :cond_50
    check-cast v3, Lcom/google/android/material/button/MaterialButton;

    .line 148
    aget v2, v2, v0

    .line 149
    iget v7, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->textScale:I

    if-ne v7, v2, :cond_5a

    move v7, v0

    goto :goto_5b

    :cond_5a
    move v7, v6

    :goto_5b
    invoke-virtual {v3, v7}, Lcom/google/android/material/button/MaterialButton;->setChecked(Z)V

    .line 150
    new-instance v7, Lorg/suchacharmthing/rides/AppearanceActivity$1;

    invoke-direct {v7, p0, v2, v3}, Lorg/suchacharmthing/rides/AppearanceActivity$1;-><init>(Lorg/suchacharmthing/rides/AppearanceActivity;ILcom/google/android/material/button/MaterialButton;)V

    invoke-virtual {v3, v7}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    :goto_66
    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    .line 157
    :cond_69
    return-void
.end method

.method private bindTheme()V
    .registers 6

    .line 78
    const-string v0, "btnThemeSystem"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/button/MaterialButton;

    .line 79
    const-string v1, "btnThemeLight"

    invoke-direct {p0, v1}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lorg/suchacharmthing/rides/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/button/MaterialButton;

    .line 80
    const-string v2, "btnThemeDark"

    invoke-direct {p0, v2}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lorg/suchacharmthing/rides/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/google/android/material/button/MaterialButton;

    .line 81
    nop

    .line 82
    const-string v3, "light"

    iget-object v4, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->themePref:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    move-object v3, v1

    goto :goto_3e

    .line 83
    :cond_31
    const-string v3, "dark"

    iget-object v4, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->themePref:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3d

    move-object v3, v2

    goto :goto_3e

    :cond_3d
    move-object v3, v0

    .line 84
    :goto_3e
    if-eqz v3, :cond_44

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/google/android/material/button/MaterialButton;->setChecked(Z)V

    .line 85
    :cond_44
    if-eqz v0, :cond_4e

    new-instance v3, Lorg/suchacharmthing/rides/AppearanceActivity$2;

    invoke-direct {v3, p0}, Lorg/suchacharmthing/rides/AppearanceActivity$2;-><init>(Lorg/suchacharmthing/rides/AppearanceActivity;)V

    invoke-virtual {v0, v3}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    :cond_4e
    if-eqz v1, :cond_58

    new-instance v0, Lorg/suchacharmthing/rides/AppearanceActivity$3;

    invoke-direct {v0, p0}, Lorg/suchacharmthing/rides/AppearanceActivity$3;-><init>(Lorg/suchacharmthing/rides/AppearanceActivity;)V

    invoke-virtual {v1, v0}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 95
    :cond_58
    if-eqz v2, :cond_62

    new-instance v0, Lorg/suchacharmthing/rides/AppearanceActivity$4;

    invoke-direct {v0, p0}, Lorg/suchacharmthing/rides/AppearanceActivity$4;-><init>(Lorg/suchacharmthing/rides/AppearanceActivity;)V

    invoke-virtual {v2, v0}, Lcom/google/android/material/button/MaterialButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    :cond_62
    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 324
    int-to-float p1, p1

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private getStringSafe(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 328
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 329
    if-nez p1, :cond_11

    goto :goto_15

    :cond_11
    invoke-virtual {p0, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    :goto_15
    return-object p2
.end method

.method private id(Ljava/lang/String;)I
    .registers 5

    .line 320
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private presetColor(I)I
    .registers 6

    .line 228
    :try_start_0
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "accent_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_primary"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "color"

    .line 229
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 228
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 230
    if-eqz v0, :cond_36

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1
    :try_end_35
    .catchall {:try_start_0 .. :try_end_35} :catchall_37

    return p1

    .line 232
    :cond_36
    goto :goto_38

    .line 231
    :catchall_37
    move-exception v0

    .line 233
    :goto_38
    int-to-float p1, p1

    const/high16 v0, 0x41700000    # 15.0f

    mul-float/2addr p1, v0

    .line 234
    const/4 v0, 0x3

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const p1, 0x3f266666    # 0.65f

    const/4 v1, 0x1

    aput p1, v0, v1

    const p1, 0x3f170a3d    # 0.59f

    const/4 v1, 0x2

    aput p1, v0, v1

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p1

    return p1
.end method

.method private renderSwatches()V
    .registers 19

    .line 160
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/suchacharmthing/rides/AppearanceActivity;->grid:Landroid/widget/GridLayout;

    if-nez v1, :cond_7

    return-void

    .line 161
    :cond_7
    iget-object v1, v0, Lorg/suchacharmthing/rides/AppearanceActivity;->grid:Landroid/widget/GridLayout;

    invoke-virtual {v1}, Landroid/widget/GridLayout;->removeAllViews()V

    .line 162
    iget v1, v0, Lorg/suchacharmthing/rides/AppearanceActivity;->accent:I

    invoke-static {v1}, Lorg/suchacharmthing/rides/ThemeManager;->nearestHue(I)I

    move-result v1

    .line 163
    const/16 v2, 0x2c

    invoke-direct {v0, v2}, Lorg/suchacharmthing/rides/AppearanceActivity;->dp(I)I

    move-result v2

    .line 164
    const-string v3, "colorPrimary"

    const v4, -0xd182ce

    invoke-static {v0, v3, v4}, Lorg/suchacharmthing/rides/ThemeManager;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    .line 165
    const-string v4, "colorOnSurfaceVariant"

    const v5, -0xbcb7c1

    invoke-static {v0, v4, v5}, Lorg/suchacharmthing/rides/ThemeManager;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    .line 166
    const-string v5, "colorOnSurface"

    const v6, -0xe5e3e7

    invoke-static {v0, v5, v6}, Lorg/suchacharmthing/rides/ThemeManager;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    .line 167
    const-string v6, "colorOutlineVariant"

    const v7, -0x3c3744

    invoke-static {v0, v6, v7}, Lorg/suchacharmthing/rides/ThemeManager;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    .line 168
    invoke-virtual {v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    .line 169
    invoke-virtual {v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v8

    .line 168
    const-string v9, "rides_card_ripple"

    const-string v10, "drawable"

    invoke-virtual {v7, v9, v10, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 170
    invoke-virtual {v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v9, 0x20

    invoke-direct {v0, v9}, Lorg/suchacharmthing/rides/AppearanceActivity;->dp(I)I

    move-result v9

    sub-int/2addr v8, v9

    .line 171
    const/16 v9, 0x40

    invoke-direct {v0, v9}, Lorg/suchacharmthing/rides/AppearanceActivity;->dp(I)I

    move-result v9

    const/4 v10, 0x4

    div-int/2addr v8, v10

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 172
    const/4 v11, 0x0

    :goto_6a
    sget-object v12, Lorg/suchacharmthing/rides/AppearanceActivity;->PRESET_INDEX:[I

    array-length v12, v12

    if-ge v11, v12, :cond_159

    .line 173
    sget-object v12, Lorg/suchacharmthing/rides/AppearanceActivity;->PRESET_INDEX:[I

    aget v12, v12, v11

    .line 174
    invoke-direct {v0, v12}, Lorg/suchacharmthing/rides/AppearanceActivity;->presetColor(I)I

    move-result v13

    .line 175
    const/4 v14, 0x1

    if-ne v12, v1, :cond_7c

    move v12, v14

    goto :goto_7d

    :cond_7c
    const/4 v12, 0x0

    .line 176
    :goto_7d
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 177
    invoke-virtual {v15, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 178
    invoke-virtual {v15, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 179
    invoke-direct {v0, v10}, Lorg/suchacharmthing/rides/AppearanceActivity;->dp(I)I

    move-result v9

    const/16 v14, 0x8

    move/from16 v16, v1

    invoke-direct {v0, v14}, Lorg/suchacharmthing/rides/AppearanceActivity;->dp(I)I

    move-result v1

    move/from16 v17, v3

    invoke-direct {v0, v10}, Lorg/suchacharmthing/rides/AppearanceActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v14}, Lorg/suchacharmthing/rides/AppearanceActivity;->dp(I)I

    move-result v14

    invoke-virtual {v15, v9, v1, v3, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 180
    const/4 v1, 0x1

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 181
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 182
    if-eqz v7, :cond_ad

    invoke-virtual {v15, v7}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 183
    :cond_ad
    new-instance v1, Landroid/widget/GridLayout$LayoutParams;

    invoke-direct {v1}, Landroid/widget/GridLayout$LayoutParams;-><init>()V

    .line 184
    iput v8, v1, Landroid/widget/GridLayout$LayoutParams;->width:I

    .line 185
    const/4 v3, -0x2

    iput v3, v1, Landroid/widget/GridLayout$LayoutParams;->height:I

    .line 186
    rem-int/lit8 v9, v11, 0x4

    invoke-static {v9}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v9

    iput-object v9, v1, Landroid/widget/GridLayout$LayoutParams;->columnSpec:Landroid/widget/GridLayout$Spec;

    .line 187
    div-int/lit8 v9, v11, 0x4

    invoke-static {v9}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v9

    iput-object v9, v1, Landroid/widget/GridLayout$LayoutParams;->rowSpec:Landroid/widget/GridLayout$Spec;

    .line 188
    const/16 v9, 0x11

    invoke-virtual {v1, v9}, Landroid/widget/GridLayout$LayoutParams;->setGravity(I)V

    .line 189
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 192
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 193
    const/4 v10, 0x1

    iput v10, v14, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 194
    invoke-virtual {v1, v14}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v14}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 196
    invoke-virtual {v14, v10}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 197
    invoke-virtual {v14, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 198
    if-eqz v12, :cond_ed

    const/4 v10, 0x3

    :cond_ed
    invoke-direct {v0, v10}, Lorg/suchacharmthing/rides/AppearanceActivity;->dp(I)I

    move-result v10

    if-eqz v12, :cond_f5

    move v3, v5

    goto :goto_f6

    :cond_f5
    move v3, v6

    :goto_f6
    invoke-virtual {v14, v10, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 199
    invoke-virtual {v1, v14}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 200
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 202
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 203
    sget-object v3, Lorg/suchacharmthing/rides/AppearanceActivity;->PRESET_NAMES:[Ljava/lang/String;

    aget-object v3, v3, v11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 205
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 206
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 207
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 208
    if-eqz v12, :cond_121

    move/from16 v3, v17

    goto :goto_122

    :cond_121
    move v3, v4

    :goto_122
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 209
    if-eqz v12, :cond_12c

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 210
    :cond_12c
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v3, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 213
    const/4 v9, 0x6

    invoke-direct {v0, v9}, Lorg/suchacharmthing/rides/AppearanceActivity;->dp(I)I

    move-result v9

    iput v9, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 214
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 217
    new-instance v1, Lorg/suchacharmthing/rides/AppearanceActivity$6;

    invoke-direct {v1, v0, v13}, Lorg/suchacharmthing/rides/AppearanceActivity$6;-><init>(Lorg/suchacharmthing/rides/AppearanceActivity;I)V

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 221
    invoke-static {v15}, Lorg/suchacharmthing/rides/UiMotion;->press(Landroid/view/View;)V

    .line 222
    iget-object v1, v0, Lorg/suchacharmthing/rides/AppearanceActivity;->grid:Landroid/widget/GridLayout;

    invoke-virtual {v1, v15}, Landroid/widget/GridLayout;->addView(Landroid/view/View;)V

    .line 172
    add-int/lit8 v11, v11, 0x1

    move/from16 v1, v16

    move/from16 v3, v17

    const/4 v10, 0x4

    goto/16 :goto_6a

    .line 224
    :cond_159
    return-void
.end method

.method private tintPreview(Landroid/view/View;I)V
    .registers 5

    .line 304
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_e

    instance-of v0, p1, Lcom/google/android/material/button/MaterialButton;

    if-nez v0, :cond_e

    .line 305
    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 307
    :cond_e
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_25

    .line 308
    check-cast p1, Landroid/view/ViewGroup;

    .line 309
    const/4 v0, 0x0

    :goto_15
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_25

    .line 310
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1, p2}, Lorg/suchacharmthing/rides/AppearanceActivity;->tintPreview(Landroid/view/View;I)V

    .line 309
    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 313
    :cond_25
    return-void
.end method

.method private updateAccentHex(I)V
    .registers 6

    .line 247
    iget-object v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accentHex:Landroid/widget/TextView;

    if-eqz v0, :cond_1f

    .line 248
    iget-object v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accentHex:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const v2, 0xffffff

    and-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "#%06X"

    invoke-static {v1, p1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 250
    :cond_1f
    return-void
.end method

.method private updateAccentPreview(I)V
    .registers 5

    .line 238
    iget-object v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accentPreview:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 239
    :cond_5
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 240
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 241
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 242
    invoke-direct {p0, v1}, Lorg/suchacharmthing/rides/AppearanceActivity;->dp(I)I

    move-result p1

    const-string v1, "colorOutlineVariant"

    const v2, -0x3c3744

    invoke-static {p0, v1, v2}, Lorg/suchacharmthing/rides/ThemeManager;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 243
    iget-object p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accentPreview:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 244
    return-void
.end method

.method private updatePreview()V
    .registers 13

    .line 289
    const-string v0, "previewCard"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 290
    instance-of v1, v0, Landroidx/cardview/widget/CardView;

    if-nez v1, :cond_f

    return-void

    .line 291
    :cond_f
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->isNight(Landroid/content/Context;)Z

    move-result v1

    .line 292
    const/4 v2, 0x3

    new-array v3, v2, [F

    .line 293
    iget v4, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accent:I

    invoke-static {v4, v3}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 294
    const/4 v4, 0x1

    aget v5, v3, v4

    const v6, 0x3da3d70a    # 0.08f

    cmpg-float v5, v5, v6

    const/4 v6, 0x0

    if-gez v5, :cond_2a

    .line 295
    const/high16 v5, 0x42f60000    # 123.0f

    aput v5, v3, v6

    .line 297
    :cond_2a
    aget v5, v3, v6

    const v7, 0x3ee66666    # 0.45f

    const v8, 0x3f0ccccd    # 0.55f

    if-eqz v1, :cond_36

    move v9, v7

    goto :goto_37

    :cond_36
    move v9, v8

    :goto_37
    if-eqz v1, :cond_3d

    const v10, 0x3e8f5c29    # 0.28f

    goto :goto_40

    :cond_3d
    const v10, 0x3f666666    # 0.9f

    :goto_40
    new-array v11, v2, [F

    aput v5, v11, v6

    aput v9, v11, v4

    const/4 v5, 0x2

    aput v10, v11, v5

    invoke-static {v11}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v9

    .line 298
    aget v3, v3, v6

    if-eqz v1, :cond_52

    move v7, v8

    :cond_52
    if-eqz v1, :cond_58

    const v1, 0x3f6b851f    # 0.92f

    goto :goto_5b

    :cond_58
    const v1, 0x3e23d70a    # 0.16f

    :goto_5b
    new-array v2, v2, [F

    aput v3, v2, v6

    aput v7, v2, v4

    aput v1, v2, v5

    invoke-static {v2}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    .line 299
    move-object v2, v0

    check-cast v2, Landroidx/cardview/widget/CardView;

    invoke-virtual {v2, v9}, Landroidx/cardview/widget/CardView;->setCardBackgroundColor(I)V

    .line 300
    invoke-direct {p0, v0, v1}, Lorg/suchacharmthing/rides/AppearanceActivity;->tintPreview(Landroid/view/View;I)V

    .line 301
    return-void
.end method


# virtual methods
.method synthetic lambda$bindCustomColor$7$org-suchacharmthing-rides-AppearanceActivity(Landroid/view/View;)V
    .registers 4

    .line 256
    const-string p1, "#"

    const-string v0, "hexInput"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 257
    if-nez v0, :cond_11

    return-void

    .line 258
    :cond_11
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 260
    :try_start_1d
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_34

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 261
    :cond_34
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    .line 262
    iput p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accent:I

    .line 263
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->applyNow()V
    :try_end_3d
    .catchall {:try_start_1d .. :try_end_3d} :catchall_3e

    .line 267
    goto :goto_4f

    .line 264
    :catchall_3e
    move-exception p1

    .line 265
    const-string p1, "appearance_bad_hex"

    const-string v0, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u0446\u0432\u0435\u0442 \u0432 \u0444\u043e\u0440\u043c\u0430\u0442\u0435 #RRGGBB"

    invoke-direct {p0, p1, v0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getStringSafe(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 266
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 268
    :goto_4f
    return-void
.end method

.method synthetic lambda$bindScale$4$org-suchacharmthing-rides-AppearanceActivity(ILcom/google/android/material/button/MaterialButton;Landroid/view/View;)V
    .registers 4

    .line 129
    iget p3, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->uiScale:I

    if-ne p3, p1, :cond_5

    return-void

    .line 130
    :cond_5
    iput p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->uiScale:I

    .line 131
    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Lcom/google/android/material/button/MaterialButton;->setChecked(Z)V

    .line 132
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->applyNow()V

    .line 133
    return-void
.end method

.method synthetic lambda$bindSwitches$3$org-suchacharmthing-rides-AppearanceActivity(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 108
    iget-boolean p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->amoled:Z

    if-ne p1, p2, :cond_5

    return-void

    .line 109
    :cond_5
    iput-boolean p2, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->amoled:Z

    .line 110
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->applyNow()V

    .line 111
    return-void
.end method

.method synthetic lambda$bindTextScale$5$org-suchacharmthing-rides-AppearanceActivity(ILcom/google/android/material/button/MaterialButton;Landroid/view/View;)V
    .registers 4

    .line 151
    iget p3, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->textScale:I

    if-ne p3, p1, :cond_5

    return-void

    .line 152
    :cond_5
    iput p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->textScale:I

    .line 153
    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Lcom/google/android/material/button/MaterialButton;->setChecked(Z)V

    .line 154
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->applyNow()V

    .line 155
    return-void
.end method

.method synthetic lambda$bindTheme$0$org-suchacharmthing-rides-AppearanceActivity(Landroid/view/View;)V
    .registers 3

    .line 86
    const-string v0, "default"

    iput-object v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->themePref:Ljava/lang/String;

    .line 87
    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/google/android/material/button/MaterialButton;->setChecked(Z)V

    .line 88
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->applyNow()V

    .line 89
    return-void
.end method

.method synthetic lambda$bindTheme$1$org-suchacharmthing-rides-AppearanceActivity(Landroid/view/View;)V
    .registers 3

    .line 91
    const-string v0, "light"

    iput-object v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->themePref:Ljava/lang/String;

    .line 92
    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/google/android/material/button/MaterialButton;->setChecked(Z)V

    .line 93
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->applyNow()V

    .line 94
    return-void
.end method

.method synthetic lambda$bindTheme$2$org-suchacharmthing-rides-AppearanceActivity(Landroid/view/View;)V
    .registers 3

    .line 96
    const-string v0, "dark"

    iput-object v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->themePref:Ljava/lang/String;

    .line 97
    check-cast p1, Lcom/google/android/material/button/MaterialButton;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/google/android/material/button/MaterialButton;->setChecked(Z)V

    .line 98
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->applyNow()V

    .line 99
    return-void
.end method

.method synthetic lambda$renderSwatches$6$org-suchacharmthing-rides-AppearanceActivity(ILandroid/view/View;)V
    .registers 3

    .line 218
    iput p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accent:I

    .line 219
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->applyNow()V

    .line 220
    return-void
.end method

.method public onBackClick(Landroid/view/View;)V
    .registers 2

    .line 316
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->finish()V

    .line 317
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 46
    invoke-super {p0, p1}, Le/j;->onCreate(Landroid/os/Bundle;)V

    .line 47
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->apply(Landroid/app/Activity;)V

    .line 48
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "layout"

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "activity_appearance"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 49
    if-nez p1, :cond_1c

    .line 50
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->finish()V

    .line 51
    return-void

    .line 53
    :cond_1c
    invoke-virtual {p0, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->setContentView(I)V

    .line 54
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->prefs:Landroid/content/SharedPreferences;

    .line 55
    iget-object p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "accentSeed"

    const v1, -0xd182ce

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accent:I

    .line 56
    iget-object p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "themePref"

    const-string v1, "default"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->themePref:Ljava/lang/String;

    .line 57
    iget-object p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v0, "amoled"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->amoled:Z

    .line 58
    invoke-static {p0}, Lorg/suchacharmthing/rides/UiScale;->getPercent(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->uiScale:I

    .line 59
    invoke-static {p0}, Lorg/suchacharmthing/rides/UiScale;->getTextPercent(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->textScale:I

    .line 60
    const-string p1, "colorGrid"

    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/GridLayout;

    iput-object p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->grid:Landroid/widget/GridLayout;

    .line 61
    const-string p1, "accentPreview"

    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accentPreview:Landroid/widget/ImageView;

    .line 62
    const-string p1, "accentHex"

    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accentHex:Landroid/widget/TextView;

    .line 63
    iget p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accent:I

    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->updateAccentPreview(I)V

    .line 64
    iget p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accent:I

    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->updateAccentHex(I)V

    .line 65
    const-string p1, "hexInput"

    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->id(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    .line 66
    if-eqz p1, :cond_b1

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v2, p0, Lorg/suchacharmthing/rides/AppearanceActivity;->accent:I

    const v3, 0xffffff

    and-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "#%06X"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 67
    :cond_b1
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->bindTheme()V

    .line 68
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->bindSwitches()V

    .line 69
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->bindScale()V

    .line 70
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->bindTextScale()V

    .line 71
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->renderSwatches()V

    .line 72
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->bindCustomColor()V

    .line 73
    invoke-direct {p0}, Lorg/suchacharmthing/rides/AppearanceActivity;->updatePreview()V

    .line 74
    invoke-static {p0}, Lorg/suchacharmthing/rides/UiMotion;->enterScreen(Landroid/app/Activity;)V

    .line 75
    return-void
.end method
