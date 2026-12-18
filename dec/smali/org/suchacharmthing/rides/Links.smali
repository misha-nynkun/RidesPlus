.class public final Lorg/suchacharmthing/rides/Links;
.super Ljava/lang/Object;
.source "Links.java"


# static fields
.field public static final CHANNEL:Ljava/lang/String; = "https://t.me/Rides_SPB"

.field public static final FOURPDA:Ljava/lang/String; = "https://4pda.to/forum/index.php?showtopic=1131867#entry146552488"

.field public static final SHRIMP:Ljava/lang/String; = "https://t.me/ShrimpAgent?start=ref_uGIC7MPF0O"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static donate(Landroid/app/Activity;)V
    .registers 1

    .line 42
    invoke-static {p0}, Lorg/suchacharmthing/rides/Links;->openChannel(Landroid/app/Activity;)V

    .line 43
    return-void
.end method

.method public static openChannel(Landroid/app/Activity;)V
    .registers 2

    .line 21
    const-string v0, "https://t.me/Rides_SPB"

    invoke-static {p0, v0}, Lorg/suchacharmthing/rides/Links;->openUrl(Landroid/app/Activity;Ljava/lang/String;)V

    .line 22
    return-void
.end method

.method public static openFourpda(Landroid/app/Activity;)V
    .registers 2

    .line 25
    const-string v0, "https://4pda.to/forum/index.php?showtopic=1131867#entry146552488"

    invoke-static {p0, v0}, Lorg/suchacharmthing/rides/Links;->openUrl(Landroid/app/Activity;Ljava/lang/String;)V

    .line 26
    return-void
.end method

.method public static openShrimp(Landroid/app/Activity;)V
    .registers 2

    .line 29
    const-string v0, "https://t.me/ShrimpAgent?start=ref_uGIC7MPF0O"

    invoke-static {p0, v0}, Lorg/suchacharmthing/rides/Links;->openUrl(Landroid/app/Activity;Ljava/lang/String;)V

    .line 30
    return-void
.end method

.method public static openTelegram(Landroid/app/Activity;)V
    .registers 1

    .line 17
    invoke-static {p0}, Lorg/suchacharmthing/rides/Links;->openChannel(Landroid/app/Activity;)V

    .line 18
    return-void
.end method

.method private static openUrl(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 4

    .line 33
    if-nez p0, :cond_3

    return-void

    .line 35
    :cond_3
    :try_start_3
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_11
    .catch Landroid/content/ActivityNotFoundException; {:try_start_3 .. :try_end_11} :catch_12

    .line 38
    goto :goto_1d

    .line 36
    :catch_12
    move-exception p1

    .line 37
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0443"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 39
    :goto_1d
    return-void
.end method
