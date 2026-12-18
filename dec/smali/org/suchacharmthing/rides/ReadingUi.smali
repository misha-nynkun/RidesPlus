.class public final Lorg/suchacharmthing/rides/ReadingUi;
.super Ljava/lang/Object;
.source "ReadingUi.java"


# static fields
.field private static final HANDLER:Landroid/os/Handler;

.field private static final PENDING:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/app/Activity;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static final VERSIONS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/app/Activity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final WORKER:Ljava/util/concurrent/ExecutorService;

.field private static nextVersion:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 27
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lorg/suchacharmthing/rides/ReadingUi;->HANDLER:Landroid/os/Handler;

    .line 28
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lorg/suchacharmthing/rides/ReadingUi;->WORKER:Ljava/util/concurrent/ExecutorService;

    .line 29
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lorg/suchacharmthing/rides/ReadingUi;->PENDING:Ljava/util/Map;

    .line 30
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lorg/suchacharmthing/rides/ReadingUi;->VERSIONS:Ljava/util/Map;

    .line 31
    const/4 v0, 0x1

    sput v0, Lorg/suchacharmthing/rides/ReadingUi;->nextVersion:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static awaitTag(Landroid/app/Activity;)V
    .registers 4

    .line 67
    sget v0, Lorg/suchacharmthing/rides/ReadingUi;->nextVersion:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lorg/suchacharmthing/rides/ReadingUi;->nextVersion:I

    .line 68
    sget-object v1, Lorg/suchacharmthing/rides/ReadingUi;->VERSIONS:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    new-instance v1, Lorg/suchacharmthing/rides/ReadingUi$4;

    invoke-direct {v1, p0, v0}, Lorg/suchacharmthing/rides/ReadingUi$4;-><init>(Landroid/app/Activity;I)V

    invoke-static {p0, v1}, Lorg/suchacharmthing/rides/NfcCompat;->listenForTag(Landroid/app/Activity;Lorg/suchacharmthing/rides/NfcCompat$TagListener;)Z

    move-result v0

    .line 76
    if-nez v0, :cond_1f

    .line 77
    const-string v0, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u0435 NFC"

    invoke-static {p0, v0}, Lorg/suchacharmthing/rides/ReadingUi;->fail(Landroid/app/Activity;Ljava/lang/String;)V

    .line 79
    :cond_1f
    return-void
.end method

.method public static fail(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 4

    .line 191
    if-nez p0, :cond_3

    return-void

    .line 192
    :cond_3
    sget-object v0, Lorg/suchacharmthing/rides/ReadingUi;->HANDLER:Landroid/os/Handler;

    new-instance v1, Lorg/suchacharmthing/rides/ReadingUi$1;

    invoke-direct {v1, p0, p1}, Lorg/suchacharmthing/rides/ReadingUi$1;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 205
    return-void
.end method

.method private static forceBars(Landroid/app/Activity;Landroid/view/View;)V
    .registers 8

    .line 128
    nop

    .line 129
    const/4 v0, 0x0

    if-eqz p1, :cond_17

    :try_start_4
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v1, v1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v1, :cond_17

    .line 130
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p1

    goto :goto_18

    .line 132
    :cond_17
    move p1, v0

    :goto_18
    const v1, -0xeeebef

    if-nez p1, :cond_2e

    .line 133
    const-string p1, "colorSurface"

    .line 134
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->isNight(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_27

    move v2, v1

    goto :goto_2a

    :cond_27
    const v2, -0x3020a

    .line 133
    :goto_2a
    invoke-static {p0, p1, v2}, Lorg/suchacharmthing/rides/ThemeManager;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    .line 136
    :cond_2e
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    .line 137
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    .line 138
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    .line 139
    const v5, 0x3e991687    # 0.299f

    int-to-float v2, v2

    mul-float/2addr v2, v5

    const v5, 0x3f1645a2    # 0.587f

    int-to-float v3, v3

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    const v3, 0x3de978d5    # 0.114f

    int-to-float v4, v4

    mul-float/2addr v4, v3

    add-float/2addr v2, v4

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_56

    const/4 v2, 0x1

    goto :goto_57

    :cond_56
    move v2, v0

    .line 140
    :goto_57
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 141
    const/high16 v3, -0x80000000

    invoke-virtual {p0, v3}, Landroid/view/Window;->addFlags(I)V

    .line 142
    invoke-virtual {p0, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 143
    const/16 v3, 0x1a

    if-eqz v2, :cond_6c

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v4, v3, :cond_6c

    goto :goto_6d

    :cond_6c
    move v1, p1

    .line 144
    :goto_6d
    invoke-virtual {p0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 145
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 146
    if-eqz p1, :cond_9e

    .line 147
    nop

    .line 148
    if-eqz v2, :cond_84

    .line 149
    nop

    .line 150
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v3, :cond_81

    .line 151
    const/16 v1, 0x2110

    goto :goto_86

    .line 150
    :cond_81
    const/16 v1, 0x2100

    goto :goto_86

    .line 148
    :cond_84
    const/16 v1, 0x100

    .line 154
    :goto_86
    invoke-virtual {p1, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 155
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt p1, v1, :cond_9e

    .line 156
    invoke-virtual {p0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    .line 157
    if-eqz p0, :cond_9e

    .line 158
    nop

    .line 160
    const/16 p1, 0x18

    if-eqz v2, :cond_9b

    move v0, p1

    :cond_9b
    invoke-interface {p0, v0, p1}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V
    :try_end_9e
    .catchall {:try_start_4 .. :try_end_9e} :catchall_9f

    .line 165
    :cond_9e
    goto :goto_a0

    .line 164
    :catchall_9f
    move-exception p0

    .line 166
    :goto_a0
    return-void
.end method

.method static synthetic lambda$awaitTag$1(Landroid/app/Activity;ILandroid/nfc/Tag;)V
    .registers 4

    .line 70
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_2f

    .line 71
    :cond_d
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v0, Lorg/suchacharmthing/rides/ReadingUi;->VERSIONS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1e

    return-void

    .line 72
    :cond_1e
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lorg/suchacharmthing/rides/ReadingActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 73
    const-string v0, "android.nfc.extra.TAG"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p1

    .line 74
    invoke-static {p0, p1}, Lorg/suchacharmthing/rides/ReadingUi;->start(Landroid/app/Activity;Landroid/content/Intent;)V

    .line 75
    return-void

    .line 70
    :cond_2f
    :goto_2f
    return-void
.end method

.method static synthetic lambda$fail$5(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    .line 193
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_27

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_27

    .line 195
    :cond_d
    if-eqz p1, :cond_20

    :try_start_f
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_20

    .line 196
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_1d
    .catchall {:try_start_f .. :try_end_1d} :catchall_1e

    goto :goto_20

    .line 198
    :catchall_1e
    move-exception p1

    goto :goto_21

    .line 199
    :cond_20
    :goto_20
    nop

    .line 201
    :goto_21
    :try_start_21
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_25

    .line 203
    goto :goto_26

    .line 202
    :catchall_25
    move-exception p0

    .line 204
    :goto_26
    return-void

    .line 193
    :cond_27
    :goto_27
    return-void
.end method

.method static synthetic lambda$launchCard$3(Landroid/app/Activity;Landroid/content/Intent;)V
    .registers 3

    .line 175
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_12

    .line 176
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 177
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    .line 184
    :cond_12
    goto :goto_19

    .line 179
    :catchall_13
    move-exception p1

    .line 181
    :try_start_14
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    .line 183
    goto :goto_19

    .line 182
    :catchall_18
    move-exception p0

    .line 185
    :goto_19
    return-void
.end method

.method static synthetic lambda$launchCard$4(Landroid/app/Activity;Landroid/content/Intent;)V
    .registers 4

    .line 171
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1d

    .line 172
    :cond_d
    invoke-static {p0}, Lorg/suchacharmthing/rides/ReadingUi;->markDone(Landroid/app/Activity;)V

    .line 173
    sget-object v0, Lorg/suchacharmthing/rides/ReadingUi;->HANDLER:Landroid/os/Handler;

    new-instance v1, Lorg/suchacharmthing/rides/ReadingUi$0;

    invoke-direct {v1, p0, p1}, Lorg/suchacharmthing/rides/ReadingUi$0;-><init>(Landroid/app/Activity;Landroid/content/Intent;)V

    const-wide/16 p0, 0x118

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 186
    return-void

    .line 171
    :cond_1d
    :goto_1d
    return-void
.end method

.method static synthetic lambda$prepare$2(Landroid/app/Activity;Landroid/view/View;)V
    .registers 2

    .line 100
    :try_start_0
    invoke-static {p0, p1}, Lorg/suchacharmthing/rides/ReadingUi;->forceBars(Landroid/app/Activity;Landroid/view/View;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 102
    goto :goto_5

    .line 101
    :catchall_4
    move-exception p0

    .line 103
    :goto_5
    return-void
.end method

.method static synthetic lambda$read$6(Landroid/app/Activity;Landroid/content/Intent;)V
    .registers 8

    .line 242
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2d

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_2d

    .line 244
    :cond_d
    :try_start_d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "u"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Intent;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 245
    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_26
    .catchall {:try_start_d .. :try_end_26} :catchall_27

    .line 248
    goto :goto_2c

    .line 246
    :catchall_27
    move-exception p1

    .line 247
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lorg/suchacharmthing/rides/ReadingUi;->fail(Landroid/app/Activity;Ljava/lang/String;)V

    .line 249
    :goto_2c
    return-void

    .line 242
    :cond_2d
    :goto_2d
    return-void
.end method

.method static synthetic lambda$start$0(ILandroid/app/Activity;Landroid/content/Intent;)V
    .registers 4

    .line 58
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    sget-object v0, Lorg/suchacharmthing/rides/ReadingUi;->VERSIONS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_11

    return-void

    .line 59
    :cond_11
    sget-object p0, Lorg/suchacharmthing/rides/ReadingUi;->PENDING:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    invoke-static {p1, p2}, Lorg/suchacharmthing/rides/ReadingUi;->read(Landroid/app/Activity;Landroid/content/Intent;)V

    .line 61
    return-void
.end method

.method public static launchCard(Landroid/app/Activity;Landroid/content/Intent;)V
    .registers 4

    .line 169
    if-nez p0, :cond_3

    return-void

    .line 170
    :cond_3
    sget-object v0, Lorg/suchacharmthing/rides/ReadingUi;->HANDLER:Landroid/os/Handler;

    new-instance v1, Lorg/suchacharmthing/rides/ReadingUi$6;

    invoke-direct {v1, p0, p1}, Lorg/suchacharmthing/rides/ReadingUi$6;-><init>(Landroid/app/Activity;Landroid/content/Intent;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 187
    return-void
.end method

.method private static markDone(Landroid/app/Activity;)V
    .registers 5

    .line 209
    const-string v0, "id"

    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "readingTitle"

    .line 210
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 209
    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 211
    if-eqz v1, :cond_21

    .line 212
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 213
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_21

    .line 214
    check-cast v1, Landroid/widget/TextView;

    const-string v2, "\u0413\u043e\u0442\u043e\u0432\u043e"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 217
    :cond_21
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "readingSubtitle"

    .line 218
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 217
    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 219
    if-eqz v1, :cond_40

    .line 220
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 221
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_40

    .line 222
    check-cast v1, Landroid/widget/TextView;

    const-string v2, "\u041e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u043c \u043a\u0430\u0440\u0442\u0443\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    :cond_40
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "readingProgress"

    .line 226
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 225
    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 227
    if-eqz v0, :cond_5b

    .line 228
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 229
    if-eqz p0, :cond_5b

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V
    :try_end_5b
    .catchall {:try_start_2 .. :try_end_5b} :catchall_5c

    .line 232
    :cond_5b
    goto :goto_5d

    .line 231
    :catchall_5c
    move-exception p0

    .line 233
    :goto_5d
    return-void
.end method

.method private static prepare(Landroid/app/Activity;)Landroid/view/View;
    .registers 10

    .line 83
    const-string v0, "id"

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "readingRoot"

    .line 84
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 83
    invoke-virtual {v2, v3, v0, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 85
    if-eqz v2, :cond_1a

    .line 86
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 87
    if-eqz v3, :cond_1a

    return-object v3

    .line 89
    :cond_1a
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->apply(Landroid/app/Activity;)V

    .line 90
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "activity_reading"

    const-string v5, "layout"

    .line 91
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 90
    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 92
    if-nez v3, :cond_30

    return-object v1

    .line 93
    :cond_30
    invoke-virtual {p0, v3}, Landroid/app/Activity;->setContentView(I)V

    .line 94
    if-nez v2, :cond_37

    move-object v3, v1

    goto :goto_3b

    :cond_37
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 95
    :goto_3b
    invoke-static {p0, v3}, Lorg/suchacharmthing/rides/ReadingUi;->forceBars(Landroid/app/Activity;Landroid/view/View;)V

    .line 96
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    .line 97
    if-eqz v4, :cond_50

    .line 98
    new-instance v5, Lorg/suchacharmthing/rides/ReadingUi$2;

    invoke-direct {v5, p0, v3}, Lorg/suchacharmthing/rides/ReadingUi$2;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 105
    :cond_50
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "readingIcon"

    .line 106
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 105
    invoke-virtual {v3, v4, v0, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 107
    if-nez v0, :cond_62

    move-object v0, v1

    goto :goto_66

    :cond_62
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 108
    :goto_66
    if-eqz v0, :cond_a4

    .line 109
    const-string v3, "scaleX"

    const/4 v4, 0x3

    new-array v5, v4, [F

    fill-array-data v5, :array_ae

    invoke-static {v0, v3, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    .line 110
    const-wide/16 v5, 0x3e8

    invoke-virtual {v3, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 111
    const/4 v7, -0x1

    invoke-virtual {v3, v7}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 112
    new-instance v8, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v8}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v3, v8}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 113
    invoke-virtual {v3}, Landroid/animation/ObjectAnimator;->start()V

    .line 114
    const-string v3, "alpha"

    new-array v4, v4, [F

    fill-array-data v4, :array_b8

    invoke-static {v0, v3, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 115
    invoke-virtual {v0, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 116
    invoke-virtual {v0, v7}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 117
    new-instance v3, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v3}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 118
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 120
    :cond_a4
    if-nez v2, :cond_a7

    goto :goto_ab

    :cond_a7
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1
    :try_end_ab
    .catchall {:try_start_3 .. :try_end_ab} :catchall_ac

    :goto_ab
    return-object v1

    .line 121
    :catchall_ac
    move-exception p0

    .line 122
    return-object v1

    :array_ae
    .array-data 4
        0x3f800000    # 1.0f
        0x3f85c28f    # 1.045f
        0x3f800000    # 1.0f
    .end array-data

    :array_b8
    .array-data 4
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
        0x3f3851ec    # 0.72f
    .end array-data
.end method

.method private static read(Landroid/app/Activity;Landroid/content/Intent;)V
    .registers 4

    .line 240
    if-eqz p0, :cond_14

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_14

    .line 241
    :cond_9
    sget-object v0, Lorg/suchacharmthing/rides/ReadingUi;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lorg/suchacharmthing/rides/ReadingUi$5;

    invoke-direct {v1, p0, p1}, Lorg/suchacharmthing/rides/ReadingUi$5;-><init>(Landroid/app/Activity;Landroid/content/Intent;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 250
    return-void

    .line 240
    :cond_14
    :goto_14
    return-void
.end method

.method public static start(Landroid/app/Activity;)V
    .registers 2

    .line 36
    if-nez p0, :cond_3

    return-void

    .line 37
    :cond_3
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/suchacharmthing/rides/ReadingUi;->start(Landroid/app/Activity;Landroid/content/Intent;)V

    .line 38
    return-void
.end method

.method public static start(Landroid/app/Activity;Landroid/content/Intent;)V
    .registers 6

    .line 41
    if-nez p0, :cond_3

    return-void

    .line 42
    :cond_3
    invoke-static {p0}, Lorg/suchacharmthing/rides/ReadingUi;->prepare(Landroid/app/Activity;)Landroid/view/View;

    .line 43
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 44
    :cond_d
    sget-object v0, Lorg/suchacharmthing/rides/ReadingUi;->PENDING:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 45
    if-eqz v0, :cond_1c

    sget-object v1, Lorg/suchacharmthing/rides/ReadingUi;->HANDLER:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 46
    :cond_1c
    if-eqz p1, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 47
    :goto_23
    invoke-static {p1}, Lorg/suchacharmthing/rides/NfcCompat;->hasTag(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 51
    invoke-static {p0}, Lorg/suchacharmthing/rides/ReadingUi;->awaitTag(Landroid/app/Activity;)V

    .line 52
    return-void

    .line 54
    :cond_2d
    sget v0, Lorg/suchacharmthing/rides/ReadingUi;->nextVersion:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lorg/suchacharmthing/rides/ReadingUi;->nextVersion:I

    .line 55
    sget-object v1, Lorg/suchacharmthing/rides/ReadingUi;->VERSIONS:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    invoke-static {p1}, Lorg/suchacharmthing/rides/NfcCompat;->withMifare(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p1

    .line 57
    new-instance v1, Lorg/suchacharmthing/rides/ReadingUi$3;

    invoke-direct {v1, v0, p0, p1}, Lorg/suchacharmthing/rides/ReadingUi$3;-><init>(ILandroid/app/Activity;Landroid/content/Intent;)V

    .line 62
    sget-object p1, Lorg/suchacharmthing/rides/ReadingUi;->PENDING:Ljava/util/Map;

    invoke-interface {p1, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object p0, Lorg/suchacharmthing/rides/ReadingUi;->HANDLER:Landroid/os/Handler;

    const-wide/16 v2, 0x50

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 64
    return-void
.end method
