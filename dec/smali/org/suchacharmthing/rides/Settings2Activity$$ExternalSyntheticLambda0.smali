.class public final synthetic Lorg/suchacharmthing/rides/Settings2Activity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lorg/suchacharmthing/rides/Settings2Activity;

.field public final synthetic f$1:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lorg/suchacharmthing/rides/Settings2Activity;Landroid/widget/TextView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/suchacharmthing/rides/Settings2Activity$$ExternalSyntheticLambda0;->f$0:Lorg/suchacharmthing/rides/Settings2Activity;

    iput-object p2, p0, Lorg/suchacharmthing/rides/Settings2Activity$$ExternalSyntheticLambda0;->f$1:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 5

    .line 0
    iget-object v0, p0, Lorg/suchacharmthing/rides/Settings2Activity$$ExternalSyntheticLambda0;->f$0:Lorg/suchacharmthing/rides/Settings2Activity;

    iget-object v1, p0, Lorg/suchacharmthing/rides/Settings2Activity$$ExternalSyntheticLambda0;->f$1:Landroid/widget/TextView;

    invoke-virtual {v0, v1, p1, p2}, Lorg/suchacharmthing/rides/Settings2Activity;->lambda$addBackgroundSwitch$7$org-suchacharmthing-rides-Settings2Activity(Landroid/widget/TextView;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
