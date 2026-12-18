.class public final Lb0/B;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public synthetic constructor <init>(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    .line 1
    iput p2, p0, Lb0/B;->a:I

    iput-object p1, p0, Lb0/B;->b:Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lb0/B;->a:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object v1, v0, Lb0/B;->b:Landroidx/recyclerview/widget/RecyclerView;

    .line 9
    .line 10
    iget-object v2, v1, Landroidx/recyclerview/widget/RecyclerView;->J:Lb0/H;

    .line 11
    .line 12
    if-eqz v2, :cond_b

    .line 13
    .line 14
    check-cast v2, Lb0/j;

    .line 15
    .line 16
    iget-object v4, v2, Lb0/j;->h:Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 19
    .line 20
    .line 21
    move-result v5

    .line 22
    iget-object v6, v2, Lb0/j;->j:Ljava/util/ArrayList;

    .line 23
    .line 24
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    .line 25
    .line 26
    .line 27
    move-result v7

    .line 28
    iget-object v8, v2, Lb0/j;->k:Ljava/util/ArrayList;

    .line 29
    .line 30
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    .line 31
    .line 32
    .line 33
    move-result v9

    .line 34
    iget-object v10, v2, Lb0/j;->i:Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    .line 37
    .line 38
    .line 39
    move-result v11

    .line 40
    if-eqz v5, :cond_0

    .line 41
    .line 42
    if-eqz v7, :cond_0

    .line 43
    .line 44
    if-eqz v11, :cond_0

    .line 45
    .line 46
    if-eqz v9, :cond_0

    .line 47
    .line 48
    goto/16 :goto_6

    .line 49
    .line 50
    :cond_0
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 51
    .line 52
    .line 53
    move-result-object v12

    .line 54
    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 55
    .line 56
    .line 57
    move-result v13

    .line 58
    iget-wide v14, v2, Lb0/H;->d:J

    .line 59
    .line 60
    if-eqz v13, :cond_1

    .line 61
    .line 62
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v13

    .line 66
    check-cast v13, Lb0/b0;

    .line 67
    .line 68
    iget-object v3, v13, Lb0/b0;->a:Landroid/view/View;

    .line 69
    .line 70
    move-object/from16 v16, v12

    .line 71
    .line 72
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 73
    .line 74
    .line 75
    move-result-object v12

    .line 76
    iget-object v0, v2, Lb0/j;->q:Ljava/util/ArrayList;

    .line 77
    .line 78
    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    invoke-virtual {v12, v14, v15}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    const/4 v14, 0x0

    .line 86
    invoke-virtual {v0, v14}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    new-instance v14, Lb0/e;

    .line 91
    .line 92
    invoke-direct {v14, v2, v13, v12, v3}, Lb0/e;-><init>(Lb0/j;Lb0/b0;Landroid/view/ViewPropertyAnimator;Landroid/view/View;)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {v0, v14}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 100
    .line 101
    .line 102
    move-object/from16 v0, p0

    .line 103
    .line 104
    move-object/from16 v12, v16

    .line 105
    .line 106
    goto :goto_0

    .line 107
    :cond_1
    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 108
    .line 109
    .line 110
    if-nez v7, :cond_3

    .line 111
    .line 112
    new-instance v0, Ljava/util/ArrayList;

    .line 113
    .line 114
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 115
    .line 116
    .line 117
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 118
    .line 119
    .line 120
    iget-object v3, v2, Lb0/j;->m:Ljava/util/ArrayList;

    .line 121
    .line 122
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    .line 126
    .line 127
    .line 128
    new-instance v3, Lb0/d;

    .line 129
    .line 130
    const/4 v4, 0x0

    .line 131
    invoke-direct {v3, v2, v0, v4}, Lb0/d;-><init>(Lb0/j;Ljava/util/ArrayList;I)V

    .line 132
    .line 133
    .line 134
    if-nez v5, :cond_2

    .line 135
    .line 136
    const/4 v4, 0x0

    .line 137
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    check-cast v0, Lb0/i;

    .line 142
    .line 143
    iget-object v0, v0, Lb0/i;->a:Lb0/b0;

    .line 144
    .line 145
    iget-object v0, v0, Lb0/b0;->a:Landroid/view/View;

    .line 146
    .line 147
    invoke-static {v0, v3, v14, v15}, LL/Z;->C(Landroid/view/View;Ljava/lang/Runnable;J)V

    .line 148
    .line 149
    .line 150
    goto :goto_1

    .line 151
    :cond_2
    invoke-virtual {v3}, Lb0/d;->run()V

    .line 152
    .line 153
    .line 154
    :cond_3
    :goto_1
    if-nez v9, :cond_5

    .line 155
    .line 156
    new-instance v0, Ljava/util/ArrayList;

    .line 157
    .line 158
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 159
    .line 160
    .line 161
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 162
    .line 163
    .line 164
    iget-object v3, v2, Lb0/j;->n:Ljava/util/ArrayList;

    .line 165
    .line 166
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    .line 168
    .line 169
    invoke-virtual {v8}, Ljava/util/ArrayList;->clear()V

    .line 170
    .line 171
    .line 172
    new-instance v3, Lb0/d;

    .line 173
    .line 174
    const/4 v4, 0x1

    .line 175
    invoke-direct {v3, v2, v0, v4}, Lb0/d;-><init>(Lb0/j;Ljava/util/ArrayList;I)V

    .line 176
    .line 177
    .line 178
    if-nez v5, :cond_4

    .line 179
    .line 180
    const/4 v4, 0x0

    .line 181
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    move-result-object v0

    .line 185
    check-cast v0, Lb0/h;

    .line 186
    .line 187
    iget-object v0, v0, Lb0/h;->a:Lb0/b0;

    .line 188
    .line 189
    iget-object v0, v0, Lb0/b0;->a:Landroid/view/View;

    .line 190
    .line 191
    invoke-static {v0, v3, v14, v15}, LL/Z;->C(Landroid/view/View;Ljava/lang/Runnable;J)V

    .line 192
    .line 193
    .line 194
    goto :goto_2

    .line 195
    :cond_4
    invoke-virtual {v3}, Lb0/d;->run()V

    .line 196
    .line 197
    .line 198
    :cond_5
    :goto_2
    if-nez v11, :cond_b

    .line 199
    .line 200
    new-instance v0, Ljava/util/ArrayList;

    .line 201
    .line 202
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 203
    .line 204
    .line 205
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 206
    .line 207
    .line 208
    iget-object v3, v2, Lb0/j;->l:Ljava/util/ArrayList;

    .line 209
    .line 210
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 211
    .line 212
    .line 213
    invoke-virtual {v10}, Ljava/util/ArrayList;->clear()V

    .line 214
    .line 215
    .line 216
    new-instance v3, Lb0/d;

    .line 217
    .line 218
    const/4 v4, 0x2

    .line 219
    invoke-direct {v3, v2, v0, v4}, Lb0/d;-><init>(Lb0/j;Ljava/util/ArrayList;I)V

    .line 220
    .line 221
    .line 222
    if-eqz v5, :cond_7

    .line 223
    .line 224
    if-eqz v7, :cond_7

    .line 225
    .line 226
    if-nez v9, :cond_6

    .line 227
    .line 228
    goto :goto_3

    .line 229
    :cond_6
    invoke-virtual {v3}, Lb0/d;->run()V

    .line 230
    .line 231
    .line 232
    goto :goto_6

    .line 233
    :cond_7
    :goto_3
    const-wide/16 v10, 0x0

    .line 234
    .line 235
    if-nez v5, :cond_8

    .line 236
    .line 237
    goto :goto_4

    .line 238
    :cond_8
    move-wide v14, v10

    .line 239
    :goto_4
    if-nez v7, :cond_9

    .line 240
    .line 241
    iget-wide v4, v2, Lb0/H;->e:J

    .line 242
    .line 243
    goto :goto_5

    .line 244
    :cond_9
    move-wide v4, v10

    .line 245
    :goto_5
    if-nez v9, :cond_a

    .line 246
    .line 247
    iget-wide v10, v2, Lb0/H;->f:J

    .line 248
    .line 249
    :cond_a
    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->max(JJ)J

    .line 250
    .line 251
    .line 252
    move-result-wide v4

    .line 253
    add-long/2addr v4, v14

    .line 254
    const/4 v2, 0x0

    .line 255
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 256
    .line 257
    .line 258
    move-result-object v0

    .line 259
    check-cast v0, Lb0/b0;

    .line 260
    .line 261
    iget-object v0, v0, Lb0/b0;->a:Landroid/view/View;

    .line 262
    .line 263
    invoke-static {v0, v3, v4, v5}, LL/Z;->C(Landroid/view/View;Ljava/lang/Runnable;J)V

    .line 264
    .line 265
    .line 266
    goto :goto_7

    .line 267
    :cond_b
    :goto_6
    const/4 v2, 0x0

    .line 268
    :goto_7
    iput-boolean v2, v1, Landroidx/recyclerview/widget/RecyclerView;->k0:Z

    .line 269
    .line 270
    return-void

    .line 271
    :pswitch_0
    iget-object v1, v0, Lb0/B;->b:Landroidx/recyclerview/widget/RecyclerView;

    .line 272
    .line 273
    iget-boolean v2, v1, Landroidx/recyclerview/widget/RecyclerView;->s:Z

    .line 274
    .line 275
    if-eqz v2, :cond_f

    .line 276
    .line 277
    invoke-virtual {v1}, Landroid/view/View;->isLayoutRequested()Z

    .line 278
    .line 279
    .line 280
    move-result v2

    .line 281
    if-eqz v2, :cond_c

    .line 282
    .line 283
    goto :goto_8

    .line 284
    :cond_c
    iget-boolean v2, v1, Landroidx/recyclerview/widget/RecyclerView;->q:Z

    .line 285
    .line 286
    if-nez v2, :cond_d

    .line 287
    .line 288
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V

    .line 289
    .line 290
    .line 291
    goto :goto_8

    .line 292
    :cond_d
    iget-boolean v2, v1, Landroidx/recyclerview/widget/RecyclerView;->v:Z

    .line 293
    .line 294
    if-eqz v2, :cond_e

    .line 295
    .line 296
    const/4 v2, 0x1

    .line 297
    iput-boolean v2, v1, Landroidx/recyclerview/widget/RecyclerView;->u:Z

    .line 298
    .line 299
    goto :goto_8

    .line 300
    :cond_e
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->m()V

    .line 301
    .line 302
    .line 303
    :cond_f
    :goto_8
    return-void

    .line 304
    nop

    .line 305
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
