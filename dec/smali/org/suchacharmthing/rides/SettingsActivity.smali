.class public Lorg/suchacharmthing/rides/SettingsActivity;
.super Le/j;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/suchacharmthing/rides/SettingsActivity$a;
    }
.end annotation


# static fields
.field public static t:Lorg/suchacharmthing/rides/SettingsActivity;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Le/j;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static r(Ljava/lang/String;)Landroid/content/Intent;
    .locals 3

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    sget-object v1, Lorg/suchacharmthing/rides/SettingsActivity;->t:Lorg/suchacharmthing/rides/SettingsActivity;

    .line 4
    .line 5
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    new-instance v2, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string p0, "?id="

    .line 18
    .line 19
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    const-string v1, "android.intent.action.VIEW"

    .line 34
    .line 35
    invoke-direct {v0, v1, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 36
    .line 37
    .line 38
    const/high16 p0, 0x48080000    # 139264.0f

    .line 39
    .line 40
    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 41
    .line 42
    .line 43
    return-object v0
.end method


# virtual methods
.method public onBackClick(Landroid/view/View;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroidx/activity/i;->onBackPressed()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 1
    sput-object p0, Lorg/suchacharmthing/rides/SettingsActivity;->t:Lorg/suchacharmthing/rides/SettingsActivity;

    .line 2
    .line 3
    invoke-super {p0, p1}, Le/j;->onCreate(Landroid/os/Bundle;)V
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->apply(Landroid/app/Activity;)V


    .line 4
    .line 5
    .line 6
    const p1, 0x7f0c008a

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, p1}, Le/j;->setContentView(I)V

    .line 10
    .line 11
    .line 12
    iget-object p1, p0, Le/j;->n:LD/g;

    .line 13
    .line 14
    iget-object p1, p1, LD/g;->b:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p1, Landroidx/fragment/app/s;

    .line 17
    .line 18
    iget-object p1, p1, Landroidx/fragment/app/s;->B:Landroidx/fragment/app/E;

    .line 19
    .line 20
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    new-instance v0, Landroidx/fragment/app/a;

    .line 24
    .line 25
    invoke-direct {v0, p1}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/E;)V

    .line 26
    .line 27
    .line 28
    new-instance p1, Lorg/suchacharmthing/rides/SettingsActivity$a;

    .line 29
    .line 30
    invoke-direct {p1}, Lorg/suchacharmthing/rides/SettingsActivity$a;-><init>()V

    .line 31
    .line 32
    .line 33
    const/4 v1, 0x2

    .line 34
    const/4 v2, 0x0

    .line 35
    const v3, 0x7f0901a5

    .line 36
    .line 37
    .line 38
    invoke-virtual {v0, v3, p1, v2, v1}, Landroidx/fragment/app/a;->e(ILandroidx/fragment/app/p;Ljava/lang/String;I)V

    .line 39
    .line 40
    .line 41
    const/4 p1, 0x0

    .line 42
    invoke-virtual {v0, p1}, Landroidx/fragment/app/a;->d(Z)I

    .line 43
    .line 44
    .line 45
    const p1, 0x7f0901a6

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, p1}, Le/j;->findViewById(I)Landroid/view/View;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    invoke-virtual {p0}, Le/j;->getResources()Landroid/content/res/Resources;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    const v2, 0x7f0a0044

    .line 61
    .line 62
    .line 63
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    const v2, 0x7f090146

    .line 68
    .line 69
    .line 70
    invoke-virtual {p0, v2}, Le/j;->findViewById(I)Landroid/view/View;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    check-cast v2, Landroidx/core/widget/NestedScrollView;

    .line 75
    .line 76
    new-instance v3, Le1/d;

    .line 77
    .line 78
    const/4 v4, 0x1

    .line 79
    invoke-direct {v3, p1, v0, v1, v4}, Le1/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v2, v3}, Landroidx/core/widget/NestedScrollView;->setOnScrollChangeListener(LP/o;)V

    .line 83
    .line 84
    .line 85
    return-void
.end method
