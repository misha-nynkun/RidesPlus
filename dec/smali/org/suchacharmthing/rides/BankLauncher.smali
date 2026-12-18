.class public final Lorg/suchacharmthing/rides/BankLauncher;
.super Ljava/lang/Object;
.source "BankLauncher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/suchacharmthing/rides/BankLauncher$BankApp;
    }
.end annotation


# static fields
.field private static final KNOWN_PACKAGES:[Ljava/lang/String;

.field private static final LABEL_MARKERS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 23

    .line 30
    const-string v15, "ru.ozon.fintech"

    const-string v16, "com.yandex.bank"

    const-string v1, "com.idamob.tinkoff.android"

    const-string v2, "ru.alfabank.mobile.android"

    const-string v3, "ru.sberbankmobile"

    const-string v4, "ru.vtb24.mobilebanking.android"

    const-string v5, "ru.gazprombank.android.mobilebank"

    const-string v6, "ru.raiffeisennews"

    const-string v7, "ru.rosbank.android"

    const-string v8, "ru.sovcombank.mobilebank"

    const-string v9, "ru.openbank.mobile"

    const-string v10, "ru.mts.bank"

    const-string v11, "ru.psbank.mobilebank"

    const-string v12, "ru.uralsib.mobilebank"

    const-string v13, "ru.akbars.mobilebank"

    const-string v14, "ru.homecredit.mobilebank"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/suchacharmthing/rides/BankLauncher;->KNOWN_PACKAGES:[Ljava/lang/String;

    .line 49
    const-string v21, "ozon bank"

    const-string v22, "\u044f\u043d\u0434\u0435\u043a\u0441 \u0431\u0430\u043d\u043a"

    const-string v1, "\u0431\u0430\u043d\u043a"

    const-string v2, "bank"

    const-string v3, "\u0441\u0431\u0435\u0440"

    const-string v4, "\u0442\u0438\u043d\u044c\u043a\u043e\u0444\u0444"

    const-string v5, "tinkoff"

    const-string v6, "\u0430\u043b\u044c\u0444\u0430"

    const-string v7, "alfa"

    const-string v8, "\u0432\u0442\u0431"

    const-string v9, "vtb"

    const-string v10, "\u0433\u0430\u0437\u043f\u0440\u043e\u043c\u0431\u0430\u043d\u043a"

    const-string v11, "raiffeisen"

    const-string v12, "\u0440\u0430\u0439\u0444"

    const-string v13, "\u0440\u043e\u0441\u0431\u0430\u043d\u043a"

    const-string v14, "\u0441\u043e\u0432\u043a\u043e\u043c"

    const-string v15, "\u043e\u0442\u043a\u0440\u044b\u0442\u0438\u0435"

    const-string v16, "\u043c\u0442\u0441 \u0431\u0430\u043d\u043a"

    const-string v17, "\u043f\u0441\u0431"

    const-string v18, "\u0443\u0440\u0430\u043b\u0441\u0438\u0431"

    const-string v19, "\u0430\u043a \u0431\u0430\u0440\u0441"

    const-string v20, "\u0445\u043e\u0443\u043c \u043a\u0440\u0435\u0434\u0438\u0442"

    filled-new-array/range {v1 .. v22}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/suchacharmthing/rides/BankLauncher;->LABEL_MARKERS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bindInfoTab(Landroid/view/View;)V
    .registers 5

    .line 60
    if-nez p0, :cond_3

    return-void

    .line 61
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 62
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 61
    const-string v2, "btnTopUpBank"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 63
    if-nez v0, :cond_1a

    return-void

    .line 64
    :cond_1a
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 65
    if-nez p0, :cond_21

    return-void

    .line 66
    :cond_21
    invoke-static {}, Lorg/suchacharmthing/rides/BankLauncher;->currentCard()Lorg/suchacharmthing/rides/CardTimer;

    move-result-object v0

    .line 67
    if-eqz v0, :cond_3f

    iget-object v1, v0, Lorg/suchacharmthing/rides/CardTimer;->number:Ljava/lang/String;

    if-eqz v1, :cond_3f

    iget-object v1, v0, Lorg/suchacharmthing/rides/CardTimer;->number:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa

    if-ge v1, v2, :cond_36

    goto :goto_3f

    .line 72
    :cond_36
    new-instance v1, Lorg/suchacharmthing/rides/BankLauncher$2;

    invoke-direct {v1, v0}, Lorg/suchacharmthing/rides/BankLauncher$2;-><init>(Lorg/suchacharmthing/rides/CardTimer;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    return-void

    .line 68
    :cond_3f
    :goto_3f
    new-instance v0, Lorg/suchacharmthing/rides/BankLauncher$0;

    invoke-direct {v0}, Lorg/suchacharmthing/rides/BankLauncher$0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    return-void
.end method

.method private static chooser(Landroid/content/Context;)V
    .registers 11

    .line 107
    invoke-static {p0}, Lorg/suchacharmthing/rides/BankLauncher;->installedBanks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 108
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lorg/suchacharmthing/rides/BankLauncher;->dialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v1

    .line 109
    if-nez v1, :cond_c

    return-void

    .line 110
    :cond_c
    const-string v2, "dialogMessage"

    invoke-static {p0, v2}, Lorg/suchacharmthing/rides/BankLauncher;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 111
    const-string v3, "dialogList"

    invoke-static {p0, v3}, Lorg/suchacharmthing/rides/BankLauncher;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 112
    const-string v4, "dialogListScroll"

    invoke-static {p0, v4}, Lorg/suchacharmthing/rides/BankLauncher;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 113
    const-string v5, "dialogPositive"

    invoke-static {p0, v5}, Lorg/suchacharmthing/rides/BankLauncher;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 114
    const-string v6, "dialogNegative"

    invoke-static {p0, v6}, Lorg/suchacharmthing/rides/BankLauncher;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 115
    new-instance v7, Lorg/suchacharmthing/rides/BankLauncher$3;

    invoke-direct {v7, v1}, Lorg/suchacharmthing/rides/BankLauncher$3;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v7

    const/16 v8, 0x8

    const-string v9, "dialogTitle"

    if-eqz v7, :cond_74

    .line 117
    invoke-static {p0, v9}, Lorg/suchacharmthing/rides/BankLauncher;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    const-string v0, "\u0411\u0430\u043d\u043a \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    const-string p0, "\u041d\u043e\u043c\u0435\u0440 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0431\u0430\u043d\u043a\u0430 \u0432\u0440\u0443\u0447\u043d\u0443\u044e \u0438 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043d\u043e\u043c\u0435\u0440 \u043a\u0430\u0440\u0442\u044b \u0432 \u043f\u043e\u043b\u0435 \u043f\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u044f."

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 120
    check-cast v6, Landroid/widget/TextView;

    const-string p0, "\u041e\u041a"

    invoke-virtual {v6, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_ff

    .line 123
    :cond_74
    invoke-static {p0, v9}, Lorg/suchacharmthing/rides/BankLauncher;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const-string v7, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u0431\u0430\u043d\u043a"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    const-string v6, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435, \u0432 \u043a\u043e\u0442\u043e\u0440\u043e\u043c \u0445\u043e\u0442\u0438\u0442\u0435 \u043f\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u044c \u043a\u0430\u0440\u0442\u0443:"

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    .line 126
    const/4 v2, 0x0

    if-eqz v4, :cond_bf

    .line 127
    invoke-virtual {v4, v2}, Landroid/view/View;->setVisibility(I)V

    .line 128
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v6, 0x43960000    # 300.0f

    mul-float/2addr v5, v6

    float-to-int v5, v5

    .line 129
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x42600000    # 56.0f

    mul-float/2addr v6, v7

    float-to-int v6, v6

    .line 130
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    mul-int/2addr v6, v8

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    iput v5, v7, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 131
    invoke-virtual {v4}, Landroid/view/View;->requestLayout()V

    .line 133
    :cond_bf
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    .line 134
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    .line 135
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 134
    const-string v7, "bank_row"

    const-string v8, "layout"

    invoke-virtual {v5, v7, v8, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 136
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/suchacharmthing/rides/BankLauncher$BankApp;

    .line 137
    invoke-virtual {v4, v5, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    .line 138
    instance-of v8, v7, Landroid/widget/TextView;

    if-eqz v8, :cond_f3

    move-object v8, v7

    check-cast v8, Landroid/widget/TextView;

    iget-object v9, v6, Lorg/suchacharmthing/rides/BankLauncher$BankApp;->label:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    :cond_f3
    new-instance v8, Lorg/suchacharmthing/rides/BankLauncher$4;

    invoke-direct {v8, v1, p0, v6}, Lorg/suchacharmthing/rides/BankLauncher$4;-><init>(Landroid/app/Dialog;Landroid/content/Context;Lorg/suchacharmthing/rides/BankLauncher$BankApp;)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 144
    goto :goto_d7

    .line 146
    :cond_ff
    :goto_ff
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 147
    return-void
.end method

.method private static confirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 86
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lorg/suchacharmthing/rides/BankLauncher;->dialog(Landroid/content/Context;Z)Landroid/app/Dialog;

    move-result-object v0

    .line 87
    if-nez v0, :cond_8

    return-void

    .line 88
    :cond_8
    if-eqz p2, :cond_10

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_12

    :cond_10
    const-string p2, "\u041f\u043e\u0434\u043e\u0440\u043e\u0436\u043d\u0438\u043a"

    .line 89
    :cond_12
    const-string v1, "dialogTitle"

    invoke-static {p0, v1}, Lorg/suchacharmthing/rides/BankLauncher;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041f\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u044c \u00ab"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, "\u00bb"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 90
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    const-string p2, "dialogMessage"

    invoke-static {p0, p2}, Lorg/suchacharmthing/rides/BankLauncher;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041d\u043e\u043c\u0435\u0440 \u043a\u0430\u0440\u0442\u044b:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 92
    invoke-static {p1}, Lorg/suchacharmthing/rides/BankLauncher;->pretty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0435\u043c \u043d\u043e\u043c\u0435\u0440, \u0437\u0430\u0442\u0435\u043c \u043e\u0442\u043a\u0440\u043e\u0435\u043c \u0431\u0430\u043d\u043a. \u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043d\u043e\u043c\u0435\u0440 \u0432 \u043f\u043e\u043b\u0435 \u043f\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u044f."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    const-string p2, "dialogPositive"

    invoke-static {p0, p2}, Lorg/suchacharmthing/rides/BankLauncher;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 96
    const-string v2, "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0438 \u043e\u0442\u043a\u0440\u044b\u0442\u044c"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    const-string v1, "dialogNegative"

    invoke-static {p0, v1}, Lorg/suchacharmthing/rides/BankLauncher;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lorg/suchacharmthing/rides/BankLauncher$5;

    invoke-direct {v2, v0}, Lorg/suchacharmthing/rides/BankLauncher$5;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    invoke-static {p0, p2}, Lorg/suchacharmthing/rides/BankLauncher;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v1, Lorg/suchacharmthing/rides/BankLauncher$6;

    invoke-direct {v1, v0, p0, p1}, Lorg/suchacharmthing/rides/BankLauncher$6;-><init>(Landroid/app/Dialog;Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 104
    return-void
.end method

.method private static copy(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 188
    :try_start_0
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 189
    if-eqz v0, :cond_1d

    .line 190
    const-string v1, "\u041f\u043e\u0434\u043e\u0440\u043e\u0436\u043d\u0438\u043a"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 191
    const-string p1, "\u041d\u043e\u043c\u0435\u0440 \u043a\u0430\u0440\u0442\u044b \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_1d
    .catchall {:try_start_0 .. :try_end_1d} :catchall_1e

    .line 194
    :cond_1d
    goto :goto_1f

    .line 193
    :catchall_1e
    move-exception p0

    .line 195
    :goto_1f
    return-void
.end method

.method private static currentCard()Lorg/suchacharmthing/rides/CardTimer;
    .registers 3

    .line 77
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "e1.r"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 78
    const-string v2, "U"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 79
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/suchacharmthing/rides/CardTimer;->from(Ljava/lang/Object;)Lorg/suchacharmthing/rides/CardTimer;

    move-result-object v0
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_16

    return-object v0

    .line 80
    :catchall_16
    move-exception v1

    .line 81
    return-object v0
.end method

.method private static dialog(Landroid/content/Context;Z)Landroid/app/Dialog;
    .registers 6

    .line 150
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 151
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 150
    const-string v2, "dialog_bank"

    const-string v3, "layout"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 152
    const/4 v1, 0x0

    if-nez v0, :cond_14

    return-object v1

    .line 153
    :cond_14
    new-instance v2, Landroid/app/Dialog;

    invoke-direct {v2, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 154
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 155
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 156
    invoke-virtual {v2, p1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 157
    invoke-virtual {v2, p1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 158
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_59

    .line 159
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 160
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p0, p0

    const p1, 0x3f6b851f    # 0.92f

    mul-float/2addr p0, p1

    float-to-int p0, p0

    .line 161
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, -0x2

    invoke-virtual {p1, p0, v0}, Landroid/view/Window;->setLayout(II)V

    .line 163
    :cond_59
    return-object v2
.end method

.method private static id(Landroid/content/Context;Ljava/lang/String;)I
    .registers 4

    .line 167
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static installedBanks(Landroid/content/Context;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/suchacharmthing/rides/BankLauncher$BankApp;",
            ">;"
        }
    .end annotation

    .line 198
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 199
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 200
    sget-object v2, Lorg/suchacharmthing/rides/BankLauncher;->KNOWN_PACKAGES:[Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 201
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 202
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 204
    :try_start_18
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.intent.action.MAIN"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v5, "android.intent.category.LAUNCHER"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 205
    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v4

    .line 206
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2e
    :goto_2e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_79

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    .line 207
    iget-object v6, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v6, :cond_3f

    goto :goto_2e

    .line 208
    :cond_3f
    iget-object v6, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 209
    if-eqz v6, :cond_2e

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2e

    invoke-interface {v3, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7
    :try_end_53
    .catchall {:try_start_18 .. :try_end_53} :catchall_7a

    if-eqz v7, :cond_56

    goto :goto_2e

    .line 212
    :cond_56
    :try_start_56
    invoke-virtual {v5, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_5e
    .catchall {:try_start_56 .. :try_end_5e} :catchall_5f

    .line 215
    goto :goto_61

    .line 213
    :catchall_5f
    move-exception v5

    .line 214
    move-object v5, v6

    .line 216
    :goto_61
    :try_start_61
    invoke-interface {v1, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6d

    invoke-static {v5}, Lorg/suchacharmthing/rides/BankLauncher;->looksLikeBank(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_78

    .line 217
    :cond_6d
    invoke-interface {v3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 218
    new-instance v7, Lorg/suchacharmthing/rides/BankLauncher$BankApp;

    invoke-direct {v7, v5, v6}, Lorg/suchacharmthing/rides/BankLauncher$BankApp;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_78
    .catchall {:try_start_61 .. :try_end_78} :catchall_7a

    .line 220
    :cond_78
    goto :goto_2e

    .line 222
    :cond_79
    goto :goto_7b

    .line 221
    :catchall_7a
    move-exception p0

    .line 223
    :goto_7b
    new-instance p0, Lorg/suchacharmthing/rides/BankLauncher$1;

    invoke-direct {p0}, Lorg/suchacharmthing/rides/BankLauncher$1;-><init>()V

    invoke-static {v2, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 229
    return-object v2
.end method

.method static synthetic lambda$bindInfoTab$0(Landroid/view/View;)V
    .registers 3

    .line 68
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "\u041d\u043e\u043c\u0435\u0440 \u043a\u0430\u0440\u0442\u044b \u043d\u0435 \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 69
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 68
    return-void
.end method

.method static synthetic lambda$bindInfoTab$1(Lorg/suchacharmthing/rides/CardTimer;Landroid/view/View;)V
    .registers 3

    .line 72
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lorg/suchacharmthing/rides/CardTimer;->number:Ljava/lang/String;

    iget-object p0, p0, Lorg/suchacharmthing/rides/CardTimer;->name:Ljava/lang/String;

    invoke-static {p1, v0, p0}, Lorg/suchacharmthing/rides/BankLauncher;->confirm(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$chooser$4(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 2

    .line 115
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$chooser$5(Landroid/app/Dialog;Landroid/content/Context;Lorg/suchacharmthing/rides/BankLauncher$BankApp;Landroid/view/View;)V
    .registers 4

    .line 140
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 141
    iget-object p0, p2, Lorg/suchacharmthing/rides/BankLauncher$BankApp;->packageName:Ljava/lang/String;

    invoke-static {p1, p0}, Lorg/suchacharmthing/rides/BankLauncher;->openBank(Landroid/content/Context;Ljava/lang/String;)V

    .line 142
    return-void
.end method

.method static synthetic lambda$confirm$2(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 2

    .line 97
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$confirm$3(Landroid/app/Dialog;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;)V
    .registers 4

    .line 99
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 100
    invoke-static {p1, p2}, Lorg/suchacharmthing/rides/BankLauncher;->copy(Landroid/content/Context;Ljava/lang/String;)V

    .line 101
    invoke-static {p1}, Lorg/suchacharmthing/rides/BankLauncher;->chooser(Landroid/content/Context;)V

    .line 102
    return-void
.end method

.method private static looksLikeBank(Ljava/lang/String;)Z
    .registers 6

    .line 233
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 234
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 235
    sget-object v1, Lorg/suchacharmthing/rides/BankLauncher;->LABEL_MARKERS:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_c
    if-ge v3, v2, :cond_1b

    aget-object v4, v1, v3

    .line 236
    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_18

    const/4 p0, 0x1

    return p0

    .line 235
    :cond_18
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 238
    :cond_1b
    return v0
.end method

.method private static openBank(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 172
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0431\u0430\u043d\u043a"

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 173
    if-nez p1, :cond_15

    .line 174
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 175
    return-void

    .line 177
    :cond_15
    instance-of v2, p0, Landroid/app/Activity;

    if-nez v2, :cond_1e

    .line 178
    const/high16 v2, 0x10000000

    invoke-virtual {p1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 180
    :cond_1e
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_22

    .line 183
    goto :goto_2a

    .line 181
    :catchall_22
    move-exception p1

    .line 182
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 184
    :goto_2a
    return-void
.end method

.method private static pretty(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 242
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 243
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 244
    const/4 v1, 0x0

    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_26

    .line 245
    if-lez v1, :cond_1c

    rem-int/lit8 v2, v1, 0x4

    if-nez v2, :cond_1c

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 246
    :cond_1c
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 244
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 248
    :cond_26
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
