.class public final LZ/e;
.super Landroidx/preference/Preference;
.source "SourceFile"


# instance fields
.field public final N:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;J)V
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    invoke-direct {p0, p1, v1}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 4
    .line 5
    .line 6
    const p1, 0x7f0c0031

    .line 7
    .line 8
    .line 9
    iput p1, p0, Landroidx/preference/Preference;->E:I

    .line 10
    .line 11
    iget-object p1, p0, Landroidx/preference/Preference;->a:Landroid/content/Context;

    .line 12
    .line 13
    const v2, 0x7f080098

    .line 14
    .line 15
    .line 16
    invoke-static {p1, v2}, LP/i;->s(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    iget-object v4, p0, Landroidx/preference/Preference;->k:Landroid/graphics/drawable/Drawable;

    .line 21
    .line 22
    if-eq v4, v3, :cond_0

    .line 23
    .line 24
    iput-object v3, p0, Landroidx/preference/Preference;->k:Landroid/graphics/drawable/Drawable;

    .line 25
    .line 26
    iput v0, p0, Landroidx/preference/Preference;->j:I

    .line 27
    .line 28
    invoke-virtual {p0}, Landroidx/preference/Preference;->h()V

    .line 29
    .line 30
    .line 31
    :cond_0
    iput v2, p0, Landroidx/preference/Preference;->j:I

    .line 32
    .line 33
    const v2, 0x7f100061

    .line 34
    .line 35
    .line 36
    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    iget-object v2, p0, Landroidx/preference/Preference;->h:Ljava/lang/CharSequence;

    .line 41
    .line 42
    invoke-static {p1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    if-nez v2, :cond_1

    .line 47
    .line 48
    iput-object p1, p0, Landroidx/preference/Preference;->h:Ljava/lang/CharSequence;

    .line 49
    .line 50
    invoke-virtual {p0}, Landroidx/preference/Preference;->h()V

    .line 51
    .line 52
    .line 53
    :cond_1
    iget p1, p0, Landroidx/preference/Preference;->g:I

    .line 54
    .line 55
    const/16 v2, 0x3e7

    .line 56
    .line 57
    if-eq v2, p1, :cond_2

    .line 58
    .line 59
    iput v2, p0, Landroidx/preference/Preference;->g:I

    .line 60
    .line 61
    iget-object p1, p0, Landroidx/preference/Preference;->G:LZ/x;

    .line 62
    .line 63
    if-eqz p1, :cond_2

    .line 64
    .line 65
    iget-object v2, p1, LZ/x;->g:Landroid/os/Handler;

    .line 66
    .line 67
    iget-object p1, p1, LZ/x;->h:LP/b;

    .line 68
    .line 69
    invoke-virtual {v2, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 73
    .line 74
    .line 75
    :cond_2
    new-instance p1, Ljava/util/ArrayList;

    .line 76
    .line 77
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 78
    .line 79
    .line 80
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 81
    .line 82
    .line 83
    move-result-object p2

    .line 84
    :cond_3
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 85
    .line 86
    .line 87
    move-result v2

    .line 88
    if-eqz v2, :cond_7

    .line 89
    .line 90
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object v2

    .line 94
    check-cast v2, Landroidx/preference/Preference;

    .line 95
    .line 96
    iget-object v3, v2, Landroidx/preference/Preference;->h:Ljava/lang/CharSequence;

    .line 97
    .line 98
    instance-of v4, v2, Landroidx/preference/PreferenceGroup;

    .line 99
    .line 100
    if-eqz v4, :cond_4

    .line 101
    .line 102
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 103
    .line 104
    .line 105
    move-result v5

    .line 106
    if-nez v5, :cond_4

    .line 107
    .line 108
    move-object v5, v2

    .line 109
    check-cast v5, Landroidx/preference/PreferenceGroup;

    .line 110
    .line 111
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    :cond_4
    iget-object v5, v2, Landroidx/preference/Preference;->I:Landroidx/preference/PreferenceGroup;

    .line 115
    .line 116
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 117
    .line 118
    .line 119
    move-result v5

    .line 120
    if-eqz v5, :cond_5

    .line 121
    .line 122
    if-eqz v4, :cond_3

    .line 123
    .line 124
    check-cast v2, Landroidx/preference/PreferenceGroup;

    .line 125
    .line 126
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    goto :goto_0

    .line 130
    :cond_5
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 131
    .line 132
    .line 133
    move-result v2

    .line 134
    if-nez v2, :cond_3

    .line 135
    .line 136
    if-nez v1, :cond_6

    .line 137
    .line 138
    move-object v1, v3

    .line 139
    goto :goto_0

    .line 140
    :cond_6
    const/4 v2, 0x2

    .line 141
    new-array v2, v2, [Ljava/lang/Object;

    .line 142
    .line 143
    aput-object v1, v2, v0

    .line 144
    .line 145
    const/4 v1, 0x1

    .line 146
    aput-object v3, v2, v1

    .line 147
    .line 148
    iget-object v1, p0, Landroidx/preference/Preference;->a:Landroid/content/Context;

    .line 149
    .line 150
    const v3, 0x7f100103

    .line 151
    .line 152
    .line 153
    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    move-result-object v1

    .line 157
    goto :goto_0

    .line 158
    :cond_7
    invoke-virtual {p0, v1}, Landroidx/preference/Preference;->v(Ljava/lang/CharSequence;)V

    .line 159
    .line 160
    .line 161
    const-wide/32 p1, 0xf4240

    .line 162
    .line 163
    .line 164
    add-long/2addr p3, p1

    .line 165
    iput-wide p3, p0, LZ/e;->N:J

    .line 166
    .line 167
    return-void
.end method


# virtual methods
.method public final d()J
    .locals 2

    .line 1
    iget-wide v0, p0, LZ/e;->N:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public final l(LZ/B;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroidx/preference/Preference;->l(LZ/B;)V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p1, LZ/B;->w:Z

    .line 6
    .line 7
    return-void
.end method
