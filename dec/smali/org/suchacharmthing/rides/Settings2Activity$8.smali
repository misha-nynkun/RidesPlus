.class public final synthetic Lorg/suchacharmthing/rides/Settings2Activity$8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/Settings2Activity;"
    method = "lambda$build$1"
    proto = "([Landroid/widget/TextView;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/suchacharmthing/rides/Settings2Activity;

.field public final synthetic f$1:[Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lorg/suchacharmthing/rides/Settings2Activity;[Landroid/widget/TextView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/Settings2Activity$8;->f$0:Lorg/suchacharmthing/rides/Settings2Activity;

    iput-object p2, p0, Lorg/suchacharmthing/rides/Settings2Activity$8;->f$1:[Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/Settings2Activity$8;->f$0:Lorg/suchacharmthing/rides/Settings2Activity;

    iget-object v1, p0, Lorg/suchacharmthing/rides/Settings2Activity$8;->f$1:[Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Lorg/suchacharmthing/rides/Settings2Activity;->lambda$build$1$org-suchacharmthing-rides-Settings2Activity([Landroid/widget/TextView;)V

    return-void
.end method
