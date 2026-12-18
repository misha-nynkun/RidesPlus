.class public final LH0/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final synthetic a:LH0/q;


# direct methods
.method public constructor <init>(LH0/q;)V
    .locals 0

    .line 1
    iput-object p1, p0, LH0/o;->a:LH0/q;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .locals 3

    .line 1
    iget v0, p1, Landroid/os/Message;->what:I

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    return p1

    .line 7
    :cond_0
    iget-object v0, p0, LH0/o;->a:LH0/q;

    .line 8
    .line 9
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p1, LH0/p;

    .line 12
    .line 13
    iget-object v1, v0, LH0/q;->a:Ljava/lang/Object;

    .line 14
    .line 15
    monitor-enter v1

    .line 16
    :try_start_0
    iget-object v2, v0, LH0/q;->c:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v2, LH0/p;

    .line 19
    .line 20
    if-eq v2, p1, :cond_1

    .line 21
    .line 22
    iget-object v2, v0, LH0/q;->d:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v2, LH0/p;

    .line 25
    .line 26
    if-ne v2, p1, :cond_2

    .line 27
    .line 28
    :cond_1
    const/4 v2, 0x2

    .line 29
    invoke-virtual {v0, p1, v2}, LH0/q;->a(LH0/p;I)Z

    .line 30
    .line 31
    .line 32
    :cond_2
    monitor-exit v1

    .line 33
    const/4 p1, 0x1

    .line 34
    return p1

    .line 35
    :catchall_0
    move-exception p1

    .line 36
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    throw p1
.end method
