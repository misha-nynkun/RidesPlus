.class final Lorg/suchacharmthing/rides/CardSwipe$State;
.super Ljava/lang/Object;
.source "CardSwipe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/suchacharmthing/rides/CardSwipe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field downX:F

.field downY:F

.field getCurrentItem:Ljava/lang/reflect/Method;

.field insidePager:Z

.field pager:Landroid/view/View;

.field setCurrentItem:Ljava/lang/reflect/Method;

.field swiping:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/suchacharmthing/rides/CardSwipe$1;)V
    .registers 2

    .line 18
    invoke-direct {p0}, Lorg/suchacharmthing/rides/CardSwipe$State;-><init>()V

    return-void
.end method
