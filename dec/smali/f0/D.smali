.class public final Lf0/D;
.super Lf0/p;
.source "SourceFile"


# instance fields
.field public final synthetic a:Landroid/view/ViewGroup;

.field public final synthetic b:Landroid/view/View;

.field public final synthetic c:Landroid/view/View;

.field public final synthetic d:Lf0/k;


# direct methods
.method public constructor <init>(Lf0/k;Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lf0/D;->d:Lf0/k;

    .line 2
    .line 3
    iput-object p2, p0, Lf0/D;->a:Landroid/view/ViewGroup;

    .line 4
    .line 5
    iput-object p3, p0, Lf0/D;->b:Landroid/view/View;

    .line 6
    .line 7
    iput-object p4, p0, Lf0/D;->c:Landroid/view/View;

    .line 8
    .line 9
    invoke-direct {p0}, Lf0/p;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final b()V
    .locals 2

    .line 1
    iget-object v0, p0, Lf0/D;->a:Landroid/view/ViewGroup;

    .line 2
    .line 3
    invoke-static {v0}, LP/i;->v(Landroid/view/ViewGroup;)LD/g;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lf0/D;->b:Landroid/view/View;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, LD/g;->B(Landroid/view/View;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final c(Lf0/o;)V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object v1, p0, Lf0/D;->c:Landroid/view/View;

    .line 3
    .line 4
    const v2, 0x7f09017f

    .line 5
    .line 6
    .line 7
    invoke-virtual {v1, v2, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lf0/D;->a:Landroid/view/ViewGroup;

    .line 11
    .line 12
    invoke-static {v0}, LP/i;->v(Landroid/view/ViewGroup;)LD/g;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    iget-object v1, p0, Lf0/D;->b:Landroid/view/View;

    .line 17
    .line 18
    invoke-virtual {v0, v1}, LD/g;->B(Landroid/view/View;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1, p0}, Lf0/o;->v(Lf0/n;)V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public final e()V
    .locals 2

    .line 1
    iget-object v0, p0, Lf0/D;->b:Landroid/view/View;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    iget-object v1, p0, Lf0/D;->a:Landroid/view/ViewGroup;

    .line 10
    .line 11
    invoke-static {v1}, LP/i;->v(Landroid/view/ViewGroup;)LD/g;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-virtual {v1, v0}, LD/g;->p(Landroid/view/View;)V

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    iget-object v0, p0, Lf0/D;->d:Lf0/k;

    .line 20
    .line 21
    invoke-virtual {v0}, Lf0/o;->c()V

    .line 22
    .line 23
    .line 24
    :goto_0
    return-void
.end method
