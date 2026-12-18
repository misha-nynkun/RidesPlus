.class public final LJ0/H;
.super LL/c;
.source "SourceFile"


# instance fields
.field public final d:Lcom/google/android/material/textfield/TextInputLayout;


# direct methods
.method public constructor <init>(Lcom/google/android/material/textfield/TextInputLayout;)V
    .locals 0

    .line 1
    invoke-direct {p0}, LL/c;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LJ0/H;->d:Lcom/google/android/material/textfield/TextInputLayout;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final d(Landroid/view/View;LM/k;)V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    iget-object v2, v0, LL/c;->a:Landroid/view/View$AccessibilityDelegate;

    .line 6
    .line 7
    iget-object v3, v1, LM/k;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 8
    .line 9
    move-object/from16 v4, p1

    .line 10
    .line 11
    invoke-virtual {v2, v4, v3}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 12
    .line 13
    .line 14
    iget-object v2, v0, LJ0/H;->d:Lcom/google/android/material/textfield/TextInputLayout;

    .line 15
    .line 16
    invoke-virtual {v2}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    .line 17
    .line 18
    .line 19
    move-result-object v4

    .line 20
    if-eqz v4, :cond_0

    .line 21
    .line 22
    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    goto :goto_0

    .line 27
    :cond_0
    const/4 v4, 0x0

    .line 28
    :goto_0
    invoke-virtual {v2}, Lcom/google/android/material/textfield/TextInputLayout;->getHint()Ljava/lang/CharSequence;

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    invoke-virtual {v2}, Lcom/google/android/material/textfield/TextInputLayout;->getError()Ljava/lang/CharSequence;

    .line 33
    .line 34
    .line 35
    move-result-object v6

    .line 36
    invoke-virtual {v2}, Lcom/google/android/material/textfield/TextInputLayout;->getPlaceholderText()Ljava/lang/CharSequence;

    .line 37
    .line 38
    .line 39
    move-result-object v7

    .line 40
    invoke-virtual {v2}, Lcom/google/android/material/textfield/TextInputLayout;->getCounterMaxLength()I

    .line 41
    .line 42
    .line 43
    move-result v8

    .line 44
    invoke-virtual {v2}, Lcom/google/android/material/textfield/TextInputLayout;->getCounterOverflowDescription()Ljava/lang/CharSequence;

    .line 45
    .line 46
    .line 47
    move-result-object v9

    .line 48
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 49
    .line 50
    .line 51
    move-result v10

    .line 52
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 53
    .line 54
    .line 55
    move-result v11

    .line 56
    iget-boolean v12, v2, Lcom/google/android/material/textfield/TextInputLayout;->r0:Z

    .line 57
    .line 58
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 59
    .line 60
    .line 61
    move-result v13

    .line 62
    if-eqz v13, :cond_2

    .line 63
    .line 64
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 65
    .line 66
    .line 67
    move-result v14

    .line 68
    if-nez v14, :cond_1

    .line 69
    .line 70
    goto :goto_1

    .line 71
    :cond_1
    const/4 v14, 0x0

    .line 72
    goto :goto_2

    .line 73
    :cond_2
    :goto_1
    const/4 v14, 0x1

    .line 74
    :goto_2
    if-nez v11, :cond_3

    .line 75
    .line 76
    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v5

    .line 80
    goto :goto_3

    .line 81
    :cond_3
    const-string v5, ""

    .line 82
    .line 83
    :goto_3
    iget-object v11, v2, Lcom/google/android/material/textfield/TextInputLayout;->b:LJ0/D;

    .line 84
    .line 85
    iget-object v15, v11, LJ0/D;->b:Ll/e0;

    .line 86
    .line 87
    invoke-virtual {v15}, Landroid/view/View;->getVisibility()I

    .line 88
    .line 89
    .line 90
    move-result v16

    .line 91
    const/16 v0, 0x11

    .line 92
    .line 93
    if-nez v16, :cond_5

    .line 94
    .line 95
    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 96
    .line 97
    if-lt v11, v0, :cond_4

    .line 98
    .line 99
    invoke-static {v3, v15}, LJ/f;->m(Landroid/view/accessibility/AccessibilityNodeInfo;Ll/e0;)V

    .line 100
    .line 101
    .line 102
    :cond_4
    const/16 v0, 0x16

    .line 103
    .line 104
    if-lt v11, v0, :cond_6

    .line 105
    .line 106
    invoke-static {v15, v3}, LM/f;->a(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 107
    .line 108
    .line 109
    goto :goto_4

    .line 110
    :cond_5
    const/16 v0, 0x16

    .line 111
    .line 112
    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 113
    .line 114
    if-lt v15, v0, :cond_6

    .line 115
    .line 116
    iget-object v0, v11, LJ0/D;->d:Lcom/google/android/material/internal/CheckableImageButton;

    .line 117
    .line 118
    invoke-static {v0, v3}, LM/f;->a(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 119
    .line 120
    .line 121
    :cond_6
    :goto_4
    const-string v0, ", "

    .line 122
    .line 123
    if-nez v10, :cond_7

    .line 124
    .line 125
    invoke-virtual {v1, v4}, LM/k;->l(Ljava/lang/CharSequence;)V

    .line 126
    .line 127
    .line 128
    goto :goto_5

    .line 129
    :cond_7
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 130
    .line 131
    .line 132
    move-result v11

    .line 133
    if-nez v11, :cond_8

    .line 134
    .line 135
    invoke-virtual {v1, v5}, LM/k;->l(Ljava/lang/CharSequence;)V

    .line 136
    .line 137
    .line 138
    if-nez v12, :cond_9

    .line 139
    .line 140
    if-eqz v7, :cond_9

    .line 141
    .line 142
    new-instance v11, Ljava/lang/StringBuilder;

    .line 143
    .line 144
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 145
    .line 146
    .line 147
    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 154
    .line 155
    .line 156
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object v7

    .line 160
    invoke-virtual {v1, v7}, LM/k;->l(Ljava/lang/CharSequence;)V

    .line 161
    .line 162
    .line 163
    goto :goto_5

    .line 164
    :cond_8
    if-eqz v7, :cond_9

    .line 165
    .line 166
    invoke-virtual {v1, v7}, LM/k;->l(Ljava/lang/CharSequence;)V

    .line 167
    .line 168
    .line 169
    :cond_9
    :goto_5
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 170
    .line 171
    .line 172
    move-result v7

    .line 173
    if-nez v7, :cond_d

    .line 174
    .line 175
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 176
    .line 177
    const/16 v11, 0x1a

    .line 178
    .line 179
    if-lt v7, v11, :cond_a

    .line 180
    .line 181
    invoke-virtual {v1, v5}, LM/k;->k(Ljava/lang/String;)V

    .line 182
    .line 183
    .line 184
    goto :goto_6

    .line 185
    :cond_a
    if-nez v10, :cond_b

    .line 186
    .line 187
    new-instance v12, Ljava/lang/StringBuilder;

    .line 188
    .line 189
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v5

    .line 205
    :cond_b
    invoke-virtual {v1, v5}, LM/k;->l(Ljava/lang/CharSequence;)V

    .line 206
    .line 207
    .line 208
    :goto_6
    if-lt v7, v11, :cond_c

    .line 209
    .line 210
    invoke-static {v3, v10}, LJ/g;->g(Landroid/view/accessibility/AccessibilityNodeInfo;Z)V

    .line 211
    .line 212
    .line 213
    goto :goto_7

    .line 214
    :cond_c
    const/4 v0, 0x4

    .line 215
    invoke-virtual {v1, v0, v10}, LM/k;->h(IZ)V

    .line 216
    .line 217
    .line 218
    :cond_d
    :goto_7
    if-eqz v4, :cond_e

    .line 219
    .line 220
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    .line 221
    .line 222
    .line 223
    move-result v0

    .line 224
    if-ne v0, v8, :cond_e

    .line 225
    .line 226
    goto :goto_8

    .line 227
    :cond_e
    const/4 v8, -0x1

    .line 228
    :goto_8
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 229
    .line 230
    const/16 v4, 0x15

    .line 231
    .line 232
    if-lt v0, v4, :cond_f

    .line 233
    .line 234
    invoke-static {v3, v8}, LE/h;->u(Landroid/view/accessibility/AccessibilityNodeInfo;I)V

    .line 235
    .line 236
    .line 237
    :cond_f
    if-eqz v14, :cond_11

    .line 238
    .line 239
    if-nez v13, :cond_10

    .line 240
    .line 241
    goto :goto_9

    .line 242
    :cond_10
    move-object v6, v9

    .line 243
    :goto_9
    if-lt v0, v4, :cond_11

    .line 244
    .line 245
    invoke-static {v3, v6}, LE/h;->w(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/CharSequence;)V

    .line 246
    .line 247
    .line 248
    :cond_11
    const/16 v4, 0x11

    .line 249
    .line 250
    if-lt v0, v4, :cond_12

    .line 251
    .line 252
    iget-object v5, v2, Lcom/google/android/material/textfield/TextInputLayout;->j:LJ0/y;

    .line 253
    .line 254
    iget-object v5, v5, LJ0/y;->y:Ll/e0;

    .line 255
    .line 256
    if-eqz v5, :cond_12

    .line 257
    .line 258
    if-lt v0, v4, :cond_12

    .line 259
    .line 260
    invoke-static {v3, v5}, LJ/f;->m(Landroid/view/accessibility/AccessibilityNodeInfo;Ll/e0;)V

    .line 261
    .line 262
    .line 263
    :cond_12
    iget-object v0, v2, Lcom/google/android/material/textfield/TextInputLayout;->c:LJ0/u;

    .line 264
    .line 265
    invoke-virtual {v0}, LJ0/u;->b()LJ0/v;

    .line 266
    .line 267
    .line 268
    move-result-object v0

    .line 269
    invoke-virtual {v0, v1}, LJ0/v;->n(LM/k;)V

    .line 270
    .line 271
    .line 272
    return-void
.end method

.method public final e(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2}, LL/c;->e(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, LJ0/H;->d:Lcom/google/android/material/textfield/TextInputLayout;

    .line 5
    .line 6
    iget-object p1, p1, Lcom/google/android/material/textfield/TextInputLayout;->c:LJ0/u;

    .line 7
    .line 8
    invoke-virtual {p1}, LJ0/u;->b()LJ0/v;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-virtual {p1, p2}, LJ0/v;->o(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method
