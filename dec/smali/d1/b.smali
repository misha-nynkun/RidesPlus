.class public final Ld1/b;
.super Lb1/c;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;
.implements Lb1/i;


# instance fields
.field public final b:Lkotlinx/coroutines/scheduling/l;

.field public final c:I

.field public final d:Ld1/c;

.field public final e:Ljava/lang/Object;

.field private volatile runningWorkers:I


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/scheduling/l;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lb1/c;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ld1/b;->b:Lkotlinx/coroutines/scheduling/l;

    .line 5
    .line 6
    iput p2, p0, Ld1/b;->c:I

    .line 7
    .line 8
    instance-of p2, p1, Lb1/i;

    .line 9
    .line 10
    if-eqz p2, :cond_0

    .line 11
    .line 12
    check-cast p1, Lb1/i;

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/4 p1, 0x0

    .line 16
    :goto_0
    if-nez p1, :cond_1

    .line 17
    .line 18
    sget p1, Lb1/h;->a:I

    .line 19
    .line 20
    :cond_1
    new-instance p1, Ld1/c;

    .line 21
    .line 22
    invoke-direct {p1}, Ld1/c;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object p1, p0, Ld1/b;->d:Ld1/c;

    .line 26
    .line 27
    new-instance p1, Ljava/lang/Object;

    .line 28
    .line 29
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 30
    .line 31
    .line 32
    iput-object p1, p0, Ld1/b;->e:Ljava/lang/Object;

    .line 33
    .line 34
    return-void
.end method


# virtual methods
.method public final a(LO0/h;Ljava/lang/Runnable;)V
    .locals 1

    .line 1
    iget-object p1, p0, Ld1/b;->d:Ld1/c;

    .line 2
    .line 3
    invoke-virtual {p1, p2}, Ld1/c;->a(Ljava/lang/Runnable;)Z

    .line 4
    .line 5
    .line 6
    iget p1, p0, Ld1/b;->runningWorkers:I

    .line 7
    .line 8
    iget p2, p0, Ld1/b;->c:I

    .line 9
    .line 10
    if-lt p1, p2, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    iget-object p1, p0, Ld1/b;->e:Ljava/lang/Object;

    .line 14
    .line 15
    monitor-enter p1

    .line 16
    :try_start_0
    iget p2, p0, Ld1/b;->runningWorkers:I

    .line 17
    .line 18
    iget v0, p0, Ld1/b;->c:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    .line 20
    if-lt p2, v0, :cond_1

    .line 21
    .line 22
    monitor-exit p1

    .line 23
    goto :goto_0

    .line 24
    :cond_1
    :try_start_1
    iget p2, p0, Ld1/b;->runningWorkers:I

    .line 25
    .line 26
    add-int/lit8 p2, p2, 0x1

    .line 27
    .line 28
    iput p2, p0, Ld1/b;->runningWorkers:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 29
    .line 30
    monitor-exit p1

    .line 31
    iget-object p1, p0, Ld1/b;->b:Lkotlinx/coroutines/scheduling/l;

    .line 32
    .line 33
    invoke-virtual {p1, p0, p0}, Lkotlinx/coroutines/scheduling/l;->a(LO0/h;Ljava/lang/Runnable;)V

    .line 34
    .line 35
    .line 36
    :goto_0
    return-void

    .line 37
    :catchall_0
    move-exception p2

    .line 38
    monitor-exit p1

    .line 39
    throw p2
.end method

.method public final run()V
    .locals 7

    .line 1
    const/4 v0, 0x0

    .line 2
    :goto_0
    const/4 v1, 0x0

    .line 3
    :cond_0
    iget-object v2, p0, Ld1/b;->d:Ld1/c;

    .line 4
    .line 5
    invoke-virtual {v2}, Ld1/c;->d()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    check-cast v2, Ljava/lang/Runnable;

    .line 10
    .line 11
    if-eqz v2, :cond_3

    .line 12
    .line 13
    :try_start_0
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 14
    .line 15
    .line 16
    goto :goto_2

    .line 17
    :catchall_0
    move-exception v2

    .line 18
    sget-object v3, LO0/i;->a:LO0/i;

    .line 19
    .line 20
    :try_start_1
    sget-object v4, Lb1/d;->a:Lb1/d;

    .line 21
    .line 22
    invoke-interface {v3, v4}, LO0/h;->get(LO0/g;)LO0/f;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    check-cast v4, Lb1/e;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 27
    .line 28
    if-nez v4, :cond_1

    .line 29
    .line 30
    invoke-static {v3, v2}, Lb1/f;->a(LO0/h;Ljava/lang/Throwable;)V

    .line 31
    .line 32
    .line 33
    goto :goto_2

    .line 34
    :cond_1
    :try_start_2
    invoke-interface {v4, v3, v2}, Lb1/e;->handleException(LO0/h;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 35
    .line 36
    .line 37
    goto :goto_2

    .line 38
    :catchall_1
    move-exception v4

    .line 39
    if-ne v2, v4, :cond_2

    .line 40
    .line 41
    goto :goto_1

    .line 42
    :cond_2
    new-instance v5, Ljava/lang/RuntimeException;

    .line 43
    .line 44
    const-string v6, "Exception while trying to handle coroutine exception"

    .line 45
    .line 46
    invoke-direct {v5, v6, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 47
    .line 48
    .line 49
    invoke-static {v5, v2}, LA0/a;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 50
    .line 51
    .line 52
    move-object v2, v5

    .line 53
    :goto_1
    invoke-static {v3, v2}, Lb1/f;->a(LO0/h;Ljava/lang/Throwable;)V

    .line 54
    .line 55
    .line 56
    :goto_2
    add-int/lit8 v1, v1, 0x1

    .line 57
    .line 58
    const/16 v2, 0x10

    .line 59
    .line 60
    if-lt v1, v2, :cond_0

    .line 61
    .line 62
    iget-object v0, p0, Ld1/b;->b:Lkotlinx/coroutines/scheduling/l;

    .line 63
    .line 64
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 65
    .line 66
    .line 67
    iget-object v0, p0, Ld1/b;->b:Lkotlinx/coroutines/scheduling/l;

    .line 68
    .line 69
    invoke-virtual {v0, p0, p0}, Lkotlinx/coroutines/scheduling/l;->a(LO0/h;Ljava/lang/Runnable;)V

    .line 70
    .line 71
    .line 72
    return-void

    .line 73
    :cond_3
    iget-object v1, p0, Ld1/b;->e:Ljava/lang/Object;

    .line 74
    .line 75
    monitor-enter v1

    .line 76
    :try_start_3
    iget v2, p0, Ld1/b;->runningWorkers:I

    .line 77
    .line 78
    add-int/lit8 v2, v2, -0x1

    .line 79
    .line 80
    iput v2, p0, Ld1/b;->runningWorkers:I

    .line 81
    .line 82
    iget-object v2, p0, Ld1/b;->d:Ld1/c;

    .line 83
    .line 84
    invoke-virtual {v2}, Ld1/c;->c()I

    .line 85
    .line 86
    .line 87
    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 88
    if-nez v2, :cond_4

    .line 89
    .line 90
    monitor-exit v1

    .line 91
    return-void

    .line 92
    :cond_4
    :try_start_4
    iget v2, p0, Ld1/b;->runningWorkers:I

    .line 93
    .line 94
    add-int/lit8 v2, v2, 0x1

    .line 95
    .line 96
    iput v2, p0, Ld1/b;->runningWorkers:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 97
    .line 98
    monitor-exit v1

    .line 99
    goto :goto_0

    .line 100
    :catchall_2
    move-exception v0

    .line 101
    monitor-exit v1

    .line 102
    goto :goto_4

    .line 103
    :goto_3
    throw v0

    .line 104
    :goto_4
    goto :goto_3
.end method
