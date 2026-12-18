.class public final LM/a;
.super Landroid/text/style/ClickableSpan;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:LM/k;

.field public final c:I


# direct methods
.method public constructor <init>(ILM/k;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, LM/a;->a:I

    .line 5
    .line 6
    iput-object p2, p0, LM/a;->b:LM/k;

    .line 7
    .line 8
    iput p3, p0, LM/a;->c:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    new-instance p1, Landroid/os/Bundle;

    .line 2
    .line 3
    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v0, "ACCESSIBILITY_CLICKABLE_SPAN_ID"

    .line 7
    .line 8
    iget v1, p0, LM/a;->a:I

    .line 9
    .line 10
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 11
    .line 12
    .line 13
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 14
    .line 15
    const/16 v1, 0x10

    .line 16
    .line 17
    iget-object v2, p0, LM/a;->b:LM/k;

    .line 18
    .line 19
    if-lt v0, v1, :cond_0

    .line 20
    .line 21
    iget-object v0, v2, LM/k;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 22
    .line 23
    iget v1, p0, LM/a;->c:I

    .line 24
    .line 25
    invoke-static {v0, v1, p1}, LA/k;->q(Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/os/Bundle;)Z

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    :goto_0
    return-void
.end method
