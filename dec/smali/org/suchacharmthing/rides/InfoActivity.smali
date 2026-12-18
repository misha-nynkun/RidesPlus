.class public final Lorg/suchacharmthing/rides/InfoActivity;
.super Le/j;
.source "InfoActivity.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Le/j;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackClick(Landroid/view/View;)V
    .registers 2

    .line 23
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/InfoActivity;->finish()V

    .line 24
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 11
    invoke-super {p0, p1}, Le/j;->onCreate(Landroid/os/Bundle;)V

    .line 12
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->apply(Landroid/app/Activity;)V

    .line 13
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/InfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "layout"

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/InfoActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "activity_info"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 14
    if-nez p1, :cond_1c

    .line 15
    invoke-virtual {p0}, Lorg/suchacharmthing/rides/InfoActivity;->finish()V

    .line 16
    return-void

    .line 18
    :cond_1c
    invoke-virtual {p0, p1}, Lorg/suchacharmthing/rides/InfoActivity;->setContentView(I)V

    .line 19
    invoke-static {p0}, Lorg/suchacharmthing/rides/UiMotion;->enterScreen(Landroid/app/Activity;)V

    .line 20
    return-void
.end method
