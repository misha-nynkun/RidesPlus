.class public final Landroidx/emoji2/text/f;
.super LP/i;
.source "SourceFile"


# instance fields
.field public final synthetic y:Landroidx/emoji2/text/g;


# direct methods
.method public constructor <init>(Landroidx/emoji2/text/g;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroidx/emoji2/text/f;->y:Landroidx/emoji2/text/g;

    .line 2
    .line 3
    invoke-direct {p0}, LP/i;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final F(Ljava/lang/Throwable;)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/emoji2/text/f;->y:Landroidx/emoji2/text/g;

    .line 2
    .line 3
    iget-object v0, v0, LD/g;->b:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Landroidx/emoji2/text/k;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Landroidx/emoji2/text/k;->d(Ljava/lang/Throwable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final I(LH0/q;)V
    .locals 4

    .line 1
    iget-object v0, p0, Landroidx/emoji2/text/f;->y:Landroidx/emoji2/text/g;

    .line 2
    .line 3
    iput-object p1, v0, Landroidx/emoji2/text/g;->d:LH0/q;

    .line 4
    .line 5
    new-instance p1, LC/i;

    .line 6
    .line 7
    iget-object v1, v0, Landroidx/emoji2/text/g;->d:LH0/q;

    .line 8
    .line 9
    new-instance v2, LF0/e;

    .line 10
    .line 11
    const/16 v3, 0x12

    .line 12
    .line 13
    invoke-direct {v2, v3}, LF0/e;-><init>(I)V

    .line 14
    .line 15
    .line 16
    iget-object v3, v0, LD/g;->b:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v3, Landroidx/emoji2/text/k;

    .line 19
    .line 20
    iget-object v3, v3, Landroidx/emoji2/text/k;->h:Landroidx/emoji2/text/e;

    .line 21
    .line 22
    invoke-direct {p1, v1, v2, v3}, LC/i;-><init>(LH0/q;LF0/e;Landroidx/emoji2/text/e;)V

    .line 23
    .line 24
    .line 25
    iput-object p1, v0, Landroidx/emoji2/text/g;->c:LC/i;

    .line 26
    .line 27
    iget-object p1, v0, LD/g;->b:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast p1, Landroidx/emoji2/text/k;

    .line 30
    .line 31
    invoke-virtual {p1}, Landroidx/emoji2/text/k;->e()V

    .line 32
    .line 33
    .line 34
    return-void
.end method
