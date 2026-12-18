.class public final synthetic Lorg/suchacharmthing/rides/AppearanceActivity$5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/AppearanceActivity;"
    method = "lambda$bindSwitches$3"
    proto = "(Landroid/widget/CompoundButton;Z)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/suchacharmthing/rides/AppearanceActivity;


# direct methods
.method public synthetic constructor <init>(Lorg/suchacharmthing/rides/AppearanceActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/AppearanceActivity$5;->f$0:Lorg/suchacharmthing/rides/AppearanceActivity;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/AppearanceActivity$5;->f$0:Lorg/suchacharmthing/rides/AppearanceActivity;

    invoke-virtual {v0, p1, p2}, Lorg/suchacharmthing/rides/AppearanceActivity;->lambda$bindSwitches$3$org-suchacharmthing-rides-AppearanceActivity(Landroid/widget/CompoundButton;Z)V

    return-void
.end method
