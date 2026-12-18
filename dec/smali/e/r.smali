.class public final Le/r;
.super LL/j0;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Le/r;->a:I

    iput-object p2, p0, Le/r;->b:Ljava/lang/Object;

    invoke-direct {p0}, LL/j0;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;)V
    .locals 2

    .line 1
    iget p1, p0, Le/r;->a:I

    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object p1, p0, Le/r;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p1, LC/i;

    .line 9
    .line 10
    iget-object v0, p1, LC/i;->c:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, Le/C;

    .line 13
    .line 14
    iget-object v0, v0, Le/C;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 15
    .line 16
    const/16 v1, 0x8

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    .line 19
    .line 20
    .line 21
    iget-object p1, p1, LC/i;->c:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast p1, Le/C;

    .line 24
    .line 25
    iget-object v0, p1, Le/C;->w:Landroid/widget/PopupWindow;

    .line 26
    .line 27
    if-eqz v0, :cond_0

    .line 28
    .line 29
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    iget-object v0, p1, Le/C;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 34
    .line 35
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    instance-of v0, v0, Landroid/view/View;

    .line 40
    .line 41
    if-eqz v0, :cond_1

    .line 42
    .line 43
    iget-object v0, p1, Le/C;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 44
    .line 45
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    check-cast v0, Landroid/view/View;

    .line 50
    .line 51
    invoke-static {v0}, LL/Z;->G(Landroid/view/View;)V

    .line 52
    .line 53
    .line 54
    :cond_1
    :goto_0
    iget-object v0, p1, Le/C;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 55
    .line 56
    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionBarContextView;->e()V

    .line 57
    .line 58
    .line 59
    iget-object v0, p1, Le/C;->y:LL/h0;

    .line 60
    .line 61
    const/4 v1, 0x0

    .line 62
    invoke-virtual {v0, v1}, LL/h0;->d(LL/i0;)V

    .line 63
    .line 64
    .line 65
    iput-object v1, p1, Le/C;->y:LL/h0;

    .line 66
    .line 67
    iget-object p1, p1, Le/C;->A:Landroid/view/ViewGroup;

    .line 68
    .line 69
    invoke-static {p1}, LL/Z;->G(Landroid/view/View;)V

    .line 70
    .line 71
    .line 72
    return-void

    .line 73
    :pswitch_0
    iget-object p1, p0, Le/r;->b:Ljava/lang/Object;

    .line 74
    .line 75
    check-cast p1, Le/C;

    .line 76
    .line 77
    iget-object v0, p1, Le/C;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 78
    .line 79
    const/high16 v1, 0x3f800000    # 1.0f

    .line 80
    .line 81
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 82
    .line 83
    .line 84
    iget-object v0, p1, Le/C;->y:LL/h0;

    .line 85
    .line 86
    const/4 v1, 0x0

    .line 87
    invoke-virtual {v0, v1}, LL/h0;->d(LL/i0;)V

    .line 88
    .line 89
    .line 90
    iput-object v1, p1, Le/C;->y:LL/h0;

    .line 91
    .line 92
    return-void

    .line 93
    :pswitch_1
    iget-object p1, p0, Le/r;->b:Ljava/lang/Object;

    .line 94
    .line 95
    check-cast p1, Le/p;

    .line 96
    .line 97
    iget-object p1, p1, Le/p;->b:Le/C;

    .line 98
    .line 99
    iget-object v0, p1, Le/C;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 100
    .line 101
    const/high16 v1, 0x3f800000    # 1.0f

    .line 102
    .line 103
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 104
    .line 105
    .line 106
    iget-object v0, p1, Le/C;->y:LL/h0;

    .line 107
    .line 108
    const/4 v1, 0x0

    .line 109
    invoke-virtual {v0, v1}, LL/h0;->d(LL/i0;)V

    .line 110
    .line 111
    .line 112
    iput-object v1, p1, Le/C;->y:LL/h0;

    .line 113
    .line 114
    return-void

    .line 115
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public b(Landroid/view/View;)V
    .locals 2

    .line 1
    iget p1, p0, Le/r;->a:I

    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    return-void

    .line 7
    :pswitch_0
    iget-object p1, p0, Le/r;->b:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p1, Le/C;

    .line 10
    .line 11
    iget-object v0, p1, Le/C;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    .line 15
    .line 16
    .line 17
    iget-object v0, p1, Le/C;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 18
    .line 19
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    instance-of v0, v0, Landroid/view/View;

    .line 24
    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    iget-object p1, p1, Le/C;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 28
    .line 29
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    check-cast p1, Landroid/view/View;

    .line 34
    .line 35
    invoke-static {p1}, LL/Z;->G(Landroid/view/View;)V

    .line 36
    .line 37
    .line 38
    :cond_0
    return-void

    .line 39
    :pswitch_1
    iget-object p1, p0, Le/r;->b:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast p1, Le/p;

    .line 42
    .line 43
    iget-object p1, p1, Le/p;->b:Le/C;

    .line 44
    .line 45
    iget-object p1, p1, Le/C;->v:Landroidx/appcompat/widget/ActionBarContextView;

    .line 46
    .line 47
    const/4 v0, 0x0

    .line 48
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    nop

    .line 53
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
