.class public final synthetic Lorg/suchacharmthing/rides/ReadingUi$4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/suchacharmthing/rides/NfcCompat$TagListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/ReadingUi;"
    method = "lambda$awaitTag$1"
    proto = "(Landroid/app/Activity;ILandroid/nfc/Tag;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/ReadingUi$4;->f$0:Landroid/app/Activity;

    iput p2, p0, Lorg/suchacharmthing/rides/ReadingUi$4;->f$1:I

    return-void
.end method


# virtual methods
.method public final onTag(Landroid/nfc/Tag;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/ReadingUi$4;->f$0:Landroid/app/Activity;

    iget v1, p0, Lorg/suchacharmthing/rides/ReadingUi$4;->f$1:I

    invoke-static {v0, v1, p1}, Lorg/suchacharmthing/rides/ReadingUi;->lambda$awaitTag$1(Landroid/app/Activity;ILandroid/nfc/Tag;)V

    return-void
.end method
