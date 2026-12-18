.class public final Lb1/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LO0/g;


# instance fields
.field public final a:LU0/d;

.field public final b:LO0/g;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    sget-object v0, LO0/d;->a:LO0/d;

    .line 2
    .line 3
    sget-object v1, Lb1/a;->a:Lb1/a;

    .line 4
    .line 5
    const-string v2, "baseKey"

    .line 6
    .line 7
    invoke-static {v0, v2}, LU0/c;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    check-cast v1, LU0/d;

    .line 14
    .line 15
    iput-object v1, p0, Lb1/b;->a:LU0/d;

    .line 16
    .line 17
    iput-object v0, p0, Lb1/b;->b:LO0/g;

    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public final a(Lb1/c;)LO0/f;
    .locals 1

    .line 1
    iget-object v0, p0, Lb1/b;->a:LU0/d;

    .line 2
    .line 3
    invoke-interface {v0, p1}, LT0/k;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    check-cast p1, LO0/f;

    .line 8
    .line 9
    return-object p1
.end method
