.class public LL/C0;
.super LL/B0;
.source "SourceFile"


# instance fields
.field public n:LD/c;

.field public o:LD/c;

.field public p:LD/c;


# direct methods
.method public constructor <init>(LL/G0;Landroid/view/WindowInsets;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, LL/B0;-><init>(LL/G0;Landroid/view/WindowInsets;)V

    .line 2
    .line 3
    .line 4
    const/4 p1, 0x0

    .line 5
    iput-object p1, p0, LL/C0;->n:LD/c;

    .line 6
    .line 7
    iput-object p1, p0, LL/C0;->o:LD/c;

    .line 8
    .line 9
    iput-object p1, p0, LL/C0;->p:LD/c;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public g()LD/c;
    .locals 1

    .line 1
    iget-object v0, p0, LL/C0;->o:LD/c;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, LL/z0;->c:Landroid/view/WindowInsets;

    .line 6
    .line 7
    invoke-static {v0}, LA/n;->u(Landroid/view/WindowInsets;)Landroid/graphics/Insets;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-static {v0}, LD/c;->c(Landroid/graphics/Insets;)LD/c;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, LL/C0;->o:LD/c;

    .line 16
    .line 17
    :cond_0
    iget-object v0, p0, LL/C0;->o:LD/c;

    .line 18
    .line 19
    return-object v0
.end method

.method public i()LD/c;
    .locals 1

    .line 1
    iget-object v0, p0, LL/C0;->n:LD/c;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, LL/z0;->c:Landroid/view/WindowInsets;

    .line 6
    .line 7
    invoke-static {v0}, LA/n;->y(Landroid/view/WindowInsets;)Landroid/graphics/Insets;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-static {v0}, LD/c;->c(Landroid/graphics/Insets;)LD/c;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, LL/C0;->n:LD/c;

    .line 16
    .line 17
    :cond_0
    iget-object v0, p0, LL/C0;->n:LD/c;

    .line 18
    .line 19
    return-object v0
.end method

.method public k()LD/c;
    .locals 1

    .line 1
    iget-object v0, p0, LL/C0;->p:LD/c;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, LL/z0;->c:Landroid/view/WindowInsets;

    .line 6
    .line 7
    invoke-static {v0}, LA/n;->c(Landroid/view/WindowInsets;)Landroid/graphics/Insets;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-static {v0}, LD/c;->c(Landroid/graphics/Insets;)LD/c;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, LL/C0;->p:LD/c;

    .line 16
    .line 17
    :cond_0
    iget-object v0, p0, LL/C0;->p:LD/c;

    .line 18
    .line 19
    return-object v0
.end method

.method public l(IIII)LL/G0;
    .locals 1

    .line 1
    iget-object v0, p0, LL/z0;->c:Landroid/view/WindowInsets;

    .line 2
    .line 3
    invoke-static {v0, p1, p2, p3, p4}, LA/n;->g(Landroid/view/WindowInsets;IIII)Landroid/view/WindowInsets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    const/4 p2, 0x0

    .line 8
    invoke-static {p2, p1}, LL/G0;->h(Landroid/view/View;Landroid/view/WindowInsets;)LL/G0;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    return-object p1
.end method

.method public q(LD/c;)V
    .locals 0

    .line 1
    return-void
.end method
