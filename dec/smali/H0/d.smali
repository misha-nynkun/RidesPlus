.class public final LH0/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic a:I

.field public b:I

.field public final synthetic c:LH0/l;


# direct methods
.method public constructor <init>(LH0/l;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LH0/d;->a:I

    .line 3
    iput-object p1, p0, LH0/d;->c:LH0/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 4
    iput p1, p0, LH0/d;->b:I

    return-void
.end method

.method public constructor <init>(LH0/l;I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LH0/d;->a:I

    .line 1
    iput-object p1, p0, LH0/d;->c:LH0/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p2, p0, LH0/d;->b:I

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 1
    iget v0, p0, LH0/d;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    check-cast p1, Ljava/lang/Integer;

    .line 11
    .line 12
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    sget-boolean v0, LH0/l;->y:Z

    .line 17
    .line 18
    iget-object v1, p0, LH0/d;->c:LH0/l;

    .line 19
    .line 20
    if-eqz v0, :cond_0

    .line 21
    .line 22
    iget-object v0, v1, LH0/l;->i:LH0/k;

    .line 23
    .line 24
    iget v1, p0, LH0/d;->b:I

    .line 25
    .line 26
    sub-int v1, p1, v1

    .line 27
    .line 28
    invoke-static {v0, v1}, LL/Z;->x(Landroid/view/View;I)V

    .line 29
    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    iget-object v0, v1, LH0/l;->i:LH0/k;

    .line 33
    .line 34
    int-to-float v1, p1

    .line 35
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 36
    .line 37
    .line 38
    :goto_0
    iput p1, p0, LH0/d;->b:I

    .line 39
    .line 40
    return-void

    .line 41
    :pswitch_0
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    check-cast p1, Ljava/lang/Integer;

    .line 46
    .line 47
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 48
    .line 49
    .line 50
    move-result p1

    .line 51
    sget-boolean v0, LH0/l;->y:Z

    .line 52
    .line 53
    iget-object v1, p0, LH0/d;->c:LH0/l;

    .line 54
    .line 55
    if-eqz v0, :cond_1

    .line 56
    .line 57
    iget-object v0, v1, LH0/l;->i:LH0/k;

    .line 58
    .line 59
    iget v1, p0, LH0/d;->b:I

    .line 60
    .line 61
    sub-int v1, p1, v1

    .line 62
    .line 63
    invoke-static {v0, v1}, LL/Z;->x(Landroid/view/View;I)V

    .line 64
    .line 65
    .line 66
    goto :goto_1

    .line 67
    :cond_1
    iget-object v0, v1, LH0/l;->i:LH0/k;

    .line 68
    .line 69
    int-to-float v1, p1

    .line 70
    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 71
    .line 72
    .line 73
    :goto_1
    iput p1, p0, LH0/d;->b:I

    .line 74
    .line 75
    return-void

    .line 76
    nop

    .line 77
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
