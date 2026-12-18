.class public final LZ/A;
.super Lb0/d0;
.source "SourceFile"


# instance fields
.field public final f:Landroidx/recyclerview/widget/RecyclerView;

.field public final g:Lb0/c0;

.field public final h:LH0/h;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 2

    .line 1
    invoke-direct {p0, p1}, Lb0/d0;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lb0/d0;->e:Lb0/c0;

    .line 5
    .line 6
    iput-object v0, p0, LZ/A;->g:Lb0/c0;

    .line 7
    .line 8
    new-instance v0, LH0/h;

    .line 9
    .line 10
    const/4 v1, 0x1

    .line 11
    invoke-direct {v0, v1, p0}, LH0/h;-><init>(ILjava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, LZ/A;->h:LH0/h;

    .line 15
    .line 16
    iput-object p1, p0, LZ/A;->f:Landroidx/recyclerview/widget/RecyclerView;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final j()LL/c;
    .locals 1

    .line 1
    iget-object v0, p0, LZ/A;->h:LH0/h;

    .line 2
    .line 3
    return-object v0
.end method
