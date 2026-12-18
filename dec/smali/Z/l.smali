.class public final LZ/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LZ/l;->a:I

    iput-object p2, p0, LZ/l;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    iget v0, p0, LZ/l;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object p1, p0, LZ/l;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    .line 9
    .line 10
    iget-object p1, p1, Landroidx/appcompat/widget/Toolbar;->L:Ll/q1;

    .line 11
    .line 12
    if-nez p1, :cond_0

    .line 13
    .line 14
    const/4 p1, 0x0

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    iget-object p1, p1, Ll/q1;->b:Lk/o;

    .line 17
    .line 18
    :goto_0
    if-eqz p1, :cond_1

    .line 19
    .line 20
    invoke-virtual {p1}, Lk/o;->collapseActionView()Z

    .line 21
    .line 22
    .line 23
    :cond_1
    return-void

    .line 24
    :pswitch_0
    iget-object p1, p0, LZ/l;->b:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p1, Lj/a;

    .line 27
    .line 28
    invoke-virtual {p1}, Lj/a;->a()V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :pswitch_1
    new-instance p1, Landroid/content/Intent;

    .line 33
    .line 34
    const-string v0, "android.settings.NFC_SETTINGS"

    .line 35
    .line 36
    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    const/high16 v0, 0x10000000

    .line 40
    .line 41
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 42
    .line 43
    .line 44
    iget-object v0, p0, LZ/l;->b:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast v0, Lorg/suchacharmthing/rides/MainActivity;

    .line 47
    .line 48
    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :pswitch_2
    iget-object v0, p0, LZ/l;->b:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast v0, Le/h;

    .line 55
    .line 56
    iget-object v1, v0, Le/h;->i:Landroid/widget/Button;

    .line 57
    .line 58
    if-ne p1, v1, :cond_2

    .line 59
    .line 60
    iget-object v1, v0, Le/h;->k:Landroid/os/Message;

    .line 61
    .line 62
    if-eqz v1, :cond_2

    .line 63
    .line 64
    invoke-static {v1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    goto :goto_1

    .line 69
    :cond_2
    iget-object v1, v0, Le/h;->l:Landroid/widget/Button;

    .line 70
    .line 71
    if-ne p1, v1, :cond_3

    .line 72
    .line 73
    iget-object v1, v0, Le/h;->n:Landroid/os/Message;

    .line 74
    .line 75
    if-eqz v1, :cond_3

    .line 76
    .line 77
    invoke-static {v1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    goto :goto_1

    .line 82
    :cond_3
    iget-object v1, v0, Le/h;->o:Landroid/widget/Button;

    .line 83
    .line 84
    if-ne p1, v1, :cond_4

    .line 85
    .line 86
    iget-object p1, v0, Le/h;->q:Landroid/os/Message;

    .line 87
    .line 88
    if-eqz p1, :cond_4

    .line 89
    .line 90
    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    goto :goto_1

    .line 95
    :cond_4
    const/4 p1, 0x0

    .line 96
    :goto_1
    if-eqz p1, :cond_5

    .line 97
    .line 98
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 99
    .line 100
    .line 101
    :cond_5
    iget-object p1, v0, Le/h;->F:LZ/s;

    .line 102
    .line 103
    const/4 v1, 0x1

    .line 104
    iget-object v0, v0, Le/h;->b:Le/i;

    .line 105
    .line 106
    invoke-virtual {p1, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 111
    .line 112
    .line 113
    return-void

    .line 114
    :pswitch_3
    iget-object p1, p0, LZ/l;->b:Ljava/lang/Object;

    .line 115
    .line 116
    check-cast p1, Lcom/google/android/material/datepicker/l;

    .line 117
    .line 118
    iget-object v0, p1, Lcom/google/android/material/datepicker/l;->y0:Landroid/widget/Button;

    .line 119
    .line 120
    invoke-virtual {p1}, Lcom/google/android/material/datepicker/l;->M()V

    .line 121
    .line 122
    .line 123
    const/4 p1, 0x0

    .line 124
    throw p1

    .line 125
    :pswitch_4
    iget-object p1, p0, LZ/l;->b:Ljava/lang/Object;

    .line 126
    .line 127
    check-cast p1, Lcom/google/android/material/datepicker/j;

    .line 128
    .line 129
    iget v0, p1, Lcom/google/android/material/datepicker/j;->X:I

    .line 130
    .line 131
    const/4 v1, 0x2

    .line 132
    const/4 v2, 0x1

    .line 133
    if-ne v0, v1, :cond_6

    .line 134
    .line 135
    invoke-virtual {p1, v2}, Lcom/google/android/material/datepicker/j;->M(I)V

    .line 136
    .line 137
    .line 138
    goto :goto_2

    .line 139
    :cond_6
    if-ne v0, v2, :cond_7

    .line 140
    .line 141
    invoke-virtual {p1, v1}, Lcom/google/android/material/datepicker/j;->M(I)V

    .line 142
    .line 143
    .line 144
    :cond_7
    :goto_2
    return-void

    .line 145
    :pswitch_5
    iget-object v0, p0, LZ/l;->b:Ljava/lang/Object;

    .line 146
    .line 147
    check-cast v0, Landroidx/preference/Preference;

    .line 148
    .line 149
    invoke-virtual {v0, p1}, Landroidx/preference/Preference;->s(Landroid/view/View;)V

    .line 150
    .line 151
    .line 152
    return-void

    .line 153
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
