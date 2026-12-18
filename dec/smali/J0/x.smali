.class public final LJ0/x;
.super Landroid/view/View$AccessibilityDelegate;
.source "SourceFile"


# instance fields
.field public final synthetic a:LJ0/y;


# direct methods
.method public constructor <init>(LJ0/y;)V
    .locals 0

    .line 1
    iput-object p1, p0, LJ0/x;->a:LJ0/y;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, LJ0/x;->a:LJ0/y;

    .line 5
    .line 6
    iget-object p1, p1, LJ0/y;->h:Lcom/google/android/material/textfield/TextInputLayout;

    .line 7
    .line 8
    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    invoke-static {p2, p1}, LJ/f;->l(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/widget/EditText;)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method
