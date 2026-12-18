.class public final LX/a;
.super LX/b;
.source "SourceFile"


# static fields
.field public static final b:LX/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, LX/a;

    .line 2
    .line 3
    invoke-direct {v0}, LX/a;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, LX/a;->b:LX/a;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, LX/b;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method
