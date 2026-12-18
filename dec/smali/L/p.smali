.class public final LL/p;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Landroid/view/ViewParent;

.field public b:Landroid/view/ViewParent;

.field public final c:Landroid/view/ViewGroup;

.field public d:Z

.field public e:[I


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LL/p;->c:Landroid/view/ViewGroup;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(FFZ)Z
    .locals 5

    .line 1
    iget-boolean v0, p0, LL/p;->d:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_1

    .line 5
    .line 6
    invoke-virtual {p0, v1}, LL/p;->e(I)Landroid/view/ViewParent;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 13
    .line 14
    iget-object v3, p0, LL/p;->c:Landroid/view/ViewGroup;

    .line 15
    .line 16
    const/16 v4, 0x15

    .line 17
    .line 18
    if-lt v2, v4, :cond_0

    .line 19
    .line 20
    :try_start_0
    invoke-static {v0, v3, p1, p2, p3}, LL/d0;->a(Landroid/view/ViewParent;Landroid/view/View;FFZ)Z

    .line 21
    .line 22
    .line 23
    move-result v1
    :try_end_0
    .catch Ljava/lang/AbstractMethodError; {:try_start_0 .. :try_end_0} :catch_0

    .line 24
    goto :goto_0

    .line 25
    :catch_0
    move-exception p1

    .line 26
    new-instance p2, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    const-string p3, "ViewParent "

    .line 29
    .line 30
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    const-string p3, " does not implement interface method onNestedFling"

    .line 37
    .line 38
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p2

    .line 45
    const-string p3, "ViewParentCompat"

    .line 46
    .line 47
    invoke-static {p3, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 48
    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_0
    instance-of v2, v0, LL/s;

    .line 52
    .line 53
    if-eqz v2, :cond_1

    .line 54
    .line 55
    check-cast v0, LL/s;

    .line 56
    .line 57
    invoke-interface {v0, v3, p1, p2, p3}, LL/s;->onNestedFling(Landroid/view/View;FFZ)Z

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    :cond_1
    :goto_0
    return v1
.end method

.method public final b(FF)Z
    .locals 5

    .line 1
    iget-boolean v0, p0, LL/p;->d:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_1

    .line 5
    .line 6
    invoke-virtual {p0, v1}, LL/p;->e(I)Landroid/view/ViewParent;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 13
    .line 14
    iget-object v3, p0, LL/p;->c:Landroid/view/ViewGroup;

    .line 15
    .line 16
    const/16 v4, 0x15

    .line 17
    .line 18
    if-lt v2, v4, :cond_0

    .line 19
    .line 20
    :try_start_0
    invoke-static {v0, v3, p1, p2}, LL/d0;->b(Landroid/view/ViewParent;Landroid/view/View;FF)Z

    .line 21
    .line 22
    .line 23
    move-result v1
    :try_end_0
    .catch Ljava/lang/AbstractMethodError; {:try_start_0 .. :try_end_0} :catch_0

    .line 24
    goto :goto_0

    .line 25
    :catch_0
    move-exception p1

    .line 26
    new-instance p2, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    const-string v2, "ViewParent "

    .line 29
    .line 30
    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    const-string v0, " does not implement interface method onNestedPreFling"

    .line 37
    .line 38
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p2

    .line 45
    const-string v0, "ViewParentCompat"

    .line 46
    .line 47
    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 48
    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_0
    instance-of v2, v0, LL/s;

    .line 52
    .line 53
    if-eqz v2, :cond_1

    .line 54
    .line 55
    check-cast v0, LL/s;

    .line 56
    .line 57
    invoke-interface {v0, v3, p1, p2}, LL/s;->onNestedPreFling(Landroid/view/View;FF)Z

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    :cond_1
    :goto_0
    return v1
.end method

.method public final c(II[I[II)Z
    .locals 15

    .line 1
    move-object v1, p0

    .line 2
    move/from16 v0, p1

    .line 3
    .line 4
    move/from16 v5, p2

    .line 5
    .line 6
    move-object/from16 v8, p4

    .line 7
    .line 8
    move/from16 v7, p5

    .line 9
    .line 10
    iget-boolean v2, v1, LL/p;->d:Z

    .line 11
    .line 12
    const/4 v9, 0x0

    .line 13
    if-eqz v2, :cond_b

    .line 14
    .line 15
    invoke-virtual {p0, v7}, LL/p;->e(I)Landroid/view/ViewParent;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    return v9

    .line 22
    :cond_0
    const/4 v10, 0x1

    .line 23
    if-nez v0, :cond_2

    .line 24
    .line 25
    if-eqz v5, :cond_1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_1
    if-eqz v8, :cond_b

    .line 29
    .line 30
    aput v9, v8, v9

    .line 31
    .line 32
    aput v9, v8, v10

    .line 33
    .line 34
    goto/16 :goto_4

    .line 35
    .line 36
    :cond_2
    :goto_0
    iget-object v11, v1, LL/p;->c:Landroid/view/ViewGroup;

    .line 37
    .line 38
    if-eqz v8, :cond_3

    .line 39
    .line 40
    invoke-virtual {v11, v8}, Landroid/view/View;->getLocationInWindow([I)V

    .line 41
    .line 42
    .line 43
    aget v3, v8, v9

    .line 44
    .line 45
    aget v4, v8, v10

    .line 46
    .line 47
    move v12, v3

    .line 48
    move v13, v4

    .line 49
    goto :goto_1

    .line 50
    :cond_3
    const/4 v12, 0x0

    .line 51
    const/4 v13, 0x0

    .line 52
    :goto_1
    if-nez p3, :cond_5

    .line 53
    .line 54
    iget-object v3, v1, LL/p;->e:[I

    .line 55
    .line 56
    if-nez v3, :cond_4

    .line 57
    .line 58
    const/4 v3, 0x2

    .line 59
    new-array v3, v3, [I

    .line 60
    .line 61
    iput-object v3, v1, LL/p;->e:[I

    .line 62
    .line 63
    :cond_4
    iget-object v3, v1, LL/p;->e:[I

    .line 64
    .line 65
    move-object v14, v3

    .line 66
    goto :goto_2

    .line 67
    :cond_5
    move-object/from16 v14, p3

    .line 68
    .line 69
    :goto_2
    aput v9, v14, v9

    .line 70
    .line 71
    aput v9, v14, v10

    .line 72
    .line 73
    instance-of v3, v2, LL/q;

    .line 74
    .line 75
    if-eqz v3, :cond_6

    .line 76
    .line 77
    check-cast v2, LL/q;

    .line 78
    .line 79
    move-object v3, v11

    .line 80
    move/from16 v4, p1

    .line 81
    .line 82
    move/from16 v5, p2

    .line 83
    .line 84
    move-object v6, v14

    .line 85
    move/from16 v7, p5

    .line 86
    .line 87
    invoke-interface/range {v2 .. v7}, LL/q;->e(Landroid/view/View;II[II)V

    .line 88
    .line 89
    .line 90
    goto :goto_3

    .line 91
    :cond_6
    if-nez v7, :cond_8

    .line 92
    .line 93
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 94
    .line 95
    const/16 v4, 0x15

    .line 96
    .line 97
    if-lt v3, v4, :cond_7

    .line 98
    .line 99
    :try_start_0
    invoke-static {v2, v11, v0, v5, v14}, LL/d0;->c(Landroid/view/ViewParent;Landroid/view/View;II[I)V
    :try_end_0
    .catch Ljava/lang/AbstractMethodError; {:try_start_0 .. :try_end_0} :catch_0

    .line 100
    .line 101
    .line 102
    goto :goto_3

    .line 103
    :catch_0
    move-exception v0

    .line 104
    move-object v3, v0

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    .line 106
    .line 107
    const-string v4, "ViewParent "

    .line 108
    .line 109
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    const-string v2, " does not implement interface method onNestedPreScroll"

    .line 116
    .line 117
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    .line 119
    .line 120
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v0

    .line 124
    const-string v2, "ViewParentCompat"

    .line 125
    .line 126
    invoke-static {v2, v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 127
    .line 128
    .line 129
    goto :goto_3

    .line 130
    :cond_7
    instance-of v3, v2, LL/s;

    .line 131
    .line 132
    if-eqz v3, :cond_8

    .line 133
    .line 134
    check-cast v2, LL/s;

    .line 135
    .line 136
    invoke-interface {v2, v11, v0, v5, v14}, LL/s;->onNestedPreScroll(Landroid/view/View;II[I)V

    .line 137
    .line 138
    .line 139
    :cond_8
    :goto_3
    if-eqz v8, :cond_9

    .line 140
    .line 141
    invoke-virtual {v11, v8}, Landroid/view/View;->getLocationInWindow([I)V

    .line 142
    .line 143
    .line 144
    aget v0, v8, v9

    .line 145
    .line 146
    sub-int/2addr v0, v12

    .line 147
    aput v0, v8, v9

    .line 148
    .line 149
    aget v0, v8, v10

    .line 150
    .line 151
    sub-int/2addr v0, v13

    .line 152
    aput v0, v8, v10

    .line 153
    .line 154
    :cond_9
    aget v0, v14, v9

    .line 155
    .line 156
    if-nez v0, :cond_a

    .line 157
    .line 158
    aget v0, v14, v10

    .line 159
    .line 160
    if-eqz v0, :cond_b

    .line 161
    .line 162
    :cond_a
    const/4 v9, 0x1

    .line 163
    :cond_b
    :goto_4
    return v9
.end method

.method public final d(IIII[II[I)Z
    .locals 16

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p5

    .line 4
    .line 5
    move/from16 v0, p6

    .line 6
    .line 7
    iget-boolean v3, v1, LL/p;->d:Z

    .line 8
    .line 9
    const/4 v11, 0x0

    .line 10
    if-eqz v3, :cond_b

    .line 11
    .line 12
    invoke-virtual {v1, v0}, LL/p;->e(I)Landroid/view/ViewParent;

    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    if-nez v3, :cond_0

    .line 17
    .line 18
    return v11

    .line 19
    :cond_0
    const/4 v12, 0x1

    .line 20
    if-nez p1, :cond_2

    .line 21
    .line 22
    if-nez p2, :cond_2

    .line 23
    .line 24
    if-nez p3, :cond_2

    .line 25
    .line 26
    if-eqz p4, :cond_1

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    if-eqz v2, :cond_b

    .line 30
    .line 31
    aput v11, v2, v11

    .line 32
    .line 33
    aput v11, v2, v12

    .line 34
    .line 35
    goto/16 :goto_4

    .line 36
    .line 37
    :cond_2
    :goto_0
    iget-object v13, v1, LL/p;->c:Landroid/view/ViewGroup;

    .line 38
    .line 39
    if-eqz v2, :cond_3

    .line 40
    .line 41
    invoke-virtual {v13, v2}, Landroid/view/View;->getLocationInWindow([I)V

    .line 42
    .line 43
    .line 44
    aget v4, v2, v11

    .line 45
    .line 46
    aget v5, v2, v12

    .line 47
    .line 48
    move v14, v4

    .line 49
    move v15, v5

    .line 50
    goto :goto_1

    .line 51
    :cond_3
    const/4 v14, 0x0

    .line 52
    const/4 v15, 0x0

    .line 53
    :goto_1
    if-nez p7, :cond_5

    .line 54
    .line 55
    iget-object v4, v1, LL/p;->e:[I

    .line 56
    .line 57
    if-nez v4, :cond_4

    .line 58
    .line 59
    const/4 v4, 0x2

    .line 60
    new-array v4, v4, [I

    .line 61
    .line 62
    iput-object v4, v1, LL/p;->e:[I

    .line 63
    .line 64
    :cond_4
    iget-object v4, v1, LL/p;->e:[I

    .line 65
    .line 66
    aput v11, v4, v11

    .line 67
    .line 68
    aput v11, v4, v12

    .line 69
    .line 70
    move-object v10, v4

    .line 71
    goto :goto_2

    .line 72
    :cond_5
    move-object/from16 v10, p7

    .line 73
    .line 74
    :goto_2
    instance-of v4, v3, LL/r;

    .line 75
    .line 76
    if-eqz v4, :cond_6

    .line 77
    .line 78
    check-cast v3, LL/r;

    .line 79
    .line 80
    move-object v4, v13

    .line 81
    move/from16 v5, p1

    .line 82
    .line 83
    move/from16 v6, p2

    .line 84
    .line 85
    move/from16 v7, p3

    .line 86
    .line 87
    move/from16 v8, p4

    .line 88
    .line 89
    move/from16 v9, p6

    .line 90
    .line 91
    invoke-interface/range {v3 .. v10}, LL/r;->b(Landroid/view/View;IIIII[I)V

    .line 92
    .line 93
    .line 94
    goto/16 :goto_3

    .line 95
    .line 96
    :cond_6
    aget v4, v10, v11

    .line 97
    .line 98
    add-int v4, v4, p3

    .line 99
    .line 100
    aput v4, v10, v11

    .line 101
    .line 102
    aget v4, v10, v12

    .line 103
    .line 104
    add-int v4, v4, p4

    .line 105
    .line 106
    aput v4, v10, v12

    .line 107
    .line 108
    instance-of v4, v3, LL/q;

    .line 109
    .line 110
    if-eqz v4, :cond_7

    .line 111
    .line 112
    check-cast v3, LL/q;

    .line 113
    .line 114
    move-object v4, v13

    .line 115
    move/from16 v5, p1

    .line 116
    .line 117
    move/from16 v6, p2

    .line 118
    .line 119
    move/from16 v7, p3

    .line 120
    .line 121
    move/from16 v8, p4

    .line 122
    .line 123
    move/from16 v9, p6

    .line 124
    .line 125
    invoke-interface/range {v3 .. v9}, LL/q;->c(Landroid/view/View;IIIII)V

    .line 126
    .line 127
    .line 128
    goto :goto_3

    .line 129
    :cond_7
    if-nez v0, :cond_9

    .line 130
    .line 131
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 132
    .line 133
    const/16 v4, 0x15

    .line 134
    .line 135
    if-lt v0, v4, :cond_8

    .line 136
    .line 137
    move-object v4, v3

    .line 138
    move-object v5, v13

    .line 139
    move/from16 v6, p1

    .line 140
    .line 141
    move/from16 v7, p2

    .line 142
    .line 143
    move/from16 v8, p3

    .line 144
    .line 145
    move/from16 v9, p4

    .line 146
    .line 147
    :try_start_0
    invoke-static/range {v4 .. v9}, LL/d0;->d(Landroid/view/ViewParent;Landroid/view/View;IIII)V
    :try_end_0
    .catch Ljava/lang/AbstractMethodError; {:try_start_0 .. :try_end_0} :catch_0

    .line 148
    .line 149
    .line 150
    goto :goto_3

    .line 151
    :catch_0
    move-exception v0

    .line 152
    move-object v4, v0

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    .line 154
    .line 155
    const-string v5, "ViewParent "

    .line 156
    .line 157
    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 158
    .line 159
    .line 160
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 161
    .line 162
    .line 163
    const-string v3, " does not implement interface method onNestedScroll"

    .line 164
    .line 165
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    .line 167
    .line 168
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    const-string v3, "ViewParentCompat"

    .line 173
    .line 174
    invoke-static {v3, v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 175
    .line 176
    .line 177
    goto :goto_3

    .line 178
    :cond_8
    instance-of v0, v3, LL/s;

    .line 179
    .line 180
    if-eqz v0, :cond_9

    .line 181
    .line 182
    move-object v4, v3

    .line 183
    check-cast v4, LL/s;

    .line 184
    .line 185
    move-object v5, v13

    .line 186
    move/from16 v6, p1

    .line 187
    .line 188
    move/from16 v7, p2

    .line 189
    .line 190
    move/from16 v8, p3

    .line 191
    .line 192
    move/from16 v9, p4

    .line 193
    .line 194
    invoke-interface/range {v4 .. v9}, LL/s;->onNestedScroll(Landroid/view/View;IIII)V

    .line 195
    .line 196
    .line 197
    :cond_9
    :goto_3
    if-eqz v2, :cond_a

    .line 198
    .line 199
    invoke-virtual {v13, v2}, Landroid/view/View;->getLocationInWindow([I)V

    .line 200
    .line 201
    .line 202
    aget v0, v2, v11

    .line 203
    .line 204
    sub-int/2addr v0, v14

    .line 205
    aput v0, v2, v11

    .line 206
    .line 207
    aget v0, v2, v12

    .line 208
    .line 209
    sub-int/2addr v0, v15

    .line 210
    aput v0, v2, v12

    .line 211
    .line 212
    :cond_a
    return v12

    .line 213
    :cond_b
    :goto_4
    return v11
.end method

.method public final e(I)Landroid/view/ViewParent;
    .locals 1

    .line 1
    if-eqz p1, :cond_1

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-eq p1, v0, :cond_0

    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    return-object p1

    .line 8
    :cond_0
    iget-object p1, p0, LL/p;->b:Landroid/view/ViewParent;

    .line 9
    .line 10
    return-object p1

    .line 11
    :cond_1
    iget-object p1, p0, LL/p;->a:Landroid/view/ViewParent;

    .line 12
    .line 13
    return-object p1
.end method

.method public final f(I)Z
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, LL/p;->e(I)Landroid/view/ViewParent;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    const/4 p1, 0x1

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 p1, 0x0

    .line 10
    :goto_0
    return p1
.end method

.method public final g(Z)V
    .locals 3

    .line 1
    iget-boolean v0, p0, LL/p;->d:Z

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    sget-object v0, LL/Z;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 6
    .line 7
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 8
    .line 9
    iget-object v1, p0, LL/p;->c:Landroid/view/ViewGroup;

    .line 10
    .line 11
    const/16 v2, 0x15

    .line 12
    .line 13
    if-lt v0, v2, :cond_0

    .line 14
    .line 15
    invoke-static {v1}, LL/M;->z(Landroid/view/View;)V

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    check-cast v1, LL/o;

    .line 20
    .line 21
    invoke-interface {v1}, LL/o;->stopNestedScroll()V

    .line 22
    .line 23
    .line 24
    :cond_1
    :goto_0
    iput-boolean p1, p0, LL/p;->d:Z

    .line 25
    .line 26
    return-void
.end method

.method public final h(II)Z
    .locals 12

    .line 1
    invoke-virtual {p0, p2}, LL/p;->f(I)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    return v1

    .line 9
    :cond_0
    iget-boolean v0, p0, LL/p;->d:Z

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    if-eqz v0, :cond_b

    .line 13
    .line 14
    iget-object v0, p0, LL/p;->c:Landroid/view/ViewGroup;

    .line 15
    .line 16
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    move-object v4, v0

    .line 21
    :goto_0
    if-eqz v3, :cond_b

    .line 22
    .line 23
    instance-of v5, v3, LL/q;

    .line 24
    .line 25
    const-string v6, "ViewParentCompat"

    .line 26
    .line 27
    const-string v7, "ViewParent "

    .line 28
    .line 29
    const/16 v8, 0x15

    .line 30
    .line 31
    if-eqz v5, :cond_1

    .line 32
    .line 33
    move-object v9, v3

    .line 34
    check-cast v9, LL/q;

    .line 35
    .line 36
    invoke-interface {v9, v4, v0, p1, p2}, LL/q;->f(Landroid/view/View;Landroid/view/View;II)Z

    .line 37
    .line 38
    .line 39
    move-result v9

    .line 40
    goto :goto_2

    .line 41
    :cond_1
    if-nez p2, :cond_3

    .line 42
    .line 43
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 44
    .line 45
    if-lt v9, v8, :cond_2

    .line 46
    .line 47
    :try_start_0
    invoke-static {v3, v4, v0, p1}, LL/d0;->f(Landroid/view/ViewParent;Landroid/view/View;Landroid/view/View;I)Z

    .line 48
    .line 49
    .line 50
    move-result v9
    :try_end_0
    .catch Ljava/lang/AbstractMethodError; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    goto :goto_2

    .line 52
    :catch_0
    move-exception v9

    .line 53
    new-instance v10, Ljava/lang/StringBuilder;

    .line 54
    .line 55
    invoke-direct {v10, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    const-string v11, " does not implement interface method onStartNestedScroll"

    .line 62
    .line 63
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v10

    .line 70
    invoke-static {v6, v10, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 71
    .line 72
    .line 73
    goto :goto_1

    .line 74
    :cond_2
    instance-of v9, v3, LL/s;

    .line 75
    .line 76
    if-eqz v9, :cond_3

    .line 77
    .line 78
    move-object v9, v3

    .line 79
    check-cast v9, LL/s;

    .line 80
    .line 81
    invoke-interface {v9, v4, v0, p1}, LL/s;->onStartNestedScroll(Landroid/view/View;Landroid/view/View;I)Z

    .line 82
    .line 83
    .line 84
    move-result v9

    .line 85
    goto :goto_2

    .line 86
    :cond_3
    :goto_1
    const/4 v9, 0x0

    .line 87
    :goto_2
    if-eqz v9, :cond_9

    .line 88
    .line 89
    if-eqz p2, :cond_5

    .line 90
    .line 91
    if-eq p2, v1, :cond_4

    .line 92
    .line 93
    goto :goto_3

    .line 94
    :cond_4
    iput-object v3, p0, LL/p;->b:Landroid/view/ViewParent;

    .line 95
    .line 96
    goto :goto_3

    .line 97
    :cond_5
    iput-object v3, p0, LL/p;->a:Landroid/view/ViewParent;

    .line 98
    .line 99
    :goto_3
    if-eqz v5, :cond_6

    .line 100
    .line 101
    check-cast v3, LL/q;

    .line 102
    .line 103
    invoke-interface {v3, v4, v0, p1, p2}, LL/q;->a(Landroid/view/View;Landroid/view/View;II)V

    .line 104
    .line 105
    .line 106
    goto :goto_4

    .line 107
    :cond_6
    if-nez p2, :cond_8

    .line 108
    .line 109
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 110
    .line 111
    if-lt p2, v8, :cond_7

    .line 112
    .line 113
    :try_start_1
    invoke-static {v3, v4, v0, p1}, LL/d0;->e(Landroid/view/ViewParent;Landroid/view/View;Landroid/view/View;I)V
    :try_end_1
    .catch Ljava/lang/AbstractMethodError; {:try_start_1 .. :try_end_1} :catch_1

    .line 114
    .line 115
    .line 116
    goto :goto_4

    .line 117
    :catch_1
    move-exception p1

    .line 118
    new-instance p2, Ljava/lang/StringBuilder;

    .line 119
    .line 120
    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    const-string v0, " does not implement interface method onNestedScrollAccepted"

    .line 127
    .line 128
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object p2

    .line 135
    invoke-static {v6, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 136
    .line 137
    .line 138
    goto :goto_4

    .line 139
    :cond_7
    instance-of p2, v3, LL/s;

    .line 140
    .line 141
    if-eqz p2, :cond_8

    .line 142
    .line 143
    check-cast v3, LL/s;

    .line 144
    .line 145
    invoke-interface {v3, v4, v0, p1}, LL/s;->onNestedScrollAccepted(Landroid/view/View;Landroid/view/View;I)V

    .line 146
    .line 147
    .line 148
    :cond_8
    :goto_4
    return v1

    .line 149
    :cond_9
    instance-of v5, v3, Landroid/view/View;

    .line 150
    .line 151
    if-eqz v5, :cond_a

    .line 152
    .line 153
    move-object v4, v3

    .line 154
    check-cast v4, Landroid/view/View;

    .line 155
    .line 156
    :cond_a
    invoke-interface {v3}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    .line 157
    .line 158
    .line 159
    move-result-object v3

    .line 160
    goto/16 :goto_0

    .line 161
    .line 162
    :cond_b
    return v2
.end method

.method public final i(I)V
    .locals 4

    .line 1
    invoke-virtual {p0, p1}, LL/p;->e(I)Landroid/view/ViewParent;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_5

    .line 6
    .line 7
    instance-of v1, v0, LL/q;

    .line 8
    .line 9
    iget-object v2, p0, LL/p;->c:Landroid/view/ViewGroup;

    .line 10
    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    check-cast v0, LL/q;

    .line 14
    .line 15
    invoke-interface {v0, v2, p1}, LL/q;->d(Landroid/view/View;I)V

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    if-nez p1, :cond_2

    .line 20
    .line 21
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 22
    .line 23
    const/16 v3, 0x15

    .line 24
    .line 25
    if-lt v1, v3, :cond_1

    .line 26
    .line 27
    :try_start_0
    invoke-static {v0, v2}, LL/d0;->g(Landroid/view/ViewParent;Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/AbstractMethodError; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :catch_0
    move-exception v1

    .line 32
    new-instance v2, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    const-string v3, "ViewParent "

    .line 35
    .line 36
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    const-string v0, " does not implement interface method onStopNestedScroll"

    .line 43
    .line 44
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    const-string v2, "ViewParentCompat"

    .line 52
    .line 53
    invoke-static {v2, v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 54
    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_1
    instance-of v1, v0, LL/s;

    .line 58
    .line 59
    if-eqz v1, :cond_2

    .line 60
    .line 61
    check-cast v0, LL/s;

    .line 62
    .line 63
    invoke-interface {v0, v2}, LL/s;->onStopNestedScroll(Landroid/view/View;)V

    .line 64
    .line 65
    .line 66
    :cond_2
    :goto_0
    const/4 v0, 0x0

    .line 67
    if-eqz p1, :cond_4

    .line 68
    .line 69
    const/4 v1, 0x1

    .line 70
    if-eq p1, v1, :cond_3

    .line 71
    .line 72
    goto :goto_1

    .line 73
    :cond_3
    iput-object v0, p0, LL/p;->b:Landroid/view/ViewParent;

    .line 74
    .line 75
    goto :goto_1

    .line 76
    :cond_4
    iput-object v0, p0, LL/p;->a:Landroid/view/ViewParent;

    .line 77
    .line 78
    :cond_5
    :goto_1
    return-void
.end method
