.class public final synthetic Lorg/suchacharmthing/rides/AppearanceActivity$6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/AppearanceActivity;"
    method = "lambda$renderSwatches$6"
    proto = "(ILandroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/suchacharmthing/rides/AppearanceActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lorg/suchacharmthing/rides/AppearanceActivity;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity$6;->f$0:Lorg/suchacharmthing/rides/AppearanceActivity;

    iput p2, p0, Lorg/suchacharmthing/rides/AppearanceActivity$6;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity$6;->f$0:Lorg/suchacharmthing/rides/AppearanceActivity;

    iget v1, p0, Lorg/suchacharmthing/rides/AppearanceActivity$6;->f$1:I

    invoke-virtual {v0, v1, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->lambda$renderSwatches$6$org-suchacharmthing-rides-AppearanceActivity(ILandroid/view/View;)V

    return-void
.end method
