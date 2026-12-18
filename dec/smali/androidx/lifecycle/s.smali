.class public final Landroidx/lifecycle/s;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ln/a;

.field public b:Landroidx/lifecycle/l;

.field public final c:Ljava/lang/ref/WeakReference;

.field public d:I

.field public e:Z

.field public f:Z

.field public final g:Ljava/util/ArrayList;

.field public final h:Z


# direct methods
.method public constructor <init>(Landroidx/lifecycle/q;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance v0, Ln/a;

    .line 10
    .line 11
    invoke-direct {v0}, Ln/a;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Landroidx/lifecycle/s;->a:Ln/a;

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    iput v0, p0, Landroidx/lifecycle/s;->d:I

    .line 18
    .line 19
    iput-boolean v0, p0, Landroidx/lifecycle/s;->e:Z

    .line 20
    .line 21
    iput-boolean v0, p0, Landroidx/lifecycle/s;->f:Z

    .line 22
    .line 23
    new-instance v0, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Landroidx/lifecycle/s;->g:Ljava/util/ArrayList;

    .line 29
    .line 30
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 31
    .line 32
    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    iput-object v0, p0, Landroidx/lifecycle/s;->c:Ljava/lang/ref/WeakReference;

    .line 36
    .line 37
    sget-object p1, Landroidx/lifecycle/l;->b:Landroidx/lifecycle/l;

    .line 38
    .line 39
    iput-object p1, p0, Landroidx/lifecycle/s;->b:Landroidx/lifecycle/l;

    .line 40
    .line 41
    const/4 p1, 0x1

    .line 42
    iput-boolean p1, p0, Landroidx/lifecycle/s;->h:Z

    .line 43
    .line 44
    return-void
.end method


# virtual methods
.method public final a(Landroidx/lifecycle/p;)V
    .locals 6

    .line 1
    const-string v0, "addObserver"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroidx/lifecycle/s;->c(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Landroidx/lifecycle/s;->b:Landroidx/lifecycle/l;

    .line 7
    .line 8
    sget-object v1, Landroidx/lifecycle/l;->a:Landroidx/lifecycle/l;

    .line 9
    .line 10
    if-ne v0, v1, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    sget-object v1, Landroidx/lifecycle/l;->b:Landroidx/lifecycle/l;

    .line 14
    .line 15
    :goto_0
    new-instance v0, Landroidx/lifecycle/r;

    .line 16
    .line 17
    invoke-direct {v0, p1, v1}, Landroidx/lifecycle/r;-><init>(Landroidx/lifecycle/p;Landroidx/lifecycle/l;)V

    .line 18
    .line 19
    .line 20
    iget-object v1, p0, Landroidx/lifecycle/s;->a:Ln/a;

    .line 21
    .line 22
    invoke-virtual {v1, p1}, Ln/a;->a(Ljava/lang/Object;)Ln/c;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    if-eqz v2, :cond_1

    .line 27
    .line 28
    iget-object v1, v2, Ln/c;->b:Ljava/lang/Object;

    .line 29
    .line 30
    goto :goto_2

    .line 31
    :cond_1
    iget-object v2, v1, Ln/a;->e:Ljava/util/HashMap;

    .line 32
    .line 33
    new-instance v3, Ln/c;

    .line 34
    .line 35
    invoke-direct {v3, p1, v0}, Ln/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    iget v4, v1, Ln/f;->d:I

    .line 39
    .line 40
    add-int/lit8 v4, v4, 0x1

    .line 41
    .line 42
    iput v4, v1, Ln/f;->d:I

    .line 43
    .line 44
    iget-object v4, v1, Ln/f;->b:Ln/c;

    .line 45
    .line 46
    if-nez v4, :cond_2

    .line 47
    .line 48
    iput-object v3, v1, Ln/f;->a:Ln/c;

    .line 49
    .line 50
    iput-object v3, v1, Ln/f;->b:Ln/c;

    .line 51
    .line 52
    goto :goto_1

    .line 53
    :cond_2
    iput-object v3, v4, Ln/c;->c:Ln/c;

    .line 54
    .line 55
    iput-object v4, v3, Ln/c;->d:Ln/c;

    .line 56
    .line 57
    iput-object v3, v1, Ln/f;->b:Ln/c;

    .line 58
    .line 59
    :goto_1
    invoke-virtual {v2, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    const/4 v1, 0x0

    .line 63
    :goto_2
    check-cast v1, Landroidx/lifecycle/r;

    .line 64
    .line 65
    if-eqz v1, :cond_3

    .line 66
    .line 67
    return-void

    .line 68
    :cond_3
    iget-object v1, p0, Landroidx/lifecycle/s;->c:Ljava/lang/ref/WeakReference;

    .line 69
    .line 70
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    check-cast v1, Landroidx/lifecycle/q;

    .line 75
    .line 76
    if-nez v1, :cond_4

    .line 77
    .line 78
    return-void

    .line 79
    :cond_4
    iget v2, p0, Landroidx/lifecycle/s;->d:I

    .line 80
    .line 81
    const/4 v3, 0x1

    .line 82
    if-nez v2, :cond_6

    .line 83
    .line 84
    iget-boolean v2, p0, Landroidx/lifecycle/s;->e:Z

    .line 85
    .line 86
    if-eqz v2, :cond_5

    .line 87
    .line 88
    goto :goto_3

    .line 89
    :cond_5
    const/4 v2, 0x0

    .line 90
    goto :goto_4

    .line 91
    :cond_6
    :goto_3
    const/4 v2, 0x1

    .line 92
    :goto_4
    invoke-virtual {p0, p1}, Landroidx/lifecycle/s;->b(Landroidx/lifecycle/p;)Landroidx/lifecycle/l;

    .line 93
    .line 94
    .line 95
    move-result-object v4

    .line 96
    iget v5, p0, Landroidx/lifecycle/s;->d:I

    .line 97
    .line 98
    add-int/2addr v5, v3

    .line 99
    iput v5, p0, Landroidx/lifecycle/s;->d:I

    .line 100
    .line 101
    :goto_5
    iget-object v5, v0, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 102
    .line 103
    invoke-virtual {v5, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 104
    .line 105
    .line 106
    move-result v4

    .line 107
    if-gez v4, :cond_b

    .line 108
    .line 109
    iget-object v4, p0, Landroidx/lifecycle/s;->a:Ln/a;

    .line 110
    .line 111
    iget-object v4, v4, Ln/a;->e:Ljava/util/HashMap;

    .line 112
    .line 113
    invoke-virtual {v4, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    move-result v4

    .line 117
    if-eqz v4, :cond_b

    .line 118
    .line 119
    iget-object v4, v0, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 120
    .line 121
    iget-object v5, p0, Landroidx/lifecycle/s;->g:Ljava/util/ArrayList;

    .line 122
    .line 123
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    iget-object v4, v0, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 127
    .line 128
    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    .line 129
    .line 130
    .line 131
    move-result v4

    .line 132
    if-eq v4, v3, :cond_9

    .line 133
    .line 134
    const/4 v5, 0x2

    .line 135
    if-eq v4, v5, :cond_8

    .line 136
    .line 137
    const/4 v5, 0x3

    .line 138
    if-eq v4, v5, :cond_7

    .line 139
    .line 140
    const/4 v4, 0x0

    .line 141
    goto :goto_6

    .line 142
    :cond_7
    sget-object v4, Landroidx/lifecycle/k;->ON_RESUME:Landroidx/lifecycle/k;

    .line 143
    .line 144
    goto :goto_6

    .line 145
    :cond_8
    sget-object v4, Landroidx/lifecycle/k;->ON_START:Landroidx/lifecycle/k;

    .line 146
    .line 147
    goto :goto_6

    .line 148
    :cond_9
    sget-object v4, Landroidx/lifecycle/k;->ON_CREATE:Landroidx/lifecycle/k;

    .line 149
    .line 150
    :goto_6
    if-eqz v4, :cond_a

    .line 151
    .line 152
    invoke-virtual {v0, v1, v4}, Landroidx/lifecycle/r;->a(Landroidx/lifecycle/q;Landroidx/lifecycle/k;)V

    .line 153
    .line 154
    .line 155
    iget-object v4, p0, Landroidx/lifecycle/s;->g:Ljava/util/ArrayList;

    .line 156
    .line 157
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 158
    .line 159
    .line 160
    move-result v5

    .line 161
    sub-int/2addr v5, v3

    .line 162
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    invoke-virtual {p0, p1}, Landroidx/lifecycle/s;->b(Landroidx/lifecycle/p;)Landroidx/lifecycle/l;

    .line 166
    .line 167
    .line 168
    move-result-object v4

    .line 169
    goto :goto_5

    .line 170
    :cond_a
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 171
    .line 172
    new-instance v1, Ljava/lang/StringBuilder;

    .line 173
    .line 174
    const-string v2, "no event up from "

    .line 175
    .line 176
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 177
    .line 178
    .line 179
    iget-object v0, v0, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 180
    .line 181
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    throw p1

    .line 192
    :cond_b
    if-nez v2, :cond_c

    .line 193
    .line 194
    invoke-virtual {p0}, Landroidx/lifecycle/s;->g()V

    .line 195
    .line 196
    .line 197
    :cond_c
    iget p1, p0, Landroidx/lifecycle/s;->d:I

    .line 198
    .line 199
    sub-int/2addr p1, v3

    .line 200
    iput p1, p0, Landroidx/lifecycle/s;->d:I

    .line 201
    .line 202
    return-void
.end method

.method public final b(Landroidx/lifecycle/p;)Landroidx/lifecycle/l;
    .locals 3

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/s;->a:Ln/a;

    .line 2
    .line 3
    iget-object v0, v0, Ln/a;->e:Ljava/util/HashMap;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    check-cast p1, Ln/c;

    .line 17
    .line 18
    iget-object p1, p1, Ln/c;->d:Ln/c;

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    move-object p1, v2

    .line 22
    :goto_0
    if-eqz p1, :cond_1

    .line 23
    .line 24
    iget-object p1, p1, Ln/c;->b:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p1, Landroidx/lifecycle/r;

    .line 27
    .line 28
    iget-object p1, p1, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 29
    .line 30
    goto :goto_1

    .line 31
    :cond_1
    move-object p1, v2

    .line 32
    :goto_1
    iget-object v0, p0, Landroidx/lifecycle/s;->g:Ljava/util/ArrayList;

    .line 33
    .line 34
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-nez v1, :cond_2

    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    add-int/lit8 v1, v1, -0x1

    .line 45
    .line 46
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    move-object v2, v0

    .line 51
    check-cast v2, Landroidx/lifecycle/l;

    .line 52
    .line 53
    :cond_2
    iget-object v0, p0, Landroidx/lifecycle/s;->b:Landroidx/lifecycle/l;

    .line 54
    .line 55
    if-eqz p1, :cond_3

    .line 56
    .line 57
    invoke-virtual {p1, v0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    if-gez v1, :cond_3

    .line 62
    .line 63
    goto :goto_2

    .line 64
    :cond_3
    move-object p1, v0

    .line 65
    :goto_2
    if-eqz v2, :cond_4

    .line 66
    .line 67
    invoke-virtual {v2, p1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    if-gez v0, :cond_4

    .line 72
    .line 73
    goto :goto_3

    .line 74
    :cond_4
    move-object v2, p1

    .line 75
    :goto_3
    return-object v2
.end method

.method public final c(Ljava/lang/String;)V
    .locals 3

    .line 1
    iget-boolean v0, p0, Landroidx/lifecycle/s;->h:Z

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    invoke-static {}, Lm/a;->d()Lm/a;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iget-object v0, v0, Lm/a;->a:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Lm/a;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    if-ne v0, v1, :cond_0

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 32
    .line 33
    new-instance v1, Ljava/lang/StringBuilder;

    .line 34
    .line 35
    const-string v2, "Method "

    .line 36
    .line 37
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string p1, " must be called on the main thread"

    .line 44
    .line 45
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    throw v0

    .line 56
    :cond_1
    :goto_0
    return-void
.end method

.method public final d(Landroidx/lifecycle/k;)V
    .locals 1

    .line 1
    const-string v0, "handleLifecycleEvent"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroidx/lifecycle/s;->c(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Landroidx/lifecycle/k;->a()Landroidx/lifecycle/l;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-virtual {p0, p1}, Landroidx/lifecycle/s;->e(Landroidx/lifecycle/l;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final e(Landroidx/lifecycle/l;)V
    .locals 3

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/s;->b:Landroidx/lifecycle/l;

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    sget-object v1, Landroidx/lifecycle/l;->b:Landroidx/lifecycle/l;

    .line 7
    .line 8
    sget-object v2, Landroidx/lifecycle/l;->a:Landroidx/lifecycle/l;

    .line 9
    .line 10
    if-ne v0, v1, :cond_2

    .line 11
    .line 12
    if-eq p1, v2, :cond_1

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 16
    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v1, "no event down from "

    .line 20
    .line 21
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    iget-object v1, p0, Landroidx/lifecycle/s;->b:Landroidx/lifecycle/l;

    .line 25
    .line 26
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    throw p1

    .line 37
    :cond_2
    :goto_0
    iput-object p1, p0, Landroidx/lifecycle/s;->b:Landroidx/lifecycle/l;

    .line 38
    .line 39
    iget-boolean p1, p0, Landroidx/lifecycle/s;->e:Z

    .line 40
    .line 41
    const/4 v0, 0x1

    .line 42
    if-nez p1, :cond_5

    .line 43
    .line 44
    iget p1, p0, Landroidx/lifecycle/s;->d:I

    .line 45
    .line 46
    if-eqz p1, :cond_3

    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_3
    iput-boolean v0, p0, Landroidx/lifecycle/s;->e:Z

    .line 50
    .line 51
    invoke-virtual {p0}, Landroidx/lifecycle/s;->g()V

    .line 52
    .line 53
    .line 54
    const/4 p1, 0x0

    .line 55
    iput-boolean p1, p0, Landroidx/lifecycle/s;->e:Z

    .line 56
    .line 57
    iget-object p1, p0, Landroidx/lifecycle/s;->b:Landroidx/lifecycle/l;

    .line 58
    .line 59
    if-ne p1, v2, :cond_4

    .line 60
    .line 61
    new-instance p1, Ln/a;

    .line 62
    .line 63
    invoke-direct {p1}, Ln/a;-><init>()V

    .line 64
    .line 65
    .line 66
    iput-object p1, p0, Landroidx/lifecycle/s;->a:Ln/a;

    .line 67
    .line 68
    :cond_4
    return-void

    .line 69
    :cond_5
    :goto_1
    iput-boolean v0, p0, Landroidx/lifecycle/s;->f:Z

    .line 70
    .line 71
    return-void
.end method

.method public final f(Landroidx/lifecycle/p;)V
    .locals 1

    .line 1
    const-string v0, "removeObserver"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroidx/lifecycle/s;->c(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Landroidx/lifecycle/s;->a:Ln/a;

    .line 7
    .line 8
    invoke-virtual {v0, p1}, Ln/a;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final g()V
    .locals 11

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/s;->c:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Landroidx/lifecycle/q;

    .line 8
    .line 9
    if-eqz v0, :cond_e

    .line 10
    .line 11
    :cond_0
    iget-object v1, p0, Landroidx/lifecycle/s;->a:Ln/a;

    .line 12
    .line 13
    iget v2, v1, Ln/f;->d:I

    .line 14
    .line 15
    const/4 v3, 0x0

    .line 16
    if-nez v2, :cond_1

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_1
    iget-object v2, v1, Ln/f;->a:Ln/c;

    .line 20
    .line 21
    iget-object v2, v2, Ln/c;->b:Ljava/lang/Object;

    .line 22
    .line 23
    move-object v4, v2

    .line 24
    check-cast v4, Landroidx/lifecycle/r;

    .line 25
    .line 26
    iget-object v4, v4, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 27
    .line 28
    iget-object v1, v1, Ln/f;->b:Ln/c;

    .line 29
    .line 30
    iget-object v1, v1, Ln/c;->b:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v1, Landroidx/lifecycle/r;

    .line 33
    .line 34
    iget-object v1, v1, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 35
    .line 36
    if-ne v4, v1, :cond_2

    .line 37
    .line 38
    iget-object v4, p0, Landroidx/lifecycle/s;->b:Landroidx/lifecycle/l;

    .line 39
    .line 40
    if-ne v4, v1, :cond_2

    .line 41
    .line 42
    :goto_0
    iput-boolean v3, p0, Landroidx/lifecycle/s;->f:Z

    .line 43
    .line 44
    return-void

    .line 45
    :cond_2
    iput-boolean v3, p0, Landroidx/lifecycle/s;->f:Z

    .line 46
    .line 47
    iget-object v1, p0, Landroidx/lifecycle/s;->b:Landroidx/lifecycle/l;

    .line 48
    .line 49
    check-cast v2, Landroidx/lifecycle/r;

    .line 50
    .line 51
    iget-object v2, v2, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 52
    .line 53
    invoke-virtual {v1, v2}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 54
    .line 55
    .line 56
    move-result v1

    .line 57
    const/4 v2, 0x0

    .line 58
    const/4 v3, 0x3

    .line 59
    const/4 v4, 0x2

    .line 60
    const/4 v5, 0x1

    .line 61
    if-gez v1, :cond_8

    .line 62
    .line 63
    iget-object v1, p0, Landroidx/lifecycle/s;->a:Ln/a;

    .line 64
    .line 65
    new-instance v6, Ln/b;

    .line 66
    .line 67
    iget-object v7, v1, Ln/f;->b:Ln/c;

    .line 68
    .line 69
    iget-object v8, v1, Ln/f;->a:Ln/c;

    .line 70
    .line 71
    const/4 v9, 0x1

    .line 72
    invoke-direct {v6, v7, v8, v9}, Ln/b;-><init>(Ln/c;Ln/c;I)V

    .line 73
    .line 74
    .line 75
    iget-object v1, v1, Ln/f;->c:Ljava/util/WeakHashMap;

    .line 76
    .line 77
    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 78
    .line 79
    invoke-virtual {v1, v6, v7}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    :cond_3
    invoke-virtual {v6}, Ln/b;->hasNext()Z

    .line 83
    .line 84
    .line 85
    move-result v1

    .line 86
    if-eqz v1, :cond_8

    .line 87
    .line 88
    iget-boolean v1, p0, Landroidx/lifecycle/s;->f:Z

    .line 89
    .line 90
    if-nez v1, :cond_8

    .line 91
    .line 92
    invoke-virtual {v6}, Ln/b;->next()Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v1

    .line 96
    check-cast v1, Ljava/util/Map$Entry;

    .line 97
    .line 98
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v7

    .line 102
    check-cast v7, Landroidx/lifecycle/r;

    .line 103
    .line 104
    :goto_1
    iget-object v8, v7, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 105
    .line 106
    iget-object v9, p0, Landroidx/lifecycle/s;->b:Landroidx/lifecycle/l;

    .line 107
    .line 108
    invoke-virtual {v8, v9}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 109
    .line 110
    .line 111
    move-result v8

    .line 112
    if-lez v8, :cond_3

    .line 113
    .line 114
    iget-boolean v8, p0, Landroidx/lifecycle/s;->f:Z

    .line 115
    .line 116
    if-nez v8, :cond_3

    .line 117
    .line 118
    iget-object v8, p0, Landroidx/lifecycle/s;->a:Ln/a;

    .line 119
    .line 120
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object v9

    .line 124
    check-cast v9, Landroidx/lifecycle/p;

    .line 125
    .line 126
    iget-object v8, v8, Ln/a;->e:Ljava/util/HashMap;

    .line 127
    .line 128
    invoke-virtual {v8, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 129
    .line 130
    .line 131
    move-result v8

    .line 132
    if-eqz v8, :cond_3

    .line 133
    .line 134
    iget-object v8, v7, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 135
    .line 136
    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    .line 137
    .line 138
    .line 139
    move-result v8

    .line 140
    if-eq v8, v4, :cond_6

    .line 141
    .line 142
    if-eq v8, v3, :cond_5

    .line 143
    .line 144
    const/4 v9, 0x4

    .line 145
    if-eq v8, v9, :cond_4

    .line 146
    .line 147
    move-object v8, v2

    .line 148
    goto :goto_2

    .line 149
    :cond_4
    sget-object v8, Landroidx/lifecycle/k;->ON_PAUSE:Landroidx/lifecycle/k;

    .line 150
    .line 151
    goto :goto_2

    .line 152
    :cond_5
    sget-object v8, Landroidx/lifecycle/k;->ON_STOP:Landroidx/lifecycle/k;

    .line 153
    .line 154
    goto :goto_2

    .line 155
    :cond_6
    sget-object v8, Landroidx/lifecycle/k;->ON_DESTROY:Landroidx/lifecycle/k;

    .line 156
    .line 157
    :goto_2
    if-eqz v8, :cond_7

    .line 158
    .line 159
    invoke-virtual {v8}, Landroidx/lifecycle/k;->a()Landroidx/lifecycle/l;

    .line 160
    .line 161
    .line 162
    move-result-object v9

    .line 163
    iget-object v10, p0, Landroidx/lifecycle/s;->g:Ljava/util/ArrayList;

    .line 164
    .line 165
    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 166
    .line 167
    .line 168
    invoke-virtual {v7, v0, v8}, Landroidx/lifecycle/r;->a(Landroidx/lifecycle/q;Landroidx/lifecycle/k;)V

    .line 169
    .line 170
    .line 171
    iget-object v8, p0, Landroidx/lifecycle/s;->g:Ljava/util/ArrayList;

    .line 172
    .line 173
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 174
    .line 175
    .line 176
    move-result v9

    .line 177
    sub-int/2addr v9, v5

    .line 178
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    goto :goto_1

    .line 182
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 183
    .line 184
    new-instance v1, Ljava/lang/StringBuilder;

    .line 185
    .line 186
    const-string v2, "no event down from "

    .line 187
    .line 188
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    iget-object v2, v7, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 192
    .line 193
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 194
    .line 195
    .line 196
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object v1

    .line 200
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 201
    .line 202
    .line 203
    throw v0

    .line 204
    :cond_8
    iget-object v1, p0, Landroidx/lifecycle/s;->a:Ln/a;

    .line 205
    .line 206
    iget-object v1, v1, Ln/f;->b:Ln/c;

    .line 207
    .line 208
    iget-boolean v6, p0, Landroidx/lifecycle/s;->f:Z

    .line 209
    .line 210
    if-nez v6, :cond_0

    .line 211
    .line 212
    if-eqz v1, :cond_0

    .line 213
    .line 214
    iget-object v6, p0, Landroidx/lifecycle/s;->b:Landroidx/lifecycle/l;

    .line 215
    .line 216
    iget-object v1, v1, Ln/c;->b:Ljava/lang/Object;

    .line 217
    .line 218
    check-cast v1, Landroidx/lifecycle/r;

    .line 219
    .line 220
    iget-object v1, v1, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 221
    .line 222
    invoke-virtual {v6, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 223
    .line 224
    .line 225
    move-result v1

    .line 226
    if-lez v1, :cond_0

    .line 227
    .line 228
    iget-object v1, p0, Landroidx/lifecycle/s;->a:Ln/a;

    .line 229
    .line 230
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 231
    .line 232
    .line 233
    new-instance v6, Ln/d;

    .line 234
    .line 235
    invoke-direct {v6, v1}, Ln/d;-><init>(Ln/f;)V

    .line 236
    .line 237
    .line 238
    iget-object v1, v1, Ln/f;->c:Ljava/util/WeakHashMap;

    .line 239
    .line 240
    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 241
    .line 242
    invoke-virtual {v1, v6, v7}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    .line 244
    .line 245
    :cond_9
    invoke-virtual {v6}, Ln/d;->hasNext()Z

    .line 246
    .line 247
    .line 248
    move-result v1

    .line 249
    if-eqz v1, :cond_0

    .line 250
    .line 251
    iget-boolean v1, p0, Landroidx/lifecycle/s;->f:Z

    .line 252
    .line 253
    if-nez v1, :cond_0

    .line 254
    .line 255
    invoke-virtual {v6}, Ln/d;->next()Ljava/lang/Object;

    .line 256
    .line 257
    .line 258
    move-result-object v1

    .line 259
    check-cast v1, Ljava/util/Map$Entry;

    .line 260
    .line 261
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 262
    .line 263
    .line 264
    move-result-object v7

    .line 265
    check-cast v7, Landroidx/lifecycle/r;

    .line 266
    .line 267
    :goto_3
    iget-object v8, v7, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 268
    .line 269
    iget-object v9, p0, Landroidx/lifecycle/s;->b:Landroidx/lifecycle/l;

    .line 270
    .line 271
    invoke-virtual {v8, v9}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 272
    .line 273
    .line 274
    move-result v8

    .line 275
    if-gez v8, :cond_9

    .line 276
    .line 277
    iget-boolean v8, p0, Landroidx/lifecycle/s;->f:Z

    .line 278
    .line 279
    if-nez v8, :cond_9

    .line 280
    .line 281
    iget-object v8, p0, Landroidx/lifecycle/s;->a:Ln/a;

    .line 282
    .line 283
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 284
    .line 285
    .line 286
    move-result-object v9

    .line 287
    check-cast v9, Landroidx/lifecycle/p;

    .line 288
    .line 289
    iget-object v8, v8, Ln/a;->e:Ljava/util/HashMap;

    .line 290
    .line 291
    invoke-virtual {v8, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 292
    .line 293
    .line 294
    move-result v8

    .line 295
    if-eqz v8, :cond_9

    .line 296
    .line 297
    iget-object v8, v7, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 298
    .line 299
    iget-object v9, p0, Landroidx/lifecycle/s;->g:Ljava/util/ArrayList;

    .line 300
    .line 301
    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 302
    .line 303
    .line 304
    iget-object v8, v7, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 305
    .line 306
    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    .line 307
    .line 308
    .line 309
    move-result v8

    .line 310
    if-eq v8, v5, :cond_c

    .line 311
    .line 312
    if-eq v8, v4, :cond_b

    .line 313
    .line 314
    if-eq v8, v3, :cond_a

    .line 315
    .line 316
    move-object v8, v2

    .line 317
    goto :goto_4

    .line 318
    :cond_a
    sget-object v8, Landroidx/lifecycle/k;->ON_RESUME:Landroidx/lifecycle/k;

    .line 319
    .line 320
    goto :goto_4

    .line 321
    :cond_b
    sget-object v8, Landroidx/lifecycle/k;->ON_START:Landroidx/lifecycle/k;

    .line 322
    .line 323
    goto :goto_4

    .line 324
    :cond_c
    sget-object v8, Landroidx/lifecycle/k;->ON_CREATE:Landroidx/lifecycle/k;

    .line 325
    .line 326
    :goto_4
    if-eqz v8, :cond_d

    .line 327
    .line 328
    invoke-virtual {v7, v0, v8}, Landroidx/lifecycle/r;->a(Landroidx/lifecycle/q;Landroidx/lifecycle/k;)V

    .line 329
    .line 330
    .line 331
    iget-object v8, p0, Landroidx/lifecycle/s;->g:Ljava/util/ArrayList;

    .line 332
    .line 333
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 334
    .line 335
    .line 336
    move-result v9

    .line 337
    sub-int/2addr v9, v5

    .line 338
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 339
    .line 340
    .line 341
    goto :goto_3

    .line 342
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 343
    .line 344
    new-instance v1, Ljava/lang/StringBuilder;

    .line 345
    .line 346
    const-string v2, "no event up from "

    .line 347
    .line 348
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 349
    .line 350
    .line 351
    iget-object v2, v7, Landroidx/lifecycle/r;->a:Landroidx/lifecycle/l;

    .line 352
    .line 353
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 354
    .line 355
    .line 356
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 357
    .line 358
    .line 359
    move-result-object v1

    .line 360
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    throw v0

    .line 364
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 365
    .line 366
    const-string v1, "LifecycleOwner of this LifecycleRegistry is alreadygarbage collected. It is too late to change lifecycle state."

    .line 367
    .line 368
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 369
    .line 370
    .line 371
    goto :goto_6

    .line 372
    :goto_5
    throw v0

    .line 373
    :goto_6
    goto :goto_5
.end method
