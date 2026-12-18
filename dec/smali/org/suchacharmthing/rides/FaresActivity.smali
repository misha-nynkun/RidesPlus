.class public Lorg/suchacharmthing/rides/FaresActivity;
.super Le/j;
.source "FaresActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Le/j;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackClick(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/FaresActivity;->finish()V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Le/j;->onCreate(Landroid/os/Bundle;)V
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->apply(Landroid/app/Activity;)V
    new-instance p1, Landroid/content/Intent;
    const-class v0, Lorg/suchacharmthing/rides/InfoActivity;
    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    return-void
.end method
