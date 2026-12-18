.class public final Landroidx/lifecycle/B;
.super LU0/d;
.source "SourceFile"

# interfaces
.implements LT0/k;


# static fields
.field public static final a:Landroidx/lifecycle/B;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Landroidx/lifecycle/B;

    invoke-direct {v0}, Landroidx/lifecycle/B;-><init>()V

    sput-object v0, Landroidx/lifecycle/B;->a:Landroidx/lifecycle/B;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, LU0/d;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    check-cast p1, LX/b;

    .line 2
    .line 3
    const-string v0, "$this$initializer"

    .line 4
    .line 5
    invoke-static {p1, v0}, LU0/c;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    new-instance p1, Landroidx/lifecycle/F;

    .line 9
    .line 10
    invoke-direct {p1}, Landroidx/lifecycle/F;-><init>()V

    .line 11
    .line 12
    .line 13
    return-object p1
.end method
