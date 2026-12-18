.class public final synthetic LH0/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:LH0/n;

.field public final synthetic b:LZ/l;


# direct methods
.method public synthetic constructor <init>(LH0/n;LZ/l;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LH0/m;->a:LH0/n;

    iput-object p2, p0, LH0/m;->b:LZ/l;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object v0, p0, LH0/m;->a:LH0/n;

    .line 2
    .line 3
    iget-object v1, p0, LH0/m;->b:LZ/l;

    .line 4
    .line 5
    invoke-virtual {v1, p1}, LZ/l;->onClick(Landroid/view/View;)V

    .line 6
    .line 7
    .line 8
    const/4 p1, 0x1

    .line 9
    invoke-virtual {v0, p1}, LH0/l;->a(I)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
