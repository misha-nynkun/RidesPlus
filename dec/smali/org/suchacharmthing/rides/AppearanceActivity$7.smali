.class public final synthetic Lorg/suchacharmthing/rides/AppearanceActivity$7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/AppearanceActivity;"
    method = "lambda$bindCustomColor$7"
    proto = "(Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/suchacharmthing/rides/AppearanceActivity;


# direct methods
.method public synthetic constructor <init>(Lorg/suchacharmthing/rides/AppearanceActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity$7;->f$0:Lorg/suchacharmthing/rides/AppearanceActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity$7;->f$0:Lorg/suchacharmthing/rides/AppearanceActivity;

    invoke-virtual {v0, p1}, Lorg/suchacharmthing/rides/AppearanceActivity;->lambda$bindCustomColor$7$org-suchacharmthing-rides-AppearanceActivity(Landroid/view/View;)V

    return-void
.end method
