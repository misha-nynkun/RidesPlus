.class public final LL/W;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/OnReceiveContentListener;


# instance fields
.field public final a:LL/v;


# direct methods
.method public constructor <init>(LL/v;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LL/W;->a:LL/v;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onReceiveContent(Landroid/view/View;Landroid/view/ContentInfo;)Landroid/view/ContentInfo;
    .locals 2

    .line 1
    new-instance v0, LL/h;

    .line 2
    .line 3
    new-instance v1, LD/g;

    .line 4
    .line 5
    invoke-direct {v1, p2}, LD/g;-><init>(Landroid/view/ContentInfo;)V

    .line 6
    .line 7
    .line 8
    invoke-direct {v0, v1}, LL/h;-><init>(LL/g;)V

    .line 9
    .line 10
    .line 11
    iget-object v1, p0, LL/W;->a:LL/v;

    .line 12
    .line 13
    check-cast v1, LP/z;

    .line 14
    .line 15
    invoke-virtual {v1, p1, v0}, LP/z;->a(Landroid/view/View;LL/h;)LL/h;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    if-nez p1, :cond_0

    .line 20
    .line 21
    const/4 p1, 0x0

    .line 22
    return-object p1

    .line 23
    :cond_0
    if-ne p1, v0, :cond_1

    .line 24
    .line 25
    return-object p2

    .line 26
    :cond_1
    iget-object p1, p1, LL/h;->a:LL/g;

    .line 27
    .line 28
    invoke-interface {p1}, LL/g;->l()Landroid/view/ContentInfo;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    invoke-static {p1}, LC0/e;->e(Ljava/lang/Object;)Landroid/view/ContentInfo;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    return-object p1
.end method
