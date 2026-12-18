.class public final Ls0/c;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lt/d;Lr/c;)V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 4
    iget-object v0, p1, Lt/d;->I:Lt/c;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lr/c;->n(Ljava/lang/Object;)I

    .line 5
    iget-object p2, p1, Lt/d;->J:Lt/c;

    invoke-static {p2}, Lr/c;->n(Ljava/lang/Object;)I

    .line 6
    iget-object p2, p1, Lt/d;->K:Lt/c;

    invoke-static {p2}, Lr/c;->n(Ljava/lang/Object;)I

    .line 7
    iget-object p2, p1, Lt/d;->L:Lt/c;

    invoke-static {p2}, Lr/c;->n(Ljava/lang/Object;)I

    .line 8
    iget-object p1, p1, Lt/d;->M:Lt/c;

    invoke-static {p1}, Lr/c;->n(Ljava/lang/Object;)I

    return-void
.end method
