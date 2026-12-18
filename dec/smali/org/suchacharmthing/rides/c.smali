.class public final Lorg/suchacharmthing/rides/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LZ/o;


# instance fields
.field public final synthetic a:Lorg/suchacharmthing/rides/SettingsActivity$a;


# direct methods
.method public constructor <init>(Lorg/suchacharmthing/rides/SettingsActivity$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lorg/suchacharmthing/rides/c;->a:Lorg/suchacharmthing/rides/SettingsActivity$a;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final b(Landroidx/preference/Preference;)V
    .locals 3

    iget-object v0, p1, Landroidx/preference/Preference;->l:Ljava/lang/String;

    const-string v1, "appearance"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_info

    sget-object v0, Lorg/suchacharmthing/rides/SettingsActivity;->t:Lorg/suchacharmthing/rides/SettingsActivity;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lorg/suchacharmthing/rides/AppearanceActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_info
    const-string v1, "info"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_fork

    sget-object v0, Lorg/suchacharmthing/rides/SettingsActivity;->t:Lorg/suchacharmthing/rides/SettingsActivity;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lorg/suchacharmthing/rides/InfoActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_fork
    sget-object v0, Lorg/suchacharmthing/rides/SettingsActivity;->t:Lorg/suchacharmthing/rides/SettingsActivity;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lorg/suchacharmthing/rides/InfoActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
