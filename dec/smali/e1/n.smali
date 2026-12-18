.class public final Le1/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/app/TimePickerDialog$OnTimeSetListener;


# instance fields
.field public final synthetic a:Le1/o;


# direct methods
.method public constructor <init>(Le1/o;)V
    .locals 0

    .line 1
    iput-object p1, p0, Le1/n;->a:Le1/o;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onTimeSet(Landroid/widget/TimePicker;II)V
    .locals 3

    .line 1
    const/4 p1, 0x1

    .line 2
    const/4 v0, 0x0

    .line 3
    sget-object v1, Le1/r;->U:Le1/c;

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    iput-object v2, v1, Le1/c;->s:Ljava/lang/Integer;

    .line 12
    .line 13
    sget-object v1, Le1/r;->U:Le1/c;

    .line 14
    .line 15
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    iput-object v2, v1, Le1/c;->t:Ljava/lang/Integer;

    .line 20
    .line 21
    sget-object v1, Le1/r;->V:Lorg/suchacharmthing/rides/CardActivity;

    .line 22
    .line 23
    invoke-static {v1}, Le1/i;->d(Landroid/content/Context;)Le1/i;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    sget-object v2, Le1/r;->U:Le1/c;

    .line 28
    .line 29
    invoke-virtual {v1, v2}, Le1/i;->a(Le1/c;)V

    .line 30
    .line 31
    .line 32
    :cond_0
    iget-object v1, p0, Le1/n;->a:Le1/o;

    .line 33
    .line 34
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object p2

    .line 38
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object p3

    .line 42
    const/4 v2, 0x2

    .line 43
    new-array v2, v2, [Ljava/lang/Object;

    .line 44
    .line 45
    aput-object p2, v2, v0

    .line 46
    .line 47
    aput-object p3, v2, p1

    .line 48
    .line 49
    const p2, 0x7f1000e1

    .line 50
    .line 51
    .line 52
    iget-object p3, v1, Le1/o;->e:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast p3, Le1/r;

    .line 55
    .line 56
    invoke-virtual {p3, p2, v2}, Landroidx/fragment/app/p;->m(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p2

    .line 60
    iget-object p3, v1, Le1/o;->b:Landroid/view/View;

    .line 61
    .line 62
    check-cast p3, Landroid/widget/TextView;

    .line 63
    .line 64
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    .line 66
    .line 67
    sget-object p2, Le1/r;->U:Le1/c;

    .line 68
    .line 69
    if-eqz p2, :cond_1

    .line 70
    .line 71
    iget-object p2, p2, Le1/c;->q:Ljava/lang/Integer;

    .line 72
    .line 73
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 74
    .line 75
    .line 76
    move-result p2

    .line 77
    if-ne p2, p1, :cond_1

    .line 78
    .line 79
    sget-object p1, Le1/r;->U:Le1/c;

    .line 80
    .line 81
    iget-object p2, p1, Le1/c;->e:Ljava/lang/Long;

    .line 82
    .line 83
    iget-object p1, p1, Le1/c;->r:Ljava/lang/Integer;

    .line 84
    .line 85
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 86
    .line 87
    .line 88
    move-result p1

    .line 89
    sget-object p3, Le1/r;->U:Le1/c;

    .line 90
    .line 91
    iget-object p3, p3, Le1/c;->s:Ljava/lang/Integer;

    .line 92
    .line 93
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 94
    .line 95
    .line 96
    move-result p3

    .line 97
    sget-object v2, Le1/r;->U:Le1/c;

    .line 98
    .line 99
    iget-object v2, v2, Le1/c;->t:Ljava/lang/Integer;

    .line 100
    .line 101
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 102
    .line 103
    .line 104
    move-result v2

    .line 105
    invoke-static {p2, p1, p3, v2}, Le1/k;->h(Ljava/lang/Long;III)Ljava/lang/Long;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 110
    .line 111
    .line 112
    move-result-wide p1

    .line 113
    iget-object p3, v1, Le1/o;->d:Ljava/lang/Object;

    .line 114
    .line 115
    check-cast p3, Landroid/app/PendingIntent;

    .line 116
    .line 117
    iget-object v1, v1, Le1/o;->c:Ljava/lang/Object;

    .line 118
    .line 119
    check-cast v1, Landroid/app/AlarmManager;

    .line 120
    .line 121
    invoke-virtual {v1, v0, p1, p2, p3}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    .line 122
    .line 123
    .line 124
    :cond_1
    return-void
.end method
