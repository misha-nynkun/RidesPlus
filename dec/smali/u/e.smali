.class public final Lu/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lt/e;

.field public b:Z

.field public c:Z

.field public final d:Lt/e;

.field public final e:Ljava/util/ArrayList;

.field public f:Lw/e;

.field public final g:Lu/b;

.field public final h:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lt/e;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lu/e;->b:Z

    .line 6
    .line 7
    iput-boolean v0, p0, Lu/e;->c:Z

    .line 8
    .line 9
    new-instance v0, Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lu/e;->e:Ljava/util/ArrayList;

    .line 15
    .line 16
    new-instance v0, Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 19
    .line 20
    .line 21
    const/4 v0, 0x0

    .line 22
    iput-object v0, p0, Lu/e;->f:Lw/e;

    .line 23
    .line 24
    new-instance v0, Lu/b;

    .line 25
    .line 26
    invoke-direct {v0}, Lu/b;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-object v0, p0, Lu/e;->g:Lu/b;

    .line 30
    .line 31
    new-instance v0, Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 34
    .line 35
    .line 36
    iput-object v0, p0, Lu/e;->h:Ljava/util/ArrayList;

    .line 37
    .line 38
    iput-object p1, p0, Lu/e;->a:Lt/e;

    .line 39
    .line 40
    iput-object p1, p0, Lu/e;->d:Lt/e;

    .line 41
    .line 42
    return-void
.end method


# virtual methods
.method public final a(Lu/f;ILjava/util/ArrayList;Lu/l;)V
    .locals 6

    .line 1
    iget-object p1, p1, Lu/f;->d:Lu/o;

    .line 2
    .line 3
    iget-object v0, p1, Lu/o;->c:Lu/l;

    .line 4
    .line 5
    if-nez v0, :cond_a

    .line 6
    .line 7
    iget-object v0, p0, Lu/e;->a:Lt/e;

    .line 8
    .line 9
    iget-object v1, v0, Lt/d;->d:Lu/k;

    .line 10
    .line 11
    if-eq p1, v1, :cond_a

    .line 12
    .line 13
    iget-object v0, v0, Lt/d;->e:Lu/m;

    .line 14
    .line 15
    if-ne p1, v0, :cond_0

    .line 16
    .line 17
    goto/16 :goto_6

    .line 18
    .line 19
    :cond_0
    if-nez p4, :cond_1

    .line 20
    .line 21
    new-instance p4, Lu/l;

    .line 22
    .line 23
    invoke-direct {p4, p1}, Lu/l;-><init>(Lu/o;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p3, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    :cond_1
    iput-object p4, p1, Lu/o;->c:Lu/l;

    .line 30
    .line 31
    iget-object v0, p4, Lu/l;->b:Ljava/util/ArrayList;

    .line 32
    .line 33
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    iget-object v0, p1, Lu/o;->h:Lu/f;

    .line 37
    .line 38
    iget-object v1, v0, Lu/f;->k:Ljava/util/ArrayList;

    .line 39
    .line 40
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 45
    .line 46
    .line 47
    move-result v2

    .line 48
    if-eqz v2, :cond_3

    .line 49
    .line 50
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    check-cast v2, Lu/d;

    .line 55
    .line 56
    instance-of v3, v2, Lu/f;

    .line 57
    .line 58
    if-eqz v3, :cond_2

    .line 59
    .line 60
    check-cast v2, Lu/f;

    .line 61
    .line 62
    invoke-virtual {p0, v2, p2, p3, p4}, Lu/e;->a(Lu/f;ILjava/util/ArrayList;Lu/l;)V

    .line 63
    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_3
    iget-object v1, p1, Lu/o;->i:Lu/f;

    .line 67
    .line 68
    iget-object v2, v1, Lu/f;->k:Ljava/util/ArrayList;

    .line 69
    .line 70
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    :cond_4
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 75
    .line 76
    .line 77
    move-result v3

    .line 78
    if-eqz v3, :cond_5

    .line 79
    .line 80
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v3

    .line 84
    check-cast v3, Lu/d;

    .line 85
    .line 86
    instance-of v4, v3, Lu/f;

    .line 87
    .line 88
    if-eqz v4, :cond_4

    .line 89
    .line 90
    check-cast v3, Lu/f;

    .line 91
    .line 92
    invoke-virtual {p0, v3, p2, p3, p4}, Lu/e;->a(Lu/f;ILjava/util/ArrayList;Lu/l;)V

    .line 93
    .line 94
    .line 95
    goto :goto_1

    .line 96
    :cond_5
    const/4 v2, 0x1

    .line 97
    if-ne p2, v2, :cond_7

    .line 98
    .line 99
    instance-of v3, p1, Lu/m;

    .line 100
    .line 101
    if-eqz v3, :cond_7

    .line 102
    .line 103
    move-object v3, p1

    .line 104
    check-cast v3, Lu/m;

    .line 105
    .line 106
    iget-object v3, v3, Lu/m;->k:Lu/f;

    .line 107
    .line 108
    iget-object v3, v3, Lu/f;->k:Ljava/util/ArrayList;

    .line 109
    .line 110
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 111
    .line 112
    .line 113
    move-result-object v3

    .line 114
    :cond_6
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 115
    .line 116
    .line 117
    move-result v4

    .line 118
    if-eqz v4, :cond_7

    .line 119
    .line 120
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object v4

    .line 124
    check-cast v4, Lu/d;

    .line 125
    .line 126
    instance-of v5, v4, Lu/f;

    .line 127
    .line 128
    if-eqz v5, :cond_6

    .line 129
    .line 130
    check-cast v4, Lu/f;

    .line 131
    .line 132
    invoke-virtual {p0, v4, p2, p3, p4}, Lu/e;->a(Lu/f;ILjava/util/ArrayList;Lu/l;)V

    .line 133
    .line 134
    .line 135
    goto :goto_2

    .line 136
    :cond_7
    iget-object v0, v0, Lu/f;->l:Ljava/util/ArrayList;

    .line 137
    .line 138
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 139
    .line 140
    .line 141
    move-result-object v0

    .line 142
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 143
    .line 144
    .line 145
    move-result v3

    .line 146
    if-eqz v3, :cond_8

    .line 147
    .line 148
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    move-result-object v3

    .line 152
    check-cast v3, Lu/f;

    .line 153
    .line 154
    invoke-virtual {p0, v3, p2, p3, p4}, Lu/e;->a(Lu/f;ILjava/util/ArrayList;Lu/l;)V

    .line 155
    .line 156
    .line 157
    goto :goto_3

    .line 158
    :cond_8
    iget-object v0, v1, Lu/f;->l:Ljava/util/ArrayList;

    .line 159
    .line 160
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 161
    .line 162
    .line 163
    move-result-object v0

    .line 164
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 165
    .line 166
    .line 167
    move-result v1

    .line 168
    if-eqz v1, :cond_9

    .line 169
    .line 170
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    move-result-object v1

    .line 174
    check-cast v1, Lu/f;

    .line 175
    .line 176
    invoke-virtual {p0, v1, p2, p3, p4}, Lu/e;->a(Lu/f;ILjava/util/ArrayList;Lu/l;)V

    .line 177
    .line 178
    .line 179
    goto :goto_4

    .line 180
    :cond_9
    if-ne p2, v2, :cond_a

    .line 181
    .line 182
    instance-of v0, p1, Lu/m;

    .line 183
    .line 184
    if-eqz v0, :cond_a

    .line 185
    .line 186
    check-cast p1, Lu/m;

    .line 187
    .line 188
    iget-object p1, p1, Lu/m;->k:Lu/f;

    .line 189
    .line 190
    iget-object p1, p1, Lu/f;->l:Ljava/util/ArrayList;

    .line 191
    .line 192
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 193
    .line 194
    .line 195
    move-result-object p1

    .line 196
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 197
    .line 198
    .line 199
    move-result v0

    .line 200
    if-eqz v0, :cond_a

    .line 201
    .line 202
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 203
    .line 204
    .line 205
    move-result-object v0

    .line 206
    check-cast v0, Lu/f;

    .line 207
    .line 208
    :try_start_0
    invoke-virtual {p0, v0, p2, p3, p4}, Lu/e;->a(Lu/f;ILjava/util/ArrayList;Lu/l;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 209
    .line 210
    .line 211
    goto :goto_5

    .line 212
    :catchall_0
    move-exception p1

    .line 213
    throw p1

    .line 214
    :cond_a
    :goto_6
    return-void
.end method

.method public final b(Lt/e;)V
    .locals 16

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    iget-object v1, v0, Lt/e;->q0:Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    if-eqz v2, :cond_26

    .line 14
    .line 15
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    check-cast v2, Lt/d;

    .line 20
    .line 21
    iget-object v3, v2, Lt/d;->p0:[I

    .line 22
    .line 23
    const/4 v4, 0x0

    .line 24
    aget v5, v3, v4

    .line 25
    .line 26
    const/4 v9, 0x1

    .line 27
    aget v3, v3, v9

    .line 28
    .line 29
    iget v6, v2, Lt/d;->g0:I

    .line 30
    .line 31
    const/16 v7, 0x8

    .line 32
    .line 33
    if-ne v6, v7, :cond_1

    .line 34
    .line 35
    iput-boolean v9, v2, Lt/d;->a:Z

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    iget v6, v2, Lt/d;->w:F

    .line 39
    .line 40
    const/4 v7, 0x3

    .line 41
    const/high16 v10, 0x3f800000    # 1.0f

    .line 42
    .line 43
    const/4 v8, 0x2

    .line 44
    cmpg-float v11, v6, v10

    .line 45
    .line 46
    if-gez v11, :cond_2

    .line 47
    .line 48
    if-ne v5, v7, :cond_2

    .line 49
    .line 50
    iput v8, v2, Lt/d;->r:I

    .line 51
    .line 52
    :cond_2
    iget v11, v2, Lt/d;->z:F

    .line 53
    .line 54
    cmpg-float v12, v11, v10

    .line 55
    .line 56
    if-gez v12, :cond_3

    .line 57
    .line 58
    if-ne v3, v7, :cond_3

    .line 59
    .line 60
    iput v8, v2, Lt/d;->s:I

    .line 61
    .line 62
    :cond_3
    iget v12, v2, Lt/d;->W:F

    .line 63
    .line 64
    const/4 v13, 0x0

    .line 65
    const/4 v14, 0x2

    .line 66
    const/4 v15, 0x1

    .line 67
    cmpl-float v12, v12, v13

    .line 68
    .line 69
    if-lez v12, :cond_9

    .line 70
    .line 71
    if-ne v5, v7, :cond_5

    .line 72
    .line 73
    if-eq v3, v14, :cond_4

    .line 74
    .line 75
    if-ne v3, v15, :cond_5

    .line 76
    .line 77
    :cond_4
    iput v7, v2, Lt/d;->r:I

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_5
    if-ne v3, v7, :cond_7

    .line 81
    .line 82
    if-eq v5, v14, :cond_6

    .line 83
    .line 84
    if-ne v5, v15, :cond_7

    .line 85
    .line 86
    :cond_6
    iput v7, v2, Lt/d;->s:I

    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_7
    if-ne v5, v7, :cond_9

    .line 90
    .line 91
    if-ne v3, v7, :cond_9

    .line 92
    .line 93
    iget v12, v2, Lt/d;->r:I

    .line 94
    .line 95
    if-nez v12, :cond_8

    .line 96
    .line 97
    iput v7, v2, Lt/d;->r:I

    .line 98
    .line 99
    :cond_8
    iget v12, v2, Lt/d;->s:I

    .line 100
    .line 101
    if-nez v12, :cond_9

    .line 102
    .line 103
    iput v7, v2, Lt/d;->s:I

    .line 104
    .line 105
    :cond_9
    :goto_1
    iget-object v12, v2, Lt/d;->K:Lt/c;

    .line 106
    .line 107
    iget-object v13, v2, Lt/d;->I:Lt/c;

    .line 108
    .line 109
    if-ne v5, v7, :cond_b

    .line 110
    .line 111
    iget v10, v2, Lt/d;->r:I

    .line 112
    .line 113
    if-ne v10, v9, :cond_b

    .line 114
    .line 115
    iget-object v10, v13, Lt/c;->f:Lt/c;

    .line 116
    .line 117
    if-eqz v10, :cond_a

    .line 118
    .line 119
    iget-object v10, v12, Lt/c;->f:Lt/c;

    .line 120
    .line 121
    if-nez v10, :cond_b

    .line 122
    .line 123
    :cond_a
    const/4 v5, 0x2

    .line 124
    :cond_b
    iget-object v10, v2, Lt/d;->L:Lt/c;

    .line 125
    .line 126
    iget-object v4, v2, Lt/d;->J:Lt/c;

    .line 127
    .line 128
    if-ne v3, v7, :cond_d

    .line 129
    .line 130
    iget v8, v2, Lt/d;->s:I

    .line 131
    .line 132
    if-ne v8, v9, :cond_d

    .line 133
    .line 134
    iget-object v8, v4, Lt/c;->f:Lt/c;

    .line 135
    .line 136
    if-eqz v8, :cond_c

    .line 137
    .line 138
    iget-object v8, v10, Lt/c;->f:Lt/c;

    .line 139
    .line 140
    if-nez v8, :cond_d

    .line 141
    .line 142
    :cond_c
    const/4 v8, 0x2

    .line 143
    goto :goto_2

    .line 144
    :cond_d
    move v8, v3

    .line 145
    :goto_2
    iget-object v3, v2, Lt/d;->d:Lu/k;

    .line 146
    .line 147
    iput v5, v3, Lu/o;->d:I

    .line 148
    .line 149
    iget v9, v2, Lt/d;->r:I

    .line 150
    .line 151
    iput v9, v3, Lu/o;->a:I

    .line 152
    .line 153
    iget-object v3, v2, Lt/d;->e:Lu/m;

    .line 154
    .line 155
    iput v8, v3, Lu/o;->d:I

    .line 156
    .line 157
    iget v7, v2, Lt/d;->s:I

    .line 158
    .line 159
    iput v7, v3, Lu/o;->a:I

    .line 160
    .line 161
    const/4 v3, 0x4

    .line 162
    if-eq v5, v3, :cond_e

    .line 163
    .line 164
    if-eq v5, v15, :cond_e

    .line 165
    .line 166
    if-ne v5, v14, :cond_f

    .line 167
    .line 168
    :cond_e
    if-eq v8, v3, :cond_23

    .line 169
    .line 170
    if-eq v8, v15, :cond_23

    .line 171
    .line 172
    if-ne v8, v14, :cond_f

    .line 173
    .line 174
    goto/16 :goto_8

    .line 175
    .line 176
    :cond_f
    iget-object v4, v0, Lt/d;->p0:[I

    .line 177
    .line 178
    iget-object v10, v2, Lt/d;->Q:[Lt/c;

    .line 179
    .line 180
    const/high16 v12, 0x3f000000    # 0.5f

    .line 181
    .line 182
    const/4 v13, 0x3

    .line 183
    if-ne v5, v13, :cond_10

    .line 184
    .line 185
    if-eq v8, v14, :cond_11

    .line 186
    .line 187
    if-ne v8, v15, :cond_10

    .line 188
    .line 189
    goto :goto_3

    .line 190
    :cond_10
    const/4 v3, 0x3

    .line 191
    goto/16 :goto_4

    .line 192
    .line 193
    :cond_11
    :goto_3
    if-ne v9, v13, :cond_13

    .line 194
    .line 195
    if-ne v8, v14, :cond_12

    .line 196
    .line 197
    const/4 v7, 0x0

    .line 198
    const/4 v5, 0x0

    .line 199
    move-object/from16 v3, p0

    .line 200
    .line 201
    move v4, v14

    .line 202
    move v6, v14

    .line 203
    move-object v8, v2

    .line 204
    invoke-virtual/range {v3 .. v8}, Lu/e;->f(IIIILt/d;)V

    .line 205
    .line 206
    .line 207
    :cond_12
    invoke-virtual {v2}, Lt/d;->k()I

    .line 208
    .line 209
    .line 210
    move-result v7

    .line 211
    int-to-float v3, v7

    .line 212
    iget v4, v2, Lt/d;->W:F

    .line 213
    .line 214
    mul-float v3, v3, v4

    .line 215
    .line 216
    add-float/2addr v3, v12

    .line 217
    float-to-int v5, v3

    .line 218
    move-object/from16 v3, p0

    .line 219
    .line 220
    move v4, v15

    .line 221
    move v6, v15

    .line 222
    move-object v8, v2

    .line 223
    invoke-virtual/range {v3 .. v8}, Lu/e;->f(IIIILt/d;)V

    .line 224
    .line 225
    .line 226
    iget-object v3, v2, Lt/d;->d:Lu/k;

    .line 227
    .line 228
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 229
    .line 230
    invoke-virtual {v2}, Lt/d;->q()I

    .line 231
    .line 232
    .line 233
    move-result v4

    .line 234
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 235
    .line 236
    .line 237
    iget-object v3, v2, Lt/d;->e:Lu/m;

    .line 238
    .line 239
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 240
    .line 241
    invoke-virtual {v2}, Lt/d;->k()I

    .line 242
    .line 243
    .line 244
    move-result v4

    .line 245
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 246
    .line 247
    .line 248
    const/4 v13, 0x1

    .line 249
    iput-boolean v13, v2, Lt/d;->a:Z

    .line 250
    .line 251
    goto/16 :goto_0

    .line 252
    .line 253
    :cond_13
    const/4 v13, 0x1

    .line 254
    if-ne v9, v13, :cond_14

    .line 255
    .line 256
    const/4 v5, 0x0

    .line 257
    const/4 v7, 0x0

    .line 258
    move-object/from16 v3, p0

    .line 259
    .line 260
    move v4, v14

    .line 261
    move v6, v8

    .line 262
    move-object v8, v2

    .line 263
    invoke-virtual/range {v3 .. v8}, Lu/e;->f(IIIILt/d;)V

    .line 264
    .line 265
    .line 266
    iget-object v3, v2, Lt/d;->d:Lu/k;

    .line 267
    .line 268
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 269
    .line 270
    invoke-virtual {v2}, Lt/d;->q()I

    .line 271
    .line 272
    .line 273
    move-result v2

    .line 274
    iput v2, v3, Lu/g;->m:I

    .line 275
    .line 276
    goto/16 :goto_0

    .line 277
    .line 278
    :cond_14
    const/4 v13, 0x2

    .line 279
    if-ne v9, v13, :cond_16

    .line 280
    .line 281
    const/4 v13, 0x0

    .line 282
    aget v14, v4, v13

    .line 283
    .line 284
    if-eq v14, v15, :cond_15

    .line 285
    .line 286
    if-ne v14, v3, :cond_10

    .line 287
    .line 288
    :cond_15
    invoke-virtual/range {p1 .. p1}, Lt/d;->q()I

    .line 289
    .line 290
    .line 291
    move-result v3

    .line 292
    int-to-float v3, v3

    .line 293
    mul-float v6, v6, v3

    .line 294
    .line 295
    add-float/2addr v6, v12

    .line 296
    float-to-int v5, v6

    .line 297
    invoke-virtual {v2}, Lt/d;->k()I

    .line 298
    .line 299
    .line 300
    move-result v7

    .line 301
    move-object/from16 v3, p0

    .line 302
    .line 303
    move v4, v15

    .line 304
    move v6, v8

    .line 305
    move-object v8, v2

    .line 306
    invoke-virtual/range {v3 .. v8}, Lu/e;->f(IIIILt/d;)V

    .line 307
    .line 308
    .line 309
    iget-object v3, v2, Lt/d;->d:Lu/k;

    .line 310
    .line 311
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 312
    .line 313
    invoke-virtual {v2}, Lt/d;->q()I

    .line 314
    .line 315
    .line 316
    move-result v4

    .line 317
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 318
    .line 319
    .line 320
    iget-object v3, v2, Lt/d;->e:Lu/m;

    .line 321
    .line 322
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 323
    .line 324
    invoke-virtual {v2}, Lt/d;->k()I

    .line 325
    .line 326
    .line 327
    move-result v4

    .line 328
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 329
    .line 330
    .line 331
    const/4 v13, 0x1

    .line 332
    iput-boolean v13, v2, Lt/d;->a:Z

    .line 333
    .line 334
    goto/16 :goto_0

    .line 335
    .line 336
    :cond_16
    const/4 v13, 0x1

    .line 337
    const/4 v14, 0x0

    .line 338
    aget-object v3, v10, v14

    .line 339
    .line 340
    iget-object v3, v3, Lt/c;->f:Lt/c;

    .line 341
    .line 342
    if-eqz v3, :cond_17

    .line 343
    .line 344
    aget-object v3, v10, v13

    .line 345
    .line 346
    iget-object v3, v3, Lt/c;->f:Lt/c;

    .line 347
    .line 348
    if-nez v3, :cond_10

    .line 349
    .line 350
    :cond_17
    const/4 v5, 0x0

    .line 351
    const/4 v7, 0x0

    .line 352
    move-object/from16 v3, p0

    .line 353
    .line 354
    const/4 v4, 0x2

    .line 355
    move v6, v8

    .line 356
    move-object v8, v2

    .line 357
    invoke-virtual/range {v3 .. v8}, Lu/e;->f(IIIILt/d;)V

    .line 358
    .line 359
    .line 360
    iget-object v3, v2, Lt/d;->d:Lu/k;

    .line 361
    .line 362
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 363
    .line 364
    invoke-virtual {v2}, Lt/d;->q()I

    .line 365
    .line 366
    .line 367
    move-result v4

    .line 368
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 369
    .line 370
    .line 371
    iget-object v3, v2, Lt/d;->e:Lu/m;

    .line 372
    .line 373
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 374
    .line 375
    invoke-virtual {v2}, Lt/d;->k()I

    .line 376
    .line 377
    .line 378
    move-result v4

    .line 379
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 380
    .line 381
    .line 382
    const/4 v3, 0x1

    .line 383
    iput-boolean v3, v2, Lt/d;->a:Z

    .line 384
    .line 385
    goto/16 :goto_0

    .line 386
    .line 387
    :goto_4
    if-ne v8, v3, :cond_18

    .line 388
    .line 389
    const/4 v13, 0x2

    .line 390
    if-eq v5, v13, :cond_19

    .line 391
    .line 392
    if-ne v5, v15, :cond_18

    .line 393
    .line 394
    goto :goto_5

    .line 395
    :cond_18
    const/4 v3, 0x1

    .line 396
    const/4 v10, 0x3

    .line 397
    goto/16 :goto_6

    .line 398
    .line 399
    :cond_19
    :goto_5
    if-ne v7, v3, :cond_1c

    .line 400
    .line 401
    if-ne v5, v13, :cond_1a

    .line 402
    .line 403
    const/4 v7, 0x0

    .line 404
    const/4 v5, 0x0

    .line 405
    move-object/from16 v3, p0

    .line 406
    .line 407
    move v4, v13

    .line 408
    move v6, v13

    .line 409
    move-object v8, v2

    .line 410
    invoke-virtual/range {v3 .. v8}, Lu/e;->f(IIIILt/d;)V

    .line 411
    .line 412
    .line 413
    :cond_1a
    invoke-virtual {v2}, Lt/d;->q()I

    .line 414
    .line 415
    .line 416
    move-result v5

    .line 417
    iget v3, v2, Lt/d;->W:F

    .line 418
    .line 419
    iget v4, v2, Lt/d;->X:I

    .line 420
    .line 421
    const/4 v6, -0x1

    .line 422
    if-ne v4, v6, :cond_1b

    .line 423
    .line 424
    const/high16 v4, 0x3f800000    # 1.0f

    .line 425
    .line 426
    div-float v3, v4, v3

    .line 427
    .line 428
    :cond_1b
    int-to-float v4, v5

    .line 429
    mul-float v4, v4, v3

    .line 430
    .line 431
    add-float/2addr v4, v12

    .line 432
    float-to-int v7, v4

    .line 433
    move-object/from16 v3, p0

    .line 434
    .line 435
    move v4, v15

    .line 436
    move v6, v15

    .line 437
    move-object v8, v2

    .line 438
    invoke-virtual/range {v3 .. v8}, Lu/e;->f(IIIILt/d;)V

    .line 439
    .line 440
    .line 441
    iget-object v3, v2, Lt/d;->d:Lu/k;

    .line 442
    .line 443
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 444
    .line 445
    invoke-virtual {v2}, Lt/d;->q()I

    .line 446
    .line 447
    .line 448
    move-result v4

    .line 449
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 450
    .line 451
    .line 452
    iget-object v3, v2, Lt/d;->e:Lu/m;

    .line 453
    .line 454
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 455
    .line 456
    invoke-virtual {v2}, Lt/d;->k()I

    .line 457
    .line 458
    .line 459
    move-result v4

    .line 460
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 461
    .line 462
    .line 463
    const/4 v3, 0x1

    .line 464
    iput-boolean v3, v2, Lt/d;->a:Z

    .line 465
    .line 466
    goto/16 :goto_0

    .line 467
    .line 468
    :cond_1c
    const/4 v3, 0x1

    .line 469
    if-ne v7, v3, :cond_1d

    .line 470
    .line 471
    const/4 v7, 0x0

    .line 472
    const/4 v6, 0x0

    .line 473
    move-object/from16 v3, p0

    .line 474
    .line 475
    move v4, v5

    .line 476
    move v5, v6

    .line 477
    const/4 v6, 0x2

    .line 478
    move-object v8, v2

    .line 479
    invoke-virtual/range {v3 .. v8}, Lu/e;->f(IIIILt/d;)V

    .line 480
    .line 481
    .line 482
    iget-object v3, v2, Lt/d;->e:Lu/m;

    .line 483
    .line 484
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 485
    .line 486
    invoke-virtual {v2}, Lt/d;->k()I

    .line 487
    .line 488
    .line 489
    move-result v2

    .line 490
    iput v2, v3, Lu/g;->m:I

    .line 491
    .line 492
    goto/16 :goto_0

    .line 493
    .line 494
    :cond_1d
    const/4 v3, 0x2

    .line 495
    if-ne v7, v3, :cond_1f

    .line 496
    .line 497
    const/4 v3, 0x1

    .line 498
    aget v10, v4, v3

    .line 499
    .line 500
    if-eq v10, v15, :cond_1e

    .line 501
    .line 502
    const/4 v3, 0x4

    .line 503
    if-ne v10, v3, :cond_18

    .line 504
    .line 505
    :cond_1e
    invoke-virtual {v2}, Lt/d;->q()I

    .line 506
    .line 507
    .line 508
    move-result v6

    .line 509
    invoke-virtual/range {p1 .. p1}, Lt/d;->k()I

    .line 510
    .line 511
    .line 512
    move-result v3

    .line 513
    int-to-float v3, v3

    .line 514
    mul-float v11, v11, v3

    .line 515
    .line 516
    add-float/2addr v11, v12

    .line 517
    float-to-int v7, v11

    .line 518
    move-object/from16 v3, p0

    .line 519
    .line 520
    move v4, v5

    .line 521
    move v5, v6

    .line 522
    move v6, v15

    .line 523
    move-object v8, v2

    .line 524
    invoke-virtual/range {v3 .. v8}, Lu/e;->f(IIIILt/d;)V

    .line 525
    .line 526
    .line 527
    iget-object v3, v2, Lt/d;->d:Lu/k;

    .line 528
    .line 529
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 530
    .line 531
    invoke-virtual {v2}, Lt/d;->q()I

    .line 532
    .line 533
    .line 534
    move-result v4

    .line 535
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 536
    .line 537
    .line 538
    iget-object v3, v2, Lt/d;->e:Lu/m;

    .line 539
    .line 540
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 541
    .line 542
    invoke-virtual {v2}, Lt/d;->k()I

    .line 543
    .line 544
    .line 545
    move-result v4

    .line 546
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 547
    .line 548
    .line 549
    const/4 v3, 0x1

    .line 550
    iput-boolean v3, v2, Lt/d;->a:Z

    .line 551
    .line 552
    goto/16 :goto_0

    .line 553
    .line 554
    :cond_1f
    aget-object v13, v10, v3

    .line 555
    .line 556
    iget-object v3, v13, Lt/c;->f:Lt/c;

    .line 557
    .line 558
    if-eqz v3, :cond_20

    .line 559
    .line 560
    const/4 v3, 0x3

    .line 561
    aget-object v10, v10, v3

    .line 562
    .line 563
    iget-object v3, v10, Lt/c;->f:Lt/c;

    .line 564
    .line 565
    if-nez v3, :cond_18

    .line 566
    .line 567
    :cond_20
    const/4 v5, 0x0

    .line 568
    const/4 v7, 0x0

    .line 569
    move-object/from16 v3, p0

    .line 570
    .line 571
    const/4 v4, 0x2

    .line 572
    move v6, v8

    .line 573
    move-object v8, v2

    .line 574
    invoke-virtual/range {v3 .. v8}, Lu/e;->f(IIIILt/d;)V

    .line 575
    .line 576
    .line 577
    iget-object v3, v2, Lt/d;->d:Lu/k;

    .line 578
    .line 579
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 580
    .line 581
    invoke-virtual {v2}, Lt/d;->q()I

    .line 582
    .line 583
    .line 584
    move-result v4

    .line 585
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 586
    .line 587
    .line 588
    iget-object v3, v2, Lt/d;->e:Lu/m;

    .line 589
    .line 590
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 591
    .line 592
    invoke-virtual {v2}, Lt/d;->k()I

    .line 593
    .line 594
    .line 595
    move-result v4

    .line 596
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 597
    .line 598
    .line 599
    const/4 v3, 0x1

    .line 600
    iput-boolean v3, v2, Lt/d;->a:Z

    .line 601
    .line 602
    goto/16 :goto_0

    .line 603
    .line 604
    :goto_6
    if-ne v5, v10, :cond_0

    .line 605
    .line 606
    if-ne v8, v10, :cond_0

    .line 607
    .line 608
    if-eq v9, v3, :cond_22

    .line 609
    .line 610
    if-ne v7, v3, :cond_21

    .line 611
    .line 612
    goto :goto_7

    .line 613
    :cond_21
    const/4 v5, 0x2

    .line 614
    if-ne v7, v5, :cond_0

    .line 615
    .line 616
    if-ne v9, v5, :cond_0

    .line 617
    .line 618
    const/4 v5, 0x0

    .line 619
    aget v5, v4, v5

    .line 620
    .line 621
    if-ne v5, v15, :cond_0

    .line 622
    .line 623
    aget v4, v4, v3

    .line 624
    .line 625
    if-ne v4, v15, :cond_0

    .line 626
    .line 627
    invoke-virtual/range {p1 .. p1}, Lt/d;->q()I

    .line 628
    .line 629
    .line 630
    move-result v3

    .line 631
    int-to-float v3, v3

    .line 632
    mul-float v6, v6, v3

    .line 633
    .line 634
    add-float/2addr v6, v12

    .line 635
    float-to-int v5, v6

    .line 636
    invoke-virtual/range {p1 .. p1}, Lt/d;->k()I

    .line 637
    .line 638
    .line 639
    move-result v3

    .line 640
    int-to-float v3, v3

    .line 641
    mul-float v11, v11, v3

    .line 642
    .line 643
    add-float/2addr v11, v12

    .line 644
    float-to-int v7, v11

    .line 645
    move-object/from16 v3, p0

    .line 646
    .line 647
    move v4, v15

    .line 648
    move v6, v15

    .line 649
    move-object v8, v2

    .line 650
    invoke-virtual/range {v3 .. v8}, Lu/e;->f(IIIILt/d;)V

    .line 651
    .line 652
    .line 653
    iget-object v3, v2, Lt/d;->d:Lu/k;

    .line 654
    .line 655
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 656
    .line 657
    invoke-virtual {v2}, Lt/d;->q()I

    .line 658
    .line 659
    .line 660
    move-result v4

    .line 661
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 662
    .line 663
    .line 664
    iget-object v3, v2, Lt/d;->e:Lu/m;

    .line 665
    .line 666
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 667
    .line 668
    invoke-virtual {v2}, Lt/d;->k()I

    .line 669
    .line 670
    .line 671
    move-result v4

    .line 672
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 673
    .line 674
    .line 675
    const/4 v3, 0x1

    .line 676
    iput-boolean v3, v2, Lt/d;->a:Z

    .line 677
    .line 678
    goto/16 :goto_0

    .line 679
    .line 680
    :cond_22
    :goto_7
    const/4 v7, 0x0

    .line 681
    const/4 v5, 0x0

    .line 682
    move-object/from16 v3, p0

    .line 683
    .line 684
    const/4 v6, 0x2

    .line 685
    move v4, v6

    .line 686
    move-object v8, v2

    .line 687
    invoke-virtual/range {v3 .. v8}, Lu/e;->f(IIIILt/d;)V

    .line 688
    .line 689
    .line 690
    iget-object v3, v2, Lt/d;->d:Lu/k;

    .line 691
    .line 692
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 693
    .line 694
    invoke-virtual {v2}, Lt/d;->q()I

    .line 695
    .line 696
    .line 697
    move-result v4

    .line 698
    iput v4, v3, Lu/g;->m:I

    .line 699
    .line 700
    iget-object v3, v2, Lt/d;->e:Lu/m;

    .line 701
    .line 702
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 703
    .line 704
    invoke-virtual {v2}, Lt/d;->k()I

    .line 705
    .line 706
    .line 707
    move-result v2

    .line 708
    iput v2, v3, Lu/g;->m:I

    .line 709
    .line 710
    goto/16 :goto_0

    .line 711
    .line 712
    :cond_23
    :goto_8
    invoke-virtual {v2}, Lt/d;->q()I

    .line 713
    .line 714
    .line 715
    move-result v3

    .line 716
    const/4 v6, 0x4

    .line 717
    if-ne v5, v6, :cond_24

    .line 718
    .line 719
    invoke-virtual/range {p1 .. p1}, Lt/d;->q()I

    .line 720
    .line 721
    .line 722
    move-result v3

    .line 723
    iget v5, v13, Lt/c;->g:I

    .line 724
    .line 725
    sub-int/2addr v3, v5

    .line 726
    iget v5, v12, Lt/c;->g:I

    .line 727
    .line 728
    sub-int/2addr v3, v5

    .line 729
    move v7, v3

    .line 730
    const/4 v5, 0x1

    .line 731
    goto :goto_9

    .line 732
    :cond_24
    move v7, v3

    .line 733
    :goto_9
    invoke-virtual {v2}, Lt/d;->k()I

    .line 734
    .line 735
    .line 736
    move-result v3

    .line 737
    if-ne v8, v6, :cond_25

    .line 738
    .line 739
    invoke-virtual/range {p1 .. p1}, Lt/d;->k()I

    .line 740
    .line 741
    .line 742
    move-result v3

    .line 743
    iget v4, v4, Lt/c;->g:I

    .line 744
    .line 745
    sub-int/2addr v3, v4

    .line 746
    iget v4, v10, Lt/c;->g:I

    .line 747
    .line 748
    sub-int/2addr v3, v4

    .line 749
    move v8, v3

    .line 750
    const/4 v6, 0x1

    .line 751
    goto :goto_a

    .line 752
    :cond_25
    move v6, v8

    .line 753
    move v8, v3

    .line 754
    :goto_a
    move-object/from16 v3, p0

    .line 755
    .line 756
    move v4, v5

    .line 757
    move v5, v7

    .line 758
    move v7, v8

    .line 759
    move-object v8, v2

    .line 760
    invoke-virtual/range {v3 .. v8}, Lu/e;->f(IIIILt/d;)V

    .line 761
    .line 762
    .line 763
    iget-object v3, v2, Lt/d;->d:Lu/k;

    .line 764
    .line 765
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 766
    .line 767
    invoke-virtual {v2}, Lt/d;->q()I

    .line 768
    .line 769
    .line 770
    move-result v4

    .line 771
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 772
    .line 773
    .line 774
    iget-object v3, v2, Lt/d;->e:Lu/m;

    .line 775
    .line 776
    iget-object v3, v3, Lu/o;->e:Lu/g;

    .line 777
    .line 778
    invoke-virtual {v2}, Lt/d;->k()I

    .line 779
    .line 780
    .line 781
    move-result v4

    .line 782
    invoke-virtual {v3, v4}, Lu/g;->d(I)V

    .line 783
    .line 784
    .line 785
    const/4 v3, 0x1

    .line 786
    iput-boolean v3, v2, Lt/d;->a:Z

    .line 787
    .line 788
    goto/16 :goto_0

    .line 789
    .line 790
    :cond_26
    return-void
.end method

.method public final c()V
    .locals 8

    .line 1
    iget-object v0, p0, Lu/e;->e:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lu/e;->d:Lt/e;

    .line 7
    .line 8
    iget-object v2, v1, Lt/d;->d:Lu/k;

    .line 9
    .line 10
    invoke-virtual {v2}, Lu/k;->f()V

    .line 11
    .line 12
    .line 13
    iget-object v2, v1, Lt/d;->e:Lu/m;

    .line 14
    .line 15
    invoke-virtual {v2}, Lu/m;->f()V

    .line 16
    .line 17
    .line 18
    iget-object v2, v1, Lt/d;->d:Lu/k;

    .line 19
    .line 20
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    iget-object v2, v1, Lt/d;->e:Lu/m;

    .line 24
    .line 25
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    iget-object v2, v1, Lt/e;->q0:Ljava/util/ArrayList;

    .line 29
    .line 30
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    const/4 v3, 0x0

    .line 35
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    const/4 v5, 0x1

    .line 40
    const/4 v6, 0x0

    .line 41
    if-eqz v4, :cond_8

    .line 42
    .line 43
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    check-cast v4, Lt/d;

    .line 48
    .line 49
    instance-of v7, v4, Lt/h;

    .line 50
    .line 51
    if-eqz v7, :cond_1

    .line 52
    .line 53
    new-instance v5, Lu/i;

    .line 54
    .line 55
    check-cast v4, Lt/h;

    .line 56
    .line 57
    invoke-direct {v5, v4}, Lu/i;-><init>(Lt/h;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_1
    invoke-virtual {v4}, Lt/d;->x()Z

    .line 65
    .line 66
    .line 67
    move-result v7

    .line 68
    if-eqz v7, :cond_4

    .line 69
    .line 70
    iget-object v7, v4, Lt/d;->b:Lu/c;

    .line 71
    .line 72
    if-nez v7, :cond_2

    .line 73
    .line 74
    new-instance v7, Lu/c;

    .line 75
    .line 76
    invoke-direct {v7, v4, v6}, Lu/c;-><init>(Lt/d;I)V

    .line 77
    .line 78
    .line 79
    iput-object v7, v4, Lt/d;->b:Lu/c;

    .line 80
    .line 81
    :cond_2
    if-nez v3, :cond_3

    .line 82
    .line 83
    new-instance v3, Ljava/util/HashSet;

    .line 84
    .line 85
    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 86
    .line 87
    .line 88
    :cond_3
    iget-object v6, v4, Lt/d;->b:Lu/c;

    .line 89
    .line 90
    invoke-virtual {v3, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 91
    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_4
    iget-object v6, v4, Lt/d;->d:Lu/k;

    .line 95
    .line 96
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 97
    .line 98
    .line 99
    :goto_1
    invoke-virtual {v4}, Lt/d;->y()Z

    .line 100
    .line 101
    .line 102
    move-result v6

    .line 103
    if-eqz v6, :cond_7

    .line 104
    .line 105
    iget-object v6, v4, Lt/d;->c:Lu/c;

    .line 106
    .line 107
    if-nez v6, :cond_5

    .line 108
    .line 109
    new-instance v6, Lu/c;

    .line 110
    .line 111
    invoke-direct {v6, v4, v5}, Lu/c;-><init>(Lt/d;I)V

    .line 112
    .line 113
    .line 114
    iput-object v6, v4, Lt/d;->c:Lu/c;

    .line 115
    .line 116
    :cond_5
    if-nez v3, :cond_6

    .line 117
    .line 118
    new-instance v3, Ljava/util/HashSet;

    .line 119
    .line 120
    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 121
    .line 122
    .line 123
    :cond_6
    iget-object v5, v4, Lt/d;->c:Lu/c;

    .line 124
    .line 125
    invoke-virtual {v3, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 126
    .line 127
    .line 128
    goto :goto_2

    .line 129
    :cond_7
    iget-object v5, v4, Lt/d;->e:Lu/m;

    .line 130
    .line 131
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    :goto_2
    instance-of v5, v4, Lt/i;

    .line 135
    .line 136
    if-eqz v5, :cond_0

    .line 137
    .line 138
    new-instance v5, Lu/j;

    .line 139
    .line 140
    invoke-direct {v5, v4}, Lu/j;-><init>(Lt/d;)V

    .line 141
    .line 142
    .line 143
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    goto :goto_0

    .line 147
    :cond_8
    if-eqz v3, :cond_9

    .line 148
    .line 149
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 150
    .line 151
    .line 152
    :cond_9
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 153
    .line 154
    .line 155
    move-result-object v2

    .line 156
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 157
    .line 158
    .line 159
    move-result v3

    .line 160
    if-eqz v3, :cond_a

    .line 161
    .line 162
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    move-result-object v3

    .line 166
    check-cast v3, Lu/o;

    .line 167
    .line 168
    invoke-virtual {v3}, Lu/o;->f()V

    .line 169
    .line 170
    .line 171
    goto :goto_3

    .line 172
    :cond_a
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 177
    .line 178
    .line 179
    move-result v2

    .line 180
    if-eqz v2, :cond_c

    .line 181
    .line 182
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 183
    .line 184
    .line 185
    move-result-object v2

    .line 186
    check-cast v2, Lu/o;

    .line 187
    .line 188
    iget-object v3, v2, Lu/o;->b:Lt/d;

    .line 189
    .line 190
    if-ne v3, v1, :cond_b

    .line 191
    .line 192
    goto :goto_4

    .line 193
    :cond_b
    invoke-virtual {v2}, Lu/o;->d()V

    .line 194
    .line 195
    .line 196
    goto :goto_4

    .line 197
    :cond_c
    iget-object v0, p0, Lu/e;->h:Ljava/util/ArrayList;

    .line 198
    .line 199
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 200
    .line 201
    .line 202
    iget-object v1, p0, Lu/e;->a:Lt/e;

    .line 203
    .line 204
    iget-object v2, v1, Lt/d;->d:Lu/k;

    .line 205
    .line 206
    invoke-virtual {p0, v2, v6, v0}, Lu/e;->e(Lu/o;ILjava/util/ArrayList;)V

    .line 207
    .line 208
    .line 209
    iget-object v1, v1, Lt/d;->e:Lu/m;

    .line 210
    .line 211
    invoke-virtual {p0, v1, v5, v0}, Lu/e;->e(Lu/o;ILjava/util/ArrayList;)V

    .line 212
    .line 213
    .line 214
    iput-boolean v6, p0, Lu/e;->b:Z

    .line 215
    .line 216
    return-void
.end method

.method public final d(Lt/e;I)I
    .locals 19

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p0

    .line 4
    .line 5
    move/from16 v2, p2

    .line 6
    .line 7
    iget-object v3, v1, Lu/e;->h:Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 10
    .line 11
    .line 12
    move-result v4

    .line 13
    const/4 v7, 0x0

    .line 14
    const-wide/16 v8, 0x0

    .line 15
    .line 16
    :goto_0
    if-ge v7, v4, :cond_d

    .line 17
    .line 18
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v10

    .line 22
    check-cast v10, Lu/l;

    .line 23
    .line 24
    iget-object v10, v10, Lu/l;->a:Lu/o;

    .line 25
    .line 26
    instance-of v11, v10, Lu/c;

    .line 27
    .line 28
    if-eqz v11, :cond_0

    .line 29
    .line 30
    move-object v11, v10

    .line 31
    check-cast v11, Lu/c;

    .line 32
    .line 33
    iget v11, v11, Lu/o;->f:I

    .line 34
    .line 35
    if-eq v11, v2, :cond_2

    .line 36
    .line 37
    :goto_1
    move-object/from16 v18, v3

    .line 38
    .line 39
    move/from16 v16, v4

    .line 40
    .line 41
    move/from16 v17, v7

    .line 42
    .line 43
    const-wide/16 v0, 0x0

    .line 44
    .line 45
    goto/16 :goto_8

    .line 46
    .line 47
    :cond_0
    if-nez v2, :cond_1

    .line 48
    .line 49
    instance-of v11, v10, Lu/k;

    .line 50
    .line 51
    if-nez v11, :cond_2

    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_1
    instance-of v11, v10, Lu/m;

    .line 55
    .line 56
    if-nez v11, :cond_2

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_2
    if-nez v2, :cond_3

    .line 60
    .line 61
    iget-object v11, v0, Lt/d;->d:Lu/k;

    .line 62
    .line 63
    :goto_2
    iget-object v11, v11, Lu/o;->h:Lu/f;

    .line 64
    .line 65
    goto :goto_3

    .line 66
    :cond_3
    iget-object v11, v0, Lt/d;->e:Lu/m;

    .line 67
    .line 68
    goto :goto_2

    .line 69
    :goto_3
    if-nez v2, :cond_4

    .line 70
    .line 71
    iget-object v12, v0, Lt/d;->d:Lu/k;

    .line 72
    .line 73
    :goto_4
    iget-object v12, v12, Lu/o;->i:Lu/f;

    .line 74
    .line 75
    goto :goto_5

    .line 76
    :cond_4
    iget-object v12, v0, Lt/d;->e:Lu/m;

    .line 77
    .line 78
    goto :goto_4

    .line 79
    :goto_5
    iget-object v13, v10, Lu/o;->h:Lu/f;

    .line 80
    .line 81
    iget-object v13, v13, Lu/f;->l:Ljava/util/ArrayList;

    .line 82
    .line 83
    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    move-result v11

    .line 87
    iget-object v13, v10, Lu/o;->i:Lu/f;

    .line 88
    .line 89
    iget-object v14, v13, Lu/f;->l:Ljava/util/ArrayList;

    .line 90
    .line 91
    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 92
    .line 93
    .line 94
    move-result v12

    .line 95
    invoke-virtual {v10}, Lu/o;->j()J

    .line 96
    .line 97
    .line 98
    move-result-wide v14

    .line 99
    iget-object v5, v10, Lu/o;->h:Lu/f;

    .line 100
    .line 101
    if-eqz v11, :cond_a

    .line 102
    .line 103
    if-eqz v12, :cond_a

    .line 104
    .line 105
    const-wide/16 v0, 0x0

    .line 106
    .line 107
    invoke-static {v5, v0, v1}, Lu/l;->b(Lu/f;J)J

    .line 108
    .line 109
    .line 110
    move-result-wide v11

    .line 111
    move-object v6, v3

    .line 112
    move/from16 v16, v4

    .line 113
    .line 114
    invoke-static {v13, v0, v1}, Lu/l;->a(Lu/f;J)J

    .line 115
    .line 116
    .line 117
    move-result-wide v3

    .line 118
    sub-long/2addr v11, v14

    .line 119
    iget v0, v13, Lu/f;->f:I

    .line 120
    .line 121
    neg-int v1, v0

    .line 122
    move-object/from16 v18, v6

    .line 123
    .line 124
    move/from16 v17, v7

    .line 125
    .line 126
    int-to-long v6, v1

    .line 127
    cmp-long v1, v11, v6

    .line 128
    .line 129
    if-ltz v1, :cond_5

    .line 130
    .line 131
    int-to-long v0, v0

    .line 132
    add-long/2addr v11, v0

    .line 133
    :cond_5
    neg-long v0, v3

    .line 134
    sub-long/2addr v0, v14

    .line 135
    iget v3, v5, Lu/f;->f:I

    .line 136
    .line 137
    int-to-long v3, v3

    .line 138
    sub-long/2addr v0, v3

    .line 139
    cmp-long v6, v0, v3

    .line 140
    .line 141
    if-ltz v6, :cond_6

    .line 142
    .line 143
    sub-long/2addr v0, v3

    .line 144
    :cond_6
    iget-object v3, v10, Lu/o;->b:Lt/d;

    .line 145
    .line 146
    if-nez v2, :cond_7

    .line 147
    .line 148
    iget v3, v3, Lt/d;->d0:F

    .line 149
    .line 150
    goto :goto_6

    .line 151
    :cond_7
    const/4 v4, 0x1

    .line 152
    if-ne v2, v4, :cond_8

    .line 153
    .line 154
    iget v3, v3, Lt/d;->e0:F

    .line 155
    .line 156
    goto :goto_6

    .line 157
    :cond_8
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 158
    .line 159
    .line 160
    const/high16 v3, -0x40800000    # -1.0f

    .line 161
    .line 162
    :goto_6
    const/4 v4, 0x0

    .line 163
    const/high16 v6, 0x3f800000    # 1.0f

    .line 164
    .line 165
    cmpl-float v4, v3, v4

    .line 166
    .line 167
    if-lez v4, :cond_9

    .line 168
    .line 169
    long-to-float v0, v0

    .line 170
    div-float/2addr v0, v3

    .line 171
    long-to-float v1, v11

    .line 172
    sub-float v4, v6, v3

    .line 173
    .line 174
    div-float/2addr v1, v4

    .line 175
    add-float/2addr v1, v0

    .line 176
    float-to-long v0, v1

    .line 177
    goto :goto_7

    .line 178
    :cond_9
    const-wide/16 v0, 0x0

    .line 179
    .line 180
    :goto_7
    long-to-float v0, v0

    .line 181
    mul-float v1, v0, v3

    .line 182
    .line 183
    const/high16 v4, 0x3f000000    # 0.5f

    .line 184
    .line 185
    add-float/2addr v1, v4

    .line 186
    float-to-long v10, v1

    .line 187
    sub-float/2addr v6, v3

    .line 188
    mul-float v6, v6, v0

    .line 189
    .line 190
    add-float/2addr v6, v4

    .line 191
    float-to-long v0, v6

    .line 192
    add-long/2addr v10, v14

    .line 193
    add-long/2addr v10, v0

    .line 194
    iget v0, v5, Lu/f;->f:I

    .line 195
    .line 196
    int-to-long v0, v0

    .line 197
    add-long/2addr v0, v10

    .line 198
    iget v3, v13, Lu/f;->f:I

    .line 199
    .line 200
    int-to-long v3, v3

    .line 201
    sub-long/2addr v0, v3

    .line 202
    goto :goto_8

    .line 203
    :cond_a
    move-object/from16 v18, v3

    .line 204
    .line 205
    move/from16 v16, v4

    .line 206
    .line 207
    move/from16 v17, v7

    .line 208
    .line 209
    if-eqz v11, :cond_b

    .line 210
    .line 211
    iget v0, v5, Lu/f;->f:I

    .line 212
    .line 213
    int-to-long v0, v0

    .line 214
    invoke-static {v5, v0, v1}, Lu/l;->b(Lu/f;J)J

    .line 215
    .line 216
    .line 217
    move-result-wide v0

    .line 218
    iget v3, v5, Lu/f;->f:I

    .line 219
    .line 220
    int-to-long v3, v3

    .line 221
    add-long/2addr v3, v14

    .line 222
    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->max(JJ)J

    .line 223
    .line 224
    .line 225
    move-result-wide v0

    .line 226
    goto :goto_8

    .line 227
    :cond_b
    if-eqz v12, :cond_c

    .line 228
    .line 229
    iget v0, v13, Lu/f;->f:I

    .line 230
    .line 231
    int-to-long v0, v0

    .line 232
    invoke-static {v13, v0, v1}, Lu/l;->a(Lu/f;J)J

    .line 233
    .line 234
    .line 235
    move-result-wide v0

    .line 236
    iget v3, v13, Lu/f;->f:I

    .line 237
    .line 238
    neg-int v3, v3

    .line 239
    int-to-long v3, v3

    .line 240
    add-long/2addr v3, v14

    .line 241
    neg-long v0, v0

    .line 242
    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->max(JJ)J

    .line 243
    .line 244
    .line 245
    move-result-wide v0

    .line 246
    goto :goto_8

    .line 247
    :cond_c
    iget v0, v5, Lu/f;->f:I

    .line 248
    .line 249
    int-to-long v0, v0

    .line 250
    invoke-virtual {v10}, Lu/o;->j()J

    .line 251
    .line 252
    .line 253
    move-result-wide v3

    .line 254
    add-long/2addr v3, v0

    .line 255
    iget v0, v13, Lu/f;->f:I

    .line 256
    .line 257
    int-to-long v0, v0

    .line 258
    sub-long v0, v3, v0

    .line 259
    .line 260
    :goto_8
    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->max(JJ)J

    .line 261
    .line 262
    .line 263
    move-result-wide v8

    .line 264
    add-int/lit8 v7, v17, 0x1

    .line 265
    .line 266
    move-object/from16 v1, p0

    .line 267
    .line 268
    move-object/from16 v0, p1

    .line 269
    .line 270
    move/from16 v4, v16

    .line 271
    .line 272
    move-object/from16 v3, v18

    .line 273
    .line 274
    goto/16 :goto_0

    .line 275
    .line 276
    :cond_d
    long-to-int v0, v8

    .line 277
    return v0
.end method

.method public final e(Lu/o;ILjava/util/ArrayList;)V
    .locals 4

    .line 1
    iget-object v0, p1, Lu/o;->h:Lu/f;

    .line 2
    .line 3
    iget-object v0, v0, Lu/f;->k:Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    iget-object v2, p1, Lu/o;->i:Lu/f;

    .line 14
    .line 15
    const/4 v3, 0x0

    .line 16
    if-eqz v1, :cond_2

    .line 17
    .line 18
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Lu/d;

    .line 23
    .line 24
    instance-of v2, v1, Lu/f;

    .line 25
    .line 26
    if-eqz v2, :cond_1

    .line 27
    .line 28
    check-cast v1, Lu/f;

    .line 29
    .line 30
    invoke-virtual {p0, v1, p2, p3, v3}, Lu/e;->a(Lu/f;ILjava/util/ArrayList;Lu/l;)V

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    instance-of v2, v1, Lu/o;

    .line 35
    .line 36
    if-eqz v2, :cond_0

    .line 37
    .line 38
    check-cast v1, Lu/o;

    .line 39
    .line 40
    iget-object v1, v1, Lu/o;->h:Lu/f;

    .line 41
    .line 42
    invoke-virtual {p0, v1, p2, p3, v3}, Lu/e;->a(Lu/f;ILjava/util/ArrayList;Lu/l;)V

    .line 43
    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_2
    iget-object v0, v2, Lu/f;->k:Ljava/util/ArrayList;

    .line 47
    .line 48
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    if-eqz v1, :cond_5

    .line 57
    .line 58
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    check-cast v1, Lu/d;

    .line 63
    .line 64
    instance-of v2, v1, Lu/f;

    .line 65
    .line 66
    if-eqz v2, :cond_4

    .line 67
    .line 68
    check-cast v1, Lu/f;

    .line 69
    .line 70
    invoke-virtual {p0, v1, p2, p3, v3}, Lu/e;->a(Lu/f;ILjava/util/ArrayList;Lu/l;)V

    .line 71
    .line 72
    .line 73
    goto :goto_1

    .line 74
    :cond_4
    instance-of v2, v1, Lu/o;

    .line 75
    .line 76
    if-eqz v2, :cond_3

    .line 77
    .line 78
    check-cast v1, Lu/o;

    .line 79
    .line 80
    iget-object v1, v1, Lu/o;->i:Lu/f;

    .line 81
    .line 82
    invoke-virtual {p0, v1, p2, p3, v3}, Lu/e;->a(Lu/f;ILjava/util/ArrayList;Lu/l;)V

    .line 83
    .line 84
    .line 85
    goto :goto_1

    .line 86
    :cond_5
    const/4 v0, 0x1

    .line 87
    if-ne p2, v0, :cond_7

    .line 88
    .line 89
    check-cast p1, Lu/m;

    .line 90
    .line 91
    iget-object p1, p1, Lu/m;->k:Lu/f;

    .line 92
    .line 93
    iget-object p1, p1, Lu/f;->k:Ljava/util/ArrayList;

    .line 94
    .line 95
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 96
    .line 97
    .line 98
    move-result-object p1

    .line 99
    :cond_6
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 100
    .line 101
    .line 102
    move-result v0

    .line 103
    if-eqz v0, :cond_7

    .line 104
    .line 105
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    check-cast v0, Lu/d;

    .line 110
    .line 111
    instance-of v1, v0, Lu/f;

    .line 112
    .line 113
    if-eqz v1, :cond_6

    .line 114
    .line 115
    check-cast v0, Lu/f;

    .line 116
    .line 117
    invoke-virtual {p0, v0, p2, p3, v3}, Lu/e;->a(Lu/f;ILjava/util/ArrayList;Lu/l;)V

    .line 118
    .line 119
    .line 120
    goto :goto_2

    .line 121
    :cond_7
    return-void
.end method

.method public final f(IIIILt/d;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lu/e;->g:Lu/b;

    .line 2
    .line 3
    iput p1, v0, Lu/b;->a:I

    .line 4
    .line 5
    iput p3, v0, Lu/b;->b:I

    .line 6
    .line 7
    iput p2, v0, Lu/b;->c:I

    .line 8
    .line 9
    iput p4, v0, Lu/b;->d:I

    .line 10
    .line 11
    iget-object p1, p0, Lu/e;->f:Lw/e;

    .line 12
    .line 13
    invoke-virtual {p1, p5, v0}, Lw/e;->b(Lt/d;Lu/b;)V

    .line 14
    .line 15
    .line 16
    iget p1, v0, Lu/b;->e:I

    .line 17
    .line 18
    invoke-virtual {p5, p1}, Lt/d;->O(I)V

    .line 19
    .line 20
    .line 21
    iget p1, v0, Lu/b;->f:I

    .line 22
    .line 23
    invoke-virtual {p5, p1}, Lt/d;->L(I)V

    .line 24
    .line 25
    .line 26
    iget-boolean p1, v0, Lu/b;->h:Z

    .line 27
    .line 28
    iput-boolean p1, p5, Lt/d;->E:Z

    .line 29
    .line 30
    iget p1, v0, Lu/b;->g:I

    .line 31
    .line 32
    invoke-virtual {p5, p1}, Lt/d;->I(I)V

    .line 33
    .line 34
    .line 35
    return-void
.end method

.method public final g()V
    .locals 14

    .line 1
    iget-object v0, p0, Lu/e;->a:Lt/e;

    .line 2
    .line 3
    iget-object v0, v0, Lt/e;->q0:Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_b

    .line 14
    .line 15
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    check-cast v1, Lt/d;

    .line 20
    .line 21
    iget-boolean v2, v1, Lt/d;->a:Z

    .line 22
    .line 23
    if-eqz v2, :cond_1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    iget-object v2, v1, Lt/d;->p0:[I

    .line 27
    .line 28
    const/4 v3, 0x0

    .line 29
    aget v8, v2, v3

    .line 30
    .line 31
    const/4 v9, 0x1

    .line 32
    aget v10, v2, v9

    .line 33
    .line 34
    iget v2, v1, Lt/d;->r:I

    .line 35
    .line 36
    iget v4, v1, Lt/d;->s:I

    .line 37
    .line 38
    const/4 v5, 0x2

    .line 39
    const/4 v11, 0x3

    .line 40
    if-eq v8, v5, :cond_3

    .line 41
    .line 42
    if-ne v8, v11, :cond_2

    .line 43
    .line 44
    if-ne v2, v9, :cond_2

    .line 45
    .line 46
    goto :goto_1

    .line 47
    :cond_2
    const/4 v2, 0x0

    .line 48
    goto :goto_2

    .line 49
    :cond_3
    :goto_1
    const/4 v2, 0x1

    .line 50
    :goto_2
    if-eq v10, v5, :cond_4

    .line 51
    .line 52
    if-ne v10, v11, :cond_5

    .line 53
    .line 54
    if-ne v4, v9, :cond_5

    .line 55
    .line 56
    :cond_4
    const/4 v3, 0x1

    .line 57
    :cond_5
    iget-object v4, v1, Lt/d;->d:Lu/k;

    .line 58
    .line 59
    iget-object v4, v4, Lu/o;->e:Lu/g;

    .line 60
    .line 61
    iget-boolean v6, v4, Lu/f;->j:Z

    .line 62
    .line 63
    iget-object v7, v1, Lt/d;->e:Lu/m;

    .line 64
    .line 65
    iget-object v7, v7, Lu/o;->e:Lu/g;

    .line 66
    .line 67
    iget-boolean v12, v7, Lu/f;->j:Z

    .line 68
    .line 69
    const/4 v13, 0x1

    .line 70
    if-eqz v6, :cond_6

    .line 71
    .line 72
    if-eqz v12, :cond_6

    .line 73
    .line 74
    iget v4, v4, Lu/f;->g:I

    .line 75
    .line 76
    iget v6, v7, Lu/f;->g:I

    .line 77
    .line 78
    move-object v2, p0

    .line 79
    move v3, v13

    .line 80
    move v5, v13

    .line 81
    move-object v7, v1

    .line 82
    invoke-virtual/range {v2 .. v7}, Lu/e;->f(IIIILt/d;)V

    .line 83
    .line 84
    .line 85
    iput-boolean v9, v1, Lt/d;->a:Z

    .line 86
    .line 87
    goto :goto_3

    .line 88
    :cond_6
    if-eqz v6, :cond_8

    .line 89
    .line 90
    if-eqz v3, :cond_8

    .line 91
    .line 92
    iget v4, v4, Lu/f;->g:I

    .line 93
    .line 94
    iget v6, v7, Lu/f;->g:I

    .line 95
    .line 96
    move-object v2, p0

    .line 97
    move v3, v13

    .line 98
    move-object v7, v1

    .line 99
    invoke-virtual/range {v2 .. v7}, Lu/e;->f(IIIILt/d;)V

    .line 100
    .line 101
    .line 102
    if-ne v10, v11, :cond_7

    .line 103
    .line 104
    iget-object v2, v1, Lt/d;->e:Lu/m;

    .line 105
    .line 106
    iget-object v2, v2, Lu/o;->e:Lu/g;

    .line 107
    .line 108
    invoke-virtual {v1}, Lt/d;->k()I

    .line 109
    .line 110
    .line 111
    move-result v3

    .line 112
    iput v3, v2, Lu/g;->m:I

    .line 113
    .line 114
    goto :goto_3

    .line 115
    :cond_7
    iget-object v2, v1, Lt/d;->e:Lu/m;

    .line 116
    .line 117
    iget-object v2, v2, Lu/o;->e:Lu/g;

    .line 118
    .line 119
    invoke-virtual {v1}, Lt/d;->k()I

    .line 120
    .line 121
    .line 122
    move-result v3

    .line 123
    invoke-virtual {v2, v3}, Lu/g;->d(I)V

    .line 124
    .line 125
    .line 126
    iput-boolean v9, v1, Lt/d;->a:Z

    .line 127
    .line 128
    goto :goto_3

    .line 129
    :cond_8
    if-eqz v12, :cond_a

    .line 130
    .line 131
    if-eqz v2, :cond_a

    .line 132
    .line 133
    iget v4, v4, Lu/f;->g:I

    .line 134
    .line 135
    iget v6, v7, Lu/f;->g:I

    .line 136
    .line 137
    move-object v2, p0

    .line 138
    move v3, v5

    .line 139
    move v5, v13

    .line 140
    move-object v7, v1

    .line 141
    invoke-virtual/range {v2 .. v7}, Lu/e;->f(IIIILt/d;)V

    .line 142
    .line 143
    .line 144
    if-ne v8, v11, :cond_9

    .line 145
    .line 146
    iget-object v2, v1, Lt/d;->d:Lu/k;

    .line 147
    .line 148
    iget-object v2, v2, Lu/o;->e:Lu/g;

    .line 149
    .line 150
    invoke-virtual {v1}, Lt/d;->q()I

    .line 151
    .line 152
    .line 153
    move-result v3

    .line 154
    iput v3, v2, Lu/g;->m:I

    .line 155
    .line 156
    goto :goto_3

    .line 157
    :cond_9
    iget-object v2, v1, Lt/d;->d:Lu/k;

    .line 158
    .line 159
    iget-object v2, v2, Lu/o;->e:Lu/g;

    .line 160
    .line 161
    invoke-virtual {v1}, Lt/d;->q()I

    .line 162
    .line 163
    .line 164
    move-result v3

    .line 165
    invoke-virtual {v2, v3}, Lu/g;->d(I)V

    .line 166
    .line 167
    .line 168
    iput-boolean v9, v1, Lt/d;->a:Z

    .line 169
    .line 170
    :cond_a
    :goto_3
    iget-boolean v2, v1, Lt/d;->a:Z

    .line 171
    .line 172
    if-eqz v2, :cond_0

    .line 173
    .line 174
    iget-object v2, v1, Lt/d;->e:Lu/m;

    .line 175
    .line 176
    iget-object v2, v2, Lu/m;->l:Lu/a;

    .line 177
    .line 178
    if-eqz v2, :cond_0

    .line 179
    .line 180
    iget v1, v1, Lt/d;->a0:I

    .line 181
    .line 182
    invoke-virtual {v2, v1}, Lu/g;->d(I)V

    .line 183
    .line 184
    .line 185
    goto/16 :goto_0

    .line 186
    .line 187
    :cond_b
    return-void
.end method
