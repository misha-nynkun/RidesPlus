.class public final Le1/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/view/View;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/view/View;I)V
    .locals 0

    .line 1
    iput p3, p0, Le1/f;->a:I

    iput-object p1, p0, Le1/f;->c:Ljava/lang/Object;

    iput-object p2, p0, Le1/f;->b:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 1
    const/4 p1, 0x1

    .line 2
    const/4 p2, 0x0

    .line 3
    iget-object v0, p0, Le1/f;->c:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v1, p0, Le1/f;->b:Landroid/view/View;

    .line 6
    .line 7
    iget v2, p0, Le1/f;->a:I

    .line 8
    .line 9
    packed-switch v2, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    check-cast v1, Landroid/widget/NumberPicker;

    .line 13
    .line 14
    invoke-virtual {v1}, Landroid/widget/NumberPicker;->getValue()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    sget-object v2, Le1/r;->U:Le1/c;

    .line 19
    .line 20
    if-eqz v2, :cond_0

    .line 21
    .line 22
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    iput-object v3, v2, Le1/c;->r:Ljava/lang/Integer;

    .line 27
    .line 28
    sget-object v2, Le1/r;->V:Lorg/suchacharmthing/rides/CardActivity;

    .line 29
    .line 30
    invoke-static {v2}, Le1/i;->d(Landroid/content/Context;)Le1/i;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    sget-object v3, Le1/r;->U:Le1/c;

    .line 35
    .line 36
    invoke-virtual {v2, v3}, Le1/i;->a(Le1/c;)V

    .line 37
    .line 38
    .line 39
    :cond_0
    check-cast v0, Le1/o;

    .line 40
    .line 41
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    invoke-static {v1}, Le1/k;->n(I)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    const/4 v3, 0x2

    .line 50
    new-array v3, v3, [Ljava/lang/Object;

    .line 51
    .line 52
    aput-object v2, v3, p2

    .line 53
    .line 54
    aput-object v1, v3, p1

    .line 55
    .line 56
    const v1, 0x7f1000de

    .line 57
    .line 58
    .line 59
    iget-object v2, v0, Le1/o;->e:Ljava/lang/Object;

    .line 60
    .line 61
    check-cast v2, Le1/r;

    .line 62
    .line 63
    invoke-virtual {v2, v1, v3}, Landroidx/fragment/app/p;->m(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    iget-object v2, v0, Le1/o;->b:Landroid/view/View;

    .line 68
    .line 69
    check-cast v2, Landroid/widget/TextView;

    .line 70
    .line 71
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    .line 73
    .line 74
    sget-object v1, Le1/r;->U:Le1/c;

    .line 75
    .line 76
    if-eqz v1, :cond_1

    .line 77
    .line 78
    iget-object v1, v1, Le1/c;->q:Ljava/lang/Integer;

    .line 79
    .line 80
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 81
    .line 82
    .line 83
    move-result v1

    .line 84
    if-ne v1, p1, :cond_1

    .line 85
    .line 86
    sget-object p1, Le1/r;->U:Le1/c;

    .line 87
    .line 88
    iget-object v1, p1, Le1/c;->e:Ljava/lang/Long;

    .line 89
    .line 90
    iget-object p1, p1, Le1/c;->r:Ljava/lang/Integer;

    .line 91
    .line 92
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 93
    .line 94
    .line 95
    move-result p1

    .line 96
    sget-object v2, Le1/r;->U:Le1/c;

    .line 97
    .line 98
    iget-object v2, v2, Le1/c;->s:Ljava/lang/Integer;

    .line 99
    .line 100
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 101
    .line 102
    .line 103
    move-result v2

    .line 104
    sget-object v3, Le1/r;->U:Le1/c;

    .line 105
    .line 106
    iget-object v3, v3, Le1/c;->t:Ljava/lang/Integer;

    .line 107
    .line 108
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 109
    .line 110
    .line 111
    move-result v3

    .line 112
    invoke-static {v1, p1, v2, v3}, Le1/k;->h(Ljava/lang/Long;III)Ljava/lang/Long;

    .line 113
    .line 114
    .line 115
    move-result-object p1

    .line 116
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 117
    .line 118
    .line 119
    move-result-wide v1

    .line 120
    iget-object p1, v0, Le1/o;->d:Ljava/lang/Object;

    .line 121
    .line 122
    check-cast p1, Landroid/app/PendingIntent;

    .line 123
    .line 124
    iget-object v0, v0, Le1/o;->c:Ljava/lang/Object;

    .line 125
    .line 126
    check-cast v0, Landroid/app/AlarmManager;

    .line 127
    .line 128
    invoke-virtual {v0, p2, v1, v2, p1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    .line 129
    .line 130
    .line 131
    :cond_1
    return-void

    .line 132
    :pswitch_0
    check-cast v0, Lorg/suchacharmthing/rides/CardActivity;

    .line 133
    .line 134
    iget-object p1, v0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 135
    .line 136
    check-cast v1, Landroid/widget/EditText;

    .line 137
    .line 138
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 139
    .line 140
    .line 141
    move-result-object p2

    .line 142
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object p2

    .line 146
    iput-object p2, p1, Le1/c;->d:Ljava/lang/String;

    .line 147
    .line 148
    sget-object p1, Lorg/suchacharmthing/rides/CardActivity;->z:Lorg/suchacharmthing/rides/CardActivity;

    .line 149
    .line 150
    invoke-static {p1}, Le1/i;->d(Landroid/content/Context;)Le1/i;

    .line 151
    .line 152
    .line 153
    move-result-object p1

    .line 154
    iget-object p2, v0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 155
    .line 156
    invoke-virtual {p1, p2}, Le1/i;->a(Le1/c;)V

    .line 157
    .line 158
    .line 159
    iget-object p1, v0, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 160
    .line 161
    iget-object p1, p1, Le1/c;->d:Ljava/lang/String;

    .line 162
    .line 163
    new-instance p2, Le1/a;

    .line 164
    .line 165
    const v1, 0x7f090203

    .line 166
    .line 167
    .line 168
    invoke-direct {p2, v0, v1, p1}, Le1/a;-><init>(Le1/b;ILjava/lang/String;)V

    .line 169
    .line 170
    .line 171
    invoke-virtual {v0, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 172
    .line 173
    .line 174
    return-void

    .line 175
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
