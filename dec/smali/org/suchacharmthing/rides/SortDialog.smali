.class public final Lorg/suchacharmthing/rides/SortDialog;
.super Ljava/lang/Object;
.source "SortDialog.java"


# static fields
.field private static final LABELS:[Ljava/lang/String;

.field private static final VALUES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 20
    const-string v0, "nameReverse"

    const-string v1, "dateReverse"

    const-string v2, "name"

    const-string v3, "date"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/suchacharmthing/rides/SortDialog;->VALUES:[Ljava/lang/String;

    .line 21
    const-string v0, "\u041f\u043e \u043d\u0430\u0437\u0432\u0430\u043d\u0438\u044e (\u043e\u0431\u0440\u0430\u0442\u043d\u044b\u0439 \u043f\u043e\u0440\u044f\u0434\u043e\u043a)"

    const-string v1, "\u041f\u043e \u0434\u0430\u0442\u0435 (\u043e\u0431\u0440\u0430\u0442\u043d\u044b\u0439 \u043f\u043e\u0440\u044f\u0434\u043e\u043a)"

    const-string v2, "\u041f\u043e \u043d\u0430\u0437\u0432\u0430\u043d\u0438\u044e"

    const-string v3, "\u041f\u043e \u0434\u0430\u0442\u0435 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/suchacharmthing/rides/SortDialog;->LABELS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static context(Landroidx/preference/Preference;)Landroid/content/Context;
    .registers 4

    .line 111
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "a"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 112
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 113
    instance-of v1, p0, Landroid/content/Context;

    if-eqz v1, :cond_16

    check-cast p0, Landroid/content/Context;
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    move-object v0, p0

    :cond_16
    return-object v0

    .line 114
    :catchall_17
    move-exception p0

    .line 115
    return-object v0
.end method

.method private static dialog(Landroid/content/Context;)Landroid/app/Dialog;
    .registers 6

    .line 120
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 121
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 120
    const-string v2, "dialog_bank"

    const-string v3, "layout"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 122
    const/4 v1, 0x0

    if-nez v0, :cond_14

    return-object v1

    .line 123
    :cond_14
    new-instance v2, Landroid/app/Dialog;

    invoke-direct {v2, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 124
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 125
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    invoke-virtual {v4, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 126
    invoke-virtual {v2, v3}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 127
    invoke-virtual {v2, v3}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 128
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_59

    .line 129
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 130
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p0, p0

    const v0, 0x3f6b851f    # 0.92f

    mul-float/2addr p0, v0

    float-to-int p0, p0

    .line 131
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, -0x2

    invoke-virtual {v0, p0, v1}, Landroid/view/Window;->setLayout(II)V

    .line 133
    :cond_59
    return-object v2
.end method

.method private static id(Landroid/content/Context;Ljava/lang/String;)I
    .registers 4

    .line 137
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static labelFor(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 38
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "sortType"

    const-string v1, "name"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 39
    const/4 v0, 0x0

    move v1, v0

    :goto_e
    sget-object v2, Lorg/suchacharmthing/rides/SortDialog;->VALUES:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_25

    .line 40
    sget-object v2, Lorg/suchacharmthing/rides/SortDialog;->VALUES:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    sget-object p0, Lorg/suchacharmthing/rides/SortDialog;->LABELS:[Ljava/lang/String;

    aget-object p0, p0, v1

    return-object p0

    .line 39
    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 42
    :cond_25
    sget-object p0, Lorg/suchacharmthing/rides/SortDialog;->LABELS:[Ljava/lang/String;

    aget-object p0, p0, v0

    return-object p0
.end method

.method static synthetic lambda$show$0(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 2

    .line 60
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$show$1(Landroid/content/Context;Ljava/lang/String;Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/Runnable;Landroid/app/Dialog;Landroid/view/View;)V
    .registers 7

    .line 85
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p6, "sortType"

    invoke-interface {p0, p6, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 86
    if-eqz p2, :cond_16

    invoke-static {p2, p3}, Lorg/suchacharmthing/rides/SortDialog;->updateSummary(Landroidx/preference/Preference;Ljava/lang/String;)V

    .line 87
    :cond_16
    if-eqz p4, :cond_1b

    invoke-interface {p4}, Ljava/lang/Runnable;->run()V

    .line 88
    :cond_1b
    invoke-virtual {p5}, Landroid/app/Dialog;->dismiss()V

    .line 89
    return-void
.end method

.method private static show(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Runnable;)V
    .registers 19

    .line 46
    move-object/from16 v1, p0

    invoke-static {v1}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "sortType"

    const-string v3, "name"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 47
    invoke-static {v1}, Lorg/suchacharmthing/rides/SortDialog;->dialog(Landroid/content/Context;)Landroid/app/Dialog;

    move-result-object v6

    .line 48
    if-nez v6, :cond_15

    return-void

    .line 49
    :cond_15
    const-string v0, "dialogTitle"

    invoke-static {v1, v0}, Lorg/suchacharmthing/rides/SortDialog;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v6, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 50
    const-string v2, "dialogMessage"

    invoke-static {v1, v2}, Lorg/suchacharmthing/rides/SortDialog;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v6, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 51
    const-string v3, "dialogPositive"

    invoke-static {v1, v3}, Lorg/suchacharmthing/rides/SortDialog;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v6, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 52
    const-string v4, "dialogNegative"

    invoke-static {v1, v4}, Lorg/suchacharmthing/rides/SortDialog;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v6, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 53
    const-string v5, "dialogListScroll"

    invoke-static {v1, v5}, Lorg/suchacharmthing/rides/SortDialog;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 54
    const-string v8, "dialogList"

    invoke-static {v1, v8}, Lorg/suchacharmthing/rides/SortDialog;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout;

    .line 55
    if-eqz v0, :cond_5e

    const-string v9, "\u0421\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u043a\u0430 \u043a\u0430\u0440\u0442"

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    :cond_5e
    if-eqz v2, :cond_65

    const-string v0, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043f\u043e\u0440\u044f\u0434\u043e\u043a \u043a\u0430\u0440\u0442 \u0432 \u0441\u043f\u0438\u0441\u043a\u0435:"

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 57
    :cond_65
    if-eqz v3, :cond_6c

    const/16 v0, 0x8

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 58
    :cond_6c
    instance-of v0, v4, Landroid/widget/TextView;

    if-eqz v0, :cond_80

    .line 59
    move-object v0, v4

    check-cast v0, Landroid/widget/TextView;

    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    new-instance v0, Lorg/suchacharmthing/rides/SortDialog$0;

    invoke-direct {v0, v6}, Lorg/suchacharmthing/rides/SortDialog$0;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v4, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    :cond_80
    const/4 v9, 0x0

    if-eqz v5, :cond_a1

    .line 63
    invoke-virtual {v5, v9}, Landroid/view/View;->setVisibility(I)V

    .line 64
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x42600000    # 56.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    .line 65
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    sget-object v3, Lorg/suchacharmthing/rides/SortDialog;->VALUES:[Ljava/lang/String;

    array-length v3, v3

    mul-int/2addr v0, v3

    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 66
    invoke-virtual {v5}, Landroid/view/View;->requestLayout()V

    .line 68
    :cond_a1
    if-nez v8, :cond_a4

    return-void

    .line 69
    :cond_a4
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v10

    .line 70
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 71
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 70
    const-string v3, "sort_row"

    const-string v4, "layout"

    invoke-virtual {v0, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    .line 72
    if-nez v11, :cond_bb

    return-void

    .line 73
    :cond_bb
    const-string v0, "colorPrimary"

    const v2, -0xd182ce

    invoke-static {v1, v0, v2}, Lorg/suchacharmthing/rides/ThemeManager;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v12

    .line 74
    const-string v0, "colorOnSurface"

    const v2, -0xe5e3e7

    invoke-static {v1, v0, v2}, Lorg/suchacharmthing/rides/ThemeManager;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v13

    .line 75
    move v14, v9

    :goto_ce
    sget-object v0, Lorg/suchacharmthing/rides/SortDialog;->VALUES:[Ljava/lang/String;

    array-length v0, v0

    if-ge v14, v0, :cond_125

    .line 76
    sget-object v0, Lorg/suchacharmthing/rides/SortDialog;->VALUES:[Ljava/lang/String;

    aget-object v2, v0, v14

    .line 77
    sget-object v0, Lorg/suchacharmthing/rides/SortDialog;->LABELS:[Ljava/lang/String;

    aget-object v4, v0, v14

    .line 78
    invoke-virtual {v10, v11, v8, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v15

    .line 79
    instance-of v0, v15, Landroid/widget/TextView;

    if-eqz v0, :cond_111

    .line 80
    move-object v0, v15

    check-cast v0, Landroid/widget/TextView;

    .line 81
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f4

    const-string v5, "\u2713  "

    goto :goto_f6

    :cond_f4
    const-string v5, "     "

    :goto_f6
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10d

    move v3, v12

    goto :goto_10e

    :cond_10d
    move v3, v13

    :goto_10e
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 84
    :cond_111
    new-instance v0, Lorg/suchacharmthing/rides/SortDialog$1;

    move-object/from16 v3, p1

    move-object/from16 v5, p2

    invoke-direct/range {v0 .. v6}, Lorg/suchacharmthing/rides/SortDialog$1;-><init>(Landroid/content/Context;Ljava/lang/String;Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/Runnable;Landroid/app/Dialog;)V

    invoke-virtual {v15, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    invoke-virtual {v8, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p0

    goto :goto_ce

    .line 92
    :cond_125
    invoke-virtual {v6}, Landroid/app/Dialog;->show()V

    .line 93
    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/Runnable;)V
    .registers 3

    .line 29
    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lorg/suchacharmthing/rides/SortDialog;->show(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Runnable;)V

    .line 30
    return-void
.end method

.method public static show(Landroidx/preference/Preference;)V
    .registers 3

    .line 33
    invoke-static {p0}, Lorg/suchacharmthing/rides/SortDialog;->context(Landroidx/preference/Preference;)Landroid/content/Context;

    move-result-object v0

    .line 34
    if-eqz v0, :cond_a

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lorg/suchacharmthing/rides/SortDialog;->show(Landroid/content/Context;Landroidx/preference/Preference;Ljava/lang/Runnable;)V

    .line 35
    :cond_a
    return-void
.end method

.method public static updateSummary(Landroidx/preference/Preference;)V
    .registers 2

    .line 96
    invoke-static {p0}, Lorg/suchacharmthing/rides/SortDialog;->context(Landroidx/preference/Preference;)Landroid/content/Context;

    move-result-object v0

    .line 97
    if-nez v0, :cond_7

    return-void

    .line 98
    :cond_7
    invoke-static {v0}, Lorg/suchacharmthing/rides/SortDialog;->labelFor(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/suchacharmthing/rides/SortDialog;->updateSummary(Landroidx/preference/Preference;Ljava/lang/String;)V

    .line 99
    return-void
.end method

.method private static updateSummary(Landroidx/preference/Preference;Ljava/lang/String;)V
    .registers 8

    .line 103
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "v"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 104
    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    .line 106
    goto :goto_1b

    .line 105
    :catchall_1a
    move-exception p0

    .line 107
    :goto_1b
    return-void
.end method
