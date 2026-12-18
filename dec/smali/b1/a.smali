.class public final Lb1/a;
.super LU0/d;
.source "SourceFile"

# interfaces
.implements LT0/k;


# static fields
.field public static final a:Lb1/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lb1/a;

    .line 2
    .line 3
    invoke-direct {v0}, Lb1/a;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lb1/a;->a:Lb1/a;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, v0}, LU0/d;-><init>(I)V

    .line 3
    .line 4
    .line 5
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    check-cast p1, LO0/f;

    .line 2
    .line 3
    instance-of v0, p1, Lb1/c;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    check-cast p1, Lb1/c;

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 p1, 0x0

    .line 11
    :goto_0
    return-object p1
.end method
