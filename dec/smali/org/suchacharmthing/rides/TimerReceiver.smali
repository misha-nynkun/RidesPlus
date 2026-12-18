.class public final Lorg/suchacharmthing/rides/TimerReceiver;
.super Landroid/content/BroadcastReceiver;
.source "TimerReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 10
    if-nez p2, :cond_3

    return-void

    .line 11
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 13
    :try_start_7
    const-string v0, "org.suchacharmthing.rides.TIMER_TICK"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 14
    invoke-static {p1}, Lorg/suchacharmthing/rides/TimerNotifier;->update(Landroid/content/Context;)V

    goto :goto_2a

    .line 15
    :cond_13
    const-string v0, "org.suchacharmthing.rides.TIMER_STOP"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 16
    invoke-static {p1}, Lorg/suchacharmthing/rides/TimerNotifier;->cancel(Landroid/content/Context;)V

    goto :goto_2a

    .line 17
    :cond_1f
    const-string v0, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2a

    .line 18
    invoke-static {p1}, Lorg/suchacharmthing/rides/TimerNotifier;->reschedule(Landroid/content/Context;)V
    :try_end_2a
    .catchall {:try_start_7 .. :try_end_2a} :catchall_2b

    .line 21
    :cond_2a
    :goto_2a
    goto :goto_2c

    .line 20
    :catchall_2b
    move-exception p1

    .line 22
    :goto_2c
    return-void
.end method
