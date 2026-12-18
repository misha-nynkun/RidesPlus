.class public final synthetic Lorg/suchacharmthing/rides/BankLauncher$6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/BankLauncher;"
    method = "lambda$confirm$3"
    proto = "(Landroid/app/Dialog;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/app/Dialog;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Dialog;Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/BankLauncher$6;->f$0:Landroid/app/Dialog;

    iput-object p2, p0, Lorg/suchacharmthing/rides/BankLauncher$6;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lorg/suchacharmthing/rides/BankLauncher$6;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/BankLauncher$6;->f$0:Landroid/app/Dialog;

    iget-object v1, p0, Lorg/suchacharmthing/rides/BankLauncher$6;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lorg/suchacharmthing/rides/BankLauncher$6;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lorg/suchacharmthing/rides/BankLauncher;->lambda$confirm$3(Landroid/app/Dialog;Landroid/content/Context;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method
