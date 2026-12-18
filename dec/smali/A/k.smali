.class public abstract synthetic LA/k;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static bridge synthetic a(Landroid/view/View;)I
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getImportantForAccessibility()I

    move-result p0

    return p0
.end method

.method public static bridge synthetic b(Landroid/widget/EditText;)I
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/widget/EditText;->getMinLines()I

    move-result p0

    return p0
.end method

.method public static bridge synthetic c(Lcom/google/android/material/chip/Chip;)I
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/widget/CheckBox;->getMinHeight()I

    move-result p0

    return p0
.end method

.method public static bridge synthetic d(Landroid/app/Notification$Builder;)Landroid/app/Notification;
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic e(Ljava/lang/Object;)Landroid/util/LongSparseArray;
    .locals 0

    .line 1
    check-cast p0, Landroid/util/LongSparseArray;

    return-object p0
.end method

.method public static bridge synthetic f(Landroid/view/ActionProvider;Lk/o;)Landroid/view/View;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Landroid/view/ActionProvider;->onCreateActionView(Landroid/view/MenuItem;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic g(Ljava/lang/Object;)Landroid/view/accessibility/AccessibilityNodeProvider;
    .locals 0

    .line 1
    check-cast p0, Landroid/view/accessibility/AccessibilityNodeProvider;

    return-object p0
.end method

.method public static bridge synthetic h(Landroid/content/pm/ActivityInfo;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->parentActivityName:Ljava/lang/String;

    return-object p0
.end method

.method public static bridge synthetic i(Landroid/view/ActionProvider;Lk/q;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Landroid/view/ActionProvider;->setVisibilityListener(Landroid/view/ActionProvider$VisibilityListener;)V

    return-void
.end method

.method public static bridge synthetic j(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    return-void
.end method

.method public static bridge synthetic k(Landroid/view/accessibility/AccessibilityNodeInfo;Lcom/google/android/material/chip/Chip;I)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    return-void
.end method

.method public static bridge synthetic l(Landroid/view/accessibility/AccessibilityNodeInfo;Z)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAccessibilityFocused(Z)V

    return-void
.end method

.method public static bridge synthetic m(Landroidx/recyclerview/widget/RecyclerView;Ljava/lang/CharSequence;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->announceForAccessibility(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static bridge synthetic n(Lcom/google/android/material/internal/CheckableImageButton;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public static bridge synthetic o(Lcom/google/android/material/textfield/TextInputLayout;Ljava/lang/CharSequence;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->announceForAccessibility(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static bridge synthetic p(Landroid/view/ActionProvider;)Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/view/ActionProvider;->overridesItemVisibility()Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic q(Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/os/Bundle;)Z
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic r(Lcom/google/android/material/chip/Chip;)I
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/widget/CheckBox;->getMinWidth()I

    move-result p0

    return p0
.end method

.method public static bridge synthetic s(Landroid/view/accessibility/AccessibilityNodeInfo;Lcom/google/android/material/chip/Chip;I)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSource(Landroid/view/View;I)V

    return-void
.end method

.method public static bridge synthetic t(Landroid/view/ActionProvider;)Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/view/ActionProvider;->isVisible()Z

    move-result p0

    return p0
.end method
