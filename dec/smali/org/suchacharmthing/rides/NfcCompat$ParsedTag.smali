.class final Lorg/suchacharmthing/rides/NfcCompat$ParsedTag;
.super Ljava/lang/Object;
.source "NfcCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/suchacharmthing/rides/NfcCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ParsedTag"
.end annotation


# instance fields
.field binder:Landroid/os/IBinder;

.field cookie:J

.field extras:[Landroid/os/Bundle;

.field hasCookie:Z

.field id:[B

.field isMock:I

.field serviceHandle:I

.field techList:[I


# direct methods
.method constructor <init>()V
    .registers 1

    .line 312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
