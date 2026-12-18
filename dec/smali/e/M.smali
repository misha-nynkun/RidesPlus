.class public final Le/M;
.super LL/j0;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Le/O;


# direct methods
.method public synthetic constructor <init>(Le/O;I)V
    .locals 0

    .line 1
    iput p2, p0, Le/M;->a:I

    iput-object p1, p0, Le/M;->b:Le/O;

    invoke-direct {p0}, LL/j0;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)V
    .locals 3

    .line 1
    iget p1, p0, Le/M;->a:I

    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    iget-object v0, p0, Le/M;->b:Le/O;

    .line 8
    .line 9
    iput-object p1, v0, Le/O;->Q:Lj/k;

    .line 10
    .line 11
    iget-object p1, v0, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :pswitch_0
    iget-object p1, p0, Le/M;->b:Le/O;

    .line 18
    .line 19
    iget-boolean v0, p1, Le/O;->M:Z

    .line 20
    .line 21
    if-eqz v0, :cond_0

    .line 22
    .line 23
    iget-object v0, p1, Le/O;->E:Landroid/view/View;

    .line 24
    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    const/4 v1, 0x0

    .line 28
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 29
    .line 30
    .line 31
    iget-object v0, p1, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 34
    .line 35
    .line 36
    :cond_0
    iget-object v0, p1, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 37
    .line 38
    const/16 v1, 0x8

    .line 39
    .line 40
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/ActionBarContainer;->setVisibility(I)V

    .line 41
    .line 42
    .line 43
    iget-object v0, p1, Le/O;->B:Landroidx/appcompat/widget/ActionBarContainer;

    .line 44
    .line 45
    const/4 v1, 0x0

    .line 46
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/ActionBarContainer;->setTransitioning(Z)V

    .line 47
    .line 48
    .line 49
    const/4 v0, 0x0

    .line 50
    iput-object v0, p1, Le/O;->Q:Lj/k;

    .line 51
    .line 52
    iget-object v1, p1, Le/O;->I:LC/i;

    .line 53
    .line 54
    if-eqz v1, :cond_1

    .line 55
    .line 56
    iget-object v2, p1, Le/O;->H:Le/N;

    .line 57
    .line 58
    invoke-virtual {v1, v2}, LC/i;->C(Lj/a;)V

    .line 59
    .line 60
    .line 61
    iput-object v0, p1, Le/O;->H:Le/N;

    .line 62
    .line 63
    iput-object v0, p1, Le/O;->I:LC/i;

    .line 64
    .line 65
    :cond_1
    iget-object p1, p1, Le/O;->A:Landroidx/appcompat/widget/ActionBarOverlayLayout;

    .line 66
    .line 67
    if-eqz p1, :cond_2

    .line 68
    .line 69
    invoke-static {p1}, LL/Z;->G(Landroid/view/View;)V

    .line 70
    .line 71
    .line 72
    :cond_2
    return-void

    .line 73
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
