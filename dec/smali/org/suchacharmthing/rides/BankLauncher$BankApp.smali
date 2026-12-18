.class final Lorg/suchacharmthing/rides/BankLauncher$BankApp;
.super Ljava/lang/Object;
.source "BankLauncher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/suchacharmthing/rides/BankLauncher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BankApp"
.end annotation


# instance fields
.field final label:Ljava/lang/String;

.field final packageName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 255
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 256
    iput-object p1, p0, Lorg/suchacharmthing/rides/BankLauncher$BankApp;->label:Ljava/lang/String;

    .line 257
    iput-object p2, p0, Lorg/suchacharmthing/rides/BankLauncher$BankApp;->packageName:Ljava/lang/String;

    .line 258
    return-void
.end method
