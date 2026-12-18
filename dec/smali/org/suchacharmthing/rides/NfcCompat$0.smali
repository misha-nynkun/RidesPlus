.class public final synthetic Lorg/suchacharmthing/rides/NfcCompat$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/NfcCompat;"
    method = "lambda$listenForTag$2"
    proto = "(Landroid/app/Activity;Lorg/suchacharmthing/rides/NfcCompat$TagListener;Landroid/nfc/Tag;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lorg/suchacharmthing/rides/NfcCompat$TagListener;

.field public final synthetic f$2:Landroid/nfc/Tag;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lorg/suchacharmthing/rides/NfcCompat$TagListener;Landroid/nfc/Tag;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/NfcCompat$0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lorg/suchacharmthing/rides/NfcCompat$0;->f$1:Lorg/suchacharmthing/rides/NfcCompat$TagListener;

    iput-object p3, p0, Lorg/suchacharmthing/rides/NfcCompat$0;->f$2:Landroid/nfc/Tag;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/NfcCompat$0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lorg/suchacharmthing/rides/NfcCompat$0;->f$1:Lorg/suchacharmthing/rides/NfcCompat$TagListener;

    iget-object v2, p0, Lorg/suchacharmthing/rides/NfcCompat$0;->f$2:Landroid/nfc/Tag;

    invoke-static {v0, v1, v2}, Lorg/suchacharmthing/rides/NfcCompat;->lambda$listenForTag$2(Landroid/app/Activity;Lorg/suchacharmthing/rides/NfcCompat$TagListener;Landroid/nfc/Tag;)V

    return-void
.end method
