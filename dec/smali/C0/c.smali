.class public final LC0/c;
.super LA0/a;
.source "SourceFile"


# instance fields
.field public final synthetic o:Landroid/content/Context;

.field public final synthetic p:Landroid/text/TextPaint;

.field public final synthetic q:LA0/a;

.field public final synthetic r:LC0/d;


# direct methods
.method public constructor <init>(LC0/d;Landroid/content/Context;Landroid/text/TextPaint;LA0/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, LC0/c;->r:LC0/d;

    .line 2
    .line 3
    iput-object p2, p0, LC0/c;->o:Landroid/content/Context;

    .line 4
    .line 5
    iput-object p3, p0, LC0/c;->p:Landroid/text/TextPaint;

    .line 6
    .line 7
    iput-object p4, p0, LC0/c;->q:LA0/a;

    .line 8
    .line 9
    invoke-direct {p0}, LA0/a;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final O(I)V
    .locals 1

    .line 1
    iget-object v0, p0, LC0/c;->q:LA0/a;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, LA0/a;->O(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final P(Landroid/graphics/Typeface;Z)V
    .locals 3

    .line 1
    iget-object v0, p0, LC0/c;->p:Landroid/text/TextPaint;

    .line 2
    .line 3
    iget-object v1, p0, LC0/c;->r:LC0/d;

    .line 4
    .line 5
    iget-object v2, p0, LC0/c;->o:Landroid/content/Context;

    .line 6
    .line 7
    invoke-virtual {v1, v2, v0, p1}, LC0/d;->g(Landroid/content/Context;Landroid/text/TextPaint;Landroid/graphics/Typeface;)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, LC0/c;->q:LA0/a;

    .line 11
    .line 12
    invoke-virtual {v0, p1, p2}, LA0/a;->P(Landroid/graphics/Typeface;Z)V

    .line 13
    .line 14
    .line 15
    return-void
.end method
