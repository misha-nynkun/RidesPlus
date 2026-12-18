.class public final synthetic Lorg/suchacharmthing/rides/SortDialog$1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/SortDialog;"
    method = "lambda$show$1"
    proto = "(Landroid/content/Context;Ljava/lang/String;Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/Runnable;Landroid/app/Dialog;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroidx/preference/Preference;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/Runnable;

.field public final synthetic f$5:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/Runnable;Landroid/app/Dialog;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/SortDialog$1;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lorg/suchacharmthing/rides/SortDialog$1;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lorg/suchacharmthing/rides/SortDialog$1;->f$2:Landroidx/preference/Preference;

    iput-object p4, p0, Lorg/suchacharmthing/rides/SortDialog$1;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lorg/suchacharmthing/rides/SortDialog$1;->f$4:Ljava/lang/Runnable;

    iput-object p6, p0, Lorg/suchacharmthing/rides/SortDialog$1;->f$5:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 9

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/SortDialog$1;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lorg/suchacharmthing/rides/SortDialog$1;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lorg/suchacharmthing/rides/SortDialog$1;->f$2:Landroidx/preference/Preference;

    iget-object v3, p0, Lorg/suchacharmthing/rides/SortDialog$1;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lorg/suchacharmthing/rides/SortDialog$1;->f$4:Ljava/lang/Runnable;

    iget-object v5, p0, Lorg/suchacharmthing/rides/SortDialog$1;->f$5:Landroid/app/Dialog;

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lorg/suchacharmthing/rides/SortDialog;->lambda$show$1(Landroid/content/Context;Ljava/lang/String;Landroidx/preference/Preference;Ljava/lang/String;Ljava/lang/Runnable;Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
