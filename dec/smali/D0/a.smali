.class public final LD0/a;
.super Landroid/graphics/drawable/Drawable$ConstantState;
.source "SourceFile"


# instance fields
.field public final a:LF0/g;

.field public b:Z


# direct methods
.method public constructor <init>(LD0/a;)V
    .locals 1

    .line 4
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    .line 5
    iget-object v0, p1, LD0/a;->a:LF0/g;

    .line 6
    iget-object v0, v0, LF0/g;->a:LF0/f;

    .line 7
    invoke-virtual {v0}, LF0/f;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, LF0/g;

    iput-object v0, p0, LD0/a;->a:LF0/g;

    .line 8
    iget-boolean p1, p1, LD0/a;->b:Z

    iput-boolean p1, p0, LD0/a;->b:Z

    return-void
.end method

.method public constructor <init>(LF0/g;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    .line 2
    iput-object p1, p0, LD0/a;->a:LF0/g;

    const/4 p1, 0x0

    .line 3
    iput-boolean p1, p0, LD0/a;->b:Z

    return-void
.end method


# virtual methods
.method public final getChangingConfigurations()I
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    return v0
.end method

.method public final newDrawable()Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 1
    new-instance v0, LD0/b;

    .line 2
    .line 3
    new-instance v1, LD0/a;

    .line 4
    .line 5
    invoke-direct {v1, p0}, LD0/a;-><init>(LD0/a;)V

    .line 6
    .line 7
    .line 8
    invoke-direct {v0, v1}, LD0/b;-><init>(LD0/a;)V

    .line 9
    .line 10
    .line 11
    return-object v0
.end method
