.class public final Landroidx/fragment/app/K;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public b:Landroidx/fragment/app/p;

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:Landroidx/lifecycle/l;

.field public h:Landroidx/lifecycle/l;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILandroidx/fragment/app/p;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput p1, p0, Landroidx/fragment/app/K;->a:I

    .line 4
    iput-object p2, p0, Landroidx/fragment/app/K;->b:Landroidx/fragment/app/p;

    .line 5
    sget-object p1, Landroidx/lifecycle/l;->e:Landroidx/lifecycle/l;

    iput-object p1, p0, Landroidx/fragment/app/K;->g:Landroidx/lifecycle/l;

    .line 6
    iput-object p1, p0, Landroidx/fragment/app/K;->h:Landroidx/lifecycle/l;

    return-void
.end method
