.class public final synthetic Lorg/suchacharmthing/rides/RideDetailsBinder$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/RideDetailsBinder;"
    method = "lambda$animateToggle$1"
    proto = "(Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;Landroid/animation/ValueAnimator;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/view/ViewGroup$LayoutParams;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$3;->f$0:Landroid/view/ViewGroup$LayoutParams;

    iput-object p2, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$3;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$3;->f$0:Landroid/view/ViewGroup$LayoutParams;

    iget-object v1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$3;->f$1:Landroid/view/View;

    invoke-static {v0, v1, p1}, Lorg/suchacharmthing/rides/RideDetailsBinder;->lambda$animateToggle$1(Landroid/view/ViewGroup$LayoutParams;Landroid/view/View;Landroid/animation/ValueAnimator;)V

    return-void
.end method
