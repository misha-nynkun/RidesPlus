.class public final synthetic Lorg/suchacharmthing/rides/AppearanceActivity$1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/AppearanceActivity;"
    method = "lambda$bindTextScale$5"
    proto = "(ILcom/google/android/material/button/MaterialButton;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/suchacharmthing/rides/AppearanceActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/google/android/material/button/MaterialButton;


# direct methods
.method public synthetic constructor <init>(Lorg/suchacharmthing/rides/AppearanceActivity;ILcom/google/android/material/button/MaterialButton;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity$1;->f$0:Lorg/suchacharmthing/rides/AppearanceActivity;

    iput p2, p0, Lorg/suchacharmthing/rides/AppearanceActivity$1;->f$1:I

    iput-object p3, p0, Lorg/suchacharmthing/rides/AppearanceActivity$1;->f$2:Lcom/google/android/material/button/MaterialButton;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity$1;->f$0:Lorg/suchacharmthing/rides/AppearanceActivity;

    iget v1, p0, Lorg/suchacharmthing/rides/AppearanceActivity$1;->f$1:I

    iget-object v2, p0, Lorg/suchacharmthing/rides/AppearanceActivity$1;->f$2:Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {v0, v1, v2, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->lambda$bindTextScale$5$org-suchacharmthing-rides-AppearanceActivity(ILcom/google/android/material/button/MaterialButton;Landroid/view/View;)V

    return-void
.end method
