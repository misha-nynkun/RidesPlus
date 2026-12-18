.class public final Lorg/suchacharmthing/rides/Settings2Activity;
.super Le/j;
.source "Settings2Activity.java"


# instance fields
.field private container:Landroid/widget/LinearLayout;

.field private prefs:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Le/j;-><init>()V

    return-void
.end method

.method private addBackgroundSwitch()V
    .registers 5

    .line 112
    iget-object v0, p0, Lorg/suchacharmthing/rides/Settings2Activity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "background"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 113
    const-string v1, "settings_switch_row"

    invoke-direct {p0, v1}, Lorg/suchacharmthing/rides/Settings2Activity;->inflate(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 114
    if-nez v1, :cond_12

    return-void

    .line 115
    :cond_12
    const-string v2, "ic_nfc"

    invoke-direct {p0, v2}, Lorg/suchacharmthing/rides/Settings2Activity;->icon(Ljava/lang/String;)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lorg/suchacharmthing/rides/Settings2Activity;->setIcon(Landroid/view/View;I)V

    .line 116
    const-string v2, "settingsRowTitle"

    const-string v3, "\u0424\u043e\u043d\u043e\u0432\u043e\u0435 \u0447\u0442\u0435\u043d\u0438\u0435"

    invoke-direct {p0, v1, v2, v3}, Lorg/suchacharmthing/rides/Settings2Activity;->setText(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    const-string v2, "settingsRowSummary"

    invoke-direct {p0, v1, v2}, Lorg/suchacharmthing/rides/Settings2Activity;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 118
    if-eqz v0, :cond_2d

    const-string v3, "background_summary_on"

    goto :goto_2f

    :cond_2d
    const-string v3, "background_summary_off"

    :goto_2f
    invoke-direct {p0, v3}, Lorg/suchacharmthing/rides/Settings2Activity;->string(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    const-string v3, "settingsRowSwitch"

    invoke-direct {p0, v1, v3}, Lorg/suchacharmthing/rides/Settings2Activity;->compound(Landroid/view/View;Ljava/lang/String;)Landroid/widget/CompoundButton;

    move-result-object v3

    .line 120
    if-eqz v3, :cond_49

    .line 121
    invoke-virtual {v3, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 122
    new-instance v0, Lorg/suchacharmthing/rides/Settings2Activity$0;

    invoke-direct {v0, p0, v2}, Lorg/suchacharmthing/rides/Settings2Activity$0;-><init>(Lorg/suchacharmthing/rides/Settings2Activity;Landroid/widget/TextView;)V

    invoke-virtual {v3, v0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 133
    :cond_49
    iget-object v0, p0, Lorg/suchacharmthing/rides/Settings2Activity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    return-void
.end method

.method private addFooter(Ljava/lang/String;)V
    .registers 6

    .line 170
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 171
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    const/high16 p1, 0x41300000    # 11.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 173
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 174
    const-string p1, "colorOnSurfaceVariant"

    const v1, -0xbcb7c1

    invoke-static {p0, p1, v1}, Lorg/suchacharmthing/rides/ThemeManager;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 175
    const/16 p1, 0x8

    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/Settings2Activity;->dp(I)I

    move-result v1

    const/16 v2, 0x18

    invoke-direct {p0, v2}, Lorg/suchacharmthing/rides/Settings2Activity;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/Settings2Activity;->dp(I)I

    move-result p1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 176
    iget-object p1, p0, Lorg/suchacharmthing/rides/Settings2Activity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 177
    return-void
.end method

.method private addPromoRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 8

    .line 156
    const-string v0, "settings_promo_row"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->inflate(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 157
    if-nez v0, :cond_9

    return-void

    .line 158
    :cond_9
    const-string v1, "settingsRowEmoji"

    invoke-direct {p0, v1}, Lorg/suchacharmthing/rides/Settings2Activity;->id(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 159
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_1c

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    :cond_1c
    const-string p1, "settingsRowTitle"

    invoke-direct {p0, v0, p1, p2}, Lorg/suchacharmthing/rides/Settings2Activity;->setText(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    const-string p1, "settingsRowSummary"

    invoke-direct {p0, v0, p1, p3}, Lorg/suchacharmthing/rides/Settings2Activity;->setText(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    new-instance p1, Lorg/suchacharmthing/rides/Settings2Activity$9;

    invoke-direct {p1, p4}, Lorg/suchacharmthing/rides/Settings2Activity$9;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    invoke-static {v0}, Lorg/suchacharmthing/rides/UiMotion;->press(Landroid/view/View;)V

    .line 166
    iget-object p1, p0, Lorg/suchacharmthing/rides/Settings2Activity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    return-void
.end method

.method private addReminderSwitch()V
    .registers 5

    .line 137
    iget-object v0, p0, Lorg/suchacharmthing/rides/Settings2Activity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "autoNotification"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 138
    const-string v1, "settings_switch_row"

    invoke-direct {p0, v1}, Lorg/suchacharmthing/rides/Settings2Activity;->inflate(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 139
    if-nez v1, :cond_12

    return-void

    .line 140
    :cond_12
    const-string v2, "ic_notification"

    invoke-direct {p0, v2}, Lorg/suchacharmthing/rides/Settings2Activity;->icon(Ljava/lang/String;)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lorg/suchacharmthing/rides/Settings2Activity;->setIcon(Landroid/view/View;I)V

    .line 141
    const-string v2, "settingsRowTitle"

    const-string v3, "\u041d\u0430\u043f\u043e\u043c\u0438\u043d\u0430\u043d\u0438\u0435"

    invoke-direct {p0, v1, v2, v3}, Lorg/suchacharmthing/rides/Settings2Activity;->setText(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    const-string v2, "settingsRowSummary"

    invoke-direct {p0, v1, v2}, Lorg/suchacharmthing/rides/Settings2Activity;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 143
    if-eqz v0, :cond_2d

    const-string v3, "notification_summary_on"

    goto :goto_2f

    :cond_2d
    const-string v3, "notification_summary_off"

    :goto_2f
    invoke-direct {p0, v3}, Lorg/suchacharmthing/rides/Settings2Activity;->string(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    const-string v3, "settingsRowSwitch"

    invoke-direct {p0, v1, v3}, Lorg/suchacharmthing/rides/Settings2Activity;->compound(Landroid/view/View;Ljava/lang/String;)Landroid/widget/CompoundButton;

    move-result-object v3

    .line 145
    if-eqz v3, :cond_49

    .line 146
    invoke-virtual {v3, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 147
    new-instance v0, Lorg/suchacharmthing/rides/Settings2Activity$7;

    invoke-direct {v0, p0, v2}, Lorg/suchacharmthing/rides/Settings2Activity$7;-><init>(Lorg/suchacharmthing/rides/Settings2Activity;Landroid/widget/TextView;)V

    invoke-virtual {v3, v0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 152
    :cond_49
    iget-object v0, p0, Lorg/suchacharmthing/rides/Settings2Activity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    return-void
.end method

.method private addRow(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;
    .registers 6

    .line 86
    const-string v0, "settings_item_row"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->inflate(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 87
    if-nez v0, :cond_e

    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    return-object p1

    .line 88
    :cond_e
    invoke-direct {p0, v0, p1}, Lorg/suchacharmthing/rides/Settings2Activity;->setIcon(Landroid/view/View;I)V

    .line 89
    const-string p1, "settingsRowTitle"

    invoke-direct {p0, v0, p1, p2}, Lorg/suchacharmthing/rides/Settings2Activity;->setText(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    const-string p1, "settingsRowSummary"

    invoke-direct {p0, v0, p1, p3}, Lorg/suchacharmthing/rides/Settings2Activity;->setText(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    invoke-direct {p0, v0, p4}, Lorg/suchacharmthing/rides/Settings2Activity;->bindRowAction(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 92
    iget-object p2, p0, Lorg/suchacharmthing/rides/Settings2Activity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/Settings2Activity;->id(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 94
    instance-of p2, p1, Landroid/widget/TextView;

    if-eqz p2, :cond_32

    check-cast p1, Landroid/widget/TextView;

    goto :goto_37

    :cond_32
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    :goto_37
    return-object p1
.end method

.method private addSection(Ljava/lang/String;)V
    .registers 6

    .line 76
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 77
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 79
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 80
    const-string p1, "colorPrimary"

    const v1, -0xd182ce

    invoke-static {p0, p1, v1}, Lorg/suchacharmthing/rides/ThemeManager;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 81
    const/16 p1, 0x8

    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/Settings2Activity;->dp(I)I

    move-result v1

    const/16 v2, 0x12

    invoke-direct {p0, v2}, Lorg/suchacharmthing/rides/Settings2Activity;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/Settings2Activity;->dp(I)I

    move-result p1

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lorg/suchacharmthing/rides/Settings2Activity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 82
    iget-object p1, p0, Lorg/suchacharmthing/rides/Settings2Activity;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    return-void
.end method

.method private bindRowAction(Landroid/view/View;Ljava/lang/Runnable;)V
    .registers 4

    .line 98
    const-string v0, "settingsRowChevron"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 99
    if-nez p2, :cond_25

    .line 100
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setClickable(Z)V

    .line 102
    invoke-virtual {p1, p2}, Landroid/view/View;->setFocusable(Z)V

    .line 103
    const p2, 0x3f3851ec    # 0.72f

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 104
    if-eqz v0, :cond_24

    const/16 p1, 0x8

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 105
    :cond_24
    return-void

    .line 107
    :cond_25
    new-instance v0, Lorg/suchacharmthing/rides/Settings2Activity$10;

    invoke-direct {v0, p2}, Lorg/suchacharmthing/rides/Settings2Activity$10;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    invoke-static {p1}, Lorg/suchacharmthing/rides/UiMotion;->press(Landroid/view/View;)V

    .line 109
    return-void
.end method

.method private build()V
    .registers 6

    .line 44
    const-string v0, "\u041f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->addSection(Ljava/lang/String;)V

    .line 45
    const-string v0, "ic_palette"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->icon(Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lorg/suchacharmthing/rides/Settings2Activity$1;

    invoke-direct {v1, p0}, Lorg/suchacharmthing/rides/Settings2Activity$1;-><init>(Lorg/suchacharmthing/rides/Settings2Activity;)V

    const-string v2, "\u0412\u043d\u0435\u0448\u043d\u0438\u0439 \u0432\u0438\u0434"

    const-string v3, "AMOLED, \u0442\u0435\u043c\u0430, \u0430\u043a\u0446\u0435\u043d\u0442, \u043c\u0430\u0441\u0448\u0442\u0430\u0431 \u0438 \u0442\u0435\u043a\u0441\u0442"

    invoke-direct {p0, v0, v2, v3, v1}, Lorg/suchacharmthing/rides/Settings2Activity;->addRow(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 48
    const/4 v0, 0x1

    new-array v0, v0, [Landroid/widget/TextView;

    .line 49
    const-string v1, "ic_sort"

    invoke-direct {p0, v1}, Lorg/suchacharmthing/rides/Settings2Activity;->icon(Ljava/lang/String;)I

    move-result v1

    .line 50
    invoke-static {p0}, Lorg/suchacharmthing/rides/SortDialog;->labelFor(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lorg/suchacharmthing/rides/Settings2Activity$2;

    invoke-direct {v3, p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity$2;-><init>(Lorg/suchacharmthing/rides/Settings2Activity;[Landroid/widget/TextView;)V

    .line 49
    const-string v4, "\u0421\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u043a\u0430 \u043a\u0430\u0440\u0442"

    invoke-direct {p0, v1, v4, v2, v3}, Lorg/suchacharmthing/rides/Settings2Activity;->addRow(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 54
    const-string v0, "\u0411\u0421\u041a"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->addSection(Ljava/lang/String;)V

    .line 55
    invoke-direct {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->addReminderSwitch()V

    .line 57
    const-string v0, "\u041e \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->addSection(Ljava/lang/String;)V

    .line 58
    const-string v0, "ic_info_outline_24dp"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->icon(Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lorg/suchacharmthing/rides/Settings2Activity$3;

    invoke-direct {v1, p0}, Lorg/suchacharmthing/rides/Settings2Activity$3;-><init>(Lorg/suchacharmthing/rides/Settings2Activity;)V

    const-string v2, "\u0418\u043d\u0444\u043e\u0440\u043c\u0430\u0446\u0438\u044f"

    const-string v3, "\u0422\u0430\u0440\u0438\u0444\u044b, \u0441\u0443\u0442\u043e\u0447\u043d\u044b\u0435 \u0431\u0438\u043b\u0435\u0442\u044b, \u044d\u043b\u0435\u043a\u0442\u0440\u0438\u0447\u043a\u0438 \u0438 \u043b\u0438\u043c\u0438\u0442\u044b"

    invoke-direct {p0, v0, v2, v3, v1}, Lorg/suchacharmthing/rides/Settings2Activity;->addRow(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 62
    const-string v0, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0430"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->addSection(Ljava/lang/String;)V

    .line 63
    const-string v0, "ic_telegram"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->icon(Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lorg/suchacharmthing/rides/Settings2Activity$4;

    invoke-direct {v1, p0}, Lorg/suchacharmthing/rides/Settings2Activity$4;-><init>(Lorg/suchacharmthing/rides/Settings2Activity;)V

    const-string v2, "Telegram-\u043a\u0430\u043d\u0430\u043b"

    const-string v3, "@Rides_SPB \u00b7 \u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0438 \u043d\u043e\u0432\u043e\u0441\u0442\u0438"

    invoke-direct {p0, v0, v2, v3, v1}, Lorg/suchacharmthing/rides/Settings2Activity;->addRow(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 66
    const-string v0, "ic_rating"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->icon(Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lorg/suchacharmthing/rides/Settings2Activity$5;

    invoke-direct {v1, p0}, Lorg/suchacharmthing/rides/Settings2Activity$5;-><init>(Lorg/suchacharmthing/rides/Settings2Activity;)V

    const-string v2, "\u0422\u0435\u043c\u0430 \u043d\u0430 4PDA"

    const-string v3, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u043e\u0431\u0441\u0443\u0436\u0434\u0435\u043d\u0438\u0435 \u043d\u0430 4PDA"

    invoke-direct {p0, v0, v2, v3, v1}, Lorg/suchacharmthing/rides/Settings2Activity;->addRow(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/TextView;

    .line 68
    new-instance v0, Lorg/suchacharmthing/rides/Settings2Activity$6;

    invoke-direct {v0, p0}, Lorg/suchacharmthing/rides/Settings2Activity$6;-><init>(Lorg/suchacharmthing/rides/Settings2Activity;)V

    const-string v1, "\ud83e\udd90"

    const-string v2, "Invisible Shrimp"

    const-string v3, "\u0412\u0430\u0448 \u043b\u0438\u0447\u043d\u044b\u0439 \u0441\u0435\u0440\u0432\u0438\u0441 \u0446\u0438\u0444\u0440\u043e\u0432\u043e\u0439 \u043f\u0440\u0438\u0432\u0430\u0442\u043d\u043e\u0441\u0442\u0438. \u0417\u0430\u0449\u0438\u0442\u0438\u0442\u0435 \u0432\u0430\u0448\u0435 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442-\u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 \u0432 \u043e\u0431\u0449\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b\u0445 \u0442\u043e\u0447\u043a\u0430\u0445 \u0434\u043e\u0441\u0442\u0443\u043f\u0430!"

    invoke-direct {p0, v1, v2, v3, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->addPromoRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Rides + "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->versionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (2026)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->addFooter(Ljava/lang/String;)V

    .line 72
    invoke-static {p0}, Lorg/suchacharmthing/rides/UiMotion;->enterScreen(Landroid/app/Activity;)V

    .line 73
    return-void
.end method

.method private compound(Landroid/view/View;Ljava/lang/String;)Landroid/widget/CompoundButton;
    .registers 3

    .line 213
    invoke-direct {p0, p2}, Lorg/suchacharmthing/rides/Settings2Activity;->id(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 214
    instance-of p2, p1, Landroid/widget/CompoundButton;

    if-eqz p2, :cond_f

    check-cast p1, Landroid/widget/CompoundButton;

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    return-object p1
.end method

.method private dp(I)I
    .registers 3

    .line 243
    int-to-float p1, p1

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private icon(Ljava/lang/String;)I
    .registers 5

    .line 218
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private id(Ljava/lang/String;)I
    .registers 5

    .line 226
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private inflate(Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 192
    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/Settings2Activity;->layout(Ljava/lang/String;)I

    move-result p1

    .line 193
    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 194
    :cond_8
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lorg/suchacharmthing/rides/Settings2Activity;->container:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$addPromoRow$10(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 163
    if-eqz p0, :cond_5

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 164
    :cond_5
    return-void
.end method

.method static synthetic lambda$bindRowAction$7(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 107
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private layout(Ljava/lang/String;)I
    .registers 5

    .line 222
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "layout"

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private setBackgroundComponent(Z)V
    .registers 5

    .line 181
    :try_start_0
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "org.suchacharmthing.rides.BackgroundReadingActivity"

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 183
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 184
    const/4 v2, 0x1

    if-eqz p1, :cond_10

    move p1, v2

    goto :goto_11

    .line 185
    :cond_10
    const/4 p1, 0x2

    :goto_11
    nop

    .line 183
    invoke-virtual {v1, v0, p1, v2}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    .line 188
    goto :goto_17

    .line 187
    :catchall_16
    move-exception p1

    .line 189
    :goto_17
    return-void
.end method

.method private setIcon(Landroid/view/View;I)V
    .registers 4

    .line 198
    const-string v0, "settingsRowIcon"

    invoke-direct {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->id(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 199
    instance-of v0, p1, Landroid/widget/ImageView;

    if-eqz v0, :cond_15

    if-eqz p2, :cond_15

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 200
    :cond_15
    return-void
.end method

.method private setText(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 203
    invoke-direct {p0, p1, p2}, Lorg/suchacharmthing/rides/Settings2Activity;->text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    .line 204
    if-eqz p1, :cond_9

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    :cond_9
    return-void
.end method

.method private string(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 230
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 231
    if-nez p1, :cond_13

    const-string p1, ""

    goto :goto_17

    :cond_13
    invoke-virtual {p0, p1}, Lorg/suchacharmthing/rides/Settings2Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_17
    return-object p1
.end method

.method private text(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 3

    .line 208
    invoke-direct {p0, p2}, Lorg/suchacharmthing/rides/Settings2Activity;->id(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 209
    instance-of p2, p1, Landroid/widget/TextView;

    if-eqz p2, :cond_f

    check-cast p1, Landroid/widget/TextView;

    goto :goto_14

    :cond_f
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    :goto_14
    return-object p1
.end method

.method private versionName()Ljava/lang/String;
    .registers 4

    .line 236
    :try_start_0
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return-object v0

    .line 237
    :catchall_10
    move-exception v0

    .line 238
    const-string v0, "3.0.0"

    return-object v0
.end method


# virtual methods
.method synthetic lambda$addBackgroundSwitch$8$org-suchacharmthing-rides-Settings2Activity(Landroid/widget/TextView;Landroid/widget/CompoundButton;Z)V
    .registers 5

    .line 123
    iget-object p2, p0, Lorg/suchacharmthing/rides/Settings2Activity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "background"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 124
    if-eqz p3, :cond_14

    const-string p2, "background_summary_on"

    goto :goto_16

    :cond_14
    const-string p2, "background_summary_off"

    :goto_16
    invoke-direct {p0, p2}, Lorg/suchacharmthing/rides/Settings2Activity;->string(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 125
    invoke-direct {p0, p3}, Lorg/suchacharmthing/rides/Settings2Activity;->setBackgroundComponent(Z)V

    .line 126
    if-eqz p3, :cond_2c

    .line 127
    const-string p1, "OK"

    const/4 p2, 0x0

    const-string p3, "\u0424\u043e\u043d\u043e\u0432\u043e\u0435 \u0447\u0442\u0435\u043d\u0438\u0435"

    const-string v0, "\u0410\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u044f \u0444\u043e\u043d\u043e\u0432\u043e\u0433\u043e \u0447\u0442\u0435\u043d\u0438\u044f \u043c\u043e\u0436\u0435\u0442 \u043f\u0440\u043e\u0438\u0441\u0445\u043e\u0434\u0438\u0442\u044c \u0441 \u043d\u0435\u043a\u043e\u0442\u043e\u0440\u043e\u0439 \u0437\u0430\u0434\u0435\u0440\u0436\u043a\u043e\u0439."

    invoke-static {p0, p3, v0, p1, p2}, Lorg/suchacharmthing/rides/M3MessageDialog;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 131
    :cond_2c
    return-void
.end method

.method synthetic lambda$addReminderSwitch$9$org-suchacharmthing-rides-Settings2Activity(Landroid/widget/TextView;Landroid/widget/CompoundButton;Z)V
    .registers 5

    .line 148
    iget-object p2, p0, Lorg/suchacharmthing/rides/Settings2Activity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "autoNotification"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 149
    if-eqz p3, :cond_14

    const-string p2, "notification_summary_on"

    goto :goto_16

    :cond_14
    const-string p2, "notification_summary_off"

    :goto_16
    invoke-direct {p0, p2}, Lorg/suchacharmthing/rides/Settings2Activity;->string(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    return-void
.end method

.method synthetic lambda$build$0$org-suchacharmthing-rides-Settings2Activity()V
    .registers 3

    .line 47
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lorg/suchacharmthing/rides/AppearanceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$build$1$org-suchacharmthing-rides-Settings2Activity([Landroid/widget/TextView;)V
    .registers 3

    .line 52
    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-static {p0}, Lorg/suchacharmthing/rides/SortDialog;->labelFor(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$build$2$org-suchacharmthing-rides-Settings2Activity([Landroid/widget/TextView;)V
    .registers 3

    .line 51
    new-instance v0, Lorg/suchacharmthing/rides/Settings2Activity$8;

    invoke-direct {v0, p0, p1}, Lorg/suchacharmthing/rides/Settings2Activity$8;-><init>(Lorg/suchacharmthing/rides/Settings2Activity;[Landroid/widget/TextView;)V

    invoke-static {p0, v0}, Lorg/suchacharmthing/rides/SortDialog;->show(Landroid/content/Context;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$build$3$org-suchacharmthing-rides-Settings2Activity()V
    .registers 3

    .line 60
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lorg/suchacharmthing/rides/InfoActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lorg/suchacharmthing/rides/Settings2Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$build$4$org-suchacharmthing-rides-Settings2Activity()V
    .registers 1

    .line 65
    invoke-static {p0}, Lorg/suchacharmthing/rides/Links;->openChannel(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$build$5$org-suchacharmthing-rides-Settings2Activity()V
    .registers 1

    .line 67
    invoke-static {p0}, Lorg/suchacharmthing/rides/Links;->openFourpda(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$build$6$org-suchacharmthing-rides-Settings2Activity()V
    .registers 1

    .line 70
    invoke-static {p0}, Lorg/suchacharmthing/rides/Links;->openShrimp(Landroid/app/Activity;)V

    return-void
.end method

.method public onBackClick(Landroid/view/View;)V
    .registers 2

    .line 247
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->finish()V

    .line 248
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 26
    invoke-super {p0, p1}, Le/j;->onCreate(Landroid/os/Bundle;)V

    .line 27
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->apply(Landroid/app/Activity;)V

    .line 28
    const-string p1, "activity_settings2"

    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/Settings2Activity;->layout(Ljava/lang/String;)I

    move-result p1

    .line 29
    if-nez p1, :cond_12

    .line 30
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->finish()V

    .line 31
    return-void

    .line 33
    :cond_12
    invoke-virtual {p0, p1}, Lorg/suchacharmthing/rides/Settings2Activity;->setContentView(I)V

    .line 34
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lorg/suchacharmthing/rides/Settings2Activity;->prefs:Landroid/content/SharedPreferences;

    .line 35
    const-string p1, "settingsContainer"

    invoke-direct {p0, p1}, Lorg/suchacharmthing/rides/Settings2Activity;->id(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/suchacharmthing/rides/Settings2Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lorg/suchacharmthing/rides/Settings2Activity;->container:Landroid/widget/LinearLayout;

    .line 36
    iget-object p1, p0, Lorg/suchacharmthing/rides/Settings2Activity;->container:Landroid/widget/LinearLayout;

    if-nez p1, :cond_31

    .line 37
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->finish()V

    .line 38
    return-void

    .line 40
    :cond_31
    invoke-direct {p0}, Lorg/suchacharmthing/rides/Settings2Activity;->build()V

    .line 41
    return-void
.end method
