.class Lorg/suchacharmthing/rides/RideDetailsBinder$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "RideDetailsBinder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/suchacharmthing/rides/RideDetailsBinder;->animateToggle(Landroid/view/View;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$details:Landroid/view/View;

.field final synthetic val$lp:Landroid/view/ViewGroup$LayoutParams;


# direct methods
.method constructor <init>(Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;)V
    .registers 3

    .line 139
    iput-object p1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$1;->val$lp:Landroid/view/ViewGroup$LayoutParams;

    iput-object p2, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$1;->val$details:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 142
    iget-object p1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$1;->val$lp:Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x2

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 143
    iget-object p1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$1;->val$details:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 144
    iget-object p1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$1;->val$details:Landroid/view/View;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 145
    iget-object p1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$1;->val$details:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 146
    return-void
.end method
