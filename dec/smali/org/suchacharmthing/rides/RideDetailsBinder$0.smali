.class public final synthetic Lorg/suchacharmthing/rides/RideDetailsBinder$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/RideDetailsBinder;"
    method = "lambda$bindToggle$0"
    proto = "(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Landroid/view/View;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$0;->f$0:Landroid/view/View;

    iput-object p2, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$0;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$0;->f$0:Landroid/view/View;

    iget-object v1, p0, Lorg/suchacharmthing/rides/RideDetailsBinder$0;->f$1:Landroid/view/View;

    invoke-static {v0, v1, p1}, Lorg/suchacharmthing/rides/RideDetailsBinder;->lambda$bindToggle$0(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    return-void
.end method
