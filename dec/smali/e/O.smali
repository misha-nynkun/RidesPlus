.class public final Le/O;
.super LP/i;
.source "SourceFile"

# interfaces
.implements Ll/d;


# static fields
.field public static final W:Landroid/view/animation/AccelerateInterpolator;

.field public static final X:Landroid/view/animation/DecelerateInterpolator;


# instance fields
.field public A:Landroidx/appcompat/widget/ActionBarOverlayLayout;

.field public B:Landroidx/appcompat/widget/ActionBarContainer;

.field public C:Ll/q0;

.field public D:Landroidx/appcompat/widget/ActionBarContextView;

.field public final E:Landroid/view/View;

.field public F:Z

.field public G:Le/N;

.field public H:Le/N;

.field public I:LC/i;

.field public J:Z

.field public final K:Ljava/util/ArrayList;

.field public L:I

.field public M:Z

.field public N:Z

.field public O:Z

.field public P:Z

.field public Q:Lj/k;

.field public R:Z

.field public S:Z

.field public final T:Le/M;

.field public final U:Le/M;

.field public final V:LD/g;

.field public y:Landroid/content/Context;

.field public z:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Le/O;->W:Landroid/view/animation/AccelerateInterpolator;

    .line 7
    .line 8
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    .line 9
    .line 10
    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Le/O;->X:Landroid/view/animation/DecelerateInterpolator;

    .line 14
    .line 15
    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Z)V
    .locals 2

    .line 1
    invoke-direct {p0}, LP/i;-><init>()V

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Le/O;->K:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 4
    iput v0, p0, Le/O;->L:I

    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Le/O;->M:Z

    .line 6
    iput-boolean v0, p0, Le/O;->P:Z

    .line 7
    new-instance v0, Le/M;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Le/M;-><init>(Le/O;I)V

    iput-object v0, p0, Le/O;->T:Le/M;

    .line 8
    new-instance v0, Le/M;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Le/M;-><init>(Le/O;I)V

    iput-object v0, p0, Le/O;->U:Le/M;

    .line 9
    new-instance v0, LD/g;

    const/16 v1, 0x15

    invoke-direct {v0, v1, p0}, LD/g;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Le/O;->V:LD/g;

    .line 10
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 11
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 12
    invoke-virtual {p0, p1}, Le/O;->o0(Landroid/view/View;)V

    if-nez p2, :cond_0

    const p2, 0x1020002

    .line 13
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Le/O;->E:Landroid/view/View;

    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/app/Dialog;)V
    .locals 2

    .line 14
    invoke-direct {p0}, LP/i;-><init>()V

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Le/O;->K:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 17
    iput v0, p0, Le/O;->L:I

    const/4 v0, 0x1

    .line 18
    iput-boolean v0, p0, Le/O;->M:Z

    .line 19
    iput-boolean v0, p0, Le/O;->P:Z

    .line 20
    new-instance v0, Le/M;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Le/M;-><init>(Le/O;I)V

    iput-object v0, p0, Le/O;->T:Le/M;

    .line 21
    new-instance v0, Le/M;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Le/M;-><init>(Le/O;I)V

    iput-object v0, p0, Le/O;->U:Le/M;

    .line 22
    new-instance v0, LD/g;

    const/16 v1, 0x15

    invoke-direct {v0, v1, p0}, LD/g;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Le/O;->V:LD/g;

    .line 23
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Le/O;->o0(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final m0(Z)V
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p1, :cond_1

    .line 3
    .line 4
    iget-boolean v1, p0, Le/O;->O:Z

    .line 5
    .line 6
    if-nez v1, :cond_3

    .line 7
    .line 8
    const/4 v1, 0x1

    .line 9
    iput-boolean v1, p0, Le/O;->O:Z

    .line 10
    .line 11
    iget-object v2, p0, Le/O;->A:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 12
    .line 13
    if-eqz v2, :cond_0

    .line 14
    .line 15
    invoke-virtual {v2, v1}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setShowingForActionMode(Z)V

    .line 16
    .line 17
    .line 18
    :cond_0
    invoke-virtual {p0, v0}, Le/O;->r0(Z)V

    .line 19
    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_1
    iget-boolean v1, p0, Le/O;->O:Z

    .line 23
    .line 24
    if-eqz v1, :cond_3

    .line 25
    .line 26
    iput-boolean v0, p0, Le/O;->O:Z

    .line 27
    .line 28
    iget-object v1, p0, Le/O;->A:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 29
    .line 30
    if-eqz v1, :cond_2

    .line 31
    .line 32
    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setShowingForActionMode(Z)V

    .line 33
    .line 34
    .line 35
    :cond_2
    invoke-virtual {p0, v0}, Le/O;->r0(Z)V

    .line 36
    .line 37
    .line 38
    :cond_3
    :goto_0
    iget-object v1, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 39
    .line 40
    invoke-static {v1}, LL/Z;->u(Landroid/view/View;)Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    const/16 v2, 0x8

    .line 45
    .line 46
    const/4 v3, 0x4

    .line 47
    if-eqz v1, :cond_7

    .line 48
    .line 49
    const-wide/16 v4, 0xc8

    .line 50
    .line 51
    const-wide/16 v6, 0x64

    .line 52
    .line 53
    if-eqz p1, :cond_4

    .line 54
    .line 55
    iget-object p1, p0, Le/O;->C:Ll/q0;

    .line 56
    .line 57
    check-cast p1, Ll/v1;

    .line 58
    .line 59
    iget-object v1, p1, Ll/v1;->a:Landroidx/appcompat/widget/Toolbar;

    .line 60
    .line 61
    invoke-static {v1}, LL/Z;->a(Landroid/view/View;)LL/h0;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    const/4 v2, 0x0

    .line 66
    invoke-virtual {v1, v2}, LL/h0;->a(F)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v1, v6, v7}, LL/h0;->c(J)V

    .line 70
    .line 71
    .line 72
    new-instance v2, Lj/j;

    .line 73
    .line 74
    invoke-direct {v2, p1, v3}, Lj/j;-><init>(Ll/v1;I)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v1, v2}, LL/h0;->d(LL/i0;)V

    .line 78
    .line 79
    .line 80
    iget-object p1, p0, Le/O;->D:Landroidx/appcompat/widget/ActionBarContextView;

    .line 81
    .line 82
    invoke-virtual {p1, v0, v4, v5}, Landroidx/appcompat/widget/ActionBarContextView;->i(IJ)LL/h0;

    .line 83
    .line 84
    .line 85
    move-result-object p1

    .line 86
    goto :goto_1

    .line 87
    :cond_4
    iget-object p1, p0, Le/O;->C:Ll/q0;

    .line 88
    .line 89
    check-cast p1, Ll/v1;

    .line 90
    .line 91
    iget-object v1, p1, Ll/v1;->a:Landroidx/appcompat/widget/Toolbar;

    .line 92
    .line 93
    invoke-static {v1}, LL/Z;->a(Landroid/view/View;)LL/h0;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    const/high16 v3, 0x3f800000    # 1.0f

    .line 98
    .line 99
    invoke-virtual {v1, v3}, LL/h0;->a(F)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v1, v4, v5}, LL/h0;->c(J)V

    .line 103
    .line 104
    .line 105
    new-instance v3, Lj/j;

    .line 106
    .line 107
    invoke-direct {v3, p1, v0}, Lj/j;-><init>(Ll/v1;I)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v1, v3}, LL/h0;->d(LL/i0;)V

    .line 111
    .line 112
    .line 113
    iget-object p1, p0, Le/O;->D:Landroidx/appcompat/widget/ActionBarContextView;

    .line 114
    .line 115
    invoke-virtual {p1, v2, v6, v7}, Landroidx/appcompat/widget/ActionBarContextView;->i(IJ)LL/h0;

    .line 116
    .line 117
    .line 118
    move-result-object p1

    .line 119
    move-object v8, v1

    .line 120
    move-object v1, p1

    .line 121
    move-object p1, v8

    .line 122
    :goto_1
    new-instance v0, Lj/k;

    .line 123
    .line 124
    invoke-direct {v0}, Lj/k;-><init>()V

    .line 125
    .line 126
    .line 127
    iget-object v2, v0, Lj/k;->a:Ljava/util/ArrayList;

    .line 128
    .line 129
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    .line 131
    .line 132
    iget-object v1, v1, LL/h0;->a:Ljava/lang/ref/WeakReference;

    .line 133
    .line 134
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    move-result-object v1

    .line 138
    check-cast v1, Landroid/view/View;

    .line 139
    .line 140
    if-eqz v1, :cond_5

    .line 141
    .line 142
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 143
    .line 144
    .line 145
    move-result-object v1

    .line 146
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->getDuration()J

    .line 147
    .line 148
    .line 149
    move-result-wide v3

    .line 150
    goto :goto_2

    .line 151
    :cond_5
    const-wide/16 v3, 0x0

    .line 152
    .line 153
    :goto_2
    iget-object v1, p1, LL/h0;->a:Ljava/lang/ref/WeakReference;

    .line 154
    .line 155
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 156
    .line 157
    .line 158
    move-result-object v1

    .line 159
    check-cast v1, Landroid/view/View;

    .line 160
    .line 161
    if-eqz v1, :cond_6

    .line 162
    .line 163
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    .line 164
    .line 165
    .line 166
    move-result-object v1

    .line 167
    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    .line 168
    .line 169
    .line 170
    :cond_6
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 171
    .line 172
    .line 173
    invoke-virtual {v0}, Lj/k;->b()V

    .line 174
    .line 175
    .line 176
    goto :goto_3

    .line 177
    :cond_7
    if-eqz p1, :cond_8

    .line 178
    .line 179
    iget-object p1, p0, Le/O;->C:Ll/q0;

    .line 180
    .line 181
    check-cast p1, Ll/v1;

    .line 182
    .line 183
    iget-object p1, p1, Ll/v1;->a:Landroidx/appcompat/widget/Toolbar;

    .line 184
    .line 185
    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 186
    .line 187
    .line 188
    iget-object p1, p0, Le/O;->D:Landroidx/appcompat/widget/ActionBarContextView;

    .line 189
    .line 190
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    .line 191
    .line 192
    .line 193
    goto :goto_3

    .line 194
    :cond_8
    iget-object p1, p0, Le/O;->C:Ll/q0;

    .line 195
    .line 196
    check-cast p1, Ll/v1;

    .line 197
    .line 198
    iget-object p1, p1, Ll/v1;->a:Landroidx/appcompat/widget/Toolbar;

    .line 199
    .line 200
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 201
    .line 202
    .line 203
    iget-object p1, p0, Le/O;->D:Landroidx/appcompat/widget/ActionBarContextView;

    .line 204
    .line 205
    invoke-virtual {p1, v2}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    .line 206
    .line 207
    .line 208
    :goto_3
    return-void
.end method

.method public final n0()Landroid/content/Context;
    .locals 4

    .line 1
    iget-object v0, p0, Le/O;->z:Landroid/content/Context;

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    new-instance v0, Landroid/util/TypedValue;

    .line 6
    .line 7
    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 8
    .line 9
    .line 10
    iget-object v1, p0, Le/O;->y:Landroid/content/Context;

    .line 11
    .line 12
    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    const v2, 0x7f04000c

    .line 17
    .line 18
    .line 19
    const/4 v3, 0x1

    .line 20
    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 21
    .line 22
    .line 23
    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    .line 24
    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    new-instance v1, Landroid/view/ContextThemeWrapper;

    .line 28
    .line 29
    iget-object v2, p0, Le/O;->y:Landroid/content/Context;

    .line 30
    .line 31
    invoke-direct {v1, v2, v0}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 32
    .line 33
    .line 34
    iput-object v1, p0, Le/O;->z:Landroid/content/Context;

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    iget-object v0, p0, Le/O;->y:Landroid/content/Context;

    .line 38
    .line 39
    iput-object v0, p0, Le/O;->z:Landroid/content/Context;

    .line 40
    .line 41
    :cond_1
    :goto_0
    iget-object v0, p0, Le/O;->z:Landroid/content/Context;

    .line 42
    .line 43
    return-object v0
.end method

.method public final o0(Landroid/view/View;)V
    .locals 6

    .line 1
    const v0, 0x7f090091

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 9
    .line 10
    iput-object v0, p0, Le/O;->A:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    invoke-virtual {v0, p0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setActionBarVisibilityCallback(Ll/d;)V

    .line 15
    .line 16
    .line 17
    :cond_0
    const v0, 0x7f090033

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    instance-of v1, v0, Ll/q0;

    .line 25
    .line 26
    if-eqz v1, :cond_1

    .line 27
    .line 28
    check-cast v0, Ll/q0;

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    instance-of v1, v0, Landroidx/appcompat/widget/Toolbar;

    .line 32
    .line 33
    if-eqz v1, :cond_8

    .line 34
    .line 35
    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    .line 36
    .line 37
    invoke-virtual {v0}, Landroidx/appcompat/widget/Toolbar;->getWrapper()Ll/q0;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    :goto_0
    iput-object v0, p0, Le/O;->C:Ll/q0;

    .line 42
    .line 43
    const v0, 0x7f09003b

    .line 44
    .line 45
    .line 46
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    check-cast v0, Landroidx/appcompat/widget/ActionBarContextView;

    .line 51
    .line 52
    iput-object v0, p0, Le/O;->D:Landroidx/appcompat/widget/ActionBarContextView;

    .line 53
    .line 54
    const v0, 0x7f090035

    .line 55
    .line 56
    .line 57
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    check-cast p1, Landroidx/appcompat/widget/ActionBarContainer;

    .line 62
    .line 63
    iput-object p1, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 64
    .line 65
    iget-object v0, p0, Le/O;->C:Ll/q0;

    .line 66
    .line 67
    if-eqz v0, :cond_7

    .line 68
    .line 69
    iget-object v1, p0, Le/O;->D:Landroidx/appcompat/widget/ActionBarContextView;

    .line 70
    .line 71
    if-eqz v1, :cond_7

    .line 72
    .line 73
    if-eqz p1, :cond_7

    .line 74
    .line 75
    check-cast v0, Ll/v1;

    .line 76
    .line 77
    iget-object p1, v0, Ll/v1;->a:Landroidx/appcompat/widget/Toolbar;

    .line 78
    .line 79
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    iput-object p1, p0, Le/O;->y:Landroid/content/Context;

    .line 84
    .line 85
    iget-object v0, p0, Le/O;->C:Ll/q0;

    .line 86
    .line 87
    check-cast v0, Ll/v1;

    .line 88
    .line 89
    iget v0, v0, Ll/v1;->b:I

    .line 90
    .line 91
    and-int/lit8 v0, v0, 0x4

    .line 92
    .line 93
    const/4 v1, 0x1

    .line 94
    const/4 v2, 0x0

    .line 95
    if-eqz v0, :cond_2

    .line 96
    .line 97
    const/4 v0, 0x1

    .line 98
    goto :goto_1

    .line 99
    :cond_2
    const/4 v0, 0x0

    .line 100
    :goto_1
    if-eqz v0, :cond_3

    .line 101
    .line 102
    iput-boolean v1, p0, Le/O;->F:Z

    .line 103
    .line 104
    :cond_3
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 105
    .line 106
    .line 107
    move-result-object v3

    .line 108
    iget v3, v3, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    .line 109
    .line 110
    const/16 v4, 0xe

    .line 111
    .line 112
    iget-object v0, p0, Le/O;->C:Ll/q0;

    .line 113
    .line 114
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 115
    .line 116
    .line 117
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    const/high16 v0, 0x7f050000

    .line 122
    .line 123
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    .line 124
    .line 125
    .line 126
    move-result p1

    .line 127
    invoke-virtual {p0, p1}, Le/O;->q0(Z)V

    .line 128
    .line 129
    .line 130
    iget-object p1, p0, Le/O;->y:Landroid/content/Context;

    .line 131
    .line 132
    sget-object v0, Ld/a;->a:[I

    .line 133
    .line 134
    const v3, 0x7f040007

    .line 135
    .line 136
    .line 137
    const/4 v5, 0x0

    .line 138
    invoke-virtual {p1, v5, v0, v3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    .line 139
    .line 140
    .line 141
    move-result-object p1

    .line 142
    invoke-virtual {p1, v4, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    .line 143
    .line 144
    .line 145
    move-result v0

    .line 146
    if-eqz v0, :cond_5

    .line 147
    .line 148
    iget-object v0, p0, Le/O;->A:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 149
    .line 150
    iget-boolean v3, v0, Landroidx/appcompat/widget/ActionBarOverlayLayout;->h:Z

    .line 151
    .line 152
    if-eqz v3, :cond_4

    .line 153
    .line 154
    iput-boolean v1, p0, Le/O;->S:Z

    .line 155
    .line 156
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setHideOnContentScrollEnabled(Z)V

    .line 157
    .line 158
    .line 159
    goto :goto_2

    .line 160
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 161
    .line 162
    const-string v0, "Action bar must be in overlay mode (Window.FEATURE_OVERLAY_ACTION_BAR) to enable hide on content scroll"

    .line 163
    .line 164
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 165
    .line 166
    .line 167
    throw p1

    .line 168
    :cond_5
    :goto_2
    const/16 v0, 0xc

    .line 169
    .line 170
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    .line 171
    .line 172
    .line 173
    move-result v0

    .line 174
    if-eqz v0, :cond_6

    .line 175
    .line 176
    int-to-float v0, v0

    .line 177
    iget-object v1, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 178
    .line 179
    sget-object v2, LL/Z;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 180
    .line 181
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 182
    .line 183
    const/16 v3, 0x15

    .line 184
    .line 185
    if-lt v2, v3, :cond_6

    .line 186
    .line 187
    invoke-static {v1, v0}, LL/M;->s(Landroid/view/View;F)V

    .line 188
    .line 189
    .line 190
    :cond_6
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 191
    .line 192
    .line 193
    return-void

    .line 194
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 195
    .line 196
    const-class v0, Le/O;

    .line 197
    .line 198
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 199
    .line 200
    .line 201
    move-result-object v0

    .line 202
    const-string v1, " can only be used with a compatible window decor layout"

    .line 203
    .line 204
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 209
    .line 210
    .line 211
    throw p1

    .line 212
    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 213
    .line 214
    if-eqz v0, :cond_9

    .line 215
    .line 216
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    goto :goto_3

    .line 225
    :cond_9
    const-string v0, "null"

    .line 226
    .line 227
    :goto_3
    const-string v1, "Can\'t make a decor toolbar out of "

    .line 228
    .line 229
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v0

    .line 233
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 234
    .line 235
    .line 236
    throw p1
.end method

.method public final p0(Z)V
    .locals 4

    .line 1
    iget-boolean v0, p0, Le/O;->F:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    const/4 v0, 0x4

    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    const/4 p1, 0x4

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 p1, 0x0

    .line 11
    :goto_0
    iget-object v1, p0, Le/O;->C:Ll/q0;

    .line 12
    .line 13
    check-cast v1, Ll/v1;

    .line 14
    .line 15
    iget v2, v1, Ll/v1;->b:I

    .line 16
    .line 17
    const/4 v3, 0x1

    .line 18
    iput-boolean v3, p0, Le/O;->F:Z

    .line 19
    .line 20
    and-int/2addr p1, v0

    .line 21
    and-int/lit8 v0, v2, -0x5

    .line 22
    .line 23
    or-int/2addr p1, v0

    .line 24
    invoke-virtual {v1, p1}, Ll/v1;->a(I)V

    .line 25
    .line 26
    .line 27
    :cond_1
    return-void
.end method

.method public final q0(Z)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    iget-object p1, p0, Le/O;->C:Ll/q0;

    .line 5
    .line 6
    check-cast p1, Ll/v1;

    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    iget-object p1, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 12
    .line 13
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContainer;->setTabContainer(Ll/W0;)V

    .line 14
    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    iget-object p1, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 18
    .line 19
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContainer;->setTabContainer(Ll/W0;)V

    .line 20
    .line 21
    .line 22
    iget-object p1, p0, Le/O;->C:Ll/q0;

    .line 23
    .line 24
    check-cast p1, Ll/v1;

    .line 25
    .line 26
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    :goto_0
    iget-object p1, p0, Le/O;->C:Ll/q0;

    .line 30
    .line 31
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    iget-object p1, p0, Le/O;->C:Ll/q0;

    .line 35
    .line 36
    check-cast p1, Ll/v1;

    .line 37
    .line 38
    iget-object p1, p1, Ll/v1;->a:Landroidx/appcompat/widget/Toolbar;

    .line 39
    .line 40
    const/4 v0, 0x0

    .line 41
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/Toolbar;->setCollapsible(Z)V

    .line 42
    .line 43
    .line 44
    iget-object p1, p0, Le/O;->A:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 45
    .line 46
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarOverlayLayout;->setHasNonEmbeddedTabs(Z)V

    .line 47
    .line 48
    .line 49
    return-void
.end method

.method public final r0(Z)V
    .locals 11

    .line 1
    iget-boolean v0, p0, Le/O;->N:Z

    .line 2
    .line 3
    iget-boolean v1, p0, Le/O;->O:Z

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    const/4 v3, 0x0

    .line 7
    if-eqz v1, :cond_1

    .line 8
    .line 9
    :cond_0
    const/4 v0, 0x1

    .line 10
    goto :goto_0

    .line 11
    :cond_1
    if-eqz v0, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    :goto_0
    iget-object v1, p0, Le/O;->E:Landroid/view/View;

    .line 15
    .line 16
    const-wide/16 v4, 0xfa

    .line 17
    .line 18
    const/4 v6, 0x0

    .line 19
    const/high16 v7, 0x3f800000    # 1.0f

    .line 20
    .line 21
    iget-object v8, p0, Le/O;->V:LD/g;

    .line 22
    .line 23
    if-eqz v0, :cond_c

    .line 24
    .line 25
    iget-boolean v0, p0, Le/O;->P:Z

    .line 26
    .line 27
    if-nez v0, :cond_16

    .line 28
    .line 29
    iput-boolean v2, p0, Le/O;->P:Z

    .line 30
    .line 31
    iget-object v0, p0, Le/O;->Q:Lj/k;

    .line 32
    .line 33
    if-eqz v0, :cond_2

    .line 34
    .line 35
    invoke-virtual {v0}, Lj/k;->a()V

    .line 36
    .line 37
    .line 38
    :cond_2
    iget-object v0, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 39
    .line 40
    invoke-virtual {v0, v3}, Landroidx/appcompat/widget/ActionBarContainer;->setVisibility(I)V

    .line 41
    .line 42
    .line 43
    iget v0, p0, Le/O;->L:I

    .line 44
    .line 45
    iget-object v9, p0, Le/O;->U:Le/M;

    .line 46
    .line 47
    const/4 v10, 0x0

    .line 48
    if-nez v0, :cond_a

    .line 49
    .line 50
    iget-boolean v0, p0, Le/O;->R:Z

    .line 51
    .line 52
    if-nez v0, :cond_3

    .line 53
    .line 54
    if-eqz p1, :cond_a

    .line 55
    .line 56
    :cond_3
    iget-object v0, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 57
    .line 58
    invoke-virtual {v0, v10}, Landroid/view/View;->setTranslationY(F)V

    .line 59
    .line 60
    .line 61
    iget-object v0, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 62
    .line 63
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    neg-int v0, v0

    .line 68
    int-to-float v0, v0

    .line 69
    if-eqz p1, :cond_4

    .line 70
    .line 71
    filled-new-array {v3, v3}, [I

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    iget-object v3, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 76
    .line 77
    invoke-virtual {v3, p1}, Landroid/view/View;->getLocationInWindow([I)V

    .line 78
    .line 79
    .line 80
    aget p1, p1, v2

    .line 81
    .line 82
    int-to-float p1, p1

    .line 83
    sub-float/2addr v0, p1

    .line 84
    :cond_4
    iget-object p1, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 85
    .line 86
    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 87
    .line 88
    .line 89
    new-instance p1, Lj/k;

    .line 90
    .line 91
    invoke-direct {p1}, Lj/k;-><init>()V

    .line 92
    .line 93
    .line 94
    iget-object v2, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 95
    .line 96
    invoke-static {v2}, LL/Z;->a(Landroid/view/View;)LL/h0;

    .line 97
    .line 98
    .line 99
    move-result-object v2

    .line 100
    invoke-virtual {v2, v10}, LL/h0;->f(F)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {v2, v8}, LL/h0;->e(LD/g;)V

    .line 104
    .line 105
    .line 106
    iget-boolean v3, p1, Lj/k;->e:Z

    .line 107
    .line 108
    iget-object v6, p1, Lj/k;->a:Ljava/util/ArrayList;

    .line 109
    .line 110
    if-nez v3, :cond_5

    .line 111
    .line 112
    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    :cond_5
    iget-boolean v2, p0, Le/O;->M:Z

    .line 116
    .line 117
    if-eqz v2, :cond_6

    .line 118
    .line 119
    if-eqz v1, :cond_6

    .line 120
    .line 121
    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 122
    .line 123
    .line 124
    invoke-static {v1}, LL/Z;->a(Landroid/view/View;)LL/h0;

    .line 125
    .line 126
    .line 127
    move-result-object v0

    .line 128
    invoke-virtual {v0, v10}, LL/h0;->f(F)V

    .line 129
    .line 130
    .line 131
    iget-boolean v1, p1, Lj/k;->e:Z

    .line 132
    .line 133
    if-nez v1, :cond_6

    .line 134
    .line 135
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    .line 137
    .line 138
    :cond_6
    sget-object v0, Le/O;->X:Landroid/view/animation/DecelerateInterpolator;

    .line 139
    .line 140
    iget-boolean v1, p1, Lj/k;->e:Z

    .line 141
    .line 142
    if-nez v1, :cond_7

    .line 143
    .line 144
    iput-object v0, p1, Lj/k;->c:Landroid/view/animation/Interpolator;

    .line 145
    .line 146
    :cond_7
    if-nez v1, :cond_8

    .line 147
    .line 148
    iput-wide v4, p1, Lj/k;->b:J

    .line 149
    .line 150
    :cond_8
    if-nez v1, :cond_9

    .line 151
    .line 152
    iput-object v9, p1, Lj/k;->d:LL/j0;

    .line 153
    .line 154
    :cond_9
    iput-object p1, p0, Le/O;->Q:Lj/k;

    .line 155
    .line 156
    invoke-virtual {p1}, Lj/k;->b()V

    .line 157
    .line 158
    .line 159
    goto :goto_1

    .line 160
    :cond_a
    iget-object p1, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 161
    .line 162
    invoke-virtual {p1, v7}, Landroid/view/View;->setAlpha(F)V

    .line 163
    .line 164
    .line 165
    iget-object p1, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 166
    .line 167
    invoke-virtual {p1, v10}, Landroid/view/View;->setTranslationY(F)V

    .line 168
    .line 169
    .line 170
    iget-boolean p1, p0, Le/O;->M:Z

    .line 171
    .line 172
    if-eqz p1, :cond_b

    .line 173
    .line 174
    if-eqz v1, :cond_b

    .line 175
    .line 176
    invoke-virtual {v1, v10}, Landroid/view/View;->setTranslationY(F)V

    .line 177
    .line 178
    .line 179
    :cond_b
    invoke-virtual {v9, v6}, Le/M;->a(Landroid/view/View;)V

    .line 180
    .line 181
    .line 182
    :goto_1
    iget-object p1, p0, Le/O;->A:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 183
    .line 184
    if-eqz p1, :cond_16

    .line 185
    .line 186
    invoke-static {p1}, LL/Z;->G(Landroid/view/View;)V

    .line 187
    .line 188
    .line 189
    goto/16 :goto_2

    .line 190
    .line 191
    :cond_c
    iget-boolean v0, p0, Le/O;->P:Z

    .line 192
    .line 193
    if-eqz v0, :cond_16

    .line 194
    .line 195
    iput-boolean v3, p0, Le/O;->P:Z

    .line 196
    .line 197
    iget-object v0, p0, Le/O;->Q:Lj/k;

    .line 198
    .line 199
    if-eqz v0, :cond_d

    .line 200
    .line 201
    invoke-virtual {v0}, Lj/k;->a()V

    .line 202
    .line 203
    .line 204
    :cond_d
    iget v0, p0, Le/O;->L:I

    .line 205
    .line 206
    iget-object v9, p0, Le/O;->T:Le/M;

    .line 207
    .line 208
    if-nez v0, :cond_15

    .line 209
    .line 210
    iget-boolean v0, p0, Le/O;->R:Z

    .line 211
    .line 212
    if-nez v0, :cond_e

    .line 213
    .line 214
    if-eqz p1, :cond_15

    .line 215
    .line 216
    :cond_e
    iget-object v0, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 217
    .line 218
    invoke-virtual {v0, v7}, Landroid/view/View;->setAlpha(F)V

    .line 219
    .line 220
    .line 221
    iget-object v0, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 222
    .line 223
    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/ActionBarContainer;->setTransitioning(Z)V

    .line 224
    .line 225
    .line 226
    new-instance v0, Lj/k;

    .line 227
    .line 228
    invoke-direct {v0}, Lj/k;-><init>()V

    .line 229
    .line 230
    .line 231
    iget-object v6, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 232
    .line 233
    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    .line 234
    .line 235
    .line 236
    move-result v6

    .line 237
    neg-int v6, v6

    .line 238
    int-to-float v6, v6

    .line 239
    if-eqz p1, :cond_f

    .line 240
    .line 241
    filled-new-array {v3, v3}, [I

    .line 242
    .line 243
    .line 244
    move-result-object p1

    .line 245
    iget-object v3, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 246
    .line 247
    invoke-virtual {v3, p1}, Landroid/view/View;->getLocationInWindow([I)V

    .line 248
    .line 249
    .line 250
    aget p1, p1, v2

    .line 251
    .line 252
    int-to-float p1, p1

    .line 253
    sub-float/2addr v6, p1

    .line 254
    :cond_f
    iget-object p1, p0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 255
    .line 256
    invoke-static {p1}, LL/Z;->a(Landroid/view/View;)LL/h0;

    .line 257
    .line 258
    .line 259
    move-result-object p1

    .line 260
    invoke-virtual {p1, v6}, LL/h0;->f(F)V

    .line 261
    .line 262
    .line 263
    invoke-virtual {p1, v8}, LL/h0;->e(LD/g;)V

    .line 264
    .line 265
    .line 266
    iget-boolean v2, v0, Lj/k;->e:Z

    .line 267
    .line 268
    iget-object v3, v0, Lj/k;->a:Ljava/util/ArrayList;

    .line 269
    .line 270
    if-nez v2, :cond_10

    .line 271
    .line 272
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 273
    .line 274
    .line 275
    :cond_10
    iget-boolean p1, p0, Le/O;->M:Z

    .line 276
    .line 277
    if-eqz p1, :cond_11

    .line 278
    .line 279
    if-eqz v1, :cond_11

    .line 280
    .line 281
    invoke-static {v1}, LL/Z;->a(Landroid/view/View;)LL/h0;

    .line 282
    .line 283
    .line 284
    move-result-object p1

    .line 285
    invoke-virtual {p1, v6}, LL/h0;->f(F)V

    .line 286
    .line 287
    .line 288
    iget-boolean v1, v0, Lj/k;->e:Z

    .line 289
    .line 290
    if-nez v1, :cond_11

    .line 291
    .line 292
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 293
    .line 294
    .line 295
    :cond_11
    sget-object p1, Le/O;->W:Landroid/view/animation/AccelerateInterpolator;

    .line 296
    .line 297
    iget-boolean v1, v0, Lj/k;->e:Z

    .line 298
    .line 299
    if-nez v1, :cond_12

    .line 300
    .line 301
    iput-object p1, v0, Lj/k;->c:Landroid/view/animation/Interpolator;

    .line 302
    .line 303
    :cond_12
    if-nez v1, :cond_13

    .line 304
    .line 305
    iput-wide v4, v0, Lj/k;->b:J

    .line 306
    .line 307
    :cond_13
    if-nez v1, :cond_14

    .line 308
    .line 309
    iput-object v9, v0, Lj/k;->d:LL/j0;

    .line 310
    .line 311
    :cond_14
    iput-object v0, p0, Le/O;->Q:Lj/k;

    .line 312
    .line 313
    invoke-virtual {v0}, Lj/k;->b()V

    .line 314
    .line 315
    .line 316
    goto :goto_2

    .line 317
    :cond_15
    invoke-virtual {v9, v6}, Le/M;->a(Landroid/view/View;)V

    .line 318
    .line 319
    .line 320
    :cond_16
    :goto_2
    return-void
.end method
