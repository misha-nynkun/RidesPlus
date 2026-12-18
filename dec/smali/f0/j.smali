.class public final Lf0/j;
.super Lf0/p;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lf0/j;->a:I

    iput-object p2, p0, Lf0/j;->b:Ljava/lang/Object;

    invoke-direct {p0}, Lf0/p;-><init>()V

    return-void
.end method

.method public constructor <init>(Lf0/c;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lf0/j;->a:I

    .line 2
    invoke-direct {p0}, Lf0/p;-><init>()V

    .line 3
    iput-object p1, p0, Lf0/j;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final c(Lf0/o;)V
    .locals 3

    .line 1
    iget v0, p0, Lf0/j;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lf0/j;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lf0/c;

    .line 9
    .line 10
    iget v1, v0, Lf0/c;->y:I

    .line 11
    .line 12
    add-int/lit8 v1, v1, -0x1

    .line 13
    .line 14
    iput v1, v0, Lf0/c;->y:I

    .line 15
    .line 16
    if-nez v1, :cond_0

    .line 17
    .line 18
    const/4 v1, 0x0

    .line 19
    iput-boolean v1, v0, Lf0/c;->z:Z

    .line 20
    .line 21
    invoke-virtual {v0}, Lf0/o;->m()V

    .line 22
    .line 23
    .line 24
    :cond_0
    invoke-virtual {p1, p0}, Lf0/o;->v(Lf0/n;)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :pswitch_0
    iget-object v0, p0, Lf0/j;->b:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast v0, Lf0/o;

    .line 31
    .line 32
    invoke-virtual {v0}, Lf0/o;->x()V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p1, p0}, Lf0/o;->v(Lf0/n;)V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :pswitch_1
    sget-object v0, Lf0/x;->a:LF0/e;

    .line 40
    .line 41
    iget-object v1, p0, Lf0/j;->b:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast v1, Landroid/view/View;

    .line 44
    .line 45
    const/high16 v2, 0x3f800000    # 1.0f

    .line 46
    .line 47
    invoke-virtual {v0, v1, v2}, LF0/e;->A(Landroid/view/View;F)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0, v1}, LF0/e;->c(Landroid/view/View;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p1, p0}, Lf0/o;->v(Lf0/n;)V

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public d(Lf0/o;)V
    .locals 1

    .line 1
    iget p1, p0, Lf0/j;->a:I

    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    return-void

    .line 7
    :pswitch_0
    iget-object p1, p0, Lf0/j;->b:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p1, Lf0/c;

    .line 10
    .line 11
    iget-boolean v0, p1, Lf0/c;->z:Z

    .line 12
    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    invoke-virtual {p1}, Lf0/o;->E()V

    .line 16
    .line 17
    .line 18
    const/4 v0, 0x1

    .line 19
    iput-boolean v0, p1, Lf0/c;->z:Z

    .line 20
    .line 21
    :cond_0
    return-void

    .line 22
    nop

    .line 23
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method
