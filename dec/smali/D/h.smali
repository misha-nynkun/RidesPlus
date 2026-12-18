.class public abstract LD/h;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD/g;

.field public static final b:Lq/f;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1d

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    new-instance v0, LD/m;

    .line 8
    .line 9
    invoke-direct {v0}, LD/m;-><init>()V

    .line 10
    .line 11
    .line 12
    sput-object v0, LD/h;->a:LD/g;

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/16 v1, 0x1c

    .line 16
    .line 17
    if-lt v0, v1, :cond_1

    .line 18
    .line 19
    new-instance v0, LD/l;

    .line 20
    .line 21
    invoke-direct {v0}, LD/l;-><init>()V

    .line 22
    .line 23
    .line 24
    sput-object v0, LD/h;->a:LD/g;

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    const/16 v1, 0x1a

    .line 28
    .line 29
    if-lt v0, v1, :cond_2

    .line 30
    .line 31
    new-instance v0, LD/k;

    .line 32
    .line 33
    invoke-direct {v0}, LD/k;-><init>()V

    .line 34
    .line 35
    .line 36
    sput-object v0, LD/h;->a:LD/g;

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_2
    const/16 v1, 0x18

    .line 40
    .line 41
    if-lt v0, v1, :cond_4

    .line 42
    .line 43
    sget-object v1, LD/j;->e:Ljava/lang/reflect/Method;

    .line 44
    .line 45
    if-nez v1, :cond_3

    .line 46
    .line 47
    const-string v2, "TypefaceCompatApi24Impl"

    .line 48
    .line 49
    const-string v3, "Unable to collect necessary private methods.Fallback to legacy implementation."

    .line 50
    .line 51
    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    .line 53
    .line 54
    :cond_3
    if-eqz v1, :cond_4

    .line 55
    .line 56
    new-instance v0, LD/j;

    .line 57
    .line 58
    invoke-direct {v0}, LD/j;-><init>()V

    .line 59
    .line 60
    .line 61
    sput-object v0, LD/h;->a:LD/g;

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_4
    const/16 v1, 0x15

    .line 65
    .line 66
    if-lt v0, v1, :cond_5

    .line 67
    .line 68
    new-instance v0, LD/i;

    .line 69
    .line 70
    invoke-direct {v0}, LD/i;-><init>()V

    .line 71
    .line 72
    .line 73
    sput-object v0, LD/h;->a:LD/g;

    .line 74
    .line 75
    goto :goto_0

    .line 76
    :cond_5
    new-instance v0, LD/g;

    .line 77
    .line 78
    const/4 v1, 0x1

    .line 79
    invoke-direct {v0, v1}, LD/g;-><init>(I)V

    .line 80
    .line 81
    .line 82
    sput-object v0, LD/h;->a:LD/g;

    .line 83
    .line 84
    :goto_0
    new-instance v0, Lq/f;

    .line 85
    .line 86
    const/16 v1, 0x10

    .line 87
    .line 88
    invoke-direct {v0, v1}, Lq/f;-><init>(I)V

    .line 89
    .line 90
    .line 91
    sput-object v0, LD/h;->b:Lq/f;

    .line 92
    .line 93
    return-void
.end method

.method public static a(Landroid/content/Context;LC/e;Landroid/content/res/Resources;ILjava/lang/String;IILC/b;Z)Landroid/graphics/Typeface;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v7, p6

    move-object/from16 v2, p7

    const/4 v3, 0x3

    const/4 v8, 0x1

    const/4 v9, 0x0

    .line 1
    instance-of v4, v1, LC/h;

    const/4 v10, -0x3

    if-eqz v4, :cond_d

    .line 2
    check-cast v1, LC/h;

    .line 3
    iget-object v4, v1, LC/h;->d:Ljava/lang/String;

    const/4 v11, 0x0

    if-eqz v4, :cond_1

    .line 4
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    invoke-static {v4, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    .line 6
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v5, v9}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    if-eqz v4, :cond_1

    .line 7
    invoke-virtual {v4, v5}, Landroid/graphics/Typeface;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    move-object v4, v11

    :goto_1
    if-eqz v4, :cond_3

    if-eqz v2, :cond_2

    .line 8
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 9
    new-instance v1, LC/o;

    invoke-direct {v1, v2, v9, v4}, LC/o;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-object v4

    :cond_3
    if-eqz p8, :cond_5

    .line 10
    iget v4, v1, LC/h;->c:I

    if-nez v4, :cond_4

    :goto_2
    const/4 v4, 0x1

    goto :goto_3

    :cond_4
    const/4 v4, 0x0

    goto :goto_3

    :cond_5
    if-nez v2, :cond_4

    goto :goto_2

    :goto_3
    const/4 v5, -0x1

    if-eqz p8, :cond_6

    .line 11
    iget v6, v1, LC/h;->b:I

    move v12, v6

    goto :goto_4

    :cond_6
    const/4 v12, -0x1

    .line 12
    :goto_4
    new-instance v6, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v13

    invoke-direct {v6, v13}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 13
    new-instance v13, LD/g;

    invoke-direct {v13, v9, v2}, LD/g;-><init>(ILjava/lang/Object;)V

    .line 14
    iget-object v14, v1, LC/h;->a:LI/e;

    .line 15
    new-instance v15, LC/i;

    invoke-direct {v15, v13, v8, v6}, LC/i;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    if-eqz v4, :cond_9

    .line 16
    sget-object v1, LI/i;->a:Lq/f;

    .line 17
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v14, LI/e;->e:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 18
    sget-object v1, LI/i;->a:Lq/f;

    invoke-virtual {v1, v2}, Lq/f;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Typeface;

    if-eqz v1, :cond_7

    .line 19
    new-instance v0, LA/d;

    invoke-direct {v0, v13, v3, v1}, LA/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_5
    move-object v11, v1

    goto/16 :goto_9

    :cond_7
    if-ne v12, v5, :cond_8

    .line 20
    invoke-static {v2, v0, v14, v7}, LI/i;->a(Ljava/lang/String;Landroid/content/Context;LI/e;I)LI/h;

    move-result-object v0

    .line 21
    invoke-virtual {v15, v0}, LC/i;->E(LI/h;)V

    .line 22
    iget-object v11, v0, LI/h;->a:Landroid/graphics/Typeface;

    goto/16 :goto_9

    .line 23
    :cond_8
    new-instance v8, LI/f;

    const/4 v6, 0x0

    move-object v1, v8

    move-object/from16 v3, p0

    move-object v4, v14

    move/from16 v5, p6

    invoke-direct/range {v1 .. v6}, LI/f;-><init>(Ljava/lang/String;Landroid/content/Context;LI/e;II)V

    .line 24
    :try_start_0
    sget-object v0, LI/i;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 25
    invoke-interface {v0, v8}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_3

    int-to-long v1, v12

    .line 26
    :try_start_1
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v1, v2, v3}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_1 .. :try_end_1} :catch_2

    .line 27
    :try_start_2
    check-cast v0, LI/h;

    .line 28
    invoke-virtual {v15, v0}, LC/i;->E(LI/h;)V

    .line 29
    iget-object v11, v0, LI/h;->a:Landroid/graphics/Typeface;

    goto/16 :goto_9

    :catch_0
    move-exception v0

    goto :goto_6

    :catch_1
    move-exception v0

    goto :goto_7

    .line 30
    :catch_2
    new-instance v0, Ljava/lang/InterruptedException;

    const-string v1, "timeout"

    invoke-direct {v0, v1}, Ljava/lang/InterruptedException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 31
    :goto_6
    throw v0

    .line 32
    :goto_7
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_3

    .line 33
    :catch_3
    new-instance v0, LI/a;

    iget-object v1, v15, LC/i;->b:Ljava/lang/Object;

    check-cast v1, LD/g;

    invoke-direct {v0, v10, v9, v1}, LI/a;-><init>(IILjava/lang/Object;)V

    iget-object v1, v15, LC/i;->c:Ljava/lang/Object;

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_9

    .line 34
    :cond_9
    sget-object v1, LI/i;->a:Lq/f;

    .line 35
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v14, LI/e;->e:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 36
    sget-object v1, LI/i;->a:Lq/f;

    invoke-virtual {v1, v10}, Lq/f;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Typeface;

    if-eqz v1, :cond_a

    .line 37
    new-instance v0, LA/d;

    invoke-direct {v0, v13, v3, v1}, LA/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_5

    .line 38
    :cond_a
    new-instance v1, LI/g;

    invoke-direct {v1, v9, v15}, LI/g;-><init>(ILjava/lang/Object;)V

    .line 39
    sget-object v3, LI/i;->c:Ljava/lang/Object;

    monitor-enter v3

    .line 40
    :try_start_3
    sget-object v2, LI/i;->d:Lq/k;

    .line 41
    invoke-virtual {v2, v10, v11}, Lq/k;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 42
    check-cast v4, Ljava/util/ArrayList;

    if-eqz v4, :cond_b

    .line 43
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 44
    monitor-exit v3

    goto :goto_9

    :catchall_0
    move-exception v0

    goto :goto_a

    .line 45
    :cond_b
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 46
    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 47
    invoke-virtual {v2, v10, v4}, Lq/k;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 49
    new-instance v12, LI/f;

    const/4 v6, 0x1

    move-object v1, v12

    move-object v2, v10

    move-object/from16 v3, p0

    move-object v4, v14

    move/from16 v5, p6

    invoke-direct/range {v1 .. v6}, LI/f;-><init>(Ljava/lang/String;Landroid/content/Context;LI/e;II)V

    .line 50
    sget-object v0, LI/i;->b:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 51
    new-instance v1, LI/g;

    invoke-direct {v1, v8, v10}, LI/g;-><init>(ILjava/lang/Object;)V

    .line 52
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    if-nez v2, :cond_c

    .line 53
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    goto :goto_8

    .line 54
    :cond_c
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    .line 55
    :goto_8
    new-instance v3, LI/n;

    invoke-direct {v3, v2, v12, v1, v9}, LI/n;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    :goto_9
    move-object/from16 v4, p2

    goto :goto_b

    .line 56
    :goto_a
    :try_start_4
    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0

    .line 57
    :cond_d
    sget-object v3, LD/h;->a:LD/g;

    check-cast v1, LC/f;

    move-object/from16 v4, p2

    invoke-virtual {v3, v0, v1, v4, v7}, LD/g;->q(Landroid/content/Context;LC/f;Landroid/content/res/Resources;I)Landroid/graphics/Typeface;

    move-result-object v11

    if-eqz v2, :cond_f

    if-eqz v11, :cond_e

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 59
    new-instance v1, LC/o;

    invoke-direct {v1, v2, v9, v11}, LC/o;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_b

    .line 60
    :cond_e
    invoke-virtual {v2, v10}, LC/b;->a(I)V

    :cond_f
    :goto_b
    if-eqz v11, :cond_10

    .line 61
    sget-object v0, LD/h;->b:Lq/f;

    invoke-static/range {p2 .. p6}, LD/h;->b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v11}, Lq/f;->b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    return-object v11
.end method

.method public static b(Landroid/content/res/Resources;ILjava/lang/String;II)Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    const/16 p0, 0x2d

    .line 11
    .line 12
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    return-object p0
.end method
