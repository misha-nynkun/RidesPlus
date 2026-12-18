.class public final Lorg/suchacharmthing/rides/CardSwipe;
.super Ljava/lang/Object;
.source "CardSwipe.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/suchacharmthing/rides/CardSwipe$State;
    }
.end annotation


# static fields
.field private static final STATES:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Lorg/suchacharmthing/rides/CardSwipe$State;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lorg/suchacharmthing/rides/CardSwipe;->STATES:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static cancelChildGesture(Landroid/app/Activity;Landroid/view/MotionEvent;)V
    .registers 3

    .line 106
    const v0, 0x1020002

    :try_start_3
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 107
    if-nez p0, :cond_a

    return-void

    .line 108
    :cond_a
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    .line 109
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->setAction(I)V

    .line 110
    invoke-virtual {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 111
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_19

    .line 113
    goto :goto_1a

    .line 112
    :catchall_19
    move-exception p0

    .line 114
    :goto_1a
    return-void
.end method

.method public static intercept(Landroid/app/Activity;Landroid/view/MotionEvent;)Z
    .registers 9

    .line 32
    const/4 v0, 0x0

    if-eqz p0, :cond_bf

    if-nez p1, :cond_7

    goto/16 :goto_bf

    .line 33
    :cond_7
    sget-object v1, Lorg/suchacharmthing/rides/CardSwipe;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/suchacharmthing/rides/CardSwipe$State;

    .line 34
    if-nez v1, :cond_1c

    .line 35
    new-instance v1, Lorg/suchacharmthing/rides/CardSwipe$State;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lorg/suchacharmthing/rides/CardSwipe$State;-><init>(Lorg/suchacharmthing/rides/CardSwipe$1;)V

    .line 36
    sget-object v2, Lorg/suchacharmthing/rides/CardSwipe;->STATES:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    :cond_1c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 40
    if-nez v2, :cond_3b

    .line 41
    iput-boolean v0, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->swiping:Z

    .line 42
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iput v2, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->downX:F

    .line 43
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->downY:F

    .line 44
    iget p1, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->downX:F

    iget v2, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->downY:F

    invoke-static {p0, v1, p1, v2}, Lorg/suchacharmthing/rides/CardSwipe;->isInsidePager(Landroid/app/Activity;Lorg/suchacharmthing/rides/CardSwipe$State;FF)Z

    move-result p0

    iput-boolean p0, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->insidePager:Z

    .line 45
    return v0

    .line 47
    :cond_3b
    iget-boolean v3, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->insidePager:Z

    if-eqz v3, :cond_40

    return v0

    .line 49
    :cond_40
    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v2, v3, :cond_83

    .line 50
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    .line 51
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    .line 52
    iget v5, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->downX:F

    sub-float/2addr v2, v5

    .line 53
    iget v5, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->downY:F

    sub-float/2addr v3, v5

    .line 54
    iget-boolean v5, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->swiping:Z

    if-nez v5, :cond_82

    .line 55
    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v5, v6

    .line 56
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v5, v6, v5

    if-lez v5, :cond_80

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v5, 0x3fb33333    # 1.4f

    mul-float/2addr v3, v5

    cmpl-float v2, v2, v3

    if-lez v2, :cond_80

    .line 57
    iput-boolean v4, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->swiping:Z

    .line 58
    invoke-static {p0, p1}, Lorg/suchacharmthing/rides/CardSwipe;->cancelChildGesture(Landroid/app/Activity;Landroid/view/MotionEvent;)V

    .line 59
    return v4

    .line 61
    :cond_80
    nop

    .line 64
    return v0

    .line 62
    :cond_82
    return v4

    .line 67
    :cond_83
    if-ne v2, v4, :cond_b4

    .line 68
    iget-boolean v2, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->swiping:Z

    if-nez v2, :cond_8a

    return v0

    .line 69
    :cond_8a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v2, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->downX:F

    sub-float/2addr p1, v2

    .line 70
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x42400000    # 48.0f

    mul-float/2addr v2, v3

    .line 71
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v2, v3, v2

    if-ltz v2, :cond_b1

    .line 72
    const/4 v2, 0x0

    cmpg-float p1, p1, v2

    if-gez p1, :cond_ad

    move p1, v4

    goto :goto_ae

    :cond_ad
    const/4 p1, -0x1

    :goto_ae
    invoke-static {p0, v1, p1}, Lorg/suchacharmthing/rides/CardSwipe;->switchPage(Landroid/app/Activity;Lorg/suchacharmthing/rides/CardSwipe$State;I)V

    .line 74
    :cond_b1
    iput-boolean v0, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->swiping:Z

    .line 75
    return v4

    .line 78
    :cond_b4
    const/4 p0, 0x3

    if-ne v2, p0, :cond_be

    .line 79
    iget-boolean p0, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->swiping:Z

    if-eqz p0, :cond_be

    .line 80
    iput-boolean v0, v1, Lorg/suchacharmthing/rides/CardSwipe$State;->swiping:Z

    .line 81
    return v4

    .line 84
    :cond_be
    return v0

    .line 32
    :cond_bf
    :goto_bf
    return v0
.end method

.method private static isInsidePager(Landroid/app/Activity;Lorg/suchacharmthing/rides/CardSwipe$State;FF)Z
    .registers 8

    .line 88
    iget-object v0, p1, Lorg/suchacharmthing/rides/CardSwipe$State;->pager:Landroid/view/View;

    if-eqz v0, :cond_c

    iget-object v0, p1, Lorg/suchacharmthing/rides/CardSwipe$State;->pager:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_26

    .line 89
    :cond_c
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 90
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 89
    const-string v2, "pagerInfo"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 91
    if-nez v0, :cond_20

    const/4 p0, 0x0

    goto :goto_24

    :cond_20
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    :goto_24
    iput-object p0, p1, Lorg/suchacharmthing/rides/CardSwipe$State;->pager:Landroid/view/View;

    .line 93
    :cond_26
    iget-object p0, p1, Lorg/suchacharmthing/rides/CardSwipe$State;->pager:Landroid/view/View;

    .line 94
    const/4 p1, 0x0

    if-nez p0, :cond_2c

    return p1

    .line 95
    :cond_2c
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 96
    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 97
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 98
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    .line 99
    if-lez v1, :cond_5e

    if-lez p0, :cond_5e

    aget v2, v0, p1

    int-to-float v2, v2

    cmpl-float v2, p2, v2

    if-ltz v2, :cond_5e

    aget v2, v0, p1

    add-int/2addr v2, v1

    int-to-float v1, v2

    cmpg-float p2, p2, v1

    if-gtz p2, :cond_5e

    const/4 p2, 0x1

    aget v1, v0, p2

    int-to-float v1, v1

    cmpl-float v1, p3, v1

    if-ltz v1, :cond_5e

    aget v0, v0, p2

    add-int/2addr v0, p0

    int-to-float p0, v0

    cmpg-float p0, p3, p0

    if-gtz p0, :cond_5e

    move p1, p2

    :cond_5e
    return p1
.end method

.method private static switchPage(Landroid/app/Activity;Lorg/suchacharmthing/rides/CardSwipe$State;I)V
    .registers 9

    .line 118
    :try_start_0
    iget-object p0, p1, Lorg/suchacharmthing/rides/CardSwipe$State;->pager:Landroid/view/View;

    .line 119
    if-nez p0, :cond_5

    return-void

    .line 120
    :cond_5
    iget-object v0, p1, Lorg/suchacharmthing/rides/CardSwipe$State;->getCurrentItem:Ljava/lang/reflect/Method;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_f

    iget-object v0, p1, Lorg/suchacharmthing/rides/CardSwipe$State;->setCurrentItem:Ljava/lang/reflect/Method;

    if-nez v0, :cond_2f

    .line 121
    :cond_f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "getCurrentItem"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p1, Lorg/suchacharmthing/rides/CardSwipe$State;->getCurrentItem:Ljava/lang/reflect/Method;

    .line 122
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "setCurrentItem"

    new-array v4, v1, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v2

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p1, Lorg/suchacharmthing/rides/CardSwipe$State;->setCurrentItem:Ljava/lang/reflect/Method;

    .line 125
    :cond_2f
    iget-object v0, p1, Lorg/suchacharmthing/rides/CardSwipe$State;->getCurrentItem:Ljava/lang/reflect/Method;

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 127
    iget-object p1, p1, Lorg/suchacharmthing/rides/CardSwipe$State;->setCurrentItem:Ljava/lang/reflect/Method;

    add-int/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p2, v0, v2

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4b
    .catchall {:try_start_0 .. :try_end_4b} :catchall_4c

    .line 129
    goto :goto_4d

    .line 128
    :catchall_4c
    move-exception p0

    .line 130
    :goto_4d
    return-void
.end method
