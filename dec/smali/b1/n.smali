.class public abstract Lb1/n;
.super Lb1/o;
.source "SourceFile"

# interfaces
.implements Lb1/i;


# static fields
.field public static final synthetic c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# instance fields
.field private volatile synthetic _delayed:Ljava/lang/Object;

.field private volatile synthetic _isCompleted:I

.field private volatile synthetic _queue:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    const-class v0, Lb1/n;

    .line 2
    .line 3
    const-class v1, Ljava/lang/Object;

    .line 4
    .line 5
    const-string v2, "_queue"

    .line 6
    .line 7
    invoke-static {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    sput-object v2, Lb1/n;->c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 12
    .line 13
    const-string v2, "_delayed"

    .line 14
    .line 15
    invoke-static {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lb1/o;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lb1/n;->_queue:Ljava/lang/Object;

    .line 6
    .line 7
    iput-object v0, p0, Lb1/n;->_delayed:Ljava/lang/Object;

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    iput v0, p0, Lb1/n;->_isCompleted:I

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final a()J
    .locals 6

    .line 1
    const-wide v0, 0x7fffffffffffffffL

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    const-wide/16 v2, 0x0

    .line 7
    .line 8
    cmp-long v4, v0, v2

    .line 9
    .line 10
    if-nez v4, :cond_0

    .line 11
    .line 12
    return-wide v2

    .line 13
    :cond_0
    iget-object v4, p0, Lb1/n;->_queue:Ljava/lang/Object;

    .line 14
    .line 15
    if-nez v4, :cond_1

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_1
    instance-of v5, v4, Ld1/e;

    .line 19
    .line 20
    if-eqz v5, :cond_3

    .line 21
    .line 22
    check-cast v4, Ld1/e;

    .line 23
    .line 24
    invoke-virtual {v4}, Ld1/e;->d()Z

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    if-nez v4, :cond_2

    .line 29
    .line 30
    return-wide v2

    .line 31
    :cond_2
    :goto_0
    iget-object v2, p0, Lb1/n;->_delayed:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v2, Lb1/m;

    .line 34
    .line 35
    return-wide v0

    .line 36
    :cond_3
    sget-object v5, Lb1/p;->a:LD/g;

    .line 37
    .line 38
    if-ne v4, v5, :cond_4

    .line 39
    .line 40
    return-wide v0

    .line 41
    :cond_4
    return-wide v2
.end method

.method public final b()Z
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    iget-object v2, p0, Lb1/n;->_delayed:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v2, Lb1/m;

    .line 6
    .line 7
    iget-object v2, p0, Lb1/n;->_queue:Ljava/lang/Object;

    .line 8
    .line 9
    if-nez v2, :cond_0

    .line 10
    .line 11
    :goto_0
    const/4 v0, 0x1

    .line 12
    goto :goto_1

    .line 13
    :cond_0
    instance-of v3, v2, Ld1/e;

    .line 14
    .line 15
    if-eqz v3, :cond_1

    .line 16
    .line 17
    check-cast v2, Ld1/e;

    .line 18
    .line 19
    invoke-virtual {v2}, Ld1/e;->d()Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    goto :goto_1

    .line 24
    :cond_1
    sget-object v3, Lb1/p;->a:LD/g;

    .line 25
    .line 26
    if-ne v2, v3, :cond_2

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_2
    :goto_1
    return v0
.end method

.method public final c()J
    .locals 6

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    iget-object v2, p0, Lb1/n;->_delayed:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v2, Lb1/m;

    .line 6
    .line 7
    :goto_0
    iget-object v2, p0, Lb1/n;->_queue:Ljava/lang/Object;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    if-nez v2, :cond_0

    .line 11
    .line 12
    goto :goto_1

    .line 13
    :cond_0
    instance-of v4, v2, Ld1/e;

    .line 14
    .line 15
    if-eqz v4, :cond_4

    .line 16
    .line 17
    move-object v3, v2

    .line 18
    check-cast v3, Ld1/e;

    .line 19
    .line 20
    invoke-virtual {v3}, Ld1/e;->f()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    sget-object v5, Ld1/e;->g:LD/g;

    .line 25
    .line 26
    if-eq v4, v5, :cond_1

    .line 27
    .line 28
    move-object v3, v4

    .line 29
    check-cast v3, Ljava/lang/Runnable;

    .line 30
    .line 31
    goto :goto_1

    .line 32
    :cond_1
    sget-object v4, Lb1/n;->c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 33
    .line 34
    invoke-virtual {v3}, Ld1/e;->e()Ld1/e;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    :cond_2
    invoke-virtual {v4, p0, v2, v5}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    if-eqz v3, :cond_3

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_3
    invoke-virtual {v4, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    if-eq v3, v2, :cond_2

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_4
    sget-object v4, Lb1/p;->a:LD/g;

    .line 53
    .line 54
    if-ne v2, v4, :cond_5

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :cond_5
    sget-object v4, Lb1/n;->c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 58
    .line 59
    :cond_6
    invoke-virtual {v4, p0, v2, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    move-result v5

    .line 63
    if-eqz v5, :cond_8

    .line 64
    .line 65
    move-object v3, v2

    .line 66
    check-cast v3, Ljava/lang/Runnable;

    .line 67
    .line 68
    :goto_1
    if-eqz v3, :cond_7

    .line 69
    .line 70
    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    .line 71
    .line 72
    .line 73
    return-wide v0

    .line 74
    :cond_7
    invoke-virtual {p0}, Lb1/n;->a()J

    .line 75
    .line 76
    .line 77
    move-result-wide v0

    .line 78
    return-wide v0

    .line 79
    :cond_8
    invoke-virtual {v4, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v5

    .line 83
    if-eq v5, v2, :cond_6

    .line 84
    .line 85
    goto :goto_0
.end method

.method public final d()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lb1/n;->_queue:Ljava/lang/Object;

    .line 3
    .line 4
    iput-object v0, p0, Lb1/n;->_delayed:Ljava/lang/Object;

    .line 5
    .line 6
    return-void
.end method
