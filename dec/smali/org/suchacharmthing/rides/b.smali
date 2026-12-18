.class public final Lorg/suchacharmthing/rides/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ/n;


# instance fields
.field public final synthetic a:Lorg/suchacharmthing/rides/SettingsActivity$a;


# direct methods
.method public constructor <init>(Lorg/suchacharmthing/rides/SettingsActivity$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/suchacharmthing/rides/b;->a:Lorg/suchacharmthing/rides/SettingsActivity$a;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(Ljava/io/Serializable;)V
    .locals 6

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    sget-object v1, Lorg/suchacharmthing/rides/SettingsActivity;->t:Lorg/suchacharmthing/rides/SettingsActivity;

    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    const/4 v0, 0x1

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 v0, 0x2

    .line 15
    :goto_0
    sget-object v2, Lorg/suchacharmthing/rides/SettingsActivity;->t:Lorg/suchacharmthing/rides/SettingsActivity;

    .line 16
    .line 17
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    new-instance v3, Landroid/content/ComponentName;

    .line 22
    .line 23
    sget-object v4, Lorg/suchacharmthing/rides/SettingsActivity;->t:Lorg/suchacharmthing/rides/SettingsActivity;

    .line 24
    .line 25
    const-class v5, Lorg/suchacharmthing/rides/BackgroundReadingActivity;

    .line 26
    .line 27
    invoke-direct {v3, v4, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v2, v3, v0, v1}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    if-eqz p1, :cond_1

    .line 38
    .line 39
    new-instance p1, LI/j;

    .line 40
    .line 41
    sget-object v0, Lorg/suchacharmthing/rides/SettingsActivity;->t:Lorg/suchacharmthing/rides/SettingsActivity;

    .line 42
    .line 43
    invoke-direct {p1, v0}, LI/j;-><init>(Landroid/content/Context;)V

    .line 44
    .line 45
    .line 46
    iget-object v0, p0, Lorg/suchacharmthing/rides/b;->a:Lorg/suchacharmthing/rides/SettingsActivity$a;

    .line 47
    .line 48
    const v1, 0x7f100021

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0, v1}, Landroidx/fragment/app/p;->l(I)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    iget-object v2, p1, LI/j;->b:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v2, Le/f;

    .line 58
    .line 59
    iput-object v1, v2, Le/f;->d:Ljava/lang/CharSequence;

    .line 60
    .line 61
    const v1, 0x7f100020

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0, v1}, Landroidx/fragment/app/p;->l(I)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    iput-object v1, v2, Le/f;->f:Ljava/lang/CharSequence;

    .line 69
    .line 70
    const v1, 0x7f10001f

    .line 71
    .line 72
    .line 73
    invoke-virtual {v0, v1}, Landroidx/fragment/app/p;->l(I)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    iput-object v0, v2, Le/f;->g:Ljava/lang/CharSequence;

    .line 78
    .line 79
    const/4 v0, 0x0

    .line 80
    iput-object v0, v2, Le/f;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 81
    .line 82
    invoke-virtual {p1}, LI/j;->a()Le/i;

    .line 83
    .line 84
    .line 85
    move-result-object p1

    .line 86
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 87
    .line 88
    .line 89
    :cond_1
    return-void
.end method
