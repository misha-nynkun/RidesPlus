.class public final Le1/j;
.super Li0/a;
.source "SourceFile"


# instance fields
.field public final b:Landroidx/fragment/app/E;

.field public c:Landroidx/fragment/app/a;

.field public d:Landroidx/fragment/app/p;

.field public e:Z

.field public f:Landroidx/fragment/app/p;

.field public final g:Lorg/suchacharmthing/rides/CardActivity;

.field public final h:Le1/c;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/E;Lorg/suchacharmthing/rides/CardActivity;Le1/c;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Li0/a;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Le1/j;->c:Landroidx/fragment/app/a;

    .line 6
    .line 7
    iput-object v0, p0, Le1/j;->d:Landroidx/fragment/app/p;

    .line 8
    .line 9
    iput-object p1, p0, Le1/j;->b:Landroidx/fragment/app/E;

    .line 10
    .line 11
    iput-object p2, p0, Le1/j;->g:Lorg/suchacharmthing/rides/CardActivity;

    .line 12
    .line 13
    iput-object p3, p0, Le1/j;->h:Le1/c;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final a(Landroidx/fragment/app/p;)V
    .locals 3

    .line 1
    iget-object v0, p0, Le1/j;->c:Landroidx/fragment/app/a;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Le1/j;->b:Landroidx/fragment/app/E;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    new-instance v1, Landroidx/fragment/app/a;

    .line 11
    .line 12
    invoke-direct {v1, v0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/E;)V

    .line 13
    .line 14
    .line 15
    iput-object v1, p0, Le1/j;->c:Landroidx/fragment/app/a;

    .line 16
    .line 17
    :cond_0
    iget-object v0, p0, Le1/j;->c:Landroidx/fragment/app/a;

    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    iget-object v1, p1, Landroidx/fragment/app/p;->s:Landroidx/fragment/app/E;

    .line 23
    .line 24
    if-eqz v1, :cond_2

    .line 25
    .line 26
    iget-object v2, v0, Landroidx/fragment/app/a;->q:Landroidx/fragment/app/E;

    .line 27
    .line 28
    if-ne v1, v2, :cond_1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 32
    .line 33
    new-instance v1, Ljava/lang/StringBuilder;

    .line 34
    .line 35
    const-string v2, "Cannot detach Fragment attached to a different FragmentManager. Fragment "

    .line 36
    .line 37
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1}, Landroidx/fragment/app/p;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    const-string p1, " is already attached to a FragmentManager."

    .line 48
    .line 49
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    throw v0

    .line 60
    :cond_2
    :goto_0
    new-instance v1, Landroidx/fragment/app/K;

    .line 61
    .line 62
    const/4 v2, 0x6

    .line 63
    invoke-direct {v1, v2, p1}, Landroidx/fragment/app/K;-><init>(ILandroidx/fragment/app/p;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, v1}, Landroidx/fragment/app/a;->b(Landroidx/fragment/app/K;)V

    .line 67
    .line 68
    .line 69
    iget-object v0, p0, Le1/j;->d:Landroidx/fragment/app/p;

    .line 70
    .line 71
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result p1

    .line 75
    if-eqz p1, :cond_3

    .line 76
    .line 77
    const/4 p1, 0x0

    .line 78
    iput-object p1, p0, Le1/j;->d:Landroidx/fragment/app/p;

    .line 79
    .line 80
    :cond_3
    return-void
.end method

.method public final b()V
    .locals 7

    .line 1
    iget-object v0, p0, Le1/j;->c:Landroidx/fragment/app/a;

    .line 2
    .line 3
    if-eqz v0, :cond_4

    .line 4
    .line 5
    iget-boolean v1, p0, Le1/j;->e:Z

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_3

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    const/4 v3, 0x1

    .line 12
    :try_start_0
    iput-boolean v3, p0, Le1/j;->e:Z

    .line 13
    .line 14
    iget-boolean v4, v0, Landroidx/fragment/app/a;->g:Z

    .line 15
    .line 16
    if-nez v4, :cond_2

    .line 17
    .line 18
    iput-boolean v1, v0, Landroidx/fragment/app/a;->h:Z

    .line 19
    .line 20
    iget-object v4, v0, Landroidx/fragment/app/a;->q:Landroidx/fragment/app/E;

    .line 21
    .line 22
    iget-object v5, v4, Landroidx/fragment/app/E;->n:Landroidx/fragment/app/s;

    .line 23
    .line 24
    if-eqz v5, :cond_1

    .line 25
    .line 26
    iget-boolean v5, v4, Landroidx/fragment/app/E;->A:Z

    .line 27
    .line 28
    if-eqz v5, :cond_0

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    invoke-virtual {v4, v3}, Landroidx/fragment/app/E;->w(Z)V

    .line 32
    .line 33
    .line 34
    iget-object v5, v4, Landroidx/fragment/app/E;->C:Ljava/util/ArrayList;

    .line 35
    .line 36
    iget-object v6, v4, Landroidx/fragment/app/E;->D:Ljava/util/ArrayList;

    .line 37
    .line 38
    invoke-virtual {v0, v5, v6}, Landroidx/fragment/app/a;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    .line 39
    .line 40
    .line 41
    iput-boolean v3, v4, Landroidx/fragment/app/E;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 42
    .line 43
    :try_start_1
    iget-object v0, v4, Landroidx/fragment/app/E;->C:Ljava/util/ArrayList;

    .line 44
    .line 45
    iget-object v3, v4, Landroidx/fragment/app/E;->D:Ljava/util/ArrayList;

    .line 46
    .line 47
    invoke-virtual {v4, v0, v3}, Landroidx/fragment/app/E;->N(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 48
    .line 49
    .line 50
    :try_start_2
    invoke-virtual {v4}, Landroidx/fragment/app/E;->d()V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v4}, Landroidx/fragment/app/E;->X()V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v4}, Landroidx/fragment/app/E;->t()V

    .line 57
    .line 58
    .line 59
    iget-object v0, v4, Landroidx/fragment/app/E;->c:LO/g;

    .line 60
    .line 61
    iget-object v0, v0, LO/g;->c:Ljava/lang/Object;

    .line 62
    .line 63
    check-cast v0, Ljava/util/HashMap;

    .line 64
    .line 65
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    invoke-static {v2}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    invoke-interface {v0, v3}, Ljava/util/Collection;->removeAll(Ljava/util/Collection;)Z

    .line 74
    .line 75
    .line 76
    goto :goto_0

    .line 77
    :catchall_0
    move-exception v0

    .line 78
    invoke-virtual {v4}, Landroidx/fragment/app/E;->d()V

    .line 79
    .line 80
    .line 81
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 82
    :cond_1
    :goto_0
    iput-boolean v1, p0, Le1/j;->e:Z

    .line 83
    .line 84
    goto :goto_1

    .line 85
    :cond_2
    :try_start_3
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 86
    .line 87
    const-string v2, "This transaction is already being added to the back stack"

    .line 88
    .line 89
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 93
    :catchall_1
    move-exception v0

    .line 94
    iput-boolean v1, p0, Le1/j;->e:Z

    .line 95
    .line 96
    throw v0

    .line 97
    :cond_3
    :goto_1
    iput-object v2, p0, Le1/j;->c:Landroidx/fragment/app/a;

    .line 98
    .line 99
    :cond_4
    return-void
.end method

.method public final d(Li0/g;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    const/4 v0, -0x1

    .line 6
    if-eq p1, v0, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 10
    .line 11
    new-instance v0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v1, "ViewPager with adapter "

    .line 14
    .line 15
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    const-string v1, " requires a view id"

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    throw p1
.end method
