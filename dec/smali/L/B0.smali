.class public LL/B0;
.super LL/A0;
.source "SourceFile"


# direct methods
.method public constructor <init>(LL/G0;Landroid/view/WindowInsets;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, LL/A0;-><init>(LL/G0;Landroid/view/WindowInsets;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public a()LL/G0;
    .locals 2

    .line 1
    iget-object v0, p0, LL/z0;->c:Landroid/view/WindowInsets;

    .line 2
    .line 3
    invoke-static {v0}, LC0/f;->j(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-static {v1, v0}, LL/G0;->h(Landroid/view/View;Landroid/view/WindowInsets;)LL/G0;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    return-object v0
.end method

.method public e()LL/j;
    .locals 2

    .line 1
    iget-object v0, p0, LL/z0;->c:Landroid/view/WindowInsets;

    .line 2
    .line 3
    invoke-static {v0}, LC0/f;->i(Landroid/view/WindowInsets;)Landroid/view/DisplayCutout;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    new-instance v1, LL/j;

    .line 12
    .line 13
    invoke-direct {v1, v0}, LL/j;-><init>(Landroid/view/DisplayCutout;)V

    .line 14
    .line 15
    .line 16
    move-object v0, v1

    .line 17
    :goto_0
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    instance-of v1, p1, LL/B0;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_1

    .line 9
    .line 10
    return v2

    .line 11
    :cond_1
    check-cast p1, LL/B0;

    .line 12
    .line 13
    iget-object v1, p0, LL/z0;->c:Landroid/view/WindowInsets;

    .line 14
    .line 15
    iget-object v3, p1, LL/z0;->c:Landroid/view/WindowInsets;

    .line 16
    .line 17
    if-eq v1, v3, :cond_2

    .line 18
    .line 19
    if-eqz v1, :cond_3

    .line 20
    .line 21
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-eqz v1, :cond_3

    .line 26
    .line 27
    :cond_2
    iget-object v1, p0, LL/z0;->g:LD/c;

    .line 28
    .line 29
    iget-object p1, p1, LL/z0;->g:LD/c;

    .line 30
    .line 31
    if-eq v1, p1, :cond_4

    .line 32
    .line 33
    if-eqz v1, :cond_3

    .line 34
    .line 35
    invoke-virtual {v1, p1}, LD/c;->equals(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-eqz p1, :cond_3

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_3
    const/4 v0, 0x0

    .line 43
    :cond_4
    :goto_0
    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 1
    iget-object v0, p0, LL/z0;->c:Landroid/view/WindowInsets;

    .line 2
    .line 3
    invoke-static {v0}, LL/A;->m(Landroid/view/WindowInsets;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method
