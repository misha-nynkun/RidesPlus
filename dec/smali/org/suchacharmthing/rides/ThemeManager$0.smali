.class public final synthetic Lorg/suchacharmthing/rides/ThemeManager$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/ThemeManager;"
    method = "lambda$apply$0"
    proto = "(Landroid/app/Activity;Z)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/ThemeManager$0;->f$0:Landroid/app/Activity;

    iput-boolean p2, p0, Lorg/suchacharmthing/rides/ThemeManager$0;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/ThemeManager$0;->f$0:Landroid/app/Activity;

    iget-boolean v1, p0, Lorg/suchacharmthing/rides/ThemeManager$0;->f$1:Z

    invoke-static {v0, v1}, Lorg/suchacharmthing/rides/ThemeManager;->lambda$apply$0(Landroid/app/Activity;Z)V

    return-void
.end method
