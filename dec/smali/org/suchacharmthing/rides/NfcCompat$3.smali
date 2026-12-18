.class public final synthetic Lorg/suchacharmthing/rides/NfcCompat$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/nfc/NfcAdapter$ReaderCallback;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/NfcCompat;"
    method = "lambda$enable$0"
    proto = "(Landroid/app/Activity;Landroid/nfc/Tag;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/NfcCompat$3;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onTagDiscovered(Landroid/nfc/Tag;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/NfcCompat$3;->f$0:Landroid/app/Activity;

    invoke-static {v0, p1}, Lorg/suchacharmthing/rides/NfcCompat;->lambda$enable$0(Landroid/app/Activity;Landroid/nfc/Tag;)V

    return-void
.end method
