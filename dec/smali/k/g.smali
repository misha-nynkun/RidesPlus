.class public final Lk/g;
.super Lk/v;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnKeyListener;
.implements Landroid/widget/PopupWindow$OnDismissListener;


# instance fields
.field public final b:Landroid/content/Context;

.field public final c:I

.field public final d:I

.field public final e:Z

.field public final f:Landroid/os/Handler;

.field public final g:Ljava/util/ArrayList;

.field public final h:Ljava/util/ArrayList;

.field public final i:Lk/d;

.field public final j:LJ0/s;

.field public final k:LD/g;

.field public l:I

.field public m:I

.field public n:Landroid/view/View;

.field public o:Landroid/view/View;

.field public p:I

.field public q:Z

.field public r:Z

.field public s:I

.field public t:I

.field public u:Z

.field public v:Z

.field public w:Lk/z;

.field public x:Landroid/view/ViewTreeObserver;

.field public y:Lk/w;

.field public z:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;IZ)V
    .locals 2

    .line 1
    invoke-direct {p0}, Lk/v;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lk/g;->g:Ljava/util/ArrayList;

    .line 10
    .line 11
    new-instance v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lk/g;->h:Ljava/util/ArrayList;

    .line 17
    .line 18
    new-instance v0, Lk/d;

    .line 19
    .line 20
    const/4 v1, 0x0

    .line 21
    invoke-direct {v0, v1, p0}, Lk/d;-><init>(ILjava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    iput-object v0, p0, Lk/g;->i:Lk/d;

    .line 25
    .line 26
    new-instance v0, LJ0/s;

    .line 27
    .line 28
    const/4 v1, 0x2

    .line 29
    invoke-direct {v0, v1, p0}, LJ0/s;-><init>(ILjava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    iput-object v0, p0, Lk/g;->j:LJ0/s;

    .line 33
    .line 34
    new-instance v0, LD/g;

    .line 35
    .line 36
    const/16 v1, 0x18

    .line 37
    .line 38
    invoke-direct {v0, v1, p0}, LD/g;-><init>(ILjava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    iput-object v0, p0, Lk/g;->k:LD/g;

    .line 42
    .line 43
    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lk/g;->l:I

    .line 45
    .line 46
    iput v0, p0, Lk/g;->m:I

    .line 47
    .line 48
    iput-object p1, p0, Lk/g;->b:Landroid/content/Context;

    .line 49
    .line 50
    iput-object p2, p0, Lk/g;->n:Landroid/view/View;

    .line 51
    .line 52
    iput p3, p0, Lk/g;->d:I

    .line 53
    .line 54
    iput-boolean p4, p0, Lk/g;->e:Z

    .line 55
    .line 56
    iput-boolean v0, p0, Lk/g;->u:Z

    .line 57
    .line 58
    invoke-static {p2}, LL/Z;->l(Landroid/view/View;)I

    .line 59
    .line 60
    .line 61
    move-result p2

    .line 62
    const/4 p3, 0x1

    .line 63
    if-ne p2, p3, :cond_0

    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_0
    const/4 v0, 0x1

    .line 67
    :goto_0
    iput v0, p0, Lk/g;->p:I

    .line 68
    .line 69
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 74
    .line 75
    .line 76
    move-result-object p2

    .line 77
    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 78
    .line 79
    div-int/lit8 p2, p2, 0x2

    .line 80
    .line 81
    const p3, 0x7f070017

    .line 82
    .line 83
    .line 84
    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 85
    .line 86
    .line 87
    move-result p1

    .line 88
    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    .line 89
    .line 90
    .line 91
    move-result p1

    .line 92
    iput p1, p0, Lk/g;->c:I

    .line 93
    .line 94
    new-instance p1, Landroid/os/Handler;

    .line 95
    .line 96
    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    .line 97
    .line 98
    .line 99
    iput-object p1, p0, Lk/g;->f:Landroid/os/Handler;

    .line 100
    .line 101
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 3

    .line 1
    iget-object v0, p0, Lk/g;->h:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    if-lez v1, :cond_0

    .line 9
    .line 10
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    check-cast v0, Lk/f;

    .line 15
    .line 16
    iget-object v0, v0, Lk/f;->a:Ll/Q0;

    .line 17
    .line 18
    iget-object v0, v0, Ll/K0;->z:Ll/A;

    .line 19
    .line 20
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_0

    .line 25
    .line 26
    const/4 v2, 0x1

    .line 27
    :cond_0
    return v2
.end method

.method public final b(Lk/m;Z)V
    .locals 6

    .line 1
    iget-object v0, p0, Lk/g;->h:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x0

    .line 9
    :goto_0
    if-ge v3, v1, :cond_1

    .line 10
    .line 11
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    check-cast v4, Lk/f;

    .line 16
    .line 17
    iget-object v4, v4, Lk/f;->b:Lk/m;

    .line 18
    .line 19
    if-ne p1, v4, :cond_0

    .line 20
    .line 21
    goto :goto_1

    .line 22
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    const/4 v3, -0x1

    .line 26
    :goto_1
    if-gez v3, :cond_2

    .line 27
    .line 28
    return-void

    .line 29
    :cond_2
    add-int/lit8 v1, v3, 0x1

    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 32
    .line 33
    .line 34
    move-result v4

    .line 35
    if-ge v1, v4, :cond_3

    .line 36
    .line 37
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    check-cast v1, Lk/f;

    .line 42
    .line 43
    iget-object v1, v1, Lk/f;->b:Lk/m;

    .line 44
    .line 45
    invoke-virtual {v1, v2}, Lk/m;->c(Z)V

    .line 46
    .line 47
    .line 48
    :cond_3
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    check-cast v1, Lk/f;

    .line 53
    .line 54
    iget-object v3, v1, Lk/f;->b:Lk/m;

    .line 55
    .line 56
    invoke-virtual {v3, p0}, Lk/m;->r(Lk/A;)V

    .line 57
    .line 58
    .line 59
    iget-boolean v3, p0, Lk/g;->z:Z

    .line 60
    .line 61
    iget-object v1, v1, Lk/f;->a:Ll/Q0;

    .line 62
    .line 63
    const/4 v4, 0x0

    .line 64
    if-eqz v3, :cond_5

    .line 65
    .line 66
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 67
    .line 68
    const/16 v5, 0x17

    .line 69
    .line 70
    if-lt v3, v5, :cond_4

    .line 71
    .line 72
    iget-object v3, v1, Ll/K0;->z:Ll/A;

    .line 73
    .line 74
    invoke-static {v3, v4}, Ll/M0;->b(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    .line 75
    .line 76
    .line 77
    :cond_4
    iget-object v3, v1, Ll/K0;->z:Ll/A;

    .line 78
    .line 79
    invoke-virtual {v3, v2}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 80
    .line 81
    .line 82
    :cond_5
    invoke-virtual {v1}, Ll/K0;->dismiss()V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 86
    .line 87
    .line 88
    move-result v1

    .line 89
    const/4 v3, 0x1

    .line 90
    if-lez v1, :cond_6

    .line 91
    .line 92
    add-int/lit8 v5, v1, -0x1

    .line 93
    .line 94
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    check-cast v5, Lk/f;

    .line 99
    .line 100
    iget v5, v5, Lk/f;->c:I

    .line 101
    .line 102
    iput v5, p0, Lk/g;->p:I

    .line 103
    .line 104
    goto :goto_3

    .line 105
    :cond_6
    iget-object v5, p0, Lk/g;->n:Landroid/view/View;

    .line 106
    .line 107
    invoke-static {v5}, LL/Z;->l(Landroid/view/View;)I

    .line 108
    .line 109
    .line 110
    move-result v5

    .line 111
    if-ne v5, v3, :cond_7

    .line 112
    .line 113
    const/4 v5, 0x0

    .line 114
    goto :goto_2

    .line 115
    :cond_7
    const/4 v5, 0x1

    .line 116
    :goto_2
    iput v5, p0, Lk/g;->p:I

    .line 117
    .line 118
    :goto_3
    if-nez v1, :cond_b

    .line 119
    .line 120
    invoke-virtual {p0}, Lk/g;->dismiss()V

    .line 121
    .line 122
    .line 123
    iget-object p2, p0, Lk/g;->w:Lk/z;

    .line 124
    .line 125
    if-eqz p2, :cond_8

    .line 126
    .line 127
    invoke-interface {p2, p1, v3}, Lk/z;->b(Lk/m;Z)V

    .line 128
    .line 129
    .line 130
    :cond_8
    iget-object p1, p0, Lk/g;->x:Landroid/view/ViewTreeObserver;

    .line 131
    .line 132
    if-eqz p1, :cond_a

    .line 133
    .line 134
    invoke-virtual {p1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    .line 135
    .line 136
    .line 137
    move-result p1

    .line 138
    if-eqz p1, :cond_9

    .line 139
    .line 140
    iget-object p1, p0, Lk/g;->x:Landroid/view/ViewTreeObserver;

    .line 141
    .line 142
    iget-object p2, p0, Lk/g;->i:Lk/d;

    .line 143
    .line 144
    invoke-virtual {p1, p2}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 145
    .line 146
    .line 147
    :cond_9
    iput-object v4, p0, Lk/g;->x:Landroid/view/ViewTreeObserver;

    .line 148
    .line 149
    :cond_a
    iget-object p1, p0, Lk/g;->o:Landroid/view/View;

    .line 150
    .line 151
    iget-object p2, p0, Lk/g;->j:LJ0/s;

    .line 152
    .line 153
    invoke-virtual {p1, p2}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 154
    .line 155
    .line 156
    iget-object p1, p0, Lk/g;->y:Lk/w;

    .line 157
    .line 158
    invoke-virtual {p1}, Lk/w;->onDismiss()V

    .line 159
    .line 160
    .line 161
    goto :goto_4

    .line 162
    :cond_b
    if-eqz p2, :cond_c

    .line 163
    .line 164
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object p1

    .line 168
    check-cast p1, Lk/f;

    .line 169
    .line 170
    iget-object p1, p1, Lk/f;->b:Lk/m;

    .line 171
    .line 172
    invoke-virtual {p1, v2}, Lk/m;->c(Z)V

    .line 173
    .line 174
    .line 175
    :cond_c
    :goto_4
    return-void
.end method

.method public final c()V
    .locals 3

    .line 1
    iget-object v0, p0, Lk/g;->h:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_1

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    check-cast v1, Lk/f;

    .line 18
    .line 19
    iget-object v1, v1, Lk/f;->a:Ll/Q0;

    .line 20
    .line 21
    iget-object v1, v1, Ll/K0;->c:Ll/z0;

    .line 22
    .line 23
    invoke-virtual {v1}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    instance-of v2, v1, Landroid/widget/HeaderViewListAdapter;

    .line 28
    .line 29
    if-eqz v2, :cond_0

    .line 30
    .line 31
    check-cast v1, Landroid/widget/HeaderViewListAdapter;

    .line 32
    .line 33
    invoke-virtual {v1}, Landroid/widget/HeaderViewListAdapter;->getWrappedAdapter()Landroid/widget/ListAdapter;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    check-cast v1, Lk/j;

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_0
    check-cast v1, Lk/j;

    .line 41
    .line 42
    :goto_1
    invoke-virtual {v1}, Lk/j;->notifyDataSetChanged()V

    .line 43
    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_1
    return-void
.end method

.method public final dismiss()V
    .locals 4

    .line 1
    iget-object v0, p0, Lk/g;->h:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-lez v1, :cond_1

    .line 8
    .line 9
    new-array v2, v1, [Lk/f;

    .line 10
    .line 11
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, [Lk/f;

    .line 16
    .line 17
    add-int/lit8 v1, v1, -0x1

    .line 18
    .line 19
    :goto_0
    if-ltz v1, :cond_1

    .line 20
    .line 21
    aget-object v2, v0, v1

    .line 22
    .line 23
    iget-object v3, v2, Lk/f;->a:Ll/Q0;

    .line 24
    .line 25
    iget-object v3, v3, Ll/K0;->z:Ll/A;

    .line 26
    .line 27
    invoke-virtual {v3}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    if-eqz v3, :cond_0

    .line 32
    .line 33
    iget-object v2, v2, Lk/f;->a:Ll/Q0;

    .line 34
    .line 35
    invoke-virtual {v2}, Ll/K0;->dismiss()V

    .line 36
    .line 37
    .line 38
    :cond_0
    add-int/lit8 v1, v1, -0x1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_1
    return-void
.end method

.method public final e(Lk/G;)Z
    .locals 4

    .line 1
    iget-object v0, p0, Lk/g;->h:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    const/4 v2, 0x1

    .line 12
    if-eqz v1, :cond_1

    .line 13
    .line 14
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    check-cast v1, Lk/f;

    .line 19
    .line 20
    iget-object v3, v1, Lk/f;->b:Lk/m;

    .line 21
    .line 22
    if-ne p1, v3, :cond_0

    .line 23
    .line 24
    iget-object p1, v1, Lk/f;->a:Ll/Q0;

    .line 25
    .line 26
    iget-object p1, p1, Ll/K0;->c:Ll/z0;

    .line 27
    .line 28
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 29
    .line 30
    .line 31
    return v2

    .line 32
    :cond_1
    invoke-virtual {p1}, Lk/m;->hasVisibleItems()Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-eqz v0, :cond_3

    .line 37
    .line 38
    invoke-virtual {p0, p1}, Lk/g;->l(Lk/m;)V

    .line 39
    .line 40
    .line 41
    iget-object v0, p0, Lk/g;->w:Lk/z;

    .line 42
    .line 43
    if-eqz v0, :cond_2

    .line 44
    .line 45
    invoke-interface {v0, p1}, Lk/z;->e(Lk/m;)Z

    .line 46
    .line 47
    .line 48
    :cond_2
    return v2

    .line 49
    :cond_3
    const/4 p1, 0x0

    .line 50
    return p1
.end method

.method public final f()Ll/z0;
    .locals 2

    .line 1
    iget-object v0, p0, Lk/g;->h:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    add-int/lit8 v1, v1, -0x1

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Lk/f;

    .line 22
    .line 23
    iget-object v0, v0, Lk/f;->a:Ll/Q0;

    .line 24
    .line 25
    iget-object v0, v0, Ll/K0;->c:Ll/z0;

    .line 26
    .line 27
    :goto_0
    return-object v0
.end method

.method public final g(Lk/z;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lk/g;->w:Lk/z;

    .line 2
    .line 3
    return-void
.end method

.method public final i()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lk/g;->a()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-object v0, p0, Lk/g;->g:Ljava/util/ArrayList;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_1

    .line 19
    .line 20
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    check-cast v2, Lk/m;

    .line 25
    .line 26
    invoke-virtual {p0, v2}, Lk/g;->v(Lk/m;)V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 31
    .line 32
    .line 33
    iget-object v0, p0, Lk/g;->n:Landroid/view/View;

    .line 34
    .line 35
    iput-object v0, p0, Lk/g;->o:Landroid/view/View;

    .line 36
    .line 37
    if-eqz v0, :cond_4

    .line 38
    .line 39
    iget-object v1, p0, Lk/g;->x:Landroid/view/ViewTreeObserver;

    .line 40
    .line 41
    if-nez v1, :cond_2

    .line 42
    .line 43
    const/4 v1, 0x1

    .line 44
    goto :goto_1

    .line 45
    :cond_2
    const/4 v1, 0x0

    .line 46
    :goto_1
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    iput-object v0, p0, Lk/g;->x:Landroid/view/ViewTreeObserver;

    .line 51
    .line 52
    if-eqz v1, :cond_3

    .line 53
    .line 54
    iget-object v1, p0, Lk/g;->i:Lk/d;

    .line 55
    .line 56
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 57
    .line 58
    .line 59
    :cond_3
    iget-object v0, p0, Lk/g;->o:Landroid/view/View;

    .line 60
    .line 61
    iget-object v1, p0, Lk/g;->j:LJ0/s;

    .line 62
    .line 63
    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 64
    .line 65
    .line 66
    :cond_4
    return-void
.end method

.method public final k()Z
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    return v0
.end method

.method public final l(Lk/m;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lk/g;->b:Landroid/content/Context;

    .line 2
    .line 3
    invoke-virtual {p1, p0, v0}, Lk/m;->b(Lk/A;Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lk/g;->a()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Lk/g;->v(Lk/m;)V

    .line 13
    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    iget-object v0, p0, Lk/g;->g:Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    :goto_0
    return-void
.end method

.method public final n(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lk/g;->n:Landroid/view/View;

    .line 2
    .line 3
    if-eq v0, p1, :cond_0

    .line 4
    .line 5
    iput-object p1, p0, Lk/g;->n:Landroid/view/View;

    .line 6
    .line 7
    iget v0, p0, Lk/g;->l:I

    .line 8
    .line 9
    invoke-static {p1}, LL/Z;->l(Landroid/view/View;)I

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    invoke-static {v0, p1}, LA0/a;->v(II)I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    iput p1, p0, Lk/g;->m:I

    .line 18
    .line 19
    :cond_0
    return-void
.end method

.method public final o(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lk/g;->u:Z

    .line 2
    .line 3
    return-void
.end method

.method public final onDismiss()V
    .locals 6

    .line 1
    iget-object v0, p0, Lk/g;->h:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x0

    .line 9
    :goto_0
    if-ge v3, v1, :cond_1

    .line 10
    .line 11
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    check-cast v4, Lk/f;

    .line 16
    .line 17
    iget-object v5, v4, Lk/f;->a:Ll/Q0;

    .line 18
    .line 19
    iget-object v5, v5, Ll/K0;->z:Ll/A;

    .line 20
    .line 21
    invoke-virtual {v5}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 22
    .line 23
    .line 24
    move-result v5

    .line 25
    if-nez v5, :cond_0

    .line 26
    .line 27
    goto :goto_1

    .line 28
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    const/4 v4, 0x0

    .line 32
    :goto_1
    if-eqz v4, :cond_2

    .line 33
    .line 34
    iget-object v0, v4, Lk/f;->b:Lk/m;

    .line 35
    .line 36
    invoke-virtual {v0, v2}, Lk/m;->c(Z)V

    .line 37
    .line 38
    .line 39
    :cond_2
    return-void
.end method

.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    const/4 p3, 0x1

    .line 6
    if-ne p1, p3, :cond_0

    .line 7
    .line 8
    const/16 p1, 0x52

    .line 9
    .line 10
    if-ne p2, p1, :cond_0

    .line 11
    .line 12
    invoke-virtual {p0}, Lk/g;->dismiss()V

    .line 13
    .line 14
    .line 15
    return p3

    .line 16
    :cond_0
    const/4 p1, 0x0

    .line 17
    return p1
.end method

.method public final p(I)V
    .locals 1

    .line 1
    iget v0, p0, Lk/g;->l:I

    .line 2
    .line 3
    if-eq v0, p1, :cond_0

    .line 4
    .line 5
    iput p1, p0, Lk/g;->l:I

    .line 6
    .line 7
    iget-object v0, p0, Lk/g;->n:Landroid/view/View;

    .line 8
    .line 9
    invoke-static {v0}, LL/Z;->l(Landroid/view/View;)I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    invoke-static {p1, v0}, LA0/a;->v(II)I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    iput p1, p0, Lk/g;->m:I

    .line 18
    .line 19
    :cond_0
    return-void
.end method

.method public final q(I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lk/g;->q:Z

    .line 3
    .line 4
    iput p1, p0, Lk/g;->s:I

    .line 5
    .line 6
    return-void
.end method

.method public final r(Landroid/widget/PopupWindow$OnDismissListener;)V
    .locals 0

    .line 1
    check-cast p1, Lk/w;

    .line 2
    .line 3
    iput-object p1, p0, Lk/g;->y:Lk/w;

    .line 4
    .line 5
    return-void
.end method

.method public final s(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lk/g;->v:Z

    .line 2
    .line 3
    return-void
.end method

.method public final t(I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lk/g;->r:Z

    .line 3
    .line 4
    iput p1, p0, Lk/g;->t:I

    .line 5
    .line 6
    return-void
.end method

.method public final v(Lk/m;)V
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v3, v0, Lk/g;->b:Landroid/content/Context;

    .line 6
    .line 7
    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 8
    .line 9
    .line 10
    move-result-object v4

    .line 11
    new-instance v5, Lk/j;

    .line 12
    .line 13
    iget-boolean v6, v0, Lk/g;->e:Z

    .line 14
    .line 15
    const v7, 0x7f0c000b

    .line 16
    .line 17
    .line 18
    invoke-direct {v5, v1, v4, v6, v7}, Lk/j;-><init>(Lk/m;Landroid/view/LayoutInflater;ZI)V

    .line 19
    .line 20
    .line 21
    invoke-virtual/range {p0 .. p0}, Lk/g;->a()Z

    .line 22
    .line 23
    .line 24
    move-result v6

    .line 25
    const/4 v7, 0x1

    .line 26
    if-nez v6, :cond_0

    .line 27
    .line 28
    iget-boolean v6, v0, Lk/g;->u:Z

    .line 29
    .line 30
    if-eqz v6, :cond_0

    .line 31
    .line 32
    iput-boolean v7, v5, Lk/j;->c:Z

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lk/g;->a()Z

    .line 36
    .line 37
    .line 38
    move-result v6

    .line 39
    if-eqz v6, :cond_1

    .line 40
    .line 41
    invoke-static/range {p1 .. p1}, Lk/v;->u(Lk/m;)Z

    .line 42
    .line 43
    .line 44
    move-result v6

    .line 45
    iput-boolean v6, v5, Lk/j;->c:Z

    .line 46
    .line 47
    :cond_1
    :goto_0
    iget v6, v0, Lk/g;->c:I

    .line 48
    .line 49
    invoke-static {v5, v3, v6}, Lk/v;->m(Landroid/widget/ListAdapter;Landroid/content/Context;I)I

    .line 50
    .line 51
    .line 52
    move-result v6

    .line 53
    new-instance v8, Ll/Q0;

    .line 54
    .line 55
    iget v9, v0, Lk/g;->d:I

    .line 56
    .line 57
    invoke-direct {v8, v3, v9}, Ll/Q0;-><init>(Landroid/content/Context;I)V

    .line 58
    .line 59
    .line 60
    iget-object v3, v8, Ll/K0;->z:Ll/A;

    .line 61
    .line 62
    iget-object v9, v0, Lk/g;->k:LD/g;

    .line 63
    .line 64
    iput-object v9, v8, Ll/Q0;->D:LD/g;

    .line 65
    .line 66
    iput-object v0, v8, Ll/K0;->p:Landroid/widget/AdapterView$OnItemClickListener;

    .line 67
    .line 68
    invoke-virtual {v3, v0}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 69
    .line 70
    .line 71
    iget-object v9, v0, Lk/g;->n:Landroid/view/View;

    .line 72
    .line 73
    iput-object v9, v8, Ll/K0;->o:Landroid/view/View;

    .line 74
    .line 75
    iget v9, v0, Lk/g;->m:I

    .line 76
    .line 77
    iput v9, v8, Ll/K0;->l:I

    .line 78
    .line 79
    iput-boolean v7, v8, Ll/K0;->y:Z

    .line 80
    .line 81
    invoke-virtual {v3, v7}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 82
    .line 83
    .line 84
    const/4 v9, 0x2

    .line 85
    invoke-virtual {v3, v9}, Landroid/widget/PopupWindow;->setInputMethodMode(I)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v8, v5}, Ll/K0;->o(Landroid/widget/ListAdapter;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v8, v6}, Ll/K0;->r(I)V

    .line 92
    .line 93
    .line 94
    iget v5, v0, Lk/g;->m:I

    .line 95
    .line 96
    iput v5, v8, Ll/K0;->l:I

    .line 97
    .line 98
    iget-object v5, v0, Lk/g;->h:Ljava/util/ArrayList;

    .line 99
    .line 100
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 101
    .line 102
    .line 103
    move-result v10

    .line 104
    if-lez v10, :cond_b

    .line 105
    .line 106
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 107
    .line 108
    .line 109
    move-result v10

    .line 110
    sub-int/2addr v10, v7

    .line 111
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v10

    .line 115
    check-cast v10, Lk/f;

    .line 116
    .line 117
    iget-object v12, v10, Lk/f;->b:Lk/m;

    .line 118
    .line 119
    iget-object v13, v12, Lk/m;->f:Ljava/util/ArrayList;

    .line 120
    .line 121
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    .line 122
    .line 123
    .line 124
    move-result v13

    .line 125
    const/4 v14, 0x0

    .line 126
    :goto_1
    if-ge v14, v13, :cond_3

    .line 127
    .line 128
    invoke-virtual {v12, v14}, Lk/m;->getItem(I)Landroid/view/MenuItem;

    .line 129
    .line 130
    .line 131
    move-result-object v15

    .line 132
    invoke-interface {v15}, Landroid/view/MenuItem;->hasSubMenu()Z

    .line 133
    .line 134
    .line 135
    move-result v16

    .line 136
    if-eqz v16, :cond_2

    .line 137
    .line 138
    invoke-interface {v15}, Landroid/view/MenuItem;->getSubMenu()Landroid/view/SubMenu;

    .line 139
    .line 140
    .line 141
    move-result-object v9

    .line 142
    if-ne v1, v9, :cond_2

    .line 143
    .line 144
    goto :goto_2

    .line 145
    :cond_2
    add-int/2addr v14, v7

    .line 146
    const/4 v9, 0x2

    .line 147
    goto :goto_1

    .line 148
    :cond_3
    const/4 v15, 0x0

    .line 149
    :goto_2
    if-nez v15, :cond_5

    .line 150
    .line 151
    :cond_4
    :goto_3
    const/4 v2, 0x0

    .line 152
    goto :goto_7

    .line 153
    :cond_5
    iget-object v9, v10, Lk/f;->a:Ll/Q0;

    .line 154
    .line 155
    iget-object v9, v9, Ll/K0;->c:Ll/z0;

    .line 156
    .line 157
    invoke-virtual {v9}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    .line 158
    .line 159
    .line 160
    move-result-object v12

    .line 161
    instance-of v13, v12, Landroid/widget/HeaderViewListAdapter;

    .line 162
    .line 163
    if-eqz v13, :cond_6

    .line 164
    .line 165
    check-cast v12, Landroid/widget/HeaderViewListAdapter;

    .line 166
    .line 167
    invoke-virtual {v12}, Landroid/widget/HeaderViewListAdapter;->getHeadersCount()I

    .line 168
    .line 169
    .line 170
    move-result v13

    .line 171
    invoke-virtual {v12}, Landroid/widget/HeaderViewListAdapter;->getWrappedAdapter()Landroid/widget/ListAdapter;

    .line 172
    .line 173
    .line 174
    move-result-object v12

    .line 175
    check-cast v12, Lk/j;

    .line 176
    .line 177
    goto :goto_4

    .line 178
    :cond_6
    check-cast v12, Lk/j;

    .line 179
    .line 180
    const/4 v13, 0x0

    .line 181
    :goto_4
    invoke-virtual {v12}, Lk/j;->getCount()I

    .line 182
    .line 183
    .line 184
    move-result v14

    .line 185
    const/4 v11, 0x0

    .line 186
    :goto_5
    if-ge v11, v14, :cond_8

    .line 187
    .line 188
    invoke-virtual {v12, v11}, Lk/j;->b(I)Lk/o;

    .line 189
    .line 190
    .line 191
    move-result-object v2

    .line 192
    if-ne v15, v2, :cond_7

    .line 193
    .line 194
    const/4 v2, -0x1

    .line 195
    goto :goto_6

    .line 196
    :cond_7
    add-int/2addr v11, v7

    .line 197
    goto :goto_5

    .line 198
    :cond_8
    const/4 v2, -0x1

    .line 199
    const/4 v11, -0x1

    .line 200
    :goto_6
    if-ne v11, v2, :cond_9

    .line 201
    .line 202
    goto :goto_3

    .line 203
    :cond_9
    add-int/2addr v11, v13

    .line 204
    invoke-virtual {v9}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    .line 205
    .line 206
    .line 207
    move-result v2

    .line 208
    sub-int/2addr v11, v2

    .line 209
    if-ltz v11, :cond_4

    .line 210
    .line 211
    invoke-virtual {v9}, Landroid/view/ViewGroup;->getChildCount()I

    .line 212
    .line 213
    .line 214
    move-result v2

    .line 215
    if-lt v11, v2, :cond_a

    .line 216
    .line 217
    goto :goto_3

    .line 218
    :cond_a
    invoke-virtual {v9, v11}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 219
    .line 220
    .line 221
    move-result-object v2

    .line 222
    goto :goto_7

    .line 223
    :cond_b
    const/4 v2, 0x0

    .line 224
    const/4 v10, 0x0

    .line 225
    :goto_7
    if-eqz v2, :cond_18

    .line 226
    .line 227
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 228
    .line 229
    const/16 v11, 0x1c

    .line 230
    .line 231
    if-gt v9, v11, :cond_c

    .line 232
    .line 233
    sget-object v9, Ll/Q0;->E:Ljava/lang/reflect/Method;

    .line 234
    .line 235
    if-eqz v9, :cond_d

    .line 236
    .line 237
    :try_start_0
    new-array v11, v7, [Ljava/lang/Object;

    .line 238
    .line 239
    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 240
    .line 241
    const/4 v13, 0x0

    .line 242
    aput-object v12, v11, v13

    .line 243
    .line 244
    invoke-virtual {v9, v3, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 245
    .line 246
    .line 247
    goto :goto_8

    .line 248
    :catch_0
    const-string v9, "MenuPopupWindow"

    .line 249
    .line 250
    const-string v11, "Could not invoke setTouchModal() on PopupWindow. Oh well."

    .line 251
    .line 252
    invoke-static {v9, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    .line 254
    .line 255
    goto :goto_8

    .line 256
    :cond_c
    const/4 v9, 0x0

    .line 257
    invoke-static {v3, v9}, Ll/N0;->a(Landroid/widget/PopupWindow;Z)V

    .line 258
    .line 259
    .line 260
    :cond_d
    :goto_8
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 261
    .line 262
    const/16 v11, 0x17

    .line 263
    .line 264
    if-lt v9, v11, :cond_e

    .line 265
    .line 266
    const/4 v11, 0x0

    .line 267
    invoke-static {v3, v11}, Ll/M0;->a(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    .line 268
    .line 269
    .line 270
    :cond_e
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 271
    .line 272
    .line 273
    move-result v3

    .line 274
    sub-int/2addr v3, v7

    .line 275
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    move-result-object v3

    .line 279
    check-cast v3, Lk/f;

    .line 280
    .line 281
    iget-object v3, v3, Lk/f;->a:Ll/Q0;

    .line 282
    .line 283
    iget-object v3, v3, Ll/K0;->c:Ll/z0;

    .line 284
    .line 285
    const/4 v11, 0x2

    .line 286
    new-array v12, v11, [I

    .line 287
    .line 288
    invoke-virtual {v3, v12}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 289
    .line 290
    .line 291
    new-instance v11, Landroid/graphics/Rect;

    .line 292
    .line 293
    invoke-direct {v11}, Landroid/graphics/Rect;-><init>()V

    .line 294
    .line 295
    .line 296
    iget-object v13, v0, Lk/g;->o:Landroid/view/View;

    .line 297
    .line 298
    invoke-virtual {v13, v11}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 299
    .line 300
    .line 301
    iget v13, v0, Lk/g;->p:I

    .line 302
    .line 303
    if-ne v13, v7, :cond_11

    .line 304
    .line 305
    const/16 v17, 0x0

    .line 306
    .line 307
    aget v12, v12, v17

    .line 308
    .line 309
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    .line 310
    .line 311
    .line 312
    move-result v3

    .line 313
    add-int/2addr v3, v12

    .line 314
    add-int/2addr v3, v6

    .line 315
    iget v11, v11, Landroid/graphics/Rect;->right:I

    .line 316
    .line 317
    if-le v3, v11, :cond_10

    .line 318
    .line 319
    :cond_f
    const/4 v3, 0x0

    .line 320
    goto :goto_a

    .line 321
    :cond_10
    :goto_9
    const/4 v3, 0x1

    .line 322
    goto :goto_a

    .line 323
    :cond_11
    const/16 v17, 0x0

    .line 324
    .line 325
    aget v3, v12, v17

    .line 326
    .line 327
    sub-int/2addr v3, v6

    .line 328
    if-gez v3, :cond_f

    .line 329
    .line 330
    goto :goto_9

    .line 331
    :goto_a
    if-ne v3, v7, :cond_12

    .line 332
    .line 333
    const/4 v13, 0x1

    .line 334
    goto :goto_b

    .line 335
    :cond_12
    const/4 v13, 0x0

    .line 336
    :goto_b
    iput v3, v0, Lk/g;->p:I

    .line 337
    .line 338
    const/16 v3, 0x1a

    .line 339
    .line 340
    const/4 v11, 0x5

    .line 341
    if-lt v9, v3, :cond_13

    .line 342
    .line 343
    iput-object v2, v8, Ll/K0;->o:Landroid/view/View;

    .line 344
    .line 345
    const/4 v3, 0x0

    .line 346
    const/4 v12, 0x0

    .line 347
    goto :goto_d

    .line 348
    :cond_13
    const/4 v3, 0x2

    .line 349
    new-array v9, v3, [I

    .line 350
    .line 351
    iget-object v12, v0, Lk/g;->n:Landroid/view/View;

    .line 352
    .line 353
    invoke-virtual {v12, v9}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 354
    .line 355
    .line 356
    new-array v3, v3, [I

    .line 357
    .line 358
    invoke-virtual {v2, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 359
    .line 360
    .line 361
    iget v12, v0, Lk/g;->m:I

    .line 362
    .line 363
    and-int/lit8 v12, v12, 0x7

    .line 364
    .line 365
    if-ne v12, v11, :cond_14

    .line 366
    .line 367
    const/4 v12, 0x0

    .line 368
    aget v14, v9, v12

    .line 369
    .line 370
    iget-object v15, v0, Lk/g;->n:Landroid/view/View;

    .line 371
    .line 372
    invoke-virtual {v15}, Landroid/view/View;->getWidth()I

    .line 373
    .line 374
    .line 375
    move-result v15

    .line 376
    add-int/2addr v15, v14

    .line 377
    aput v15, v9, v12

    .line 378
    .line 379
    aget v14, v3, v12

    .line 380
    .line 381
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    .line 382
    .line 383
    .line 384
    move-result v15

    .line 385
    add-int/2addr v15, v14

    .line 386
    aput v15, v3, v12

    .line 387
    .line 388
    goto :goto_c

    .line 389
    :cond_14
    const/4 v12, 0x0

    .line 390
    :goto_c
    aget v14, v3, v12

    .line 391
    .line 392
    aget v15, v9, v12

    .line 393
    .line 394
    sub-int v12, v14, v15

    .line 395
    .line 396
    aget v3, v3, v7

    .line 397
    .line 398
    aget v9, v9, v7

    .line 399
    .line 400
    sub-int/2addr v3, v9

    .line 401
    :goto_d
    iget v9, v0, Lk/g;->m:I

    .line 402
    .line 403
    and-int/2addr v9, v11

    .line 404
    if-ne v9, v11, :cond_16

    .line 405
    .line 406
    if-eqz v13, :cond_15

    .line 407
    .line 408
    add-int/2addr v12, v6

    .line 409
    goto :goto_e

    .line 410
    :cond_15
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    .line 411
    .line 412
    .line 413
    move-result v2

    .line 414
    sub-int/2addr v12, v2

    .line 415
    goto :goto_e

    .line 416
    :cond_16
    if-eqz v13, :cond_17

    .line 417
    .line 418
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    .line 419
    .line 420
    .line 421
    move-result v2

    .line 422
    add-int/2addr v12, v2

    .line 423
    goto :goto_e

    .line 424
    :cond_17
    sub-int/2addr v12, v6

    .line 425
    :goto_e
    iput v12, v8, Ll/K0;->f:I

    .line 426
    .line 427
    iput-boolean v7, v8, Ll/K0;->k:Z

    .line 428
    .line 429
    iput-boolean v7, v8, Ll/K0;->j:Z

    .line 430
    .line 431
    invoke-virtual {v8, v3}, Ll/K0;->l(I)V

    .line 432
    .line 433
    .line 434
    goto :goto_10

    .line 435
    :cond_18
    iget-boolean v2, v0, Lk/g;->q:Z

    .line 436
    .line 437
    if-eqz v2, :cond_19

    .line 438
    .line 439
    iget v2, v0, Lk/g;->s:I

    .line 440
    .line 441
    iput v2, v8, Ll/K0;->f:I

    .line 442
    .line 443
    :cond_19
    iget-boolean v2, v0, Lk/g;->r:Z

    .line 444
    .line 445
    if-eqz v2, :cond_1a

    .line 446
    .line 447
    iget v2, v0, Lk/g;->t:I

    .line 448
    .line 449
    invoke-virtual {v8, v2}, Ll/K0;->l(I)V

    .line 450
    .line 451
    .line 452
    :cond_1a
    iget-object v2, v0, Lk/v;->a:Landroid/graphics/Rect;

    .line 453
    .line 454
    if-eqz v2, :cond_1b

    .line 455
    .line 456
    new-instance v11, Landroid/graphics/Rect;

    .line 457
    .line 458
    invoke-direct {v11, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 459
    .line 460
    .line 461
    goto :goto_f

    .line 462
    :cond_1b
    const/4 v11, 0x0

    .line 463
    :goto_f
    iput-object v11, v8, Ll/K0;->x:Landroid/graphics/Rect;

    .line 464
    .line 465
    :goto_10
    new-instance v2, Lk/f;

    .line 466
    .line 467
    iget v3, v0, Lk/g;->p:I

    .line 468
    .line 469
    invoke-direct {v2, v8, v1, v3}, Lk/f;-><init>(Ll/Q0;Lk/m;I)V

    .line 470
    .line 471
    .line 472
    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 473
    .line 474
    .line 475
    invoke-virtual {v8}, Ll/K0;->i()V

    .line 476
    .line 477
    .line 478
    iget-object v2, v8, Ll/K0;->c:Ll/z0;

    .line 479
    .line 480
    invoke-virtual {v2, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 481
    .line 482
    .line 483
    if-nez v10, :cond_1c

    .line 484
    .line 485
    iget-boolean v3, v0, Lk/g;->v:Z

    .line 486
    .line 487
    if-eqz v3, :cond_1c

    .line 488
    .line 489
    iget-object v3, v1, Lk/m;->m:Ljava/lang/CharSequence;

    .line 490
    .line 491
    if-eqz v3, :cond_1c

    .line 492
    .line 493
    const v3, 0x7f0c0012

    .line 494
    .line 495
    .line 496
    const/4 v5, 0x0

    .line 497
    invoke-virtual {v4, v3, v2, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 498
    .line 499
    .line 500
    move-result-object v3

    .line 501
    check-cast v3, Landroid/widget/FrameLayout;

    .line 502
    .line 503
    const v4, 0x1020016

    .line 504
    .line 505
    .line 506
    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 507
    .line 508
    .line 509
    move-result-object v4

    .line 510
    check-cast v4, Landroid/widget/TextView;

    .line 511
    .line 512
    invoke-virtual {v3, v5}, Landroid/view/View;->setEnabled(Z)V

    .line 513
    .line 514
    .line 515
    iget-object v1, v1, Lk/m;->m:Ljava/lang/CharSequence;

    .line 516
    .line 517
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 518
    .line 519
    .line 520
    const/4 v1, 0x0

    .line 521
    invoke-virtual {v2, v3, v1, v5}, Landroid/widget/ListView;->addHeaderView(Landroid/view/View;Ljava/lang/Object;Z)V

    .line 522
    .line 523
    .line 524
    invoke-virtual {v8}, Ll/K0;->i()V

    .line 525
    .line 526
    .line 527
    :cond_1c
    return-void
.end method
