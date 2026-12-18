.class public final Le1/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# instance fields
.field public final synthetic a:Landroid/view/View;

.field public final synthetic b:Landroid/view/ViewGroup$LayoutParams;

.field public final synthetic c:I

.field public final synthetic d:Lorg/suchacharmthing/rides/MainActivity;


# direct methods
.method public constructor <init>(Lorg/suchacharmthing/rides/MainActivity;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Le1/l;->d:Lorg/suchacharmthing/rides/MainActivity;

    .line 2
    .line 3
    iput-object p2, p0, Le1/l;->a:Landroid/view/View;

    .line 4
    .line 5
    iput-object p3, p0, Le1/l;->b:Landroid/view/ViewGroup$LayoutParams;

    .line 6
    .line 7
    iput p4, p0, Le1/l;->c:I

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final onScroll(Landroid/widget/AbsListView;III)V
    .locals 2

    .line 1
    iget-object p1, p0, Le1/l;->d:Lorg/suchacharmthing/rides/MainActivity;

    .line 2
    .line 3
    iget-object p2, p1, Lorg/suchacharmthing/rides/MainActivity;->w:Landroid/widget/ListView;

    .line 4
    .line 5
    const/4 p3, 0x0

    .line 6
    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    .line 7
    .line 8
    .line 9
    move-result-object p2

    .line 10
    if-nez p2, :cond_0

    .line 11
    .line 12
    const/4 p4, 0x0

    .line 13
    goto :goto_1

    .line 14
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    .line 15
    .line 16
    .line 17
    move-result p4

    .line 18
    neg-int p4, p4

    .line 19
    iget-object v0, p1, Lorg/suchacharmthing/rides/MainActivity;->A:Ljava/util/Hashtable;

    .line 20
    .line 21
    iget-object v1, p1, Lorg/suchacharmthing/rides/MainActivity;->w:Landroid/widget/ListView;

    .line 22
    .line 23
    invoke-virtual {v1}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    .line 32
    .line 33
    .line 34
    move-result p2

    .line 35
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 36
    .line 37
    .line 38
    move-result-object p2

    .line 39
    invoke-virtual {v0, v1, p2}, Ljava/util/Dictionary;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    const/4 p2, 0x0

    .line 43
    :goto_0
    iget-object v1, p1, Lorg/suchacharmthing/rides/MainActivity;->w:Landroid/widget/ListView;

    .line 44
    .line 45
    invoke-virtual {v1}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    .line 46
    .line 47
    .line 48
    move-result v1

    .line 49
    if-ge p2, v1, :cond_2

    .line 50
    .line 51
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    invoke-virtual {v0, v1}, Ljava/util/Dictionary;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    check-cast v1, Ljava/lang/Integer;

    .line 60
    .line 61
    if-eqz v1, :cond_1

    .line 62
    .line 63
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    add-int/2addr v1, p4

    .line 68
    move p4, v1

    .line 69
    :cond_1
    add-int/lit8 p2, p2, 0x1

    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_2
    :goto_1
    iget-object p1, p0, Le1/l;->a:Landroid/view/View;

    .line 73
    .line 74
    if-nez p4, :cond_3

    .line 75
    .line 76
    const/4 p2, 0x4

    .line 77
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 78
    .line 79
    .line 80
    goto :goto_3

    .line 81
    :cond_3
    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    .line 82
    .line 83
    .line 84
    iget p2, p0, Le1/l;->c:I

    .line 85
    .line 86
    if-ge p4, p2, :cond_4

    .line 87
    .line 88
    goto :goto_2

    .line 89
    :cond_4
    move p4, p2

    .line 90
    :goto_2
    iget-object p2, p0, Le1/l;->b:Landroid/view/ViewGroup$LayoutParams;

    .line 91
    .line 92
    iput p4, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 93
    .line 94
    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    .line 96
    .line 97
    :goto_3
    return-void
.end method

.method public final onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    .line 1
    return-void
.end method
