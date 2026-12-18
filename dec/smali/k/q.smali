.class public final Lk/q;
.super Lk/p;
.source "SourceFile"

# interfaces
.implements Landroid/view/ActionProvider$VisibilityListener;


# instance fields
.field public d:LD/g;


# direct methods
.method public constructor <init>(Lk/u;Landroid/view/ActionProvider;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lk/p;-><init>(Lk/u;Landroid/view/ActionProvider;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lk/p;->b:Landroid/view/ActionProvider;

    .line 2
    .line 3
    invoke-static {v0}, LA/k;->t(Landroid/view/ActionProvider;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final b(Lk/o;)Landroid/view/View;
    .locals 1

    .line 1
    iget-object v0, p0, Lk/p;->b:Landroid/view/ActionProvider;

    .line 2
    .line 3
    invoke-static {v0, p1}, LA/k;->f(Landroid/view/ActionProvider;Lk/o;)Landroid/view/View;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    return-object p1
.end method

.method public final c()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lk/p;->b:Landroid/view/ActionProvider;

    .line 2
    .line 3
    invoke-static {v0}, LA/k;->p(Landroid/view/ActionProvider;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final d(LD/g;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lk/q;->d:LD/g;

    .line 2
    .line 3
    iget-object p1, p0, Lk/p;->b:Landroid/view/ActionProvider;

    .line 4
    .line 5
    invoke-static {p1, p0}, LA/k;->i(Landroid/view/ActionProvider;Lk/q;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final onActionProviderVisibilityChanged(Z)V
    .locals 1

    .line 1
    iget-object p1, p0, Lk/q;->d:LD/g;

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    iget-object p1, p1, LD/g;->b:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p1, Lk/o;

    .line 8
    .line 9
    iget-object p1, p1, Lk/o;->n:Lk/m;

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    iput-boolean v0, p1, Lk/m;->h:Z

    .line 13
    .line 14
    invoke-virtual {p1, v0}, Lk/m;->p(Z)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method
