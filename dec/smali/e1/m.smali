.class public final Le1/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic a:Landroid/app/AlarmManager;

.field public final synthetic b:Landroid/app/PendingIntent;


# direct methods
.method public constructor <init>(Landroid/app/AlarmManager;Landroid/app/PendingIntent;)V
    .locals 0

    .line 1
    iput-object p1, p0, Le1/m;->a:Landroid/app/AlarmManager;

    .line 2
    .line 3
    iput-object p2, p0, Le1/m;->b:Landroid/app/PendingIntent;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 5

    .line 1
    new-instance p1, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v0, " state = "

    .line 4
    .line 5
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    const-string v0, "TAG =========== "

    .line 16
    .line 17
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    iget-object p1, p0, Le1/m;->b:Landroid/app/PendingIntent;

    .line 21
    .line 22
    const/4 v0, 0x0

    .line 23
    iget-object v1, p0, Le1/m;->a:Landroid/app/AlarmManager;

    .line 24
    .line 25
    if-eqz p2, :cond_1

    .line 26
    .line 27
    sget-object p2, Le1/r;->U:Le1/c;

    .line 28
    .line 29
    if-eqz p2, :cond_0

    .line 30
    .line 31
    const/4 v2, 0x1

    .line 32
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    iput-object v2, p2, Le1/c;->q:Ljava/lang/Integer;

    .line 37
    .line 38
    :cond_0
    if-eqz v1, :cond_3

    .line 39
    .line 40
    sget-object p2, Le1/r;->U:Le1/c;

    .line 41
    .line 42
    iget-object v2, p2, Le1/c;->e:Ljava/lang/Long;

    .line 43
    .line 44
    iget-object p2, p2, Le1/c;->r:Ljava/lang/Integer;

    .line 45
    .line 46
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 47
    .line 48
    .line 49
    move-result p2

    .line 50
    sget-object v3, Le1/r;->U:Le1/c;

    .line 51
    .line 52
    iget-object v3, v3, Le1/c;->s:Ljava/lang/Integer;

    .line 53
    .line 54
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 55
    .line 56
    .line 57
    move-result v3

    .line 58
    sget-object v4, Le1/r;->U:Le1/c;

    .line 59
    .line 60
    iget-object v4, v4, Le1/c;->t:Ljava/lang/Integer;

    .line 61
    .line 62
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 63
    .line 64
    .line 65
    move-result v4

    .line 66
    invoke-static {v2, p2, v3, v4}, Le1/k;->h(Ljava/lang/Long;III)Ljava/lang/Long;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 71
    .line 72
    .line 73
    move-result-wide v2

    .line 74
    invoke-virtual {v1, v0, v2, v3, p1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    .line 75
    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_1
    sget-object p2, Le1/r;->U:Le1/c;

    .line 79
    .line 80
    if-eqz p2, :cond_2

    .line 81
    .line 82
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    iput-object v0, p2, Le1/c;->q:Ljava/lang/Integer;

    .line 87
    .line 88
    :cond_2
    if-eqz v1, :cond_3

    .line 89
    .line 90
    invoke-virtual {v1, p1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 91
    .line 92
    .line 93
    :cond_3
    :goto_0
    sget-object p1, Le1/r;->U:Le1/c;

    .line 94
    .line 95
    if-eqz p1, :cond_4

    .line 96
    .line 97
    sget-object p1, Le1/r;->V:Lorg/suchacharmthing/rides/CardActivity;

    .line 98
    .line 99
    invoke-static {p1}, Le1/i;->d(Landroid/content/Context;)Le1/i;

    .line 100
    .line 101
    .line 102
    move-result-object p1

    .line 103
    sget-object p2, Le1/r;->U:Le1/c;

    .line 104
    .line 105
    invoke-virtual {p1, p2}, Le1/i;->a(Le1/c;)V

    .line 106
    .line 107
    .line 108
    :cond_4
    return-void
.end method
