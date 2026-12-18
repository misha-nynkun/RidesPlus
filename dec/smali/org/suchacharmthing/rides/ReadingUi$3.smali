.class public final synthetic Lorg/suchacharmthing/rides/ReadingUi$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/ReadingUi;"
    method = "lambda$start$0"
    proto = "(ILandroid/app/Activity;Landroid/content/Intent;)V"
.end annotation


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(ILandroid/app/Activity;Landroid/content/Intent;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/suchacharmthing/rides/ReadingUi$3;->f$0:I

    iput-object p2, p0, Lorg/suchacharmthing/rides/ReadingUi$3;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lorg/suchacharmthing/rides/ReadingUi$3;->f$2:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget v0, p0, Lorg/suchacharmthing/rides/ReadingUi$3;->f$0:I

    iget-object v1, p0, Lorg/suchacharmthing/rides/ReadingUi$3;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lorg/suchacharmthing/rides/ReadingUi$3;->f$2:Landroid/content/Intent;

    invoke-static {v0, v1, v2}, Lorg/suchacharmthing/rides/ReadingUi;->lambda$start$0(ILandroid/app/Activity;Landroid/content/Intent;)V

    return-void
.end method
