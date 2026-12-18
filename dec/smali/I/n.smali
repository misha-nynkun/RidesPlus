.class public final LI/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/view/View;LL/t0;LC/i;Landroid/animation/ValueAnimator;)V
    .locals 0

    const/4 p2, 0x1

    iput p2, p0, LI/n;->a:I

    .line 3
    iput-object p1, p0, LI/n;->b:Ljava/lang/Object;

    iput-object p3, p0, LI/n;->c:Ljava/lang/Object;

    iput-object p4, p0, LI/n;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/ProgressBar;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, LI/n;->a:I

    .line 2
    iput-object p1, p0, LI/n;->b:Ljava/lang/Object;

    iput-object p2, p0, LI/n;->c:Ljava/lang/Object;

    iput-object p3, p0, LI/n;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, LI/n;->a:I

    iput-object p2, p0, LI/n;->b:Ljava/lang/Object;

    iput-object p3, p0, LI/n;->c:Ljava/lang/Object;

    iput-object p1, p0, LI/n;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 12

    .line 1
    const/4 v0, 0x2

    .line 2
    const/4 v1, 0x1

    .line 3
    const/4 v2, 0x0

    .line 4
    iget-object v3, p0, LI/n;->d:Ljava/lang/Object;

    .line 5
    .line 6
    iget-object v4, p0, LI/n;->c:Ljava/lang/Object;

    .line 7
    .line 8
    iget-object v5, p0, LI/n;->b:Ljava/lang/Object;

    .line 9
    .line 10
    iget v6, p0, LI/n;->a:I

    .line 11
    .line 12
    packed-switch v6, :pswitch_data_0

    .line 13
    .line 14
    .line 15
    check-cast v5, Landroid/view/View;

    .line 16
    .line 17
    check-cast v4, Landroid/widget/FrameLayout;

    .line 18
    .line 19
    check-cast v3, Lm0/a;

    .line 20
    .line 21
    invoke-virtual {v3, v5, v4}, Lm0/a;->f(Landroid/view/View;Landroid/widget/FrameLayout;)V

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :pswitch_0
    check-cast v5, Landroid/widget/LinearLayout;

    .line 26
    .line 27
    if-eqz v5, :cond_4

    .line 28
    .line 29
    sget-object v6, Le1/r;->U:Le1/c;

    .line 30
    .line 31
    iget-object v7, v6, Le1/c;->m:Ljava/lang/Long;

    .line 32
    .line 33
    iget-object v8, v6, Le1/c;->n:Ljava/lang/Long;

    .line 34
    .line 35
    iget-object v9, v6, Le1/c;->o:Ljava/lang/Long;

    .line 36
    .line 37
    iget-object v10, v6, Le1/c;->p:Ljava/lang/Integer;

    .line 38
    .line 39
    iget-object v6, v6, Le1/c;->h:Ljava/lang/Long;

    .line 40
    .line 41
    invoke-static {v7}, Le1/k;->q(Ljava/lang/Long;)Ljava/lang/Integer;

    .line 42
    .line 43
    .line 44
    move-result-object v11

    .line 45
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    .line 46
    .line 47
    .line 48
    move-result v11

    .line 49
    if-nez v11, :cond_0

    .line 50
    .line 51
    const/4 v6, 0x0

    .line 52
    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    .line 54
    .line 55
    .line 56
    move-result v10

    .line 57
    if-eqz v10, :cond_2

    .line 58
    .line 59
    if-eq v10, v1, :cond_2

    .line 60
    .line 61
    if-eq v10, v0, :cond_1

    .line 62
    .line 63
    invoke-virtual {v6, v9}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result v6

    .line 67
    goto :goto_0

    .line 68
    :cond_1
    invoke-virtual {v6, v8}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    move-result v6

    .line 72
    goto :goto_0

    .line 73
    :cond_2
    invoke-virtual {v6, v7}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v6

    .line 77
    :goto_0
    if-eqz v6, :cond_3

    .line 78
    .line 79
    const/4 v6, 0x0

    .line 80
    goto :goto_1

    .line 81
    :cond_3
    const/16 v6, 0x8

    .line 82
    .line 83
    :goto_1
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    .line 84
    .line 85
    .line 86
    :cond_4
    check-cast v4, Landroid/widget/TextView;

    .line 87
    .line 88
    if-eqz v4, :cond_5

    .line 89
    .line 90
    sget-object v5, Le1/r;->U:Le1/c;

    .line 91
    .line 92
    iget-object v5, v5, Le1/c;->m:Ljava/lang/Long;

    .line 93
    .line 94
    invoke-static {v5}, Le1/k;->q(Ljava/lang/Long;)Ljava/lang/Integer;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 99
    .line 100
    .line 101
    move-result v5

    .line 102
    div-int/lit8 v6, v5, 0x3c

    .line 103
    .line 104
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 105
    .line 106
    .line 107
    move-result-object v6

    .line 108
    rem-int/lit8 v7, v5, 0x3c

    .line 109
    .line 110
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 111
    .line 112
    .line 113
    move-result-object v7

    .line 114
    new-array v0, v0, [Ljava/lang/Object;

    .line 115
    .line 116
    aput-object v6, v0, v2

    .line 117
    .line 118
    aput-object v7, v0, v1

    .line 119
    .line 120
    const-string v1, "%d:%02d"

    .line 121
    .line 122
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    .line 128
    .line 129
    check-cast v3, Landroid/widget/ProgressBar;

    .line 130
    .line 131
    if-eqz v3, :cond_5

    .line 132
    .line 133
    invoke-virtual {v3, v5}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 134
    .line 135
    .line 136
    :cond_5
    sget-object v0, Le1/r;->W:Landroid/os/Handler;

    .line 137
    .line 138
    const-wide/16 v1, 0x3e8

    .line 139
    .line 140
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 141
    .line 142
    .line 143
    return-void

    .line 144
    :pswitch_1
    check-cast v5, Ljava/util/ArrayList;

    .line 145
    .line 146
    check-cast v4, Landroidx/fragment/app/O;

    .line 147
    .line 148
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 149
    .line 150
    .line 151
    move-result v0

    .line 152
    if-eqz v0, :cond_6

    .line 153
    .line 154
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 155
    .line 156
    .line 157
    check-cast v3, Landroidx/fragment/app/h;

    .line 158
    .line 159
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 160
    .line 161
    .line 162
    iget-object v0, v4, Landroidx/fragment/app/O;->c:Landroidx/fragment/app/p;

    .line 163
    .line 164
    iget-object v0, v0, Landroidx/fragment/app/p;->F:Landroid/view/View;

    .line 165
    .line 166
    iget v1, v4, Landroidx/fragment/app/O;->a:I

    .line 167
    .line 168
    invoke-static {v0, v1}, Landroidx/activity/d;->a(Landroid/view/View;I)V

    .line 169
    .line 170
    .line 171
    :cond_6
    return-void

    .line 172
    :pswitch_2
    check-cast v4, LC/i;

    .line 173
    .line 174
    check-cast v5, Landroid/view/View;

    .line 175
    .line 176
    invoke-static {v5, v4}, LL/o0;->h(Landroid/view/View;LC/i;)V

    .line 177
    .line 178
    .line 179
    check-cast v3, Landroid/animation/ValueAnimator;

    .line 180
    .line 181
    invoke-virtual {v3}, Landroid/animation/ValueAnimator;->start()V

    .line 182
    .line 183
    .line 184
    return-void

    .line 185
    :pswitch_3
    :try_start_0
    check-cast v5, LI/f;

    .line 186
    .line 187
    invoke-virtual {v5}, LI/f;->call()Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 191
    goto :goto_2

    .line 192
    :catch_0
    const/4 v0, 0x0

    .line 193
    :goto_2
    new-instance v1, LA/d;

    .line 194
    .line 195
    check-cast v4, LI/g;

    .line 196
    .line 197
    const/4 v2, 0x4

    .line 198
    invoke-direct {v1, v4, v2, v0}, LA/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 199
    .line 200
    .line 201
    check-cast v3, Landroid/os/Handler;

    .line 202
    .line 203
    invoke-virtual {v3, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 204
    .line 205
    .line 206
    return-void

    .line 207
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
