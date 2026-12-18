.class public final synthetic Lorg/suchacharmthing/rides/BankLauncher$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lorg/suchacharmthing/rides/CardTimer;


# direct methods
.method public synthetic constructor <init>(Lorg/suchacharmthing/rides/CardTimer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/BankLauncher$$ExternalSyntheticLambda1;->f$0:Lorg/suchacharmthing/rides/CardTimer;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/BankLauncher$$ExternalSyntheticLambda1;->f$0:Lorg/suchacharmthing/rides/CardTimer;

    invoke-static {v0, p1}, Lorg/suchacharmthing/rides/BankLauncher;->lambda$bindInfoTab$1(Lorg/suchacharmthing/rides/CardTimer;Landroid/view/View;)V

    return-void
.end method
