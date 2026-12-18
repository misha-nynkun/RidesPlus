.class public final Le/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/AlertController$RecycleListView;

.field public final synthetic b:Le/h;

.field public final synthetic c:Le/f;


# direct methods
.method public constructor <init>(Le/f;Landroidx/appcompat/app/AlertController$RecycleListView;Le/h;)V
    .locals 0

    .line 1
    iput-object p1, p0, Le/e;->c:Le/f;

    .line 2
    .line 3
    iput-object p2, p0, Le/e;->a:Landroidx/appcompat/app/AlertController$RecycleListView;

    .line 4
    .line 5
    iput-object p3, p0, Le/e;->b:Le/h;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 1
    iget-object p1, p0, Le/e;->c:Le/f;

    .line 2
    .line 3
    iget-object p2, p1, Le/f;->p:[Z

    .line 4
    .line 5
    iget-object p4, p0, Le/e;->a:Landroidx/appcompat/app/AlertController$RecycleListView;

    .line 6
    .line 7
    if-eqz p2, :cond_0

    .line 8
    .line 9
    invoke-virtual {p4, p3}, Landroid/widget/AbsListView;->isItemChecked(I)Z

    .line 10
    .line 11
    .line 12
    move-result p5

    .line 13
    aput-boolean p5, p2, p3

    .line 14
    .line 15
    :cond_0
    iget-object p1, p1, Le/f;->t:LZ/j;

    .line 16
    .line 17
    iget-object p2, p0, Le/e;->b:Le/h;

    .line 18
    .line 19
    iget-object p2, p2, Le/h;->b:Le/i;

    .line 20
    .line 21
    invoke-virtual {p4, p3}, Landroid/widget/AbsListView;->isItemChecked(I)Z

    .line 22
    .line 23
    .line 24
    move-result p4

    .line 25
    invoke-virtual {p1, p2, p3, p4}, LZ/j;->onClick(Landroid/content/DialogInterface;IZ)V

    .line 26
    .line 27
    .line 28
    return-void
.end method
