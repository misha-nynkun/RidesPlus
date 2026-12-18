.class public final synthetic Lorg/suchacharmthing/rides/ReadingUi$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/ReadingUi;"
    method = "lambda$launchCard$3"
    proto = "(Landroid/app/Activity;Landroid/content/Intent;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Landroid/content/Intent;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/ReadingUi$0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lorg/suchacharmthing/rides/ReadingUi$0;->f$1:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/ReadingUi$0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lorg/suchacharmthing/rides/ReadingUi$0;->f$1:Landroid/content/Intent;

    invoke-static {v0, v1}, Lorg/suchacharmthing/rides/ReadingUi;->lambda$launchCard$3(Landroid/app/Activity;Landroid/content/Intent;)V

    return-void
.end method
