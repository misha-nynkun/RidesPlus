.class public final LL/D0;
.super LL/C0;
.source "SourceFile"


# static fields
.field public static final q:LL/G0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    invoke-static {}, LL/p0;->g()Landroid/view/WindowInsets;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-static {v1, v0}, LL/G0;->h(Landroid/view/View;Landroid/view/WindowInsets;)LL/G0;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    sput-object v0, LL/D0;->q:LL/G0;

    .line 11
    .line 12
    return-void
.end method

.method public constructor <init>(LL/G0;Landroid/view/WindowInsets;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, LL/C0;-><init>(LL/G0;Landroid/view/WindowInsets;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final d(Landroid/view/View;)V
    .locals 0

    .line 1
    return-void
.end method

.method public f(I)LD/c;
    .locals 1

    .line 1
    iget-object v0, p0, LL/z0;->c:Landroid/view/WindowInsets;

    .line 2
    .line 3
    invoke-static {p1}, LL/F0;->a(I)I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    invoke-static {v0, p1}, LL/p0;->e(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-static {p1}, LD/c;->c(Landroid/graphics/Insets;)LD/c;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    return-object p1
.end method
