.class public final synthetic Lorg/suchacharmthing/rides/Settings2Activity$4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/suchacharmthing/rides/Settings2Activity;"
    method = "lambda$build$4"
    proto = "()V"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/suchacharmthing/rides/Settings2Activity;


# direct methods
.method public synthetic constructor <init>(Lorg/suchacharmthing/rides/Settings2Activity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/Settings2Activity$4;->f$0:Lorg/suchacharmthing/rides/Settings2Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/Settings2Activity$4;->f$0:Lorg/suchacharmthing/rides/Settings2Activity;

    invoke-virtual {v0}, Lorg/suchacharmthing/rides/Settings2Activity;->lambda$build$4$org-suchacharmthing-rides-Settings2Activity()V

    return-void
.end method
