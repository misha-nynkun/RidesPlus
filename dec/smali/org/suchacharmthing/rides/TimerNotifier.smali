.class public final Lorg/suchacharmthing/rides/TimerNotifier;
.super Ljava/lang/Object;
.source "TimerNotifier.java"


# static fields
.field public static final ACTION_STOP:Ljava/lang/String; = "org.suchacharmthing.rides.TIMER_STOP"

.field public static final ACTION_TICK:Ljava/lang/String; = "org.suchacharmthing.rides.TIMER_TICK"

.field private static final ALARM_REQUEST:I = 0x1e1f

.field public static final CHANNEL_ID:Ljava/lang/String; = "transfer_timer"

.field private static final NOTIFICATION_ID:I = 0x1e20


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cancel(Landroid/content/Context;)V
    .registers 3

    .line 90
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 91
    if-eqz v0, :cond_f

    const/16 v1, 0x1e20

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 93
    :cond_f
    goto :goto_11

    .line 92
    :catchall_10
    move-exception v0

    .line 95
    :goto_11
    :try_start_11
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 96
    if-eqz v0, :cond_22

    invoke-static {p0}, Lorg/suchacharmthing/rides/TimerNotifier;->tickIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V
    :try_end_22
    .catchall {:try_start_11 .. :try_end_22} :catchall_23

    .line 98
    :cond_22
    goto :goto_24

    .line 97
    :catchall_23
    move-exception v0

    .line 99
    :goto_24
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 100
    const-string v0, "timer_expiry"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 101
    const-string v0, "timer_fare"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 102
    const-string v0, "timer_name"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 103
    const-string v0, "timer_card"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 104
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 105
    return-void
.end method

.method private static ensureChannel(Landroid/content/Context;)V
    .registers 5

    .line 177
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_7

    return-void

    .line 178
    :cond_7
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 179
    if-eqz p0, :cond_39

    const-string v0, "transfer_timer"

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    if-eqz v1, :cond_1a

    goto :goto_39

    .line 180
    :cond_1a
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "\u041f\u0435\u0440\u0435\u0441\u0430\u0434\u043e\u0447\u043d\u044b\u0439 \u0442\u0430\u0439\u043c\u0435\u0440"

    const/4 v3, 0x2

    invoke-direct {v1, v0, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 182
    const-string v0, "\u0422\u0438\u0445\u0438\u0439 \u043e\u0442\u0441\u0447\u0451\u0442 60 \u043c\u0438\u043d\u0443\u0442 \u043f\u043e\u0441\u043b\u0435 \u043f\u043e\u0435\u0437\u0434\u043a\u0438 \u0432 \u043d\u0430\u0437\u0435\u043c\u043d\u043e\u043c \u0442\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442\u0435"

    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 183
    const/4 v0, 0x0

    invoke-virtual {v1, v0, v0}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 184
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 185
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 186
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 187
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 188
    return-void

    .line 179
    :cond_39
    :goto_39
    return-void
.end method

.method public static ensurePermission(Landroid/app/Activity;)V
    .registers 4

    .line 31
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_1d

    if-nez p0, :cond_b

    goto :goto_1d

    .line 33
    :cond_b
    :try_start_b
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1a

    .line 35
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1e21

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_1a
    .catchall {:try_start_b .. :try_end_1a} :catchall_1b

    .line 39
    :cond_1a
    goto :goto_1c

    .line 38
    :catchall_1b
    move-exception p0

    .line 40
    :goto_1c
    return-void

    .line 31
    :cond_1d
    :goto_1d
    return-void
.end method

.method public static format(J)Ljava/lang/String;
    .registers 7

    .line 219
    const-wide/16 v0, 0x3e8

    div-long/2addr p0, v0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    .line 220
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-wide/16 v1, 0x3c

    div-long v3, p0, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    rem-long/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object v3, p1, v1

    const/4 v1, 0x1

    aput-object p0, p1, v1

    const-string p0, "%d:%02d"

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static icon(Landroid/content/Context;)I
    .registers 4

    .line 212
    nop

    .line 213
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 214
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 213
    const-string v1, "ic_timer_notification"

    const-string v2, "drawable"

    invoke-virtual {v0, v1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 215
    if-eqz p0, :cond_14

    goto :goto_17

    :cond_14
    const p0, 0x108005e

    :goto_17
    return p0
.end method

.method public static onCardRead(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 11

    .line 44
    invoke-static {p1}, Lorg/suchacharmthing/rides/CardTimer;->from(Ljava/lang/Object;)Lorg/suchacharmthing/rides/CardTimer;

    move-result-object p1

    .line 45
    if-eqz p1, :cond_85

    iget v0, p1, Lorg/suchacharmthing/rides/CardTimer;->type:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_d

    goto/16 :goto_85

    .line 49
    :cond_d
    invoke-virtual {p1}, Lorg/suchacharmthing/rides/CardTimer;->active()Z

    move-result v0

    const-string v1, "timer_card"

    const-string v2, ""

    if-eqz v0, :cond_6b

    invoke-virtual {p1}, Lorg/suchacharmthing/rides/CardTimer;->matchesCurrentRide()Z

    move-result v0

    if-nez v0, :cond_1e

    goto :goto_6b

    .line 57
    :cond_1e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p1}, Lorg/suchacharmthing/rides/CardTimer;->secondsLeft()I

    move-result v0

    int-to-long v5, v0

    const-wide/16 v7, 0x3e8

    mul-long/2addr v5, v7

    add-long/2addr v3, v5

    .line 58
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 59
    const-string v5, "timer_expiry"

    invoke-interface {v0, v5, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 60
    const-string v5, "timer_fare"

    invoke-virtual {p1}, Lorg/suchacharmthing/rides/CardTimer;->nextFare()I

    move-result v6

    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 61
    iget-object v5, p1, Lorg/suchacharmthing/rides/CardTimer;->name:Ljava/lang/String;

    if-nez v5, :cond_47

    move-object v5, v2

    goto :goto_49

    :cond_47
    iget-object v5, p1, Lorg/suchacharmthing/rides/CardTimer;->name:Ljava/lang/String;

    :goto_49
    const-string v6, "timer_name"

    invoke-interface {v0, v6, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 62
    iget-object v5, p1, Lorg/suchacharmthing/rides/CardTimer;->number:Ljava/lang/String;

    if-nez v5, :cond_53

    goto :goto_55

    :cond_53
    iget-object v2, p1, Lorg/suchacharmthing/rides/CardTimer;->number:Ljava/lang/String;

    :goto_55
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 63
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 64
    invoke-virtual {p1}, Lorg/suchacharmthing/rides/CardTimer;->nextFare()I

    move-result v0

    iget-object p1, p1, Lorg/suchacharmthing/rides/CardTimer;->name:Ljava/lang/String;

    invoke-static {p0, v3, v4, v0, p1}, Lorg/suchacharmthing/rides/TimerNotifier;->show(Landroid/content/Context;JILjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6a

    invoke-static {p0}, Lorg/suchacharmthing/rides/TimerNotifier;->schedule(Landroid/content/Context;)V

    .line 65
    :cond_6a
    return-void

    .line 52
    :cond_6b
    :goto_6b
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 53
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 54
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_81

    iget-object p1, p1, Lorg/suchacharmthing/rides/CardTimer;->number:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_84

    :cond_81
    invoke-static {p0}, Lorg/suchacharmthing/rides/TimerNotifier;->cancel(Landroid/content/Context;)V

    .line 55
    :cond_84
    return-void

    .line 46
    :cond_85
    :goto_85
    invoke-static {p0}, Lorg/suchacharmthing/rides/TimerNotifier;->cancel(Landroid/content/Context;)V

    .line 47
    return-void
.end method

.method private static piFlags()I
    .registers 1

    .line 206
    nop

    .line 207
    nop

    .line 206
    const/high16 v0, 0xc000000

    return v0
.end method

.method public static reschedule(Landroid/content/Context;)V
    .registers 7

    .line 78
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 79
    const-string v1, "timer_expiry"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 80
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v4, v0, v4

    if-lez v4, :cond_1b

    .line 81
    invoke-static {p0}, Lorg/suchacharmthing/rides/TimerNotifier;->update(Landroid/content/Context;)V

    .line 82
    invoke-static {p0}, Lorg/suchacharmthing/rides/TimerNotifier;->schedule(Landroid/content/Context;)V

    goto :goto_22

    .line 83
    :cond_1b
    cmp-long v0, v0, v2

    if-eqz v0, :cond_22

    .line 84
    invoke-static {p0}, Lorg/suchacharmthing/rides/TimerNotifier;->cancel(Landroid/content/Context;)V

    .line 86
    :cond_22
    :goto_22
    return-void
.end method

.method private static schedule(Landroid/content/Context;)V
    .registers 9

    .line 192
    :try_start_0
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/app/AlarmManager;

    .line 193
    if-nez v1, :cond_c

    return-void

    .line 194
    :cond_c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    add-long/2addr v2, v4

    .line 195
    invoke-static {p0}, Lorg/suchacharmthing/rides/TimerNotifier;->tickIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v7

    move-wide v3, v2

    const/4 v2, 0x1

    const-wide/16 v5, 0x2710

    invoke-virtual/range {v1 .. v7}, Landroid/app/AlarmManager;->setRepeating(IJJLandroid/app/PendingIntent;)V
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    .line 197
    goto :goto_20

    .line 196
    :catchall_1f
    move-exception v0

    .line 198
    :goto_20
    return-void
.end method

.method private static show(Landroid/content/Context;JILjava/lang/String;)Z
    .registers 12

    .line 108
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x0

    if-lt v0, v1, :cond_13

    .line 110
    :try_start_7
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_11

    if-eqz v0, :cond_10

    .line 111
    return v2

    .line 114
    :cond_10
    goto :goto_13

    .line 112
    :catchall_11
    move-exception p0

    .line 113
    return v2

    .line 117
    :cond_13
    :goto_13
    :try_start_13
    invoke-static {p0}, Lorg/suchacharmthing/rides/TimerNotifier;->ensureChannel(Landroid/content/Context;)V

    .line 118
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    .line 119
    invoke-static {p1, p2}, Lorg/suchacharmthing/rides/TimerNotifier;->format(J)Ljava/lang/String;

    move-result-object v3

    .line 120
    if-gtz p3, :cond_2a

    const-string p3, "\u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0430\u044f \u043f\u043e\u0435\u0437\u0434\u043a\u0430 \u0431\u0435\u0441\u043f\u043b\u0430\u0442\u043d\u043e"

    goto :goto_43

    :cond_2a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0430\u044f \u043f\u043e\u0435\u0437\u0434\u043a\u0430 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v4, " \u20bd"

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 121
    :goto_43
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0414\u043e \u043e\u0431\u043d\u0443\u043b\u0435\u043d\u0438\u044f "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 122
    const-string v3, "\u0422\u0430\u0440\u0438\u0444 \u00ab60 \u043c\u0438\u043d\u0443\u0442\u00bb \u0430\u043a\u0442\u0438\u0432\u0435\u043d"

    .line 123
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz p4, :cond_88

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_74

    goto :goto_88

    :cond_74
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\n\u041a\u0430\u0440\u0442\u0430: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    goto :goto_8a

    :cond_88
    :goto_88
    const-string p4, ""

    :goto_8a
    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 126
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-lt v4, v5, :cond_a0

    .line 127
    new-instance v4, Landroid/app/Notification$Builder;

    const-string v5, "transfer_timer"

    invoke-direct {v4, p0, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_a5

    .line 129
    :cond_a0
    new-instance v4, Landroid/app/Notification$Builder;

    invoke-direct {v4, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 131
    :goto_a5
    invoke-static {p0}, Lorg/suchacharmthing/rides/TimerNotifier;->icon(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 132
    invoke-virtual {v4, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 133
    invoke-virtual {v4, p3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 134
    const/4 p3, 0x1

    invoke-virtual {v4, p3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 135
    invoke-virtual {v4, v2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 136
    const/4 v3, 0x0

    invoke-virtual {v4, v3}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;)Landroid/app/Notification$Builder;

    .line 137
    invoke-virtual {v4, v3}, Landroid/app/Notification$Builder;->setVibrate([J)Landroid/app/Notification$Builder;

    .line 138
    const-wide/16 v5, 0x3e8

    div-long/2addr p1, v5

    const-wide/16 v5, 0xe10

    invoke-static {v5, v6, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    long-to-int p1, p1

    const/16 p2, 0xe10

    invoke-virtual {v4, p2, p1, v2}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    .line 139
    nop

    .line 140
    new-instance p1, Landroid/app/Notification$BigTextStyle;

    invoke-direct {p1}, Landroid/app/Notification$BigTextStyle;-><init>()V

    invoke-virtual {p1, p4}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 141
    invoke-virtual {v4, p3}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    .line 142
    const/4 p1, -0x1

    invoke-virtual {v4, p1}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    .line 144
    nop

    .line 145
    invoke-virtual {v4, v2}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 147
    nop

    .line 148
    const-string p1, "status"

    invoke-virtual {v4, p1}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 149
    invoke-virtual {v4, v2}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    .line 150
    const-string p1, "colorPrimary"

    const p2, -0xd182ce

    invoke-static {p0, p1, p2}, Lorg/suchacharmthing/rides/ThemeManager;->color(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    .line 151
    invoke-virtual {v4, p1}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    .line 154
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 155
    if-eqz p1, :cond_120

    .line 156
    const/high16 p2, 0x14000000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 157
    invoke-static {}, Lorg/suchacharmthing/rides/TimerNotifier;->piFlags()I

    move-result p2

    const/16 p4, 0x1e1e

    invoke-static {p0, p4, p1, p2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 159
    :cond_120
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lorg/suchacharmthing/rides/TimerReceiver;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "org.suchacharmthing.rides.TIMER_STOP"

    .line 160
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-static {}, Lorg/suchacharmthing/rides/TimerNotifier;->piFlags()I

    move-result p2

    .line 159
    const/16 p4, 0x1e22

    invoke-static {p0, p4, p1, p2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 161
    nop

    .line 162
    new-instance p2, Landroid/app/Notification$Action$Builder;

    .line 163
    invoke-static {p0}, Lorg/suchacharmthing/rides/TimerNotifier;->icon(Landroid/content/Context;)I

    move-result p4

    const-string v0, "\u0421\u043a\u0440\u044b\u0442\u044c"

    invoke-direct {p2, p4, v0, p1}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    .line 162
    invoke-virtual {v4, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 167
    const-string p1, "notification"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 168
    if-nez p0, :cond_155

    return v2

    .line 169
    :cond_155
    invoke-virtual {v4}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    const/16 p2, 0x1e20

    invoke-virtual {p0, p2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_15e
    .catchall {:try_start_13 .. :try_end_15e} :catchall_15f

    .line 170
    return p3

    .line 171
    :catchall_15f
    move-exception p0

    .line 172
    return v2
.end method

.method private static tickIntent(Landroid/content/Context;)Landroid/app/PendingIntent;
    .registers 4

    .line 201
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lorg/suchacharmthing/rides/TimerReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "org.suchacharmthing.rides.TIMER_TICK"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 202
    const/16 v1, 0x1e1f

    invoke-static {}, Lorg/suchacharmthing/rides/TimerNotifier;->piFlags()I

    move-result v2

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method public static update(Landroid/content/Context;)V
    .registers 7

    .line 68
    invoke-static {p0}, Lorg/suchacharmthing/rides/ThemeManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 69
    const-string v1, "timer_expiry"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 70
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v3, v1, v3

    if-gtz v3, :cond_18

    .line 71
    invoke-static {p0}, Lorg/suchacharmthing/rides/TimerNotifier;->cancel(Landroid/content/Context;)V

    .line 72
    return-void

    .line 74
    :cond_18
    const-string v3, "timer_fare"

    const/16 v4, 0xe

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "timer_name"

    const-string v5, ""

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v1, v2, v3, v0}, Lorg/suchacharmthing/rides/TimerNotifier;->show(Landroid/content/Context;JILjava/lang/String;)Z

    .line 75
    return-void
.end method
