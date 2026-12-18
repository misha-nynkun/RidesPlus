.class public final Landroidx/fragment/app/s;
.super LP/i;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/J;
.implements Landroidx/activity/o;
.implements Landroidx/activity/result/c;
.implements Landroidx/fragment/app/H;


# instance fields
.field public final A:Landroid/os/Handler;

.field public final B:Landroidx/fragment/app/E;

.field public final synthetic C:Le/j;

.field public final y:Le/j;

.field public final z:Le/j;


# direct methods
.method public constructor <init>(Le/j;)V
    .locals 2

    .line 1
    iput-object p1, p0, Landroidx/fragment/app/s;->C:Le/j;

    .line 2
    .line 3
    new-instance v0, Landroid/os/Handler;

    .line 4
    .line 5
    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-direct {p0}, LP/i;-><init>()V

    .line 9
    .line 10
    .line 11
    new-instance v1, Landroidx/fragment/app/E;

    .line 12
    .line 13
    invoke-direct {v1}, Landroidx/fragment/app/E;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v1, p0, Landroidx/fragment/app/s;->B:Landroidx/fragment/app/E;

    .line 17
    .line 18
    iput-object p1, p0, Landroidx/fragment/app/s;->y:Le/j;

    .line 19
    .line 20
    iput-object p1, p0, Landroidx/fragment/app/s;->z:Le/j;

    .line 21
    .line 22
    iput-object v0, p0, Landroidx/fragment/app/s;->A:Landroid/os/Handler;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final G(I)Landroid/view/View;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/s;->C:Le/j;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Le/j;->findViewById(I)Landroid/view/View;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    return-object p1
.end method

.method public final H()Z
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/s;->C:Le/j;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {v0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    const/4 v0, 0x1

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 v0, 0x0

    .line 18
    :goto_0
    return v0
.end method

.method public final a()V
    .locals 0

    .line 1
    return-void
.end method

.method public final c()Landroidx/lifecycle/I;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/s;->C:Le/j;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroidx/activity/i;->c()Landroidx/lifecycle/I;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public final d()Landroidx/lifecycle/s;
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/fragment/app/s;->C:Le/j;

    .line 2
    .line 3
    iget-object v0, v0, Le/j;->o:Landroidx/lifecycle/s;

    .line 4
    .line 5
    return-object v0
.end method
