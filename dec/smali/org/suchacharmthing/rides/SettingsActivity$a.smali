.class public Lorg/suchacharmthing/rides/SettingsActivity$a;
.super LZ/u;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/suchacharmthing/rides/SettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, LZ/u;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final L(Ljava/lang/String;)V
    .locals 5

    .line 1
    iget-object v0, p0, LZ/u;->U:LZ/z;

    .line 2
    .line 3
    if-eqz v0, :cond_f

    .line 4
    .line 5
    invoke-virtual {p0}, Landroidx/fragment/app/p;->D()Landroid/content/Context;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const/4 v2, 0x1

    .line 10
    iput-boolean v2, v0, LZ/z;->e:Z

    .line 11
    .line 12
    new-instance v3, LZ/y;

    .line 13
    .line 14
    invoke-direct {v3, v1, v0}, LZ/y;-><init>(Landroid/content/Context;LZ/z;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    const v4, 0x7f130001

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    :try_start_0
    invoke-virtual {v3, v1}, LZ/y;->c(Landroid/content/res/XmlResourceParser;)Landroidx/preference/PreferenceGroup;

    .line 29
    .line 30
    .line 31
    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 33
    .line 34
    .line 35
    check-cast v3, Landroidx/preference/PreferenceScreen;

    .line 36
    .line 37
    invoke-virtual {v3, v0}, Landroidx/preference/Preference;->k(LZ/z;)V

    .line 38
    .line 39
    .line 40
    iget-object v1, v0, LZ/z;->d:Landroid/content/SharedPreferences$Editor;

    .line 41
    .line 42
    if-eqz v1, :cond_0

    .line 43
    .line 44
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 45
    .line 46
    .line 47
    :cond_0
    const/4 v1, 0x0

    .line 48
    iput-boolean v1, v0, LZ/z;->e:Z

    .line 49
    .line 50
    if-eqz p1, :cond_2

    .line 51
    .line 52
    invoke-virtual {v3, p1}, Landroidx/preference/PreferenceGroup;->y(Ljava/lang/String;)Landroidx/preference/Preference;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    instance-of v0, v3, Landroidx/preference/PreferenceScreen;

    .line 57
    .line 58
    if-eqz v0, :cond_1

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 62
    .line 63
    new-instance v1, Ljava/lang/StringBuilder;

    .line 64
    .line 65
    const-string v2, "Preference object with key "

    .line 66
    .line 67
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    const-string p1, " is not a PreferenceScreen"

    .line 74
    .line 75
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    throw v0

    .line 86
    :cond_2
    :goto_0
    check-cast v3, Landroidx/preference/PreferenceScreen;

    .line 87
    .line 88
    iget-object p1, p0, LZ/u;->U:LZ/z;

    .line 89
    .line 90
    iget-object v0, p1, LZ/z;->g:Landroidx/preference/PreferenceScreen;

    .line 91
    .line 92
    if-eq v3, v0, :cond_5

    .line 93
    .line 94
    if-eqz v0, :cond_3

    .line 95
    .line 96
    invoke-virtual {v0}, Landroidx/preference/PreferenceGroup;->n()V

    .line 97
    .line 98
    .line 99
    :cond_3
    iput-object v3, p1, LZ/z;->g:Landroidx/preference/PreferenceScreen;

    .line 100
    .line 101
    if-eqz v3, :cond_5

    .line 102
    .line 103
    iput-boolean v2, p0, LZ/u;->W:Z

    .line 104
    .line 105
    iget-boolean p1, p0, LZ/u;->X:Z

    .line 106
    .line 107
    if-eqz p1, :cond_5

    .line 108
    .line 109
    iget-object p1, p0, LZ/u;->Z:LZ/s;

    .line 110
    .line 111
    invoke-virtual {p1, v2}, Landroid/os/Handler;->hasMessages(I)Z

    .line 112
    .line 113
    .line 114
    move-result v0

    .line 115
    if-eqz v0, :cond_4

    .line 116
    .line 117
    goto :goto_1

    .line 118
    :cond_4
    invoke-virtual {p1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 119
    .line 120
    .line 121
    move-result-object p1

    .line 122
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 123
    .line 124
    .line 125
    :cond_5
    :goto_1
    iget-object p1, p0, LZ/u;->U:LZ/z;

    .line 126
    .line 127
    const/4 v0, 0x0

    .line 128
    if-nez p1, :cond_6

    .line 129
    .line 130
    :goto_2
    move-object p1, v0

    .line 131
    goto :goto_3

    .line 132
    :cond_6
    iget-object p1, p1, LZ/z;->g:Landroidx/preference/PreferenceScreen;

    .line 133
    .line 134
    if-nez p1, :cond_7

    .line 135
    .line 136
    goto :goto_2

    .line 137
    :cond_7
    const-string v2, "themePref"

    .line 138
    .line 139
    invoke-virtual {p1, v2}, Landroidx/preference/PreferenceGroup;->y(Ljava/lang/String;)Landroidx/preference/Preference;

    .line 140
    .line 141
    .line 142
    move-result-object p1

    .line 143
    :goto_3
    check-cast p1, Landroidx/preference/ListPreference;

    .line 144
    .line 145
    if-eqz p1, :cond_8

    .line 146
    .line 147
    new-instance v2, Lorg/suchacharmthing/rides/a;

    .line 148
    .line 149
    invoke-direct {v2}, Lorg/suchacharmthing/rides/a;-><init>()V

    .line 150
    .line 151
    .line 152
    iput-object v2, p1, Landroidx/preference/Preference;->e:LZ/n;

    .line 153
    .line 154
    :cond_8
    iget-object p1, p0, LZ/u;->U:LZ/z;

    .line 155
    .line 156
    if-nez p1, :cond_9

    .line 157
    .line 158
    :goto_4
    move-object p1, v0

    .line 159
    goto :goto_5

    .line 160
    :cond_9
    iget-object p1, p1, LZ/z;->g:Landroidx/preference/PreferenceScreen;

    .line 161
    .line 162
    if-nez p1, :cond_a

    .line 163
    .line 164
    goto :goto_4

    .line 165
    :cond_a
    const-string v2, "background"

    .line 166
    .line 167
    invoke-virtual {p1, v2}, Landroidx/preference/PreferenceGroup;->y(Ljava/lang/String;)Landroidx/preference/Preference;

    .line 168
    .line 169
    .line 170
    move-result-object p1

    .line 171
    :goto_5
    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    .line 172
    .line 173
    if-eqz p1, :cond_b

    .line 174
    .line 175
    new-instance v2, Lorg/suchacharmthing/rides/b;

    .line 176
    .line 177
    invoke-direct {v2, p0}, Lorg/suchacharmthing/rides/b;-><init>(Lorg/suchacharmthing/rides/SettingsActivity$a;)V

    .line 178
    .line 179
    .line 180
    iput-object v2, p1, Landroidx/preference/Preference;->e:LZ/n;

    .line 181
    .line 182
    :cond_b
    iget-object p1, p0, LZ/u;->U:LZ/z;

    .line 183
    .line 184
    if-nez p1, :cond_c

    .line 185
    .line 186
    goto :goto_6

    .line 187
    :cond_c
    iget-object p1, p1, LZ/z;->g:Landroidx/preference/PreferenceScreen;

    .line 188
    .line 189
    if-nez p1, :cond_d

    .line 190
    .line 191
    goto :goto_6

    .line 192
    :cond_d
    const-string v0, "about"

    .line 193
    .line 194
    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceGroup;->y(Ljava/lang/String;)Landroidx/preference/Preference;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    :goto_6
    if-eqz v0, :cond_e

    .line 199
    .line 200
    :try_start_1
    sget-object p1, Lorg/suchacharmthing/rides/SettingsActivity;->t:Lorg/suchacharmthing/rides/SettingsActivity;

    .line 201
    .line 202
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 203
    .line 204
    .line 205
    move-result-object p1

    .line 206
    sget-object v2, Lorg/suchacharmthing/rides/SettingsActivity;->t:Lorg/suchacharmthing/rides/SettingsActivity;

    .line 207
    .line 208
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v2

    .line 212
    invoke-virtual {p1, v2, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 213
    .line 214
    .line 215
    move-result-object p1

    .line 216
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 217
    .line 218
    new-instance v1, Ljava/lang/StringBuilder;

    .line 219
    .line 220
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 221
    .line 222
    .line 223
    const v2, 0x7f10001d

    .line 224
    .line 225
    .line 226
    invoke-virtual {p0, v2}, Landroidx/fragment/app/p;->l(I)Ljava/lang/String;

    .line 227
    .line 228
    .line 229
    move-result-object v2

    .line 230
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    .line 232
    .line 233
    const-string v2, " "

    .line 234
    .line 235
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    .line 237
    .line 238
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " · 2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    .line 240
    .line 241
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object p1

    .line 245
    invoke-virtual {v0, p1}, Landroidx/preference/Preference;->v(Ljava/lang/CharSequence;)V
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    .line 246
    .line 247
    .line 248
    :catch_0
    new-instance p1, Lorg/suchacharmthing/rides/c;

    .line 249
    .line 250
    invoke-direct {p1, p0}, Lorg/suchacharmthing/rides/c;-><init>(Lorg/suchacharmthing/rides/SettingsActivity$a;)V

    .line 251
    .line 252
    .line 253
    iput-object p1, v0, Landroidx/preference/Preference;->f:LZ/o;

    const-string v1, "appearance"

    iget-object v2, p0, LZ/u;->U:LZ/z;

    if-eqz v2, :cond_app

    iget-object v2, v2, LZ/z;->g:Landroidx/preference/PreferenceScreen;

    if-eqz v2, :cond_app

    invoke-virtual {v2, v1}, Landroidx/preference/PreferenceGroup;->y(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object v1

    if-eqz v1, :cond_app

    new-instance v2, Lorg/suchacharmthing/rides/c;

    invoke-direct {v2, p0}, Lorg/suchacharmthing/rides/c;-><init>(Lorg/suchacharmthing/rides/SettingsActivity$a;)V

    iput-object v2, v1, Landroidx/preference/Preference;->f:LZ/o;

    const-string v1, "info"

    iget-object v2, p0, LZ/u;->U:LZ/z;

    if-eqz v2, :cond_info

    iget-object v2, v2, LZ/z;->g:Landroidx/preference/PreferenceScreen;

    if-eqz v2, :cond_info

    invoke-virtual {v2, v1}, Landroidx/preference/PreferenceGroup;->y(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object v1

    if-eqz v1, :cond_info

    new-instance v2, Lorg/suchacharmthing/rides/c;

    invoke-direct {v2, p0}, Lorg/suchacharmthing/rides/c;-><init>(Lorg/suchacharmthing/rides/SettingsActivity$a;)V

    iput-object v2, v1, Landroidx/preference/Preference;->f:LZ/o;

    const-string v1, "sortType"

    iget-object v2, p0, LZ/u;->U:LZ/z;

    if-eqz v2, :cond_sort

    iget-object v2, v2, LZ/z;->g:Landroidx/preference/PreferenceScreen;

    if-eqz v2, :cond_sort

    invoke-virtual {v2, v1}, Landroidx/preference/PreferenceGroup;->y(Ljava/lang/String;)Landroidx/preference/Preference;

    move-result-object v1

    if-eqz v1, :cond_sort

    new-instance v2, Lorg/suchacharmthing/rides/SortPreferenceListener;

    invoke-direct {v2}, Lorg/suchacharmthing/rides/SortPreferenceListener;-><init>()V

    iput-object v2, v1, Landroidx/preference/Preference;->f:LZ/o;

    invoke-static {v1}, Lorg/suchacharmthing/rides/SortDialog;->updateSummary(Landroidx/preference/Preference;)V

    :cond_sort
    :cond_info
    :cond_e
    :cond_app
    return-void

    .line 256
    :catchall_0
    move-exception p1

    .line 257
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V

    .line 258
    .line 259
    .line 260
    throw p1

    .line 261
    :cond_f
    new-instance p1, Ljava/lang/RuntimeException;

    .line 262
    .line 263
    const-string v0, "This should be called after super.onCreate."

    .line 264
    .line 265
    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 266
    .line 267
    .line 268
    goto :goto_8

    .line 269
    :goto_7
    throw p1

    .line 270
    :goto_8
    goto :goto_7
.end method
