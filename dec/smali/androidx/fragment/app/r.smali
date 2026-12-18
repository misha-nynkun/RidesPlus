.class public final Landroidx/fragment/app/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La/b;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Le/j;


# direct methods
.method public synthetic constructor <init>(Le/j;I)V
    .locals 0

    .line 1
    iput p2, p0, Landroidx/fragment/app/r;->a:I

    iput-object p1, p0, Landroidx/fragment/app/r;->b:Le/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    .line 1
    iget v0, p0, Landroidx/fragment/app/r;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Landroidx/fragment/app/r;->b:Le/j;

    .line 7
    .line 8
    invoke-virtual {v0}, Le/j;->h()Le/n;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v1}, Le/n;->a()V

    .line 13
    .line 14
    .line 15
    iget-object v0, v0, Landroidx/activity/i;->e:Lc0/e;

    .line 16
    .line 17
    iget-object v0, v0, Lc0/e;->b:Lc0/d;

    .line 18
    .line 19
    const-string v2, "androidx:appcompat"

    .line 20
    .line 21
    invoke-virtual {v0, v2}, Lc0/d;->c(Ljava/lang/String;)Landroid/os/Bundle;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1}, Le/n;->d()V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :pswitch_0
    iget-object v0, p0, Landroidx/fragment/app/r;->b:Le/j;

    .line 29
    .line 30
    iget-object v1, v0, Le/j;->n:LD/g;

    .line 31
    .line 32
    iget-object v2, v1, LD/g;->b:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast v2, Landroidx/fragment/app/s;

    .line 35
    .line 36
    iget-object v3, v2, Landroidx/fragment/app/s;->B:Landroidx/fragment/app/E;

    .line 37
    .line 38
    const/4 v4, 0x0

    .line 39
    invoke-virtual {v3, v2, v2, v4}, Landroidx/fragment/app/E;->b(Landroidx/fragment/app/s;LP/i;Landroidx/fragment/app/p;)V

    .line 40
    .line 41
    .line 42
    iget-object v0, v0, Landroidx/activity/i;->e:Lc0/e;

    .line 43
    .line 44
    iget-object v0, v0, Lc0/e;->b:Lc0/d;

    .line 45
    .line 46
    const-string v2, "android:support:fragments"

    .line 47
    .line 48
    invoke-virtual {v0, v2}, Lc0/d;->c(Ljava/lang/String;)Landroid/os/Bundle;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    if-eqz v0, :cond_0

    .line 53
    .line 54
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    iget-object v1, v1, LD/g;->b:Ljava/lang/Object;

    .line 59
    .line 60
    check-cast v1, Landroidx/fragment/app/s;

    .line 61
    .line 62
    iget-object v1, v1, Landroidx/fragment/app/s;->B:Landroidx/fragment/app/E;

    .line 63
    .line 64
    invoke-virtual {v1, v0}, Landroidx/fragment/app/E;->O(Landroid/os/Parcelable;)V

    .line 65
    .line 66
    .line 67
    :cond_0
    return-void

    .line 68
    nop

    .line 69
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
