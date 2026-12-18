.class public abstract Le1/b;
.super Le/j;
.source "b.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Le/j;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 11
    invoke-super {p0, p1}, Le/j;->onCreate(Landroid/os/Bundle;)V

    .line 12
    return-void
.end method

.method public onPause()V
    .registers 1

    .line 22
    invoke-static {p0}, Lorg/suchacharmthing/rides/NfcCompat;->disable(Landroid/app/Activity;)V

    .line 23
    invoke-super {p0}, Le/j;->onPause()V

    .line 24
    return-void
.end method

.method public onResume()V
    .registers 1

    .line 16
    invoke-super {p0}, Le/j;->onResume()V

    .line 17
    invoke-static {p0}, Lorg/suchacharmthing/rides/NfcCompat;->enable(Landroid/app/Activity;)V

    .line 18
    return-void
.end method
