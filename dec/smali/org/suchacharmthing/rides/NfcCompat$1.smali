.class public final synthetic Lorg/suchacharmthing/rides/NfcCompat$1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/nfc/NfcAdapter$ReaderCallback;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/NfcCompat;"
    method = "lambda$listenForTag$3"
    proto = "(Landroid/app/Activity;Lorg/suchacharmthing/rides/NfcCompat$TagListener;Landroid/nfc/Tag;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lorg/suchacharmthing/rides/NfcCompat$TagListener;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lorg/suchacharmthing/rides/NfcCompat$TagListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/NfcCompat$1;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lorg/suchacharmthing/rides/NfcCompat$1;->f$1:Lorg/suchacharmthing/rides/NfcCompat$TagListener;

    return-void
.end method


# virtual methods
.method public final onTagDiscovered(Landroid/nfc/Tag;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/NfcCompat$1;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lorg/suchacharmthing/rides/NfcCompat$1;->f$1:Lorg/suchacharmthing/rides/NfcCompat$TagListener;

    invoke-static {v0, v1, p1}, Lorg/suchacharmthing/rides/NfcCompat;->lambda$listenForTag$3(Landroid/app/Activity;Lorg/suchacharmthing/rides/NfcCompat$TagListener;Landroid/nfc/Tag;)V

    return-void
.end method
