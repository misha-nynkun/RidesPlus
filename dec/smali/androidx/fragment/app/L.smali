.class public final Landroidx/fragment/app/L;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/h;
.implements Lc0/f;
.implements Landroidx/lifecycle/J;


# instance fields
.field public final a:Landroidx/lifecycle/I;

.field public b:Landroidx/lifecycle/s;

.field public c:Lc0/e;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/I;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Landroidx/fragment/app/L;->b:Landroidx/lifecycle/s;

    .line 6
    .line 7
    iput-object v0, p0, Landroidx/fragment/app/L;->c:Lc0/e;

    .line 8
    .line 9
    iput-object p1, p0, Landroidx/fragment/app/L;->a:Landroidx/lifecycle/I;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final a()LX/b;
    .locals 1

    .line 1
    sget-object v0, LX/a;->b:LX/a;

    .line 2
    .line 3
    return-object v0
.end method

.method public final b()Lc0/d;
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/L;->f()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Landroidx/fragment/app/L;->c:Lc0/e;

    .line 5
    .line 6
    iget-object v0, v0, Lc0/e;->b:Lc0/d;

    .line 7
    .line 8
    return-object v0
.end method

.method public final c()Landroidx/lifecycle/I;
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/L;->f()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Landroidx/fragment/app/L;->a:Landroidx/lifecycle/I;

    .line 5
    .line 6
    return-object v0
.end method

.method public final d()Landroidx/lifecycle/s;
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroidx/fragment/app/L;->f()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Landroidx/fragment/app/L;->b:Landroidx/lifecycle/s;

    .line 5
    .line 6
    return-object v0
.end method

.method public final e(Landroidx/lifecycle/k;)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/L;->b:Landroidx/lifecycle/s;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Landroidx/lifecycle/s;->d(Landroidx/lifecycle/k;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final f()V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/L;->b:Landroidx/lifecycle/s;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Landroidx/lifecycle/s;

    .line 6
    .line 7
    invoke-direct {v0, p0}, Landroidx/lifecycle/s;-><init>(Landroidx/lifecycle/q;)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Landroidx/fragment/app/L;->b:Landroidx/lifecycle/s;

    .line 11
    .line 12
    new-instance v0, Lc0/e;

    .line 13
    .line 14
    invoke-direct {v0, p0}, Lc0/e;-><init>(Lc0/f;)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Landroidx/fragment/app/L;->c:Lc0/e;

    .line 18
    .line 19
    :cond_0
    return-void
.end method
