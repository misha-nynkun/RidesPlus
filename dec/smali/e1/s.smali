.class public Le1/s;
.super Landroidx/fragment/app/p;
.source "SourceFile"


# static fields
.field public static T:I

.field public static U:Ljava/lang/Long;

.field public static V:I

.field public static W:Ljava/lang/Long;

.field public static X:Ljava/lang/Long;

.field public static Y:Ljava/lang/Long;

.field public static Z:Ljava/lang/Long;

.field public static a0:Ljava/lang/Long;

.field public static b0:Ljava/lang/Long;

.field public static c0:Lorg/suchacharmthing/rides/CardActivity;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/p;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final q(Landroid/os/Bundle;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/p;->q(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Landroidx/fragment/app/p;->g:Landroid/os/Bundle;

    .line 5
    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    const-string v0, "type"

    .line 9
    .line 10
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    sput p1, Le1/s;->T:I

    .line 15
    .line 16
    iget-object p1, p0, Landroidx/fragment/app/p;->g:Landroid/os/Bundle;

    .line 17
    .line 18
    const-string v0, "resource"

    .line 19
    .line 20
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    .line 21
    .line 22
    .line 23
    move-result-wide v0

    .line 24
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    sput-object p1, Le1/s;->U:Ljava/lang/Long;

    .line 29
    .line 30
    iget-object p1, p0, Landroidx/fragment/app/p;->g:Landroid/os/Bundle;

    .line 31
    .line 32
    const-string v0, "busCounter"

    .line 33
    .line 34
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    sput p1, Le1/s;->V:I

    .line 39
    .line 40
    iget-object p1, p0, Landroidx/fragment/app/p;->g:Landroid/os/Bundle;

    .line 41
    .line 42
    const-string v0, "troykaResource"

    .line 43
    .line 44
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    .line 45
    .line 46
    .line 47
    move-result-wide v0

    .line 48
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    sput-object p1, Le1/s;->W:Ljava/lang/Long;

    .line 53
    .line 54
    iget-object p1, p0, Landroidx/fragment/app/p;->g:Landroid/os/Bundle;

    .line 55
    .line 56
    const-string v0, "date"

    .line 57
    .line 58
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    .line 59
    .line 60
    .line 61
    move-result-wide v0

    .line 62
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    sput-object p1, Le1/s;->X:Ljava/lang/Long;

    .line 67
    .line 68
    iget-object p1, p0, Landroidx/fragment/app/p;->g:Landroid/os/Bundle;

    .line 69
    .line 70
    const-string v0, "bsk_start"

    .line 71
    .line 72
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    .line 73
    .line 74
    .line 75
    move-result-wide v0

    .line 76
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    sput-object p1, Le1/s;->Y:Ljava/lang/Long;

    .line 81
    .line 82
    iget-object p1, p0, Landroidx/fragment/app/p;->g:Landroid/os/Bundle;

    .line 83
    .line 84
    const-string v0, "bsk_end"

    .line 85
    .line 86
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    .line 87
    .line 88
    .line 89
    move-result-wide v0

    .line 90
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    sput-object p1, Le1/s;->Z:Ljava/lang/Long;

    .line 95
    .line 96
    iget-object p1, p0, Landroidx/fragment/app/p;->g:Landroid/os/Bundle;

    .line 97
    .line 98
    const-string v0, "bsk_next_start"

    .line 99
    .line 100
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    .line 101
    .line 102
    .line 103
    move-result-wide v0

    .line 104
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    sput-object p1, Le1/s;->a0:Ljava/lang/Long;

    .line 109
    .line 110
    iget-object p1, p0, Landroidx/fragment/app/p;->g:Landroid/os/Bundle;

    .line 111
    .line 112
    const-string v0, "bsk_next_end"

    .line 113
    .line 114
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    .line 115
    .line 116
    .line 117
    move-result-wide v0

    .line 118
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 119
    .line 120
    .line 121
    move-result-object p1

    .line 122
    sput-object p1, Le1/s;->b0:Ljava/lang/Long;

    .line 123
    .line 124
    :cond_0
    return-void
.end method

.method public final r(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8

    .line 1
    const/4 v0, 0x1

    .line 2
    sget v1, Le1/s;->T:I

    .line 3
    .line 4
    const v2, 0x7f0c0039

    .line 5
    .line 6
    .line 7
    const/4 v3, 0x3

    .line 8
    const/4 v4, 0x2

    .line 9
    if-eq v1, v0, :cond_2

    .line 10
    .line 11
    if-eq v1, v4, :cond_1

    .line 12
    .line 13
    if-eq v1, v3, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const v2, 0x7f0c0038

    .line 17
    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_1
    const v2, 0x7f0c003a

    .line 21
    .line 22
    .line 23
    :cond_2
    :goto_0
    const/4 v1, 0x0

    .line 24
    invoke-virtual {p1, v2, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    sget-object p2, Le1/s;->c0:Lorg/suchacharmthing/rides/CardActivity;

    .line 29
    .line 30
    sget-object v2, Le1/s;->X:Ljava/lang/Long;

    .line 31
    .line 32
    sget-object v5, Le1/k;->a:Ljava/util/TimeZone;

    .line 33
    .line 34
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 35
    .line 36
    .line 37
    move-result-wide v5

    .line 38
    invoke-static {p2, v5, v6, v1}, Landroid/text/format/DateUtils;->getRelativeTimeSpanString(Landroid/content/Context;JZ)Ljava/lang/CharSequence;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p2

    .line 46
    new-instance v2, Le1/q;

    .line 47
    .line 48
    const v5, 0x7f090205

    .line 49
    .line 50
    .line 51
    invoke-direct {v2, p1, v5, p2, v0}, Le1/q;-><init>(Landroid/view/View;ILjava/lang/String;I)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 55
    .line 56
    .line 57
    sget p2, Le1/s;->T:I

    .line 58
    .line 59
    const v2, 0x7f090217

    .line 60
    .line 61
    .line 62
    if-eq p2, v0, :cond_8

    .line 63
    .line 64
    if-eq p2, v4, :cond_7

    .line 65
    .line 66
    if-eq p2, v3, :cond_3

    .line 67
    .line 68
    goto/16 :goto_2

    .line 69
    .line 70
    :cond_3
    const p2, 0x7f09016b

    .line 71
    .line 72
    .line 73
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 74
    .line 75
    .line 76
    move-result-object p2

    .line 77
    check-cast p2, Landroid/widget/ProgressBar;

    .line 78
    .line 79
    const v3, 0x7f09016e

    .line 80
    .line 81
    .line 82
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 83
    .line 84
    .line 85
    move-result-object v3

    .line 86
    check-cast v3, Landroid/widget/ProgressBar;

    .line 87
    .line 88
    sget-object v4, Le1/s;->Y:Ljava/lang/Long;

    .line 89
    .line 90
    sget-object v5, Le1/s;->Z:Ljava/lang/Long;

    .line 91
    .line 92
    invoke-static {v4, v5}, Le1/k;->p(Ljava/lang/Long;Ljava/lang/Long;)I

    .line 93
    .line 94
    .line 95
    move-result v4

    .line 96
    sget-object v5, Le1/s;->a0:Ljava/lang/Long;

    .line 97
    .line 98
    sget-object v6, Le1/s;->b0:Ljava/lang/Long;

    .line 99
    .line 100
    invoke-static {v5, v6}, Le1/k;->p(Ljava/lang/Long;Ljava/lang/Long;)I

    .line 101
    .line 102
    .line 103
    move-result v5

    .line 104
    if-eqz v4, :cond_4

    .line 105
    .line 106
    if-eqz v5, :cond_4

    .line 107
    .line 108
    new-instance v6, Ljava/lang/StringBuilder;

    .line 109
    .line 110
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 111
    .line 112
    .line 113
    invoke-static {v4}, Le1/k;->b(I)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v7

    .line 117
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    .line 119
    .line 120
    const-string v7, "\n+ "

    .line 121
    .line 122
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    .line 124
    .line 125
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object v6

    .line 132
    goto :goto_1

    .line 133
    :cond_4
    if-eqz v4, :cond_5

    .line 134
    .line 135
    invoke-static {v4}, Le1/k;->b(I)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v6

    .line 139
    goto :goto_1

    .line 140
    :cond_5
    invoke-static {v5}, Le1/k;->b(I)Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    move-result-object v6

    .line 144
    :goto_1
    new-instance v7, Le1/q;

    .line 145
    .line 146
    invoke-direct {v7, p1, v2, v6, v0}, Le1/q;-><init>(Landroid/view/View;ILjava/lang/String;I)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {p1, v7}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 150
    .line 151
    .line 152
    if-eqz p2, :cond_6

    .line 153
    .line 154
    invoke-virtual {p2, v4}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 155
    .line 156
    .line 157
    :cond_6
    if-eqz v3, :cond_9

    .line 158
    .line 159
    if-eqz v5, :cond_9

    .line 160
    .line 161
    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v3, v5}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 165
    .line 166
    .line 167
    goto :goto_2

    .line 168
    :cond_7
    sget-object p2, Le1/s;->U:Ljava/lang/Long;

    .line 169
    .line 170
    invoke-static {p2}, Le1/k;->g(Ljava/lang/Long;)Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object p2

    .line 174
    new-instance v1, Le1/q;

    .line 175
    .line 176
    invoke-direct {v1, p1, v2, p2, v0}, Le1/q;-><init>(Landroid/view/View;ILjava/lang/String;I)V

    .line 177
    .line 178
    .line 179
    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 180
    .line 181
    .line 182
    sget-object p2, Le1/s;->U:Ljava/lang/Long;

    .line 183
    .line 184
    sget v1, Le1/s;->V:I

    .line 185
    .line 186
    new-instance v2, LA/d;

    .line 187
    .line 188
    invoke-direct {v2, p1, p2, v1}, LA/d;-><init>(Landroid/view/View;Ljava/lang/Long;I)V

    .line 189
    .line 190
    .line 191
    invoke-virtual {p1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 192
    .line 193
    .line 194
    sget-object p2, Le1/s;->W:Ljava/lang/Long;

    .line 195
    .line 196
    invoke-static {p2}, Le1/k;->g(Ljava/lang/Long;)Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object p2

    .line 200
    new-instance v1, Le1/q;

    .line 201
    .line 202
    const v2, 0x7f09021e

    .line 203
    .line 204
    .line 205
    invoke-direct {v1, p1, v2, p2, v0}, Le1/q;-><init>(Landroid/view/View;ILjava/lang/String;I)V

    .line 206
    .line 207
    .line 208
    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 209
    .line 210
    .line 211
    goto :goto_2

    .line 212
    :cond_8
    sget-object p2, Le1/s;->U:Ljava/lang/Long;

    .line 213
    .line 214
    invoke-static {p2}, Le1/k;->g(Ljava/lang/Long;)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object p2

    .line 218
    new-instance v1, Le1/q;

    .line 219
    .line 220
    invoke-direct {v1, p1, v2, p2, v0}, Le1/q;-><init>(Landroid/view/View;ILjava/lang/String;I)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 224
    .line 225
    .line 226
    sget-object p2, Le1/s;->U:Ljava/lang/Long;

    .line 227
    .line 228
    sget v0, Le1/s;->V:I

    .line 229
    .line 230
    new-instance v1, LA/d;

    .line 231
    .line 232
    invoke-direct {v1, p1, p2, v0}, LA/d;-><init>(Landroid/view/View;Ljava/lang/Long;I)V

    .line 233
    .line 234
    .line 235
    invoke-virtual {p1, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 236
    .line 237
    .line 238
    :cond_9
    :goto_2
    return-object p1
.end method
