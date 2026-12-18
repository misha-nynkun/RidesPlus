.class public abstract LZ/r;
.super Landroidx/fragment/app/l;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public h0:Landroidx/preference/DialogPreference;

.field public i0:Ljava/lang/CharSequence;

.field public j0:Ljava/lang/CharSequence;

.field public k0:Ljava/lang/CharSequence;

.field public l0:Ljava/lang/CharSequence;

.field public m0:I

.field public n0:Landroid/graphics/drawable/BitmapDrawable;

.field public o0:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/l;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final L()Landroid/app/Dialog;
    .locals 5

    .line 1
    const/4 v0, -0x2

    .line 2
    iput v0, p0, LZ/r;->o0:I

    .line 3
    .line 4
    new-instance v0, LI/j;

    .line 5
    .line 6
    invoke-virtual {p0}, Landroidx/fragment/app/p;->D()Landroid/content/Context;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-direct {v0, v1}, LI/j;-><init>(Landroid/content/Context;)V

    .line 11
    .line 12
    .line 13
    iget-object v1, p0, LZ/r;->i0:Ljava/lang/CharSequence;

    .line 14
    .line 15
    iget-object v2, v0, LI/j;->b:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v2, Le/f;

    .line 18
    .line 19
    iput-object v1, v2, Le/f;->d:Ljava/lang/CharSequence;

    .line 20
    .line 21
    iget-object v1, p0, LZ/r;->n0:Landroid/graphics/drawable/BitmapDrawable;

    .line 22
    .line 23
    iput-object v1, v2, Le/f;->c:Landroid/graphics/drawable/Drawable;

    .line 24
    .line 25
    iget-object v1, p0, LZ/r;->j0:Ljava/lang/CharSequence;

    .line 26
    .line 27
    iput-object v1, v2, Le/f;->g:Ljava/lang/CharSequence;

    .line 28
    .line 29
    iput-object p0, v2, Le/f;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 30
    .line 31
    iget-object v1, p0, LZ/r;->k0:Ljava/lang/CharSequence;

    .line 32
    .line 33
    iput-object v1, v2, Le/f;->i:Ljava/lang/CharSequence;

    .line 34
    .line 35
    iput-object p0, v2, Le/f;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 36
    .line 37
    invoke-virtual {p0}, Landroidx/fragment/app/p;->D()Landroid/content/Context;

    .line 38
    .line 39
    .line 40
    iget v1, p0, LZ/r;->m0:I

    .line 41
    .line 42
    const/4 v3, 0x0

    .line 43
    if-nez v1, :cond_0

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_0
    iget-object v4, p0, Landroidx/fragment/app/p;->K:Landroid/view/LayoutInflater;

    .line 47
    .line 48
    if-nez v4, :cond_1

    .line 49
    .line 50
    invoke-virtual {p0, v3}, Landroidx/fragment/app/l;->u(Landroid/os/Bundle;)Landroid/view/LayoutInflater;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    iput-object v4, p0, Landroidx/fragment/app/p;->K:Landroid/view/LayoutInflater;

    .line 55
    .line 56
    :cond_1
    invoke-virtual {v4, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    :goto_0
    if-eqz v3, :cond_2

    .line 61
    .line 62
    invoke-virtual {p0, v3}, LZ/r;->N(Landroid/view/View;)V

    .line 63
    .line 64
    .line 65
    iput-object v3, v2, Le/f;->o:Landroid/view/View;

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_2
    iget-object v1, p0, LZ/r;->l0:Ljava/lang/CharSequence;

    .line 69
    .line 70
    iput-object v1, v2, Le/f;->f:Ljava/lang/CharSequence;

    .line 71
    .line 72
    :goto_1
    invoke-virtual {p0, v0}, LZ/r;->P(LI/j;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0}, LI/j;->a()Le/i;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    instance-of v1, p0, LZ/d;

    .line 80
    .line 81
    if-eqz v1, :cond_4

    .line 82
    .line 83
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 88
    .line 89
    const/16 v3, 0x1e

    .line 90
    .line 91
    if-lt v2, v3, :cond_3

    .line 92
    .line 93
    invoke-static {v1}, LZ/q;->a(Landroid/view/Window;)V

    .line 94
    .line 95
    .line 96
    goto :goto_2

    .line 97
    :cond_3
    move-object v1, p0

    .line 98
    check-cast v1, LZ/d;

    .line 99
    .line 100
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    .line 101
    .line 102
    .line 103
    move-result-wide v2

    .line 104
    iput-wide v2, v1, LZ/d;->s0:J

    .line 105
    .line 106
    invoke-virtual {v1}, LZ/d;->Q()V

    .line 107
    .line 108
    .line 109
    :cond_4
    :goto_2
    return-object v0
.end method

.method public final M()Landroidx/preference/DialogPreference;
    .locals 3

    .line 1
    iget-object v0, p0, LZ/r;->h0:Landroidx/preference/DialogPreference;

    .line 2
    .line 3
    if-nez v0, :cond_3

    .line 4
    .line 5
    iget-object v0, p0, Landroidx/fragment/app/p;->g:Landroid/os/Bundle;

    .line 6
    .line 7
    if-eqz v0, :cond_2

    .line 8
    .line 9
    const-string v1, "key"

    .line 10
    .line 11
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {p0}, Landroidx/fragment/app/p;->n()Landroidx/fragment/app/p;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    check-cast v1, LZ/u;

    .line 20
    .line 21
    iget-object v1, v1, LZ/u;->U:LZ/z;

    .line 22
    .line 23
    const/4 v2, 0x0

    .line 24
    if-nez v1, :cond_0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    iget-object v1, v1, LZ/z;->g:Landroidx/preference/PreferenceScreen;

    .line 28
    .line 29
    if-nez v1, :cond_1

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_1
    invoke-virtual {v1, v0}, Landroidx/preference/PreferenceGroup;->y(Ljava/lang/String;)Landroidx/preference/Preference;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    :goto_0
    check-cast v2, Landroidx/preference/DialogPreference;

    .line 37
    .line 38
    iput-object v2, p0, LZ/r;->h0:Landroidx/preference/DialogPreference;

    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 42
    .line 43
    new-instance v1, Ljava/lang/StringBuilder;

    .line 44
    .line 45
    const-string v2, "Fragment "

    .line 46
    .line 47
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string v2, " does not have any arguments."

    .line 54
    .line 55
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    throw v0

    .line 66
    :cond_3
    :goto_1
    iget-object v0, p0, LZ/r;->h0:Landroidx/preference/DialogPreference;

    .line 67
    .line 68
    return-object v0
.end method

.method public N(Landroid/view/View;)V
    .locals 2

    .line 1
    const v0, 0x102000b

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    if-eqz p1, :cond_2

    .line 9
    .line 10
    iget-object v0, p0, LZ/r;->l0:Ljava/lang/CharSequence;

    .line 11
    .line 12
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-nez v1, :cond_1

    .line 17
    .line 18
    instance-of v1, p1, Landroid/widget/TextView;

    .line 19
    .line 20
    if-eqz v1, :cond_0

    .line 21
    .line 22
    move-object v1, p1

    .line 23
    check-cast v1, Landroid/widget/TextView;

    .line 24
    .line 25
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 26
    .line 27
    .line 28
    :cond_0
    const/4 v0, 0x0

    .line 29
    goto :goto_0

    .line 30
    :cond_1
    const/16 v0, 0x8

    .line 31
    .line 32
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    if-eq v1, v0, :cond_2

    .line 37
    .line 38
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 39
    .line 40
    .line 41
    :cond_2
    return-void
.end method

.method public abstract O(Z)V
.end method

.method public P(LI/j;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    iput p2, p0, LZ/r;->o0:I

    .line 2
    .line 3
    return-void
.end method

.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/l;->onDismiss(Landroid/content/DialogInterface;)V

    .line 2
    .line 3
    .line 4
    iget p1, p0, LZ/r;->o0:I

    .line 5
    .line 6
    const/4 v0, -0x1

    .line 7
    if-ne p1, v0, :cond_0

    .line 8
    .line 9
    const/4 p1, 0x1

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/4 p1, 0x0

    .line 12
    :goto_0
    invoke-virtual {p0, p1}, LZ/r;->O(Z)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public q(Landroid/os/Bundle;)V
    .locals 5

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/l;->q(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/p;->n()Landroidx/fragment/app/p;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    instance-of v1, v0, LZ/u;

    .line 9
    .line 10
    if-eqz v1, :cond_7

    .line 11
    .line 12
    check-cast v0, LZ/u;

    .line 13
    .line 14
    iget-object v1, p0, Landroidx/fragment/app/p;->g:Landroid/os/Bundle;

    .line 15
    .line 16
    if-eqz v1, :cond_6

    .line 17
    .line 18
    const-string v2, "key"

    .line 19
    .line 20
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    const/4 v2, 0x0

    .line 25
    if-nez p1, :cond_4

    .line 26
    .line 27
    iget-object p1, v0, LZ/u;->U:LZ/z;

    .line 28
    .line 29
    const/4 v0, 0x0

    .line 30
    if-nez p1, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    iget-object p1, p1, LZ/z;->g:Landroidx/preference/PreferenceScreen;

    .line 34
    .line 35
    if-nez p1, :cond_1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    invoke-virtual {p1, v1}, Landroidx/preference/PreferenceGroup;->y(Ljava/lang/String;)Landroidx/preference/Preference;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    :goto_0
    check-cast v0, Landroidx/preference/DialogPreference;

    .line 43
    .line 44
    iput-object v0, p0, LZ/r;->h0:Landroidx/preference/DialogPreference;

    .line 45
    .line 46
    iget-object p1, v0, Landroidx/preference/DialogPreference;->N:Ljava/lang/CharSequence;

    .line 47
    .line 48
    iput-object p1, p0, LZ/r;->i0:Ljava/lang/CharSequence;

    .line 49
    .line 50
    iget-object p1, v0, Landroidx/preference/DialogPreference;->Q:Ljava/lang/String;

    .line 51
    .line 52
    iput-object p1, p0, LZ/r;->j0:Ljava/lang/CharSequence;

    .line 53
    .line 54
    iget-object p1, v0, Landroidx/preference/DialogPreference;->R:Ljava/lang/String;

    .line 55
    .line 56
    iput-object p1, p0, LZ/r;->k0:Ljava/lang/CharSequence;

    .line 57
    .line 58
    iget-object p1, v0, Landroidx/preference/DialogPreference;->O:Ljava/lang/String;

    .line 59
    .line 60
    iput-object p1, p0, LZ/r;->l0:Ljava/lang/CharSequence;

    .line 61
    .line 62
    iget p1, v0, Landroidx/preference/DialogPreference;->S:I

    .line 63
    .line 64
    iput p1, p0, LZ/r;->m0:I

    .line 65
    .line 66
    iget-object p1, v0, Landroidx/preference/DialogPreference;->P:Landroid/graphics/drawable/Drawable;

    .line 67
    .line 68
    if-eqz p1, :cond_3

    .line 69
    .line 70
    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;

    .line 71
    .line 72
    if-eqz v0, :cond_2

    .line 73
    .line 74
    goto :goto_1

    .line 75
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    .line 80
    .line 81
    .line 82
    move-result v1

    .line 83
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 84
    .line 85
    invoke-static {v0, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    new-instance v1, Landroid/graphics/Canvas;

    .line 90
    .line 91
    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    .line 95
    .line 96
    .line 97
    move-result v3

    .line 98
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    .line 99
    .line 100
    .line 101
    move-result v4

    .line 102
    invoke-virtual {p1, v2, v2, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 106
    .line 107
    .line 108
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    .line 109
    .line 110
    invoke-virtual {p0}, Landroidx/fragment/app/p;->k()Landroid/content/res/Resources;

    .line 111
    .line 112
    .line 113
    move-result-object v1

    .line 114
    invoke-direct {p1, v1, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 115
    .line 116
    .line 117
    iput-object p1, p0, LZ/r;->n0:Landroid/graphics/drawable/BitmapDrawable;

    .line 118
    .line 119
    goto :goto_2

    .line 120
    :cond_3
    :goto_1
    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    .line 121
    .line 122
    iput-object p1, p0, LZ/r;->n0:Landroid/graphics/drawable/BitmapDrawable;

    .line 123
    .line 124
    goto :goto_2

    .line 125
    :cond_4
    const-string v0, "PreferenceDialogFragment.title"

    .line 126
    .line 127
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    iput-object v0, p0, LZ/r;->i0:Ljava/lang/CharSequence;

    .line 132
    .line 133
    const-string v0, "PreferenceDialogFragment.positiveText"

    .line 134
    .line 135
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    iput-object v0, p0, LZ/r;->j0:Ljava/lang/CharSequence;

    .line 140
    .line 141
    const-string v0, "PreferenceDialogFragment.negativeText"

    .line 142
    .line 143
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    iput-object v0, p0, LZ/r;->k0:Ljava/lang/CharSequence;

    .line 148
    .line 149
    const-string v0, "PreferenceDialogFragment.message"

    .line 150
    .line 151
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    iput-object v0, p0, LZ/r;->l0:Ljava/lang/CharSequence;

    .line 156
    .line 157
    const-string v0, "PreferenceDialogFragment.layout"

    .line 158
    .line 159
    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 160
    .line 161
    .line 162
    move-result v0

    .line 163
    iput v0, p0, LZ/r;->m0:I

    .line 164
    .line 165
    const-string v0, "PreferenceDialogFragment.icon"

    .line 166
    .line 167
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 168
    .line 169
    .line 170
    move-result-object p1

    .line 171
    check-cast p1, Landroid/graphics/Bitmap;

    .line 172
    .line 173
    if-eqz p1, :cond_5

    .line 174
    .line 175
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    .line 176
    .line 177
    invoke-virtual {p0}, Landroidx/fragment/app/p;->k()Landroid/content/res/Resources;

    .line 178
    .line 179
    .line 180
    move-result-object v1

    .line 181
    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 182
    .line 183
    .line 184
    iput-object v0, p0, LZ/r;->n0:Landroid/graphics/drawable/BitmapDrawable;

    .line 185
    .line 186
    :cond_5
    :goto_2
    return-void

    .line 187
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 188
    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    .line 190
    .line 191
    const-string v1, "Fragment "

    .line 192
    .line 193
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 194
    .line 195
    .line 196
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 197
    .line 198
    .line 199
    const-string v1, " does not have any arguments."

    .line 200
    .line 201
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 202
    .line 203
    .line 204
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 209
    .line 210
    .line 211
    throw p1

    .line 212
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 213
    .line 214
    const-string v0, "Target fragment must implement TargetFragment interface"

    .line 215
    .line 216
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 217
    .line 218
    .line 219
    throw p1
.end method

.method public w(Landroid/os/Bundle;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroidx/fragment/app/l;->w(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    const-string v0, "PreferenceDialogFragment.title"

    .line 5
    .line 6
    iget-object v1, p0, LZ/r;->i0:Ljava/lang/CharSequence;

    .line 7
    .line 8
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 9
    .line 10
    .line 11
    const-string v0, "PreferenceDialogFragment.positiveText"

    .line 12
    .line 13
    iget-object v1, p0, LZ/r;->j0:Ljava/lang/CharSequence;

    .line 14
    .line 15
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 16
    .line 17
    .line 18
    const-string v0, "PreferenceDialogFragment.negativeText"

    .line 19
    .line 20
    iget-object v1, p0, LZ/r;->k0:Ljava/lang/CharSequence;

    .line 21
    .line 22
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 23
    .line 24
    .line 25
    const-string v0, "PreferenceDialogFragment.message"

    .line 26
    .line 27
    iget-object v1, p0, LZ/r;->l0:Ljava/lang/CharSequence;

    .line 28
    .line 29
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 30
    .line 31
    .line 32
    const-string v0, "PreferenceDialogFragment.layout"

    .line 33
    .line 34
    iget v1, p0, LZ/r;->m0:I

    .line 35
    .line 36
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 37
    .line 38
    .line 39
    iget-object v0, p0, LZ/r;->n0:Landroid/graphics/drawable/BitmapDrawable;

    .line 40
    .line 41
    if-eqz v0, :cond_0

    .line 42
    .line 43
    const-string v1, "PreferenceDialogFragment.icon"

    .line 44
    .line 45
    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 50
    .line 51
    .line 52
    :cond_0
    return-void
.end method
