.class public Lorg/suchacharmthing/rides/WrapContentHeightViewPager;
.super Li0/g;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Li0/g;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final onMeasure(II)V
    .locals 2

    .line 1
    invoke-super {p0, p1, p2}, Li0/g;->onMeasure(II)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Li0/g;->getAdapter()Li0/a;

    .line 5
    .line 6
    .line 7
    move-result-object p2

    .line 8
    check-cast p2, Le1/j;

    .line 9
    .line 10
    iget-object p2, p2, Le1/j;->f:Landroidx/fragment/app/p;

    .line 11
    .line 12
    iget-object p2, p2, Landroidx/fragment/app/p;->F:Landroid/view/View;

    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    invoke-virtual {p2, p1, v1}, Landroid/view/View;->measure(II)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    .line 23
    .line 24
    .line 25
    move-result p2

    .line 26
    if-lez p2, :cond_0

    .line 27
    .line 28
    move v0, p2

    .line 29
    :cond_0
    const/high16 p2, 0x40000000    # 2.0f

    .line 30
    .line 31
    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    .line 32
    .line 33
    .line 34
    move-result p2

    .line 35
    invoke-super {p0, p1, p2}, Li0/g;->onMeasure(II)V

    .line 36
    .line 37
    .line 38
    return-void
.end method
