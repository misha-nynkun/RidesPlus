.class public final Lb0/S;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public b:Ljava/util/ArrayList;

.field public final c:Ljava/util/ArrayList;

.field public final d:Ljava/util/List;

.field public e:I

.field public f:I

.field public g:Lb0/Q;

.field public final synthetic h:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lb0/S;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance p1, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Lb0/S;->a:Ljava/util/ArrayList;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    iput-object v0, p0, Lb0/S;->b:Ljava/util/ArrayList;

    .line 15
    .line 16
    new-instance v0, Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lb0/S;->c:Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    iput-object p1, p0, Lb0/S;->d:Ljava/util/List;

    .line 28
    .line 29
    const/4 p1, 0x2

    .line 30
    iput p1, p0, Lb0/S;->e:I

    .line 31
    .line 32
    iput p1, p0, Lb0/S;->f:I

    .line 33
    .line 34
    return-void
.end method

.method public static d(Landroid/view/ViewGroup;Z)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    sub-int/2addr v0, v1

    .line 7
    :goto_0
    if-ltz v0, :cond_1

    .line 8
    .line 9
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    instance-of v3, v2, Landroid/view/ViewGroup;

    .line 14
    .line 15
    if-eqz v3, :cond_0

    .line 16
    .line 17
    check-cast v2, Landroid/view/ViewGroup;

    .line 18
    .line 19
    invoke-static {v2, v1}, Lb0/S;->d(Landroid/view/ViewGroup;Z)V

    .line 20
    .line 21
    .line 22
    :cond_0
    add-int/lit8 v0, v0, -0x1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    if-nez p1, :cond_2

    .line 26
    .line 27
    return-void

    .line 28
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    const/4 v0, 0x4

    .line 33
    if-ne p1, v0, :cond_3

    .line 34
    .line 35
    const/4 p1, 0x0

    .line 36
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 40
    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    .line 44
    .line 45
    .line 46
    move-result p1

    .line 47
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 51
    .line 52
    .line 53
    :goto_1
    return-void
.end method


# virtual methods
.method public final a(Lb0/b0;Z)V
    .locals 5

    .line 1
    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->j(Lb0/b0;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lb0/S;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 5
    .line 6
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->l0:Lb0/d0;

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    if-eqz v1, :cond_1

    .line 10
    .line 11
    invoke-virtual {v1}, Lb0/d0;->j()LL/c;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    instance-of v3, v1, Lb0/c0;

    .line 16
    .line 17
    iget-object v4, p1, Lb0/b0;->a:Landroid/view/View;

    .line 18
    .line 19
    if-eqz v3, :cond_0

    .line 20
    .line 21
    check-cast v1, Lb0/c0;

    .line 22
    .line 23
    iget-object v1, v1, Lb0/c0;->e:Ljava/util/WeakHashMap;

    .line 24
    .line 25
    invoke-virtual {v1, v4}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    check-cast v1, LL/c;

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    move-object v1, v2

    .line 33
    :goto_0
    invoke-static {v4, v1}, LL/Z;->I(Landroid/view/View;LL/c;)V

    .line 34
    .line 35
    .line 36
    :cond_1
    if-eqz p2, :cond_2

    .line 37
    .line 38
    iget-object p2, v0, Landroidx/recyclerview/widget/RecyclerView;->e0:Lb0/Y;

    .line 39
    .line 40
    if-eqz p2, :cond_2

    .line 41
    .line 42
    iget-object p2, v0, Landroidx/recyclerview/widget/RecyclerView;->f:LC/i;

    .line 43
    .line 44
    invoke-virtual {p2, p1}, LC/i;->I(Lb0/b0;)V

    .line 45
    .line 46
    .line 47
    :cond_2
    iput-object v2, p1, Lb0/b0;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 48
    .line 49
    invoke-virtual {p0}, Lb0/S;->c()Lb0/Q;

    .line 50
    .line 51
    .line 52
    move-result-object p2

    .line 53
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    iget v0, p1, Lb0/b0;->f:I

    .line 57
    .line 58
    invoke-virtual {p2, v0}, Lb0/Q;->a(I)Lb0/P;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    iget-object v1, v1, Lb0/P;->a:Ljava/util/ArrayList;

    .line 63
    .line 64
    iget-object p2, p2, Lb0/Q;->a:Landroid/util/SparseArray;

    .line 65
    .line 66
    invoke-virtual {p2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    check-cast p2, Lb0/P;

    .line 71
    .line 72
    iget p2, p2, Lb0/P;->b:I

    .line 73
    .line 74
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 75
    .line 76
    .line 77
    move-result v0

    .line 78
    if-gt p2, v0, :cond_3

    .line 79
    .line 80
    goto :goto_1

    .line 81
    :cond_3
    invoke-virtual {p1}, Lb0/b0;->n()V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    :goto_1
    return-void
.end method

.method public final b(I)I
    .locals 4

    .line 1
    iget-object v0, p0, Lb0/S;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    if-ltz p1, :cond_1

    .line 4
    .line 5
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->e0:Lb0/Y;

    .line 6
    .line 7
    invoke-virtual {v1}, Lb0/Y;->b()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-ge p1, v1, :cond_1

    .line 12
    .line 13
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->e0:Lb0/Y;

    .line 14
    .line 15
    iget-boolean v1, v1, Lb0/Y;->g:Z

    .line 16
    .line 17
    if-nez v1, :cond_0

    .line 18
    .line 19
    return p1

    .line 20
    :cond_0
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->d:Lb0/b;

    .line 21
    .line 22
    const/4 v1, 0x0

    .line 23
    invoke-virtual {v0, p1, v1}, Lb0/b;->g(II)I

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    return p1

    .line 28
    :cond_1
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    .line 29
    .line 30
    new-instance v2, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    const-string v3, "invalid position "

    .line 33
    .line 34
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    const-string p1, ". State item count is "

    .line 41
    .line 42
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    iget-object p1, v0, Landroidx/recyclerview/widget/RecyclerView;->e0:Lb0/Y;

    .line 46
    .line 47
    invoke-virtual {p1}, Lb0/Y;->b()I

    .line 48
    .line 49
    .line 50
    move-result p1

    .line 51
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    invoke-direct {v1, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    throw v1
.end method

.method public final c()Lb0/Q;
    .locals 1

    .line 1
    iget-object v0, p0, Lb0/S;->g:Lb0/Q;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lb0/Q;

    .line 6
    .line 7
    invoke-direct {v0}, Lb0/Q;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lb0/S;->g:Lb0/Q;

    .line 11
    .line 12
    :cond_0
    iget-object v0, p0, Lb0/S;->g:Lb0/Q;

    .line 13
    .line 14
    return-object v0
.end method

.method public final e()V
    .locals 3

    .line 1
    iget-object v0, p0, Lb0/S;->c:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    add-int/lit8 v1, v1, -0x1

    .line 8
    .line 9
    :goto_0
    if-ltz v1, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0, v1}, Lb0/S;->f(I)V

    .line 12
    .line 13
    .line 14
    add-int/lit8 v1, v1, -0x1

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 18
    .line 19
    .line 20
    sget-boolean v0, Landroidx/recyclerview/widget/RecyclerView;->y0:Z

    .line 21
    .line 22
    if-eqz v0, :cond_2

    .line 23
    .line 24
    iget-object v0, p0, Lb0/S;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 25
    .line 26
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->d0:Lb0/o;

    .line 27
    .line 28
    iget-object v1, v0, Lb0/o;->c:[I

    .line 29
    .line 30
    if-eqz v1, :cond_1

    .line 31
    .line 32
    const/4 v2, -0x1

    .line 33
    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([II)V

    .line 34
    .line 35
    .line 36
    :cond_1
    const/4 v1, 0x0

    .line 37
    iput v1, v0, Lb0/o;->d:I

    .line 38
    .line 39
    :cond_2
    return-void
.end method

.method public final f(I)V
    .locals 3

    .line 1
    iget-object v0, p0, Lb0/S;->c:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    check-cast v1, Lb0/b0;

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    invoke-virtual {p0, v1, v2}, Lb0/S;->a(Lb0/b0;Z)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final g(Landroid/view/View;)V
    .locals 3

    .line 1
    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->I(Landroid/view/View;)Lb0/b0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Lb0/b0;->k()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    iget-object v2, p0, Lb0/S;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 10
    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    invoke-virtual {v2, p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->removeDetachedView(Landroid/view/View;Z)V

    .line 15
    .line 16
    .line 17
    :cond_0
    invoke-virtual {v0}, Lb0/b0;->j()Z

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    if-eqz p1, :cond_1

    .line 22
    .line 23
    iget-object p1, v0, Lb0/b0;->n:Lb0/S;

    .line 24
    .line 25
    invoke-virtual {p1, v0}, Lb0/S;->k(Lb0/b0;)V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    invoke-virtual {v0}, Lb0/b0;->r()Z

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    if-eqz p1, :cond_2

    .line 34
    .line 35
    iget p1, v0, Lb0/b0;->j:I

    .line 36
    .line 37
    and-int/lit8 p1, p1, -0x21

    .line 38
    .line 39
    iput p1, v0, Lb0/b0;->j:I

    .line 40
    .line 41
    :cond_2
    :goto_0
    invoke-virtual {p0, v0}, Lb0/S;->h(Lb0/b0;)V

    .line 42
    .line 43
    .line 44
    iget-object p1, v2, Landroidx/recyclerview/widget/RecyclerView;->J:Lb0/H;

    .line 45
    .line 46
    if-eqz p1, :cond_3

    .line 47
    .line 48
    invoke-virtual {v0}, Lb0/b0;->h()Z

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    if-nez p1, :cond_3

    .line 53
    .line 54
    iget-object p1, v2, Landroidx/recyclerview/widget/RecyclerView;->J:Lb0/H;

    .line 55
    .line 56
    invoke-virtual {p1, v0}, Lb0/H;->d(Lb0/b0;)V

    .line 57
    .line 58
    .line 59
    :cond_3
    return-void
.end method

.method public final h(Lb0/b0;)V
    .locals 11

    .line 1
    invoke-virtual {p1}, Lb0/b0;->j()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x1

    .line 7
    iget-object v3, p0, Lb0/S;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 8
    .line 9
    iget-object v4, p1, Lb0/b0;->a:Landroid/view/View;

    .line 10
    .line 11
    if-nez v0, :cond_11

    .line 12
    .line 13
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    goto/16 :goto_a

    .line 20
    .line 21
    :cond_0
    invoke-virtual {p1}, Lb0/b0;->k()Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-nez v0, :cond_10

    .line 26
    .line 27
    invoke-virtual {p1}, Lb0/b0;->q()Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-nez v0, :cond_f

    .line 32
    .line 33
    iget v0, p1, Lb0/b0;->j:I

    .line 34
    .line 35
    const/16 v5, 0x10

    .line 36
    .line 37
    and-int/2addr v0, v5

    .line 38
    if-nez v0, :cond_2

    .line 39
    .line 40
    sget-object v0, LL/Z;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 41
    .line 42
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 43
    .line 44
    if-lt v0, v5, :cond_1

    .line 45
    .line 46
    invoke-static {v4}, LL/G;->i(Landroid/view/View;)Z

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    goto :goto_0

    .line 51
    :cond_1
    const/4 v0, 0x0

    .line 52
    :goto_0
    if-eqz v0, :cond_2

    .line 53
    .line 54
    const/4 v0, 0x1

    .line 55
    goto :goto_1

    .line 56
    :cond_2
    const/4 v0, 0x0

    .line 57
    :goto_1
    iget-object v4, v3, Landroidx/recyclerview/widget/RecyclerView;->l:Lb0/D;

    .line 58
    .line 59
    invoke-virtual {p1}, Lb0/b0;->h()Z

    .line 60
    .line 61
    .line 62
    move-result v4

    .line 63
    if-eqz v4, :cond_d

    .line 64
    .line 65
    iget v4, p0, Lb0/S;->f:I

    .line 66
    .line 67
    if-lez v4, :cond_b

    .line 68
    .line 69
    const/16 v4, 0x20e

    .line 70
    .line 71
    invoke-virtual {p1, v4}, Lb0/b0;->d(I)Z

    .line 72
    .line 73
    .line 74
    move-result v4

    .line 75
    if-nez v4, :cond_b

    .line 76
    .line 77
    iget-object v4, p0, Lb0/S;->c:Ljava/util/ArrayList;

    .line 78
    .line 79
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 80
    .line 81
    .line 82
    move-result v5

    .line 83
    iget v6, p0, Lb0/S;->f:I

    .line 84
    .line 85
    if-lt v5, v6, :cond_3

    .line 86
    .line 87
    if-lez v5, :cond_3

    .line 88
    .line 89
    invoke-virtual {p0, v1}, Lb0/S;->f(I)V

    .line 90
    .line 91
    .line 92
    add-int/lit8 v5, v5, -0x1

    .line 93
    .line 94
    :cond_3
    sget-boolean v6, Landroidx/recyclerview/widget/RecyclerView;->y0:Z

    .line 95
    .line 96
    if-eqz v6, :cond_a

    .line 97
    .line 98
    if-lez v5, :cond_a

    .line 99
    .line 100
    iget-object v6, v3, Landroidx/recyclerview/widget/RecyclerView;->d0:Lb0/o;

    .line 101
    .line 102
    iget v7, p1, Lb0/b0;->c:I

    .line 103
    .line 104
    iget-object v8, v6, Lb0/o;->c:[I

    .line 105
    .line 106
    if-eqz v8, :cond_5

    .line 107
    .line 108
    iget v8, v6, Lb0/o;->d:I

    .line 109
    .line 110
    mul-int/lit8 v8, v8, 0x2

    .line 111
    .line 112
    const/4 v9, 0x0

    .line 113
    :goto_2
    if-ge v9, v8, :cond_5

    .line 114
    .line 115
    iget-object v10, v6, Lb0/o;->c:[I

    .line 116
    .line 117
    aget v10, v10, v9

    .line 118
    .line 119
    if-ne v10, v7, :cond_4

    .line 120
    .line 121
    const/4 v6, 0x1

    .line 122
    goto :goto_3

    .line 123
    :cond_4
    add-int/lit8 v9, v9, 0x2

    .line 124
    .line 125
    goto :goto_2

    .line 126
    :cond_5
    const/4 v6, 0x0

    .line 127
    :goto_3
    if-nez v6, :cond_a

    .line 128
    .line 129
    sub-int/2addr v5, v2

    .line 130
    :goto_4
    if-ltz v5, :cond_9

    .line 131
    .line 132
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object v6

    .line 136
    check-cast v6, Lb0/b0;

    .line 137
    .line 138
    iget v6, v6, Lb0/b0;->c:I

    .line 139
    .line 140
    iget-object v7, v3, Landroidx/recyclerview/widget/RecyclerView;->d0:Lb0/o;

    .line 141
    .line 142
    iget-object v8, v7, Lb0/o;->c:[I

    .line 143
    .line 144
    if-eqz v8, :cond_7

    .line 145
    .line 146
    iget v8, v7, Lb0/o;->d:I

    .line 147
    .line 148
    mul-int/lit8 v8, v8, 0x2

    .line 149
    .line 150
    const/4 v9, 0x0

    .line 151
    :goto_5
    if-ge v9, v8, :cond_7

    .line 152
    .line 153
    iget-object v10, v7, Lb0/o;->c:[I

    .line 154
    .line 155
    aget v10, v10, v9

    .line 156
    .line 157
    if-ne v10, v6, :cond_6

    .line 158
    .line 159
    const/4 v6, 0x1

    .line 160
    goto :goto_6

    .line 161
    :cond_6
    add-int/lit8 v9, v9, 0x2

    .line 162
    .line 163
    goto :goto_5

    .line 164
    :cond_7
    const/4 v6, 0x0

    .line 165
    :goto_6
    if-nez v6, :cond_8

    .line 166
    .line 167
    goto :goto_7

    .line 168
    :cond_8
    add-int/lit8 v5, v5, -0x1

    .line 169
    .line 170
    goto :goto_4

    .line 171
    :cond_9
    :goto_7
    add-int/2addr v5, v2

    .line 172
    :cond_a
    invoke-virtual {v4, v5, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 173
    .line 174
    .line 175
    const/4 v4, 0x1

    .line 176
    goto :goto_8

    .line 177
    :cond_b
    const/4 v4, 0x0

    .line 178
    :goto_8
    if-nez v4, :cond_c

    .line 179
    .line 180
    invoke-virtual {p0, p1, v2}, Lb0/S;->a(Lb0/b0;Z)V

    .line 181
    .line 182
    .line 183
    move v1, v4

    .line 184
    goto :goto_9

    .line 185
    :cond_c
    move v1, v4

    .line 186
    :cond_d
    const/4 v2, 0x0

    .line 187
    :goto_9
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->f:LC/i;

    .line 188
    .line 189
    invoke-virtual {v3, p1}, LC/i;->I(Lb0/b0;)V

    .line 190
    .line 191
    .line 192
    if-nez v1, :cond_e

    .line 193
    .line 194
    if-nez v2, :cond_e

    .line 195
    .line 196
    if-eqz v0, :cond_e

    .line 197
    .line 198
    const/4 v0, 0x0

    .line 199
    iput-object v0, p1, Lb0/b0;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 200
    .line 201
    :cond_e
    return-void

    .line 202
    :cond_f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 203
    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    .line 205
    .line 206
    const-string v1, "Trying to recycle an ignored view holder. You should first call stopIgnoringView(view) before calling recycle."

    .line 207
    .line 208
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 209
    .line 210
    .line 211
    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v1

    .line 215
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    .line 217
    .line 218
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object v0

    .line 222
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 223
    .line 224
    .line 225
    throw p1

    .line 226
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 227
    .line 228
    new-instance v1, Ljava/lang/StringBuilder;

    .line 229
    .line 230
    const-string v2, "Tmp detached view should be removed from RecyclerView before it can be recycled: "

    .line 231
    .line 232
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 233
    .line 234
    .line 235
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 236
    .line 237
    .line 238
    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 239
    .line 240
    .line 241
    move-result-object p1

    .line 242
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 243
    .line 244
    .line 245
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object p1

    .line 249
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 250
    .line 251
    .line 252
    throw v0

    .line 253
    :cond_11
    :goto_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 254
    .line 255
    new-instance v5, Ljava/lang/StringBuilder;

    .line 256
    .line 257
    const-string v6, "Scrapped or attached views may not be recycled. isScrap:"

    .line 258
    .line 259
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 260
    .line 261
    .line 262
    invoke-virtual {p1}, Lb0/b0;->j()Z

    .line 263
    .line 264
    .line 265
    move-result p1

    .line 266
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 267
    .line 268
    .line 269
    const-string p1, " isAttached:"

    .line 270
    .line 271
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    .line 273
    .line 274
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 275
    .line 276
    .line 277
    move-result-object p1

    .line 278
    if-eqz p1, :cond_12

    .line 279
    .line 280
    const/4 v1, 0x1

    .line 281
    :cond_12
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 282
    .line 283
    .line 284
    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 285
    .line 286
    .line 287
    move-result-object p1

    .line 288
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 289
    .line 290
    .line 291
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 292
    .line 293
    .line 294
    move-result-object p1

    .line 295
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 296
    .line 297
    .line 298
    goto :goto_c

    .line 299
    :goto_b
    throw v0

    .line 300
    :goto_c
    goto :goto_b
.end method

.method public final i(Landroid/view/View;)V
    .locals 3

    .line 1
    invoke-static {p1}, Landroidx/recyclerview/widget/RecyclerView;->I(Landroid/view/View;)Lb0/b0;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const/16 v0, 0xc

    .line 6
    .line 7
    invoke-virtual {p1, v0}, Lb0/b0;->d(I)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iget-object v1, p0, Lb0/S;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 12
    .line 13
    if-nez v0, :cond_2

    .line 14
    .line 15
    invoke-virtual {p1}, Lb0/b0;->l()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_2

    .line 20
    .line 21
    iget-object v0, v1, Landroidx/recyclerview/widget/RecyclerView;->J:Lb0/H;

    .line 22
    .line 23
    if-eqz v0, :cond_2

    .line 24
    .line 25
    invoke-virtual {p1}, Lb0/b0;->c()Ljava/util/List;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    check-cast v0, Lb0/j;

    .line 30
    .line 31
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    if-eqz v2, :cond_2

    .line 36
    .line 37
    iget-boolean v0, v0, Lb0/j;->g:Z

    .line 38
    .line 39
    if-eqz v0, :cond_2

    .line 40
    .line 41
    invoke-virtual {p1}, Lb0/b0;->g()Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-eqz v0, :cond_0

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_0
    iget-object v0, p0, Lb0/S;->b:Ljava/util/ArrayList;

    .line 49
    .line 50
    if-nez v0, :cond_1

    .line 51
    .line 52
    new-instance v0, Ljava/util/ArrayList;

    .line 53
    .line 54
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 55
    .line 56
    .line 57
    iput-object v0, p0, Lb0/S;->b:Ljava/util/ArrayList;

    .line 58
    .line 59
    :cond_1
    iput-object p0, p1, Lb0/b0;->n:Lb0/S;

    .line 60
    .line 61
    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p1, Lb0/b0;->o:Z

    .line 63
    .line 64
    iget-object v0, p0, Lb0/S;->b:Ljava/util/ArrayList;

    .line 65
    .line 66
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    goto :goto_2

    .line 70
    :cond_2
    :goto_0
    invoke-virtual {p1}, Lb0/b0;->g()Z

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    if-eqz v0, :cond_4

    .line 75
    .line 76
    invoke-virtual {p1}, Lb0/b0;->i()Z

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    if-nez v0, :cond_4

    .line 81
    .line 82
    iget-object v0, v1, Landroidx/recyclerview/widget/RecyclerView;->l:Lb0/D;

    .line 83
    .line 84
    iget-boolean v0, v0, Lb0/D;->b:Z

    .line 85
    .line 86
    if-eqz v0, :cond_3

    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 90
    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    .line 92
    .line 93
    const-string v2, "Called scrap view with an invalid view. Invalid views cannot be reused from scrap, they should rebound from recycler pool."

    .line 94
    .line 95
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    throw p1

    .line 113
    :cond_4
    :goto_1
    iput-object p0, p1, Lb0/b0;->n:Lb0/S;

    .line 114
    .line 115
    const/4 v0, 0x0

    .line 116
    iput-boolean v0, p1, Lb0/b0;->o:Z

    .line 117
    .line 118
    iget-object v0, p0, Lb0/S;->a:Ljava/util/ArrayList;

    .line 119
    .line 120
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    .line 122
    .line 123
    :goto_2
    return-void
.end method

.method public final j(IJ)Lb0/b0;
    .locals 23

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move/from16 v0, p1

    .line 4
    .line 5
    iget-object v2, v1, Lb0/S;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 6
    .line 7
    if-ltz v0, :cond_47

    .line 8
    .line 9
    iget-object v3, v2, Landroidx/recyclerview/widget/RecyclerView;->e0:Lb0/Y;

    .line 10
    .line 11
    invoke-virtual {v3}, Lb0/Y;->b()I

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    if-ge v0, v3, :cond_47

    .line 16
    .line 17
    iget-object v3, v2, Landroidx/recyclerview/widget/RecyclerView;->e0:Lb0/Y;

    .line 18
    .line 19
    iget-boolean v4, v3, Lb0/Y;->g:Z

    .line 20
    .line 21
    const/4 v6, 0x0

    .line 22
    const/4 v7, 0x1

    .line 23
    const/16 v8, 0x20

    .line 24
    .line 25
    if-eqz v4, :cond_6

    .line 26
    .line 27
    iget-object v4, v1, Lb0/S;->b:Ljava/util/ArrayList;

    .line 28
    .line 29
    if-eqz v4, :cond_4

    .line 30
    .line 31
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 32
    .line 33
    .line 34
    move-result v4

    .line 35
    if-nez v4, :cond_0

    .line 36
    .line 37
    goto :goto_2

    .line 38
    :cond_0
    const/4 v9, 0x0

    .line 39
    :goto_0
    if-ge v9, v4, :cond_2

    .line 40
    .line 41
    iget-object v10, v1, Lb0/S;->b:Ljava/util/ArrayList;

    .line 42
    .line 43
    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v10

    .line 47
    check-cast v10, Lb0/b0;

    .line 48
    .line 49
    invoke-virtual {v10}, Lb0/b0;->r()Z

    .line 50
    .line 51
    .line 52
    move-result v11

    .line 53
    if-nez v11, :cond_1

    .line 54
    .line 55
    invoke-virtual {v10}, Lb0/b0;->b()I

    .line 56
    .line 57
    .line 58
    move-result v11

    .line 59
    if-ne v11, v0, :cond_1

    .line 60
    .line 61
    invoke-virtual {v10, v8}, Lb0/b0;->a(I)V

    .line 62
    .line 63
    .line 64
    goto :goto_3

    .line 65
    :cond_1
    add-int/lit8 v9, v9, 0x1

    .line 66
    .line 67
    goto :goto_0

    .line 68
    :cond_2
    iget-object v9, v2, Landroidx/recyclerview/widget/RecyclerView;->l:Lb0/D;

    .line 69
    .line 70
    iget-boolean v9, v9, Lb0/D;->b:Z

    .line 71
    .line 72
    if-eqz v9, :cond_4

    .line 73
    .line 74
    iget-object v9, v2, Landroidx/recyclerview/widget/RecyclerView;->d:Lb0/b;

    .line 75
    .line 76
    invoke-virtual {v9, v0, v6}, Lb0/b;->g(II)I

    .line 77
    .line 78
    .line 79
    move-result v9

    .line 80
    if-lez v9, :cond_4

    .line 81
    .line 82
    iget-object v10, v2, Landroidx/recyclerview/widget/RecyclerView;->l:Lb0/D;

    .line 83
    .line 84
    invoke-virtual {v10}, Lb0/D;->a()I

    .line 85
    .line 86
    .line 87
    move-result v10

    .line 88
    if-ge v9, v10, :cond_4

    .line 89
    .line 90
    iget-object v10, v2, Landroidx/recyclerview/widget/RecyclerView;->l:Lb0/D;

    .line 91
    .line 92
    invoke-virtual {v10, v9}, Lb0/D;->b(I)J

    .line 93
    .line 94
    .line 95
    move-result-wide v9

    .line 96
    const/4 v11, 0x0

    .line 97
    :goto_1
    if-ge v11, v4, :cond_4

    .line 98
    .line 99
    iget-object v12, v1, Lb0/S;->b:Ljava/util/ArrayList;

    .line 100
    .line 101
    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v12

    .line 105
    check-cast v12, Lb0/b0;

    .line 106
    .line 107
    invoke-virtual {v12}, Lb0/b0;->r()Z

    .line 108
    .line 109
    .line 110
    move-result v13

    .line 111
    if-nez v13, :cond_3

    .line 112
    .line 113
    iget-wide v13, v12, Lb0/b0;->e:J

    .line 114
    .line 115
    cmp-long v15, v13, v9

    .line 116
    .line 117
    if-nez v15, :cond_3

    .line 118
    .line 119
    invoke-virtual {v12, v8}, Lb0/b0;->a(I)V

    .line 120
    .line 121
    .line 122
    move-object v10, v12

    .line 123
    goto :goto_3

    .line 124
    :cond_3
    add-int/lit8 v11, v11, 0x1

    .line 125
    .line 126
    goto :goto_1

    .line 127
    :cond_4
    :goto_2
    const/4 v10, 0x0

    .line 128
    :goto_3
    if-eqz v10, :cond_5

    .line 129
    .line 130
    const/4 v4, 0x1

    .line 131
    goto :goto_4

    .line 132
    :cond_5
    const/4 v4, 0x0

    .line 133
    goto :goto_4

    .line 134
    :cond_6
    const/4 v4, 0x0

    .line 135
    const/4 v10, 0x0

    .line 136
    :goto_4
    iget-object v9, v1, Lb0/S;->c:Ljava/util/ArrayList;

    .line 137
    .line 138
    iget-object v11, v1, Lb0/S;->a:Ljava/util/ArrayList;

    .line 139
    .line 140
    if-nez v10, :cond_1c

    .line 141
    .line 142
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 143
    .line 144
    .line 145
    move-result v10

    .line 146
    const/4 v12, 0x0

    .line 147
    :goto_5
    if-ge v12, v10, :cond_9

    .line 148
    .line 149
    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 150
    .line 151
    .line 152
    move-result-object v13

    .line 153
    check-cast v13, Lb0/b0;

    .line 154
    .line 155
    invoke-virtual {v13}, Lb0/b0;->r()Z

    .line 156
    .line 157
    .line 158
    move-result v14

    .line 159
    if-nez v14, :cond_8

    .line 160
    .line 161
    invoke-virtual {v13}, Lb0/b0;->b()I

    .line 162
    .line 163
    .line 164
    move-result v14

    .line 165
    if-ne v14, v0, :cond_8

    .line 166
    .line 167
    invoke-virtual {v13}, Lb0/b0;->g()Z

    .line 168
    .line 169
    .line 170
    move-result v14

    .line 171
    if-nez v14, :cond_8

    .line 172
    .line 173
    iget-boolean v14, v3, Lb0/Y;->g:Z

    .line 174
    .line 175
    if-nez v14, :cond_7

    .line 176
    .line 177
    invoke-virtual {v13}, Lb0/b0;->i()Z

    .line 178
    .line 179
    .line 180
    move-result v14

    .line 181
    if-nez v14, :cond_8

    .line 182
    .line 183
    :cond_7
    invoke-virtual {v13, v8}, Lb0/b0;->a(I)V

    .line 184
    .line 185
    .line 186
    move-object v10, v13

    .line 187
    goto/16 :goto_b

    .line 188
    .line 189
    :cond_8
    add-int/lit8 v12, v12, 0x1

    .line 190
    .line 191
    goto :goto_5

    .line 192
    :cond_9
    iget-object v10, v2, Landroidx/recyclerview/widget/RecyclerView;->e:LO/g;

    .line 193
    .line 194
    iget-object v10, v10, LO/g;->d:Ljava/lang/Object;

    .line 195
    .line 196
    check-cast v10, Ljava/util/ArrayList;

    .line 197
    .line 198
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 199
    .line 200
    .line 201
    move-result v12

    .line 202
    const/4 v13, 0x0

    .line 203
    :goto_6
    if-ge v13, v12, :cond_b

    .line 204
    .line 205
    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 206
    .line 207
    .line 208
    move-result-object v14

    .line 209
    check-cast v14, Landroid/view/View;

    .line 210
    .line 211
    invoke-static {v14}, Landroidx/recyclerview/widget/RecyclerView;->I(Landroid/view/View;)Lb0/b0;

    .line 212
    .line 213
    .line 214
    move-result-object v15

    .line 215
    invoke-virtual {v15}, Lb0/b0;->b()I

    .line 216
    .line 217
    .line 218
    move-result v5

    .line 219
    if-ne v5, v0, :cond_a

    .line 220
    .line 221
    invoke-virtual {v15}, Lb0/b0;->g()Z

    .line 222
    .line 223
    .line 224
    move-result v5

    .line 225
    if-nez v5, :cond_a

    .line 226
    .line 227
    invoke-virtual {v15}, Lb0/b0;->i()Z

    .line 228
    .line 229
    .line 230
    move-result v5

    .line 231
    if-nez v5, :cond_a

    .line 232
    .line 233
    goto :goto_7

    .line 234
    :cond_a
    add-int/lit8 v13, v13, 0x1

    .line 235
    .line 236
    goto :goto_6

    .line 237
    :cond_b
    const/4 v14, 0x0

    .line 238
    :goto_7
    if-eqz v14, :cond_11

    .line 239
    .line 240
    invoke-static {v14}, Landroidx/recyclerview/widget/RecyclerView;->I(Landroid/view/View;)Lb0/b0;

    .line 241
    .line 242
    .line 243
    move-result-object v5

    .line 244
    iget-object v10, v2, Landroidx/recyclerview/widget/RecyclerView;->e:LO/g;

    .line 245
    .line 246
    iget-object v12, v10, LO/g;->b:Ljava/lang/Object;

    .line 247
    .line 248
    check-cast v12, Lb0/C;

    .line 249
    .line 250
    iget-object v12, v12, Lb0/C;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 251
    .line 252
    invoke-virtual {v12, v14}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    .line 253
    .line 254
    .line 255
    move-result v12

    .line 256
    if-ltz v12, :cond_10

    .line 257
    .line 258
    iget-object v13, v10, LO/g;->c:Ljava/lang/Object;

    .line 259
    .line 260
    check-cast v13, Lb0/c;

    .line 261
    .line 262
    invoke-virtual {v13, v12}, Lb0/c;->d(I)Z

    .line 263
    .line 264
    .line 265
    move-result v15

    .line 266
    if-eqz v15, :cond_f

    .line 267
    .line 268
    invoke-virtual {v13, v12}, Lb0/c;->a(I)V

    .line 269
    .line 270
    .line 271
    invoke-virtual {v10, v14}, LO/g;->F(Landroid/view/View;)V

    .line 272
    .line 273
    .line 274
    iget-object v10, v2, Landroidx/recyclerview/widget/RecyclerView;->e:LO/g;

    .line 275
    .line 276
    iget-object v12, v10, LO/g;->b:Ljava/lang/Object;

    .line 277
    .line 278
    check-cast v12, Lb0/C;

    .line 279
    .line 280
    iget-object v12, v12, Lb0/C;->a:Landroidx/recyclerview/widget/RecyclerView;

    .line 281
    .line 282
    invoke-virtual {v12, v14}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    .line 283
    .line 284
    .line 285
    move-result v12

    .line 286
    const/4 v13, -0x1

    .line 287
    if-ne v12, v13, :cond_c

    .line 288
    .line 289
    :goto_8
    const/4 v12, -0x1

    .line 290
    goto :goto_9

    .line 291
    :cond_c
    iget-object v10, v10, LO/g;->c:Ljava/lang/Object;

    .line 292
    .line 293
    check-cast v10, Lb0/c;

    .line 294
    .line 295
    invoke-virtual {v10, v12}, Lb0/c;->d(I)Z

    .line 296
    .line 297
    .line 298
    move-result v15

    .line 299
    if-eqz v15, :cond_d

    .line 300
    .line 301
    goto :goto_8

    .line 302
    :cond_d
    invoke-virtual {v10, v12}, Lb0/c;->b(I)I

    .line 303
    .line 304
    .line 305
    move-result v10

    .line 306
    sub-int/2addr v12, v10

    .line 307
    :goto_9
    if-eq v12, v13, :cond_e

    .line 308
    .line 309
    iget-object v10, v2, Landroidx/recyclerview/widget/RecyclerView;->e:LO/g;

    .line 310
    .line 311
    invoke-virtual {v10, v12}, LO/g;->j(I)V

    .line 312
    .line 313
    .line 314
    invoke-virtual {v1, v14}, Lb0/S;->i(Landroid/view/View;)V

    .line 315
    .line 316
    .line 317
    const/16 v10, 0x2020

    .line 318
    .line 319
    invoke-virtual {v5, v10}, Lb0/b0;->a(I)V

    .line 320
    .line 321
    .line 322
    move-object v10, v5

    .line 323
    goto :goto_b

    .line 324
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 325
    .line 326
    new-instance v3, Ljava/lang/StringBuilder;

    .line 327
    .line 328
    const-string v4, "layout index should not be -1 after unhiding a view:"

    .line 329
    .line 330
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 331
    .line 332
    .line 333
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 334
    .line 335
    .line 336
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 337
    .line 338
    .line 339
    move-result-object v2

    .line 340
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 341
    .line 342
    .line 343
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 344
    .line 345
    .line 346
    move-result-object v2

    .line 347
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 348
    .line 349
    .line 350
    throw v0

    .line 351
    :cond_f
    new-instance v0, Ljava/lang/RuntimeException;

    .line 352
    .line 353
    new-instance v2, Ljava/lang/StringBuilder;

    .line 354
    .line 355
    const-string v3, "trying to unhide a view that was not hidden"

    .line 356
    .line 357
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 358
    .line 359
    .line 360
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 361
    .line 362
    .line 363
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 364
    .line 365
    .line 366
    move-result-object v2

    .line 367
    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 368
    .line 369
    .line 370
    throw v0

    .line 371
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 372
    .line 373
    new-instance v2, Ljava/lang/StringBuilder;

    .line 374
    .line 375
    const-string v3, "view is not a child, cannot hide "

    .line 376
    .line 377
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 378
    .line 379
    .line 380
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 381
    .line 382
    .line 383
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 384
    .line 385
    .line 386
    move-result-object v2

    .line 387
    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 388
    .line 389
    .line 390
    throw v0

    .line 391
    :cond_11
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 392
    .line 393
    .line 394
    move-result v5

    .line 395
    const/4 v10, 0x0

    .line 396
    :goto_a
    if-ge v10, v5, :cond_13

    .line 397
    .line 398
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 399
    .line 400
    .line 401
    move-result-object v12

    .line 402
    check-cast v12, Lb0/b0;

    .line 403
    .line 404
    invoke-virtual {v12}, Lb0/b0;->g()Z

    .line 405
    .line 406
    .line 407
    move-result v13

    .line 408
    if-nez v13, :cond_12

    .line 409
    .line 410
    invoke-virtual {v12}, Lb0/b0;->b()I

    .line 411
    .line 412
    .line 413
    move-result v13

    .line 414
    if-ne v13, v0, :cond_12

    .line 415
    .line 416
    invoke-virtual {v12}, Lb0/b0;->e()Z

    .line 417
    .line 418
    .line 419
    move-result v13

    .line 420
    if-nez v13, :cond_12

    .line 421
    .line 422
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 423
    .line 424
    .line 425
    move-object v10, v12

    .line 426
    goto :goto_b

    .line 427
    :cond_12
    add-int/lit8 v10, v10, 0x1

    .line 428
    .line 429
    goto :goto_a

    .line 430
    :cond_13
    const/4 v10, 0x0

    .line 431
    :goto_b
    if-eqz v10, :cond_1c

    .line 432
    .line 433
    invoke-virtual {v10}, Lb0/b0;->i()Z

    .line 434
    .line 435
    .line 436
    move-result v5

    .line 437
    if-eqz v5, :cond_14

    .line 438
    .line 439
    iget-boolean v5, v3, Lb0/Y;->g:Z

    .line 440
    .line 441
    goto :goto_c

    .line 442
    :cond_14
    iget v5, v10, Lb0/b0;->c:I

    .line 443
    .line 444
    if-ltz v5, :cond_1b

    .line 445
    .line 446
    iget-object v12, v2, Landroidx/recyclerview/widget/RecyclerView;->l:Lb0/D;

    .line 447
    .line 448
    invoke-virtual {v12}, Lb0/D;->a()I

    .line 449
    .line 450
    .line 451
    move-result v12

    .line 452
    if-ge v5, v12, :cond_1b

    .line 453
    .line 454
    iget-boolean v5, v3, Lb0/Y;->g:Z

    .line 455
    .line 456
    if-nez v5, :cond_16

    .line 457
    .line 458
    iget-object v5, v2, Landroidx/recyclerview/widget/RecyclerView;->l:Lb0/D;

    .line 459
    .line 460
    iget v12, v10, Lb0/b0;->c:I

    .line 461
    .line 462
    invoke-virtual {v5, v12}, Lb0/D;->c(I)I

    .line 463
    .line 464
    .line 465
    move-result v5

    .line 466
    iget v12, v10, Lb0/b0;->f:I

    .line 467
    .line 468
    if-eq v5, v12, :cond_16

    .line 469
    .line 470
    :cond_15
    const/4 v5, 0x0

    .line 471
    goto :goto_c

    .line 472
    :cond_16
    iget-object v5, v2, Landroidx/recyclerview/widget/RecyclerView;->l:Lb0/D;

    .line 473
    .line 474
    iget-boolean v12, v5, Lb0/D;->b:Z

    .line 475
    .line 476
    if-eqz v12, :cond_17

    .line 477
    .line 478
    iget-wide v12, v10, Lb0/b0;->e:J

    .line 479
    .line 480
    iget v14, v10, Lb0/b0;->c:I

    .line 481
    .line 482
    invoke-virtual {v5, v14}, Lb0/D;->b(I)J

    .line 483
    .line 484
    .line 485
    move-result-wide v14

    .line 486
    cmp-long v5, v12, v14

    .line 487
    .line 488
    if-nez v5, :cond_15

    .line 489
    .line 490
    :cond_17
    const/4 v5, 0x1

    .line 491
    :goto_c
    if-nez v5, :cond_1a

    .line 492
    .line 493
    const/4 v5, 0x4

    .line 494
    invoke-virtual {v10, v5}, Lb0/b0;->a(I)V

    .line 495
    .line 496
    .line 497
    invoke-virtual {v10}, Lb0/b0;->j()Z

    .line 498
    .line 499
    .line 500
    move-result v5

    .line 501
    if-eqz v5, :cond_18

    .line 502
    .line 503
    iget-object v5, v10, Lb0/b0;->a:Landroid/view/View;

    .line 504
    .line 505
    invoke-virtual {v2, v5, v6}, Landroidx/recyclerview/widget/RecyclerView;->removeDetachedView(Landroid/view/View;Z)V

    .line 506
    .line 507
    .line 508
    iget-object v5, v10, Lb0/b0;->n:Lb0/S;

    .line 509
    .line 510
    invoke-virtual {v5, v10}, Lb0/S;->k(Lb0/b0;)V

    .line 511
    .line 512
    .line 513
    goto :goto_d

    .line 514
    :cond_18
    invoke-virtual {v10}, Lb0/b0;->r()Z

    .line 515
    .line 516
    .line 517
    move-result v5

    .line 518
    if-eqz v5, :cond_19

    .line 519
    .line 520
    iget v5, v10, Lb0/b0;->j:I

    .line 521
    .line 522
    and-int/lit8 v5, v5, -0x21

    .line 523
    .line 524
    iput v5, v10, Lb0/b0;->j:I

    .line 525
    .line 526
    :cond_19
    :goto_d
    invoke-virtual {v1, v10}, Lb0/S;->h(Lb0/b0;)V

    .line 527
    .line 528
    .line 529
    const/4 v10, 0x0

    .line 530
    goto :goto_e

    .line 531
    :cond_1a
    const/4 v4, 0x1

    .line 532
    goto :goto_e

    .line 533
    :cond_1b
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    .line 534
    .line 535
    new-instance v3, Ljava/lang/StringBuilder;

    .line 536
    .line 537
    const-string v4, "Inconsistency detected. Invalid view holder adapter position"

    .line 538
    .line 539
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 540
    .line 541
    .line 542
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 543
    .line 544
    .line 545
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 546
    .line 547
    .line 548
    move-result-object v2

    .line 549
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 550
    .line 551
    .line 552
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 553
    .line 554
    .line 555
    move-result-object v2

    .line 556
    invoke-direct {v0, v2}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 557
    .line 558
    .line 559
    throw v0

    .line 560
    :cond_1c
    :goto_e
    const-wide/16 v17, 0x0

    .line 561
    .line 562
    const-wide v19, 0x7fffffffffffffffL

    .line 563
    .line 564
    .line 565
    .line 566
    .line 567
    if-nez v10, :cond_2f

    .line 568
    .line 569
    iget-object v12, v2, Landroidx/recyclerview/widget/RecyclerView;->d:Lb0/b;

    .line 570
    .line 571
    invoke-virtual {v12, v0, v6}, Lb0/b;->g(II)I

    .line 572
    .line 573
    .line 574
    move-result v12

    .line 575
    if-ltz v12, :cond_30

    .line 576
    .line 577
    iget-object v13, v2, Landroidx/recyclerview/widget/RecyclerView;->l:Lb0/D;

    .line 578
    .line 579
    invoke-virtual {v13}, Lb0/D;->a()I

    .line 580
    .line 581
    .line 582
    move-result v13

    .line 583
    if-ge v12, v13, :cond_30

    .line 584
    .line 585
    iget-object v13, v2, Landroidx/recyclerview/widget/RecyclerView;->l:Lb0/D;

    .line 586
    .line 587
    invoke-virtual {v13, v12}, Lb0/D;->c(I)I

    .line 588
    .line 589
    .line 590
    move-result v13

    .line 591
    iget-object v14, v2, Landroidx/recyclerview/widget/RecyclerView;->l:Lb0/D;

    .line 592
    .line 593
    iget-boolean v15, v14, Lb0/D;->b:Z

    .line 594
    .line 595
    if-eqz v15, :cond_24

    .line 596
    .line 597
    invoke-virtual {v14, v12}, Lb0/D;->b(I)J

    .line 598
    .line 599
    .line 600
    move-result-wide v14

    .line 601
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 602
    .line 603
    .line 604
    move-result v10

    .line 605
    sub-int/2addr v10, v7

    .line 606
    :goto_f
    if-ltz v10, :cond_20

    .line 607
    .line 608
    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 609
    .line 610
    .line 611
    move-result-object v21

    .line 612
    move-object/from16 v7, v21

    .line 613
    .line 614
    check-cast v7, Lb0/b0;

    .line 615
    .line 616
    iget-wide v5, v7, Lb0/b0;->e:J

    .line 617
    .line 618
    cmp-long v22, v5, v14

    .line 619
    .line 620
    if-nez v22, :cond_1f

    .line 621
    .line 622
    invoke-virtual {v7}, Lb0/b0;->r()Z

    .line 623
    .line 624
    .line 625
    move-result v5

    .line 626
    if-nez v5, :cond_1f

    .line 627
    .line 628
    iget v5, v7, Lb0/b0;->f:I

    .line 629
    .line 630
    if-ne v13, v5, :cond_1e

    .line 631
    .line 632
    invoke-virtual {v7, v8}, Lb0/b0;->a(I)V

    .line 633
    .line 634
    .line 635
    invoke-virtual {v7}, Lb0/b0;->i()Z

    .line 636
    .line 637
    .line 638
    move-result v5

    .line 639
    if-eqz v5, :cond_1d

    .line 640
    .line 641
    iget-boolean v5, v3, Lb0/Y;->g:Z

    .line 642
    .line 643
    if-nez v5, :cond_1d

    .line 644
    .line 645
    const/16 v5, 0xe

    .line 646
    .line 647
    const/4 v6, 0x2

    .line 648
    invoke-virtual {v7, v6, v5}, Lb0/b0;->o(II)V

    .line 649
    .line 650
    .line 651
    :cond_1d
    move-object v10, v7

    .line 652
    goto :goto_11

    .line 653
    :cond_1e
    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 654
    .line 655
    .line 656
    iget-object v5, v7, Lb0/b0;->a:Landroid/view/View;

    .line 657
    .line 658
    const/4 v6, 0x0

    .line 659
    invoke-virtual {v2, v5, v6}, Landroidx/recyclerview/widget/RecyclerView;->removeDetachedView(Landroid/view/View;Z)V

    .line 660
    .line 661
    .line 662
    invoke-static {v5}, Landroidx/recyclerview/widget/RecyclerView;->I(Landroid/view/View;)Lb0/b0;

    .line 663
    .line 664
    .line 665
    move-result-object v5

    .line 666
    const/4 v7, 0x0

    .line 667
    iput-object v7, v5, Lb0/b0;->n:Lb0/S;

    .line 668
    .line 669
    iput-boolean v6, v5, Lb0/b0;->o:Z

    .line 670
    .line 671
    iget v6, v5, Lb0/b0;->j:I

    .line 672
    .line 673
    and-int/lit8 v6, v6, -0x21

    .line 674
    .line 675
    iput v6, v5, Lb0/b0;->j:I

    .line 676
    .line 677
    invoke-virtual {v1, v5}, Lb0/S;->h(Lb0/b0;)V

    .line 678
    .line 679
    .line 680
    :cond_1f
    add-int/lit8 v10, v10, -0x1

    .line 681
    .line 682
    const/4 v6, 0x0

    .line 683
    const/4 v7, 0x1

    .line 684
    goto :goto_f

    .line 685
    :cond_20
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 686
    .line 687
    .line 688
    move-result v5

    .line 689
    const/4 v6, 0x1

    .line 690
    sub-int/2addr v5, v6

    .line 691
    :goto_10
    if-ltz v5, :cond_22

    .line 692
    .line 693
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 694
    .line 695
    .line 696
    move-result-object v6

    .line 697
    check-cast v6, Lb0/b0;

    .line 698
    .line 699
    iget-wide v7, v6, Lb0/b0;->e:J

    .line 700
    .line 701
    cmp-long v10, v7, v14

    .line 702
    .line 703
    if-nez v10, :cond_23

    .line 704
    .line 705
    invoke-virtual {v6}, Lb0/b0;->e()Z

    .line 706
    .line 707
    .line 708
    move-result v7

    .line 709
    if-nez v7, :cond_23

    .line 710
    .line 711
    iget v7, v6, Lb0/b0;->f:I

    .line 712
    .line 713
    if-ne v13, v7, :cond_21

    .line 714
    .line 715
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 716
    .line 717
    .line 718
    move-object v10, v6

    .line 719
    goto :goto_11

    .line 720
    :cond_21
    invoke-virtual {v1, v5}, Lb0/S;->f(I)V

    .line 721
    .line 722
    .line 723
    :cond_22
    const/4 v10, 0x0

    .line 724
    goto :goto_11

    .line 725
    :cond_23
    add-int/lit8 v5, v5, -0x1

    .line 726
    .line 727
    goto :goto_10

    .line 728
    :goto_11
    if-eqz v10, :cond_24

    .line 729
    .line 730
    iput v12, v10, Lb0/b0;->c:I

    .line 731
    .line 732
    const/4 v4, 0x1

    .line 733
    :cond_24
    if-nez v10, :cond_28

    .line 734
    .line 735
    invoke-virtual/range {p0 .. p0}, Lb0/S;->c()Lb0/Q;

    .line 736
    .line 737
    .line 738
    move-result-object v5

    .line 739
    iget-object v5, v5, Lb0/Q;->a:Landroid/util/SparseArray;

    .line 740
    .line 741
    invoke-virtual {v5, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 742
    .line 743
    .line 744
    move-result-object v5

    .line 745
    check-cast v5, Lb0/P;

    .line 746
    .line 747
    if-eqz v5, :cond_26

    .line 748
    .line 749
    iget-object v5, v5, Lb0/P;->a:Ljava/util/ArrayList;

    .line 750
    .line 751
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    .line 752
    .line 753
    .line 754
    move-result v6

    .line 755
    if-nez v6, :cond_26

    .line 756
    .line 757
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 758
    .line 759
    .line 760
    move-result v6

    .line 761
    const/4 v7, 0x1

    .line 762
    sub-int/2addr v6, v7

    .line 763
    :goto_12
    if-ltz v6, :cond_26

    .line 764
    .line 765
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 766
    .line 767
    .line 768
    move-result-object v7

    .line 769
    check-cast v7, Lb0/b0;

    .line 770
    .line 771
    invoke-virtual {v7}, Lb0/b0;->e()Z

    .line 772
    .line 773
    .line 774
    move-result v7

    .line 775
    if-nez v7, :cond_25

    .line 776
    .line 777
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 778
    .line 779
    .line 780
    move-result-object v5

    .line 781
    move-object v7, v5

    .line 782
    check-cast v7, Lb0/b0;

    .line 783
    .line 784
    goto :goto_13

    .line 785
    :cond_25
    add-int/lit8 v6, v6, -0x1

    .line 786
    .line 787
    goto :goto_12

    .line 788
    :cond_26
    const/4 v7, 0x0

    .line 789
    :goto_13
    if-eqz v7, :cond_27

    .line 790
    .line 791
    invoke-virtual {v7}, Lb0/b0;->n()V

    .line 792
    .line 793
    .line 794
    sget-boolean v5, Landroidx/recyclerview/widget/RecyclerView;->v0:Z

    .line 795
    .line 796
    if-eqz v5, :cond_27

    .line 797
    .line 798
    iget-object v5, v7, Lb0/b0;->a:Landroid/view/View;

    .line 799
    .line 800
    instance-of v6, v5, Landroid/view/ViewGroup;

    .line 801
    .line 802
    if-eqz v6, :cond_27

    .line 803
    .line 804
    check-cast v5, Landroid/view/ViewGroup;

    .line 805
    .line 806
    const/4 v6, 0x0

    .line 807
    invoke-static {v5, v6}, Lb0/S;->d(Landroid/view/ViewGroup;Z)V

    .line 808
    .line 809
    .line 810
    :cond_27
    move-object v10, v7

    .line 811
    :cond_28
    if-nez v10, :cond_2f

    .line 812
    .line 813
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J

    .line 814
    .line 815
    .line 816
    move-result-wide v5

    .line 817
    cmp-long v7, p2, v19

    .line 818
    .line 819
    if-eqz v7, :cond_2b

    .line 820
    .line 821
    iget-object v7, v1, Lb0/S;->g:Lb0/Q;

    .line 822
    .line 823
    invoke-virtual {v7, v13}, Lb0/Q;->a(I)Lb0/P;

    .line 824
    .line 825
    .line 826
    move-result-object v7

    .line 827
    iget-wide v7, v7, Lb0/P;->c:J

    .line 828
    .line 829
    cmp-long v9, v7, v17

    .line 830
    .line 831
    if-eqz v9, :cond_2a

    .line 832
    .line 833
    add-long/2addr v7, v5

    .line 834
    cmp-long v9, v7, p2

    .line 835
    .line 836
    if-gez v9, :cond_29

    .line 837
    .line 838
    goto :goto_14

    .line 839
    :cond_29
    const/4 v7, 0x0

    .line 840
    goto :goto_15

    .line 841
    :cond_2a
    :goto_14
    const/4 v7, 0x1

    .line 842
    :goto_15
    if-nez v7, :cond_2b

    .line 843
    .line 844
    const/4 v7, 0x0

    .line 845
    return-object v7

    .line 846
    :cond_2b
    const/4 v7, 0x0

    .line 847
    iget-object v8, v2, Landroidx/recyclerview/widget/RecyclerView;->l:Lb0/D;

    .line 848
    .line 849
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 850
    .line 851
    .line 852
    :try_start_0
    const-string v9, "RV CreateView"

    .line 853
    .line 854
    invoke-static {v9}, LH/k;->a(Ljava/lang/String;)V

    .line 855
    .line 856
    .line 857
    invoke-virtual {v8, v2, v13}, Lb0/D;->e(Landroid/view/ViewGroup;I)Lb0/b0;

    .line 858
    .line 859
    .line 860
    move-result-object v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 861
    iget-object v8, v10, Lb0/b0;->a:Landroid/view/View;

    .line 862
    .line 863
    :try_start_1
    invoke-virtual {v8}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 864
    .line 865
    .line 866
    move-result-object v9

    .line 867
    if-nez v9, :cond_2e

    .line 868
    .line 869
    iput v13, v10, Lb0/b0;->f:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 870
    .line 871
    invoke-static {}, LH/k;->b()V

    .line 872
    .line 873
    .line 874
    sget-boolean v9, Landroidx/recyclerview/widget/RecyclerView;->y0:Z

    .line 875
    .line 876
    if-eqz v9, :cond_2c

    .line 877
    .line 878
    invoke-static {v8}, Landroidx/recyclerview/widget/RecyclerView;->D(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;

    .line 879
    .line 880
    .line 881
    move-result-object v8

    .line 882
    if-eqz v8, :cond_2c

    .line 883
    .line 884
    new-instance v9, Ljava/lang/ref/WeakReference;

    .line 885
    .line 886
    invoke-direct {v9, v8}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 887
    .line 888
    .line 889
    iput-object v9, v10, Lb0/b0;->b:Ljava/lang/ref/WeakReference;

    .line 890
    .line 891
    :cond_2c
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J

    .line 892
    .line 893
    .line 894
    move-result-wide v8

    .line 895
    iget-object v11, v1, Lb0/S;->g:Lb0/Q;

    .line 896
    .line 897
    sub-long/2addr v8, v5

    .line 898
    invoke-virtual {v11, v13}, Lb0/Q;->a(I)Lb0/P;

    .line 899
    .line 900
    .line 901
    move-result-object v5

    .line 902
    iget-wide v11, v5, Lb0/P;->c:J

    .line 903
    .line 904
    cmp-long v6, v11, v17

    .line 905
    .line 906
    if-nez v6, :cond_2d

    .line 907
    .line 908
    goto :goto_16

    .line 909
    :cond_2d
    const-wide/16 v13, 0x4

    .line 910
    .line 911
    div-long/2addr v11, v13

    .line 912
    const-wide/16 v15, 0x3

    .line 913
    .line 914
    mul-long v11, v11, v15

    .line 915
    .line 916
    div-long/2addr v8, v13

    .line 917
    add-long/2addr v8, v11

    .line 918
    :goto_16
    iput-wide v8, v5, Lb0/P;->c:J

    .line 919
    .line 920
    goto :goto_18

    .line 921
    :catchall_0
    move-exception v0

    .line 922
    goto :goto_17

    .line 923
    :cond_2e
    :try_start_2
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 924
    .line 925
    const-string v2, "ViewHolder views must not be attached when created. Ensure that you are not passing \'true\' to the attachToRoot parameter of LayoutInflater.inflate(..., boolean attachToRoot)"

    .line 926
    .line 927
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 928
    .line 929
    .line 930
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 931
    :goto_17
    invoke-static {}, LH/k;->b()V

    .line 932
    .line 933
    .line 934
    throw v0

    .line 935
    :cond_2f
    const/4 v7, 0x0

    .line 936
    goto :goto_18

    .line 937
    :cond_30
    new-instance v4, Ljava/lang/IndexOutOfBoundsException;

    .line 938
    .line 939
    new-instance v5, Ljava/lang/StringBuilder;

    .line 940
    .line 941
    const-string v6, "Inconsistency detected. Invalid item position "

    .line 942
    .line 943
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 944
    .line 945
    .line 946
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 947
    .line 948
    .line 949
    const-string v0, "(offset:"

    .line 950
    .line 951
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 952
    .line 953
    .line 954
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 955
    .line 956
    .line 957
    const-string v0, ").state:"

    .line 958
    .line 959
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 960
    .line 961
    .line 962
    invoke-virtual {v3}, Lb0/Y;->b()I

    .line 963
    .line 964
    .line 965
    move-result v0

    .line 966
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 967
    .line 968
    .line 969
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 970
    .line 971
    .line 972
    move-result-object v0

    .line 973
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 974
    .line 975
    .line 976
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 977
    .line 978
    .line 979
    move-result-object v0

    .line 980
    invoke-direct {v4, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 981
    .line 982
    .line 983
    throw v4

    .line 984
    :goto_18
    if-eqz v4, :cond_31

    .line 985
    .line 986
    iget-boolean v5, v3, Lb0/Y;->g:Z

    .line 987
    .line 988
    if-nez v5, :cond_31

    .line 989
    .line 990
    const/16 v5, 0x2000

    .line 991
    .line 992
    invoke-virtual {v10, v5}, Lb0/b0;->d(I)Z

    .line 993
    .line 994
    .line 995
    move-result v6

    .line 996
    if-eqz v6, :cond_31

    .line 997
    .line 998
    const/4 v6, 0x0

    .line 999
    invoke-virtual {v10, v6, v5}, Lb0/b0;->o(II)V

    .line 1000
    .line 1001
    .line 1002
    iget-boolean v5, v3, Lb0/Y;->j:Z

    .line 1003
    .line 1004
    if-eqz v5, :cond_31

    .line 1005
    .line 1006
    invoke-static {v10}, Lb0/H;->b(Lb0/b0;)V

    .line 1007
    .line 1008
    .line 1009
    iget-object v5, v2, Landroidx/recyclerview/widget/RecyclerView;->J:Lb0/H;

    .line 1010
    .line 1011
    invoke-virtual {v10}, Lb0/b0;->c()Ljava/util/List;

    .line 1012
    .line 1013
    .line 1014
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1015
    .line 1016
    .line 1017
    new-instance v5, LL/t;

    .line 1018
    .line 1019
    invoke-direct {v5}, LL/t;-><init>()V

    .line 1020
    .line 1021
    .line 1022
    invoke-virtual {v5, v10}, LL/t;->a(Lb0/b0;)V

    .line 1023
    .line 1024
    .line 1025
    invoke-virtual {v2, v10, v5}, Landroidx/recyclerview/widget/RecyclerView;->V(Lb0/b0;LL/t;)V

    .line 1026
    .line 1027
    .line 1028
    :cond_31
    iget-boolean v5, v3, Lb0/Y;->g:Z

    .line 1029
    .line 1030
    iget-object v6, v10, Lb0/b0;->a:Landroid/view/View;

    .line 1031
    .line 1032
    if-eqz v5, :cond_32

    .line 1033
    .line 1034
    invoke-virtual {v10}, Lb0/b0;->f()Z

    .line 1035
    .line 1036
    .line 1037
    move-result v5

    .line 1038
    if-eqz v5, :cond_32

    .line 1039
    .line 1040
    iput v0, v10, Lb0/b0;->g:I

    .line 1041
    .line 1042
    goto :goto_1a

    .line 1043
    :cond_32
    invoke-virtual {v10}, Lb0/b0;->f()Z

    .line 1044
    .line 1045
    .line 1046
    move-result v5

    .line 1047
    if-eqz v5, :cond_35

    .line 1048
    .line 1049
    iget v5, v10, Lb0/b0;->j:I

    .line 1050
    .line 1051
    const/4 v8, 0x2

    .line 1052
    and-int/2addr v5, v8

    .line 1053
    if-eqz v5, :cond_33

    .line 1054
    .line 1055
    const/4 v5, 0x1

    .line 1056
    goto :goto_19

    .line 1057
    :cond_33
    const/4 v5, 0x0

    .line 1058
    :goto_19
    if-nez v5, :cond_35

    .line 1059
    .line 1060
    invoke-virtual {v10}, Lb0/b0;->g()Z

    .line 1061
    .line 1062
    .line 1063
    move-result v5

    .line 1064
    if-eqz v5, :cond_34

    .line 1065
    .line 1066
    goto :goto_1b

    .line 1067
    :cond_34
    :goto_1a
    const/4 v0, 0x0

    .line 1068
    const/4 v5, 0x1

    .line 1069
    const/4 v8, 0x0

    .line 1070
    goto/16 :goto_22

    .line 1071
    .line 1072
    :cond_35
    :goto_1b
    iget-object v5, v2, Landroidx/recyclerview/widget/RecyclerView;->d:Lb0/b;

    .line 1073
    .line 1074
    const/4 v8, 0x0

    .line 1075
    invoke-virtual {v5, v0, v8}, Lb0/b;->g(II)I

    .line 1076
    .line 1077
    .line 1078
    move-result v5

    .line 1079
    iput-object v2, v10, Lb0/b0;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 1080
    .line 1081
    iget v9, v10, Lb0/b0;->f:I

    .line 1082
    .line 1083
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J

    .line 1084
    .line 1085
    .line 1086
    move-result-wide v11

    .line 1087
    cmp-long v13, p2, v19

    .line 1088
    .line 1089
    if-eqz v13, :cond_37

    .line 1090
    .line 1091
    iget-object v13, v1, Lb0/S;->g:Lb0/Q;

    .line 1092
    .line 1093
    invoke-virtual {v13, v9}, Lb0/Q;->a(I)Lb0/P;

    .line 1094
    .line 1095
    .line 1096
    move-result-object v9

    .line 1097
    iget-wide v13, v9, Lb0/P;->d:J

    .line 1098
    .line 1099
    cmp-long v9, v13, v17

    .line 1100
    .line 1101
    if-eqz v9, :cond_37

    .line 1102
    .line 1103
    add-long/2addr v13, v11

    .line 1104
    cmp-long v9, v13, p2

    .line 1105
    .line 1106
    if-gez v9, :cond_36

    .line 1107
    .line 1108
    goto :goto_1c

    .line 1109
    :cond_36
    const/4 v0, 0x0

    .line 1110
    const/4 v5, 0x1

    .line 1111
    goto/16 :goto_22

    .line 1112
    .line 1113
    :cond_37
    :goto_1c
    iget-object v9, v2, Landroidx/recyclerview/widget/RecyclerView;->l:Lb0/D;

    .line 1114
    .line 1115
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1116
    .line 1117
    .line 1118
    iput v5, v10, Lb0/b0;->c:I

    .line 1119
    .line 1120
    iget-boolean v13, v9, Lb0/D;->b:Z

    .line 1121
    .line 1122
    if-eqz v13, :cond_38

    .line 1123
    .line 1124
    invoke-virtual {v9, v5}, Lb0/D;->b(I)J

    .line 1125
    .line 1126
    .line 1127
    move-result-wide v13

    .line 1128
    iput-wide v13, v10, Lb0/b0;->e:J

    .line 1129
    .line 1130
    :cond_38
    const/16 v13, 0x207

    .line 1131
    .line 1132
    const/4 v14, 0x1

    .line 1133
    invoke-virtual {v10, v14, v13}, Lb0/b0;->o(II)V

    .line 1134
    .line 1135
    .line 1136
    const-string v13, "RV OnBindView"

    .line 1137
    .line 1138
    invoke-static {v13}, LH/k;->a(Ljava/lang/String;)V

    .line 1139
    .line 1140
    .line 1141
    invoke-virtual {v10}, Lb0/b0;->c()Ljava/util/List;

    .line 1142
    .line 1143
    .line 1144
    invoke-virtual {v9, v10, v5}, Lb0/D;->d(Lb0/b0;I)V

    .line 1145
    .line 1146
    .line 1147
    iget-object v5, v10, Lb0/b0;->k:Ljava/util/ArrayList;

    .line 1148
    .line 1149
    if-eqz v5, :cond_39

    .line 1150
    .line 1151
    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 1152
    .line 1153
    .line 1154
    :cond_39
    iget v5, v10, Lb0/b0;->j:I

    .line 1155
    .line 1156
    and-int/lit16 v5, v5, -0x401

    .line 1157
    .line 1158
    iput v5, v10, Lb0/b0;->j:I

    .line 1159
    .line 1160
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 1161
    .line 1162
    .line 1163
    move-result-object v5

    .line 1164
    instance-of v9, v5, Lb0/M;

    .line 1165
    .line 1166
    if-eqz v9, :cond_3a

    .line 1167
    .line 1168
    check-cast v5, Lb0/M;

    .line 1169
    .line 1170
    const/4 v9, 0x1

    .line 1171
    iput-boolean v9, v5, Lb0/M;->c:Z

    .line 1172
    .line 1173
    :cond_3a
    invoke-static {}, LH/k;->b()V

    .line 1174
    .line 1175
    .line 1176
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J

    .line 1177
    .line 1178
    .line 1179
    move-result-wide v13

    .line 1180
    iget-object v5, v1, Lb0/S;->g:Lb0/Q;

    .line 1181
    .line 1182
    iget v9, v10, Lb0/b0;->f:I

    .line 1183
    .line 1184
    sub-long/2addr v13, v11

    .line 1185
    invoke-virtual {v5, v9}, Lb0/Q;->a(I)Lb0/P;

    .line 1186
    .line 1187
    .line 1188
    move-result-object v5

    .line 1189
    iget-wide v11, v5, Lb0/P;->d:J

    .line 1190
    .line 1191
    cmp-long v9, v11, v17

    .line 1192
    .line 1193
    if-nez v9, :cond_3b

    .line 1194
    .line 1195
    goto :goto_1d

    .line 1196
    :cond_3b
    const-wide/16 v15, 0x4

    .line 1197
    .line 1198
    div-long/2addr v11, v15

    .line 1199
    const-wide/16 v17, 0x3

    .line 1200
    .line 1201
    mul-long v11, v11, v17

    .line 1202
    .line 1203
    div-long/2addr v13, v15

    .line 1204
    add-long/2addr v13, v11

    .line 1205
    :goto_1d
    iput-wide v13, v5, Lb0/P;->d:J

    .line 1206
    .line 1207
    iget-object v5, v2, Landroidx/recyclerview/widget/RecyclerView;->z:Landroid/view/accessibility/AccessibilityManager;

    .line 1208
    .line 1209
    if-eqz v5, :cond_3c

    .line 1210
    .line 1211
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    .line 1212
    .line 1213
    .line 1214
    move-result v5

    .line 1215
    if-eqz v5, :cond_3c

    .line 1216
    .line 1217
    const/4 v5, 0x1

    .line 1218
    goto :goto_1e

    .line 1219
    :cond_3c
    const/4 v5, 0x0

    .line 1220
    :goto_1e
    if-eqz v5, :cond_42

    .line 1221
    .line 1222
    invoke-static {v6}, LL/Z;->k(Landroid/view/View;)I

    .line 1223
    .line 1224
    .line 1225
    move-result v5

    .line 1226
    if-nez v5, :cond_3d

    .line 1227
    .line 1228
    const/4 v5, 0x1

    .line 1229
    invoke-static {v6, v5}, LL/Z;->N(Landroid/view/View;I)V

    .line 1230
    .line 1231
    .line 1232
    goto :goto_1f

    .line 1233
    :cond_3d
    const/4 v5, 0x1

    .line 1234
    :goto_1f
    iget-object v9, v2, Landroidx/recyclerview/widget/RecyclerView;->l0:Lb0/d0;

    .line 1235
    .line 1236
    if-nez v9, :cond_3e

    .line 1237
    .line 1238
    goto :goto_21

    .line 1239
    :cond_3e
    invoke-virtual {v9}, Lb0/d0;->j()LL/c;

    .line 1240
    .line 1241
    .line 1242
    move-result-object v9

    .line 1243
    instance-of v11, v9, Lb0/c0;

    .line 1244
    .line 1245
    if-eqz v11, :cond_41

    .line 1246
    .line 1247
    move-object v11, v9

    .line 1248
    check-cast v11, Lb0/c0;

    .line 1249
    .line 1250
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1251
    .line 1252
    .line 1253
    invoke-static {v6}, LL/Z;->e(Landroid/view/View;)Landroid/view/View$AccessibilityDelegate;

    .line 1254
    .line 1255
    .line 1256
    move-result-object v12

    .line 1257
    if-nez v12, :cond_3f

    .line 1258
    .line 1259
    goto :goto_20

    .line 1260
    :cond_3f
    instance-of v7, v12, LL/a;

    .line 1261
    .line 1262
    if-eqz v7, :cond_40

    .line 1263
    .line 1264
    check-cast v12, LL/a;

    .line 1265
    .line 1266
    iget-object v7, v12, LL/a;->a:LL/c;

    .line 1267
    .line 1268
    goto :goto_20

    .line 1269
    :cond_40
    new-instance v7, LL/c;

    .line 1270
    .line 1271
    invoke-direct {v7, v12}, LL/c;-><init>(Landroid/view/View$AccessibilityDelegate;)V

    .line 1272
    .line 1273
    .line 1274
    :goto_20
    if-eqz v7, :cond_41

    .line 1275
    .line 1276
    if-eq v7, v11, :cond_41

    .line 1277
    .line 1278
    iget-object v11, v11, Lb0/c0;->e:Ljava/util/WeakHashMap;

    .line 1279
    .line 1280
    invoke-virtual {v11, v6, v7}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1281
    .line 1282
    .line 1283
    :cond_41
    invoke-static {v6, v9}, LL/Z;->I(Landroid/view/View;LL/c;)V

    .line 1284
    .line 1285
    .line 1286
    goto :goto_21

    .line 1287
    :cond_42
    const/4 v5, 0x1

    .line 1288
    :goto_21
    iget-boolean v3, v3, Lb0/Y;->g:Z

    .line 1289
    .line 1290
    if-eqz v3, :cond_43

    .line 1291
    .line 1292
    iput v0, v10, Lb0/b0;->g:I

    .line 1293
    .line 1294
    :cond_43
    const/4 v0, 0x1

    .line 1295
    :goto_22
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 1296
    .line 1297
    .line 1298
    move-result-object v3

    .line 1299
    if-nez v3, :cond_44

    .line 1300
    .line 1301
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 1302
    .line 1303
    .line 1304
    move-result-object v2

    .line 1305
    check-cast v2, Lb0/M;

    .line 1306
    .line 1307
    invoke-virtual {v6, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1308
    .line 1309
    .line 1310
    goto :goto_23

    .line 1311
    :cond_44
    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z

    .line 1312
    .line 1313
    .line 1314
    move-result v7

    .line 1315
    if-nez v7, :cond_45

    .line 1316
    .line 1317
    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;

    .line 1318
    .line 1319
    .line 1320
    move-result-object v2

    .line 1321
    check-cast v2, Lb0/M;

    .line 1322
    .line 1323
    invoke-virtual {v6, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1324
    .line 1325
    .line 1326
    goto :goto_23

    .line 1327
    :cond_45
    move-object v2, v3

    .line 1328
    check-cast v2, Lb0/M;

    .line 1329
    .line 1330
    :goto_23
    iput-object v10, v2, Lb0/M;->a:Lb0/b0;

    .line 1331
    .line 1332
    if-eqz v4, :cond_46

    .line 1333
    .line 1334
    if-eqz v0, :cond_46

    .line 1335
    .line 1336
    const/4 v6, 0x1

    .line 1337
    goto :goto_24

    .line 1338
    :cond_46
    const/4 v6, 0x0

    .line 1339
    :goto_24
    iput-boolean v6, v2, Lb0/M;->d:Z

    .line 1340
    .line 1341
    return-object v10

    .line 1342
    :cond_47
    new-instance v3, Ljava/lang/IndexOutOfBoundsException;

    .line 1343
    .line 1344
    new-instance v4, Ljava/lang/StringBuilder;

    .line 1345
    .line 1346
    const-string v5, "Invalid item position "

    .line 1347
    .line 1348
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1349
    .line 1350
    .line 1351
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1352
    .line 1353
    .line 1354
    const-string v5, "("

    .line 1355
    .line 1356
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1357
    .line 1358
    .line 1359
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1360
    .line 1361
    .line 1362
    const-string v0, "). Item count:"

    .line 1363
    .line 1364
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1365
    .line 1366
    .line 1367
    iget-object v0, v2, Landroidx/recyclerview/widget/RecyclerView;->e0:Lb0/Y;

    .line 1368
    .line 1369
    invoke-virtual {v0}, Lb0/Y;->b()I

    .line 1370
    .line 1371
    .line 1372
    move-result v0

    .line 1373
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1374
    .line 1375
    .line 1376
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->y()Ljava/lang/String;

    .line 1377
    .line 1378
    .line 1379
    move-result-object v0

    .line 1380
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1381
    .line 1382
    .line 1383
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1384
    .line 1385
    .line 1386
    move-result-object v0

    .line 1387
    invoke-direct {v3, v0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 1388
    .line 1389
    .line 1390
    goto :goto_26

    .line 1391
    :goto_25
    throw v3

    .line 1392
    :goto_26
    goto :goto_25
.end method

.method public final k(Lb0/b0;)V
    .locals 1

    .line 1
    iget-boolean v0, p1, Lb0/b0;->o:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lb0/S;->b:Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    iget-object v0, p0, Lb0/S;->a:Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    :goto_0
    const/4 v0, 0x0

    .line 17
    iput-object v0, p1, Lb0/b0;->n:Lb0/S;

    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p1, Lb0/b0;->o:Z

    .line 21
    .line 22
    iget v0, p1, Lb0/b0;->j:I

    .line 23
    .line 24
    and-int/lit8 v0, v0, -0x21

    .line 25
    .line 26
    iput v0, p1, Lb0/b0;->j:I

    .line 27
    .line 28
    return-void
.end method

.method public final l()V
    .locals 4

    .line 1
    iget-object v0, p0, Lb0/S;->h:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->m:Lb0/L;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget v0, v0, Lb0/L;->j:I

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 v0, 0x0

    .line 11
    :goto_0
    iget v1, p0, Lb0/S;->e:I

    .line 12
    .line 13
    add-int/2addr v1, v0

    .line 14
    iput v1, p0, Lb0/S;->f:I

    .line 15
    .line 16
    iget-object v0, p0, Lb0/S;->c:Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    add-int/lit8 v1, v1, -0x1

    .line 23
    .line 24
    :goto_1
    if-ltz v1, :cond_1

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    iget v3, p0, Lb0/S;->f:I

    .line 31
    .line 32
    if-le v2, v3, :cond_1

    .line 33
    .line 34
    invoke-virtual {p0, v1}, Lb0/S;->f(I)V

    .line 35
    .line 36
    .line 37
    add-int/lit8 v1, v1, -0x1

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_1
    return-void
.end method
