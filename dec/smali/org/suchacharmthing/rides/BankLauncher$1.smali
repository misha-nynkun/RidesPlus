.class Lorg/suchacharmthing/rides/BankLauncher$1;
.super Ljava/lang/Object;
.source "BankLauncher.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/suchacharmthing/rides/BankLauncher;->installedBanks(Landroid/content/Context;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/suchacharmthing/rides/BankLauncher$BankApp;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 223
    check-cast p1, Lorg/suchacharmthing/rides/BankLauncher$BankApp;

    check-cast p2, Lorg/suchacharmthing/rides/BankLauncher$BankApp;

    invoke-virtual {p0, p1, p2}, Lorg/suchacharmthing/rides/BankLauncher$1;->compare(Lorg/suchacharmthing/rides/BankLauncher$BankApp;Lorg/suchacharmthing/rides/BankLauncher$BankApp;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/suchacharmthing/rides/BankLauncher$BankApp;Lorg/suchacharmthing/rides/BankLauncher$BankApp;)I
    .registers 3

    .line 226
    iget-object p1, p1, Lorg/suchacharmthing/rides/BankLauncher$BankApp;->label:Ljava/lang/String;

    iget-object p2, p2, Lorg/suchacharmthing/rides/BankLauncher$BankApp;->label:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method
