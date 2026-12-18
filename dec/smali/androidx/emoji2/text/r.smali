.class public final Landroidx/emoji2/text/r;
.super Landroidx/emoji2/text/h;
.source "SourceFile"


# static fields
.field public static final d:LF0/e;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, LF0/e;

    .line 2
    .line 3
    const/16 v1, 0x13

    .line 4
    .line 5
    invoke-direct {v0, v1}, LF0/e;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Landroidx/emoji2/text/r;->d:LF0/e;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 2
    new-instance v0, LD/g;

    invoke-direct {v0, p1}, LD/g;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Landroidx/emoji2/text/h;-><init>(Landroidx/emoji2/text/j;)V

    const/4 p1, 0x1

    .line 3
    iput p1, p0, Landroidx/emoji2/text/h;->a:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;LI/e;)V
    .locals 1

    .line 1
    new-instance v0, Landroidx/emoji2/text/q;

    invoke-direct {v0, p1, p2}, Landroidx/emoji2/text/q;-><init>(Landroid/content/Context;LI/e;)V

    invoke-direct {p0, v0}, Landroidx/emoji2/text/h;-><init>(Landroidx/emoji2/text/j;)V

    return-void
.end method
