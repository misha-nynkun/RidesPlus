.class Lorg/suchacharmthing/rides/RideDetailsBinder$2;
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
.method constructor <init>(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 3

    .line 165
    iput-object p1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$2;->val$details:Landroid/view/View;

    iput-object p2, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$2;->val$lp:Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    .line 168
    iget-object p1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$2;->val$details:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 169
    iget-object p1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$2;->val$lp:Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x2

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 170
    iget-object p1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$2;->val$details:Landroid/view/View;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 171
    iget-object p1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$2;->val$details:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 172
    iget-object p1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$2;->val$details:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 173
    return-void
.end method
