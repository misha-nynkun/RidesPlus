.class public final Lorg/suchacharmthing/rides/UiMotion;
.super Ljava/lang/Object;
.source "UiMotion.java"


# static fields
.field private static final ENTER_DURATION:J = 0x12cL


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static animateContent(Landroid/app/Activity;)V
    .registers 2

    .line 29
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 30
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_c

    return-void

    .line 31
    :cond_c
    check-cast p0, Landroid/view/ViewGroup;

    .line 32
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_15

    return-void

    .line 33
    :cond_15
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    .line 34
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_1f

    return-void

    .line 35
    :cond_1f
    check-cast p0, Landroid/view/ViewGroup;

    .line 37
    invoke-static {p0}, Lorg/suchacharmthing/rides/UiMotion;->findScrollContent(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;

    move-result-object v0

    .line 38
    if-nez v0, :cond_28

    goto :goto_29

    :cond_28
    move-object p0, v0

    .line 39
    :goto_29
    invoke-static {p0}, Lorg/suchacharmthing/rides/UiMotion;->stagger(Landroid/view/ViewGroup;)V

    .line 40
    return-void
.end method

.method public static enterScreen(Landroid/app/Activity;)V
    .registers 3

    .line 16
    if-eqz p0, :cond_1d

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_1d

    .line 17
    :cond_9
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 18
    if-nez v0, :cond_14

    return-void

    .line 19
    :cond_14
    new-instance v1, Lorg/suchacharmthing/rides/UiMotion$1;

    invoke-direct {v1, p0}, Lorg/suchacharmthing/rides/UiMotion$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 26
    return-void

    .line 16
    :cond_1d
    :goto_1d
    return-void
.end method

.method private static findScrollContent(Landroid/view/ViewGroup;)Landroid/view/ViewGroup;
    .registers 6

    .line 43
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3b

    .line 44
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 45
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-nez v3, :cond_11

    goto :goto_38

    .line 46
    :cond_11
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 47
    const-string v4, "NestedScrollView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_38

    .line 48
    check-cast v2, Landroid/view/ViewGroup;

    .line 49
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-lez v3, :cond_38

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_38

    .line 50
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    return-object p0

    .line 43
    :cond_38
    :goto_38
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 54
    :cond_3b
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$enterScreen$0(Landroid/app/Activity;)V
    .registers 2

    .line 21
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_11

    .line 22
    :cond_d
    invoke-static {p0}, Lorg/suchacharmthing/rides/UiMotion;->animateContent(Landroid/app/Activity;)V
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_12

    .line 24
    goto :goto_13

    .line 21
    :cond_11
    :goto_11
    return-void

    .line 23
    :catchall_12
    move-exception p0

    .line 25
    :goto_13
    return-void
.end method

.method static synthetic lambda$press$1(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 88
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    packed-switch p1, :pswitch_data_5c

    :pswitch_7
    goto :goto_59

    .line 98
    :pswitch_8
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 99
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 100
    const-wide/16 v0, 0xa0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 101
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 102
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 103
    goto :goto_59

    .line 90
    :pswitch_30
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 91
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p1, 0x3f7851ec    # 0.97f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 92
    const-wide/16 v0, 0x5a

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 93
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 94
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 95
    nop

    .line 107
    :goto_59
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_5c
    .packed-switch 0x0
        :pswitch_30
        :pswitch_8
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method public static press(Landroid/view/View;)V
    .registers 2

    .line 86
    if-nez p0, :cond_3

    return-void

    .line 87
    :cond_3
    new-instance v0, Lorg/suchacharmthing/rides/UiMotion$0;

    invoke-direct {v0}, Lorg/suchacharmthing/rides/UiMotion$0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 109
    return-void
.end method

.method private static stagger(Landroid/view/ViewGroup;)V
    .registers 13

    .line 58
    nop

    .line 59
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_4
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_19

    .line 60
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_16

    add-int/lit8 v2, v2, 0x1

    .line 59
    :cond_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 62
    :cond_19
    if-nez v2, :cond_1c

    return-void

    .line 63
    :cond_1c
    const/4 v1, 0x1

    sub-int/2addr v2, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x12c

    div-long v1, v3, v1

    const-wide/16 v5, 0x2a

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    .line 64
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v6, 0x41600000    # 14.0f

    mul-float/2addr v5, v6

    .line 65
    nop

    .line 66
    move v6, v0

    :goto_3c
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    if-ge v0, v7, :cond_82

    .line 67
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 68
    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-eqz v8, :cond_4d

    goto :goto_7f

    .line 69
    :cond_4d
    int-to-long v8, v6

    mul-long/2addr v8, v1

    .line 70
    invoke-virtual {v7}, Landroid/view/View;->getAlpha()F

    move-result v10

    .line 71
    const/4 v11, 0x0

    invoke-virtual {v7, v11}, Landroid/view/View;->setAlpha(F)V

    .line 72
    invoke-virtual {v7, v5}, Landroid/view/View;->setTranslationY(F)V

    .line 73
    invoke-virtual {v7}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    .line 74
    invoke-virtual {v7, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    .line 75
    invoke-virtual {v7, v11}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    .line 76
    invoke-virtual {v7, v8, v9}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    .line 77
    invoke-virtual {v7, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    new-instance v8, Landroid/view/animation/DecelerateInterpolator;

    const v9, 0x3fcccccd    # 1.6f

    invoke-direct {v8, v9}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 78
    invoke-virtual {v7, v8}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    .line 79
    invoke-virtual {v7}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 80
    add-int/lit8 v6, v6, 0x1

    .line 66
    :goto_7f
    add-int/lit8 v0, v0, 0x1

    goto :goto_3c

    .line 82
    :cond_82
    return-void
.end method
