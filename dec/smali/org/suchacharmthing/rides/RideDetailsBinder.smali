.class public final Lorg/suchacharmthing/rides/RideDetailsBinder;
.super Ljava/lang/Object;
.source "RideDetailsBinder.java"


# static fields
.field private static final TZ:Ljava/lang/String; = "GMT+3"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static animateToggle(Landroid/view/View;Z)V
    .registers 10

    .line 94
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 95
    instance-of v1, v0, Landroid/animation/Animator;

    if-eqz v1, :cond_11

    .line 96
    check-cast v0, Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 97
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 99
    :cond_11
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 100
    const/16 v1, 0x8

    const/4 v2, 0x0

    if-nez v0, :cond_21

    .line 101
    if-eqz p1, :cond_1d

    move v1, v2

    :cond_1d
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 102
    return-void

    .line 104
    :cond_21
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 105
    const/4 v3, -0x2

    const-wide/16 v4, 0xc8

    if-eqz p1, :cond_e3

    .line 106
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    .line 107
    if-gtz p1, :cond_50

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_50

    .line 108
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 109
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v6

    sub-int/2addr v1, v6

    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result p1

    sub-int p1, v1, p1

    .line 111
    :cond_50
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 112
    const/4 v1, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    if-gtz p1, :cond_70

    .line 113
    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 114
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 115
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 116
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 117
    return-void

    .line 119
    :cond_70
    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {p1, v7}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 120
    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v7

    .line 119
    invoke-virtual {p0, p1, v7}, Landroid/view/View;->measure(II)V

    .line 121
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    .line 122
    if-gtz p1, :cond_9b

    .line 123
    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 124
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 125
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 126
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 127
    return-void

    .line 129
    :cond_9b
    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 130
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    .line 131
    const v1, 0x3eb33333    # 0.35f

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 132
    filled-new-array {v2, p1}, [I

    move-result-object p1

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 133
    const-wide/16 v1, 0xf0

    invoke-virtual {p1, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 134
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 135
    new-instance v1, Lorg/suchacharmthing/rides/RideDetailsBinder$3;

    invoke-direct {v1, v0, p0}, Lorg/suchacharmthing/rides/RideDetailsBinder$3;-><init>(Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;)V

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 139
    new-instance v1, Lorg/suchacharmthing/rides/RideDetailsBinder$1;

    invoke-direct {v1, v0, p0}, Lorg/suchacharmthing/rides/RideDetailsBinder$1;-><init>(Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;)V

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 148
    invoke-virtual {p0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 149
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 150
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xdc

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 151
    goto :goto_118

    .line 152
    :cond_e3
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p1

    .line 153
    if-gtz p1, :cond_ef

    .line 154
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 155
    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 156
    return-void

    .line 158
    :cond_ef
    filled-new-array {p1, v2}, [I

    move-result-object p1

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 159
    invoke-virtual {p1, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 160
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 161
    new-instance v1, Lorg/suchacharmthing/rides/RideDetailsBinder$4;

    invoke-direct {v1, v0, p0}, Lorg/suchacharmthing/rides/RideDetailsBinder$4;-><init>(Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;)V

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 165
    new-instance v1, Lorg/suchacharmthing/rides/RideDetailsBinder$2;

    invoke-direct {v1, p0, v0}, Lorg/suchacharmthing/rides/RideDetailsBinder$2;-><init>(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 175
    invoke-virtual {p0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 176
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 178
    :goto_118
    return-void
.end method

.method public static bind(Landroid/view/View;Ljava/lang/Object;)V
    .registers 9

    .line 24
    if-nez p0, :cond_3

    return-void

    .line 25
    :cond_3
    invoke-static {p1}, Lorg/suchacharmthing/rides/CardTimer;->from(Ljava/lang/Object;)Lorg/suchacharmthing/rides/CardTimer;

    move-result-object p1

    .line 26
    if-nez p1, :cond_a

    return-void

    .line 27
    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 28
    iget v1, p1, Lorg/suchacharmthing/rides/CardTimer;->type:I

    const/4 v2, 0x3

    const-string v3, "cardTrips"

    const-string v4, "ivRideChevron"

    const-string v5, "ivPaymentChevron"

    if-ne v1, v2, :cond_23

    .line 30
    invoke-static {p0, v0, v5}, Lorg/suchacharmthing/rides/RideDetailsBinder;->hide(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V

    .line 31
    invoke-static {p0, v0, v4}, Lorg/suchacharmthing/rides/RideDetailsBinder;->hide(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V

    .line 32
    invoke-static {p0, v0, v3}, Lorg/suchacharmthing/rides/RideDetailsBinder;->hide(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V

    .line 33
    return-void

    .line 35
    :cond_23
    const-string v1, "cardPayment"

    const-string v2, "paymentDetails"

    invoke-static {p0, v0, v1, v2, v5}, Lorg/suchacharmthing/rides/RideDetailsBinder;->bindToggle(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    const-string v1, "cardRide"

    const-string v2, "rideDetails"

    invoke-static {p0, v0, v1, v2, v4}, Lorg/suchacharmthing/rides/RideDetailsBinder;->bindToggle(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    const-string v1, "tripsDetails"

    const-string v2, "ivTripsChevron"

    invoke-static {p0, v0, v3, v1, v2}, Lorg/suchacharmthing/rides/RideDetailsBinder;->bindToggle(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    nop

    .line 40
    iget-wide v1, p1, Lorg/suchacharmthing/rides/CardTimer;->paymentDate:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const-string v2, "\u041a\u043e\u0433\u0434\u0430: "

    if-lez v1, :cond_5b

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v5, p1, Lorg/suchacharmthing/rides/CardTimer;->paymentDate:J

    invoke-static {v5, v6}, Lorg/suchacharmthing/rides/RideDetailsBinder;->date(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_66

    .line 41
    :cond_5b
    iget-wide v5, p1, Lorg/suchacharmthing/rides/CardTimer;->paymentResource:J

    cmp-long v1, v5, v3

    if-lez v1, :cond_64

    .line 42
    const-string v1, "\u0414\u0430\u0442\u0430 \u043f\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u044f \u043d\u0435 \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d\u0430"

    goto :goto_66

    .line 43
    :cond_64
    const-string v1, "\u041f\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u0439 \u043f\u043e \u044d\u0442\u043e\u0439 \u043a\u0430\u0440\u0442\u0435 \u0435\u0449\u0451 \u043d\u0435 \u0431\u044b\u043b\u043e."

    .line 39
    :goto_66
    const-string v5, "tvPaymentFull"

    invoke-static {p0, v0, v5, v1}, Lorg/suchacharmthing/rides/RideDetailsBinder;->setText(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0421\u0443\u043c\u043c\u0430: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v5, p1, Lorg/suchacharmthing/rides/CardTimer;->paymentResource:J

    .line 45
    invoke-static {v5, v6}, Lorg/suchacharmthing/rides/RideDetailsBinder;->money(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " \u00b7 \u0411\u0430\u043b\u0430\u043d\u0441: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v5, p1, Lorg/suchacharmthing/rides/CardTimer;->resource:J

    invoke-static {v5, v6}, Lorg/suchacharmthing/rides/RideDetailsBinder;->money(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 44
    const-string v5, "tvPaymentAmount"

    invoke-static {p0, v0, v5, v1}, Lorg/suchacharmthing/rides/RideDetailsBinder;->setText(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u041a\u0430\u0440\u0442\u0430: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v5, p1, Lorg/suchacharmthing/rides/CardTimer;->number:Ljava/lang/String;

    invoke-static {v5}, Lorg/suchacharmthing/rides/RideDetailsBinder;->pretty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "tvPaymentCardNumber"

    invoke-static {p0, v0, v5, v1}, Lorg/suchacharmthing/rides/RideDetailsBinder;->setText(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    nop

    .line 49
    iget-wide v5, p1, Lorg/suchacharmthing/rides/CardTimer;->rideDate:J

    cmp-long v1, v5, v3

    if-lez v1, :cond_d6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p1, Lorg/suchacharmthing/rides/CardTimer;->rideDate:J

    invoke-static {v2, v3}, Lorg/suchacharmthing/rides/RideDetailsBinder;->date(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_e1

    .line 50
    :cond_d6
    iget-wide v1, p1, Lorg/suchacharmthing/rides/CardTimer;->rideResource:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_df

    .line 51
    const-string v1, "\u0414\u0430\u0442\u0430 \u043f\u043e\u0435\u0437\u0434\u043a\u0438 \u043d\u0435 \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d\u0430"

    goto :goto_e1

    .line 52
    :cond_df
    const-string v1, "\u041f\u043e\u0435\u0437\u0434\u043e\u043a \u043f\u043e \u044d\u0442\u043e\u0439 \u043a\u0430\u0440\u0442\u0435 \u0435\u0449\u0451 \u043d\u0435 \u0431\u044b\u043b\u043e."

    .line 48
    :goto_e1
    const-string v2, "tvRideFull"

    invoke-static {p0, v0, v2, v1}, Lorg/suchacharmthing/rides/RideDetailsBinder;->setText(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0421\u043f\u0438\u0441\u0430\u043d\u043e: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p1, Lorg/suchacharmthing/rides/CardTimer;->rideResource:J

    invoke-static {v2, v3}, Lorg/suchacharmthing/rides/RideDetailsBinder;->money(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "tvRideAmount"

    invoke-static {p0, v0, v2, v1}, Lorg/suchacharmthing/rides/RideDetailsBinder;->setText(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    const-string v1, "tvRideHint"

    const-string v2, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u044f\u044f \u043e\u043f\u0435\u0440\u0430\u0446\u0438\u044f \u043f\u043e \u043a\u0430\u0440\u0442\u0435. \u041c\u0435\u0442\u0440\u043e \u043e\u0431\u043d\u0443\u043b\u044f\u0435\u0442 \u0442\u0430\u0439\u043c\u0435\u0440 \u00ab60 \u043c\u0438\u043d\u0443\u0442\u00bb."

    invoke-static {p0, v0, v1, v2}, Lorg/suchacharmthing/rides/RideDetailsBinder;->setText(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    invoke-virtual {p1}, Lorg/suchacharmthing/rides/CardTimer;->secondsLeft()I

    move-result v1

    .line 58
    if-lez v1, :cond_129

    .line 59
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0422\u0430\u0439\u043c\u0435\u0440 \u00ab60 \u043c\u0438\u043d\u0443\u0442\u00bb \u0430\u043a\u0442\u0438\u0432\u0435\u043d \u00b7 \u043e\u0441\u0442\u0430\u043b\u043e\u0441\u044c "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Lorg/suchacharmthing/rides/RideDetailsBinder;->clock(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_12b

    .line 60
    :cond_129
    const-string v2, "\u0422\u0430\u0439\u043c\u0435\u0440 \u00ab60 \u043c\u0438\u043d\u0443\u0442\u00bb \u043d\u0435 \u0430\u043a\u0442\u0438\u0432\u0435\u043d"

    .line 61
    :goto_12b
    const-string v3, "tvTransferStatus"

    invoke-static {p0, v0, v3, v2}, Lorg/suchacharmthing/rides/RideDetailsBinder;->setText(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v2, "1-\u044f \u043f\u043e\u0435\u0437\u0434\u043a\u0430"

    iget-wide v3, p1, Lorg/suchacharmthing/rides/CardTimer;->firstRide:J

    invoke-static {v2, v3, v4}, Lorg/suchacharmthing/rides/RideDetailsBinder;->tripLine(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "tvTrip1"

    invoke-static {p0, v0, v3, v2}, Lorg/suchacharmthing/rides/RideDetailsBinder;->setText(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    const-string v2, "2-\u044f \u043f\u043e\u0435\u0437\u0434\u043a\u0430"

    iget-wide v3, p1, Lorg/suchacharmthing/rides/CardTimer;->secondRide:J

    invoke-static {v2, v3, v4}, Lorg/suchacharmthing/rides/RideDetailsBinder;->tripLine(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "tvTrip2"

    invoke-static {p0, v0, v3, v2}, Lorg/suchacharmthing/rides/RideDetailsBinder;->setText(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    const-string v2, "3-\u044f \u043f\u043e\u0435\u0437\u0434\u043a\u0430"

    iget-wide v3, p1, Lorg/suchacharmthing/rides/CardTimer;->thirdRide:J

    invoke-static {v2, v3, v4}, Lorg/suchacharmthing/rides/RideDetailsBinder;->tripLine(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "tvTrip3"

    invoke-static {p0, v0, v3, v2}, Lorg/suchacharmthing/rides/RideDetailsBinder;->setText(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    if-lez v1, :cond_15e

    invoke-virtual {p1}, Lorg/suchacharmthing/rides/CardTimer;->nextFare()I

    move-result v2

    goto :goto_160

    :cond_15e
    const/16 v2, 0x41

    .line 66
    :goto_160
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0430\u044f \u043f\u043e\u0435\u0437\u0434\u043a\u0430: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u20bd"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "tvTripNextFare"

    invoke-static {p0, v0, v5, v3}, Lorg/suchacharmthing/rides/RideDetailsBinder;->setText(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    nop

    .line 68
    if-lez v1, :cond_199

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0422\u0430\u0439\u043c\u0435\u0440 \u0430\u043a\u0442\u0438\u0432\u0435\u043d \u00b7 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0430\u044f "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1b4

    .line 69
    :cond_199
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041d\u0430\u0437\u0435\u043c\u043d\u044b\u0439 \u0442\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442 \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget p1, p1, Lorg/suchacharmthing/rides/CardTimer;->busCounter:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u043f\u043e\u0435\u0437\u0434\u043e\u043a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 67
    :goto_1b4
    const-string v1, "tvTripsSummary"

    invoke-static {p0, v0, v1, p1}, Lorg/suchacharmthing/rides/RideDetailsBinder;->setText(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    return-void
.end method

.method private static bindToggle(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 74
    invoke-static {p0, p1, p2}, Lorg/suchacharmthing/rides/RideDetailsBinder;->find(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    .line 75
    invoke-static {p0, p1, p3}, Lorg/suchacharmthing/rides/RideDetailsBinder;->find(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p3

    .line 76
    invoke-static {p0, p1, p4}, Lorg/suchacharmthing/rides/RideDetailsBinder;->find(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 77
    if-eqz p2, :cond_25

    if-nez p3, :cond_11

    goto :goto_25

    .line 78
    :cond_11
    const/16 p1, 0x8

    invoke-virtual {p3, p1}, Landroid/view/View;->setVisibility(I)V

    .line 79
    if-eqz p0, :cond_1c

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setRotation(F)V

    .line 80
    :cond_1c
    new-instance p1, Lorg/suchacharmthing/rides/RideDetailsBinder$0;

    invoke-direct {p1, p3, p0}, Lorg/suchacharmthing/rides/RideDetailsBinder$0;-><init>(Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    return-void

    .line 77
    :cond_25
    :goto_25
    return-void
.end method

.method private static clock(I)Ljava/lang/String;
    .registers 5

    .line 215
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    div-int/lit8 v1, p0, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    rem-int/lit8 p0, p0, 0x3c

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object p0, v2, v1

    const-string p0, "%d:%02d"

    invoke-static {v0, p0, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static date(J)Ljava/lang/String;
    .registers 7

    .line 201
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "d MMMM yyyy, HH:mm"

    new-instance v2, Ljava/util/Locale;

    const-string v3, "ru"

    const-string v4, "RU"

    invoke-direct {v2, v3, v4}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 203
    const-string v1, "GMT+3"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 204
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    return-object p0

    .line 205
    :catchall_23
    move-exception p0

    .line 206
    const-string p0, "\u2014"

    return-object p0
.end method

.method private static find(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 181
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p2, v1, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 182
    if-nez p1, :cond_12

    const/4 p0, 0x0

    goto :goto_16

    :cond_12
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    :goto_16
    return-object p0
.end method

.method private static hide(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 186
    invoke-static {p0, p1, p2}, Lorg/suchacharmthing/rides/RideDetailsBinder;->find(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 187
    if-eqz p0, :cond_b

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 188
    :cond_b
    return-void
.end method

.method static synthetic lambda$animateToggle$1(Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 136
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iput p2, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 137
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 138
    return-void
.end method

.method static synthetic lambda$animateToggle$2(Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 162
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iput p2, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 163
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 164
    return-void
.end method

.method static synthetic lambda$bindToggle$0(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .registers 3

    .line 81
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p2

    if-eqz p2, :cond_8

    const/4 p2, 0x1

    goto :goto_9

    :cond_8
    const/4 p2, 0x0

    .line 82
    :goto_9
    invoke-static {p0, p2}, Lorg/suchacharmthing/rides/RideDetailsBinder;->animateToggle(Landroid/view/View;Z)V

    .line 83
    if-eqz p1, :cond_35

    .line 84
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 85
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    if-eqz p2, :cond_1e

    const/high16 p1, 0x43340000    # 180.0f

    goto :goto_1f

    :cond_1e
    const/4 p1, 0x0

    :goto_1f
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 86
    const-wide/16 p1, 0xdc

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 87
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 88
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 90
    :cond_35
    return-void
.end method

.method private static money(J)Ljava/lang/String;
    .registers 5

    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v1, 0x0

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u20bd"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static pretty(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 219
    if-eqz p0, :cond_2f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_2f

    .line 220
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 221
    const/4 v1, 0x0

    :goto_f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2a

    .line 222
    if-lez v1, :cond_20

    rem-int/lit8 v2, v1, 0x4

    if-nez v2, :cond_20

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 223
    :cond_20
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 221
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 225
    :cond_2a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 219
    :cond_2f
    :goto_2f
    const-string p0, "\u043d\u0435 \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043d"

    return-object p0
.end method

.method private static setText(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 191
    invoke-static {p0, p1, p2}, Lorg/suchacharmthing/rides/RideDetailsBinder;->find(Landroid/view/View;Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 192
    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_d

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 193
    :cond_d
    return-void
.end method

.method private static tripLine(Ljava/lang/String;J)Ljava/lang/String;
    .registers 5

    .line 196
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ": "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1, p2}, Lorg/suchacharmthing/rides/RideDetailsBinder;->date(J)Ljava/lang/String;

    move-result-object p1

    goto :goto_25

    :cond_1a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ": \u2014"

    :goto_25
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
