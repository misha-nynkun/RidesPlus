.class public final synthetic Le/D;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LL/l;


# instance fields
.field public final synthetic a:Le/i;


# direct methods
.method public synthetic constructor <init>(Le/i;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le/D;->a:Le/i;

    return-void
.end method


# virtual methods
.method public final e(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Le/D;->a:Le/i;

    invoke-virtual {v0, p1}, Le/i;->k(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
