.class public final synthetic LJ0/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LM/d;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput-object p1, p0, LJ0/n;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(LD/g;ILandroid/os/Bundle;)Z
    .locals 6

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x19

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    if-lt v0, v1, :cond_1

    .line 8
    .line 9
    and-int/2addr p2, v3

    .line 10
    if-eqz p2, :cond_1

    .line 11
    .line 12
    :try_start_0
    iget-object p2, p1, LD/g;->b:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p2, LO/h;

    .line 15
    .line 16
    invoke-interface {p2}, LO/h;->b()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    .line 18
    .line 19
    iget-object p2, p1, LD/g;->b:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast p2, LO/h;

    .line 22
    .line 23
    invoke-interface {p2}, LO/h;->d()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p2

    .line 27
    invoke-static {p2}, LO/a;->a(Ljava/lang/Object;)Landroid/view/inputmethod/InputContentInfo;

    .line 28
    .line 29
    .line 30
    move-result-object p2

    .line 31
    if-nez p3, :cond_0

    .line 32
    .line 33
    new-instance p3, Landroid/os/Bundle;

    .line 34
    .line 35
    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    .line 36
    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    new-instance v1, Landroid/os/Bundle;

    .line 40
    .line 41
    invoke-direct {v1, p3}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 42
    .line 43
    .line 44
    move-object p3, v1

    .line 45
    :goto_0
    const-string v1, "androidx.core.view.extra.INPUT_CONTENT_INFO"

    .line 46
    .line 47
    invoke-virtual {p3, v1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 48
    .line 49
    .line 50
    goto :goto_1

    .line 51
    :catch_0
    move-exception p1

    .line 52
    const-string p2, "InputConnectionCompat"

    .line 53
    .line 54
    const-string p3, "Can\'t insert content from IME; requestPermission() failed"

    .line 55
    .line 56
    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 57
    .line 58
    .line 59
    goto :goto_3

    .line 60
    :cond_1
    :goto_1
    new-instance p2, Landroid/content/ClipData;

    .line 61
    .line 62
    iget-object v1, p1, LD/g;->b:Ljava/lang/Object;

    .line 63
    .line 64
    check-cast v1, LO/h;

    .line 65
    .line 66
    invoke-interface {v1}, LO/h;->a()Landroid/content/ClipDescription;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    new-instance v4, Landroid/content/ClipData$Item;

    .line 71
    .line 72
    iget-object p1, p1, LD/g;->b:Ljava/lang/Object;

    .line 73
    .line 74
    check-cast p1, LO/h;

    .line 75
    .line 76
    invoke-interface {p1}, LO/h;->e()Landroid/net/Uri;

    .line 77
    .line 78
    .line 79
    move-result-object v5

    .line 80
    invoke-direct {v4, v5}, Landroid/content/ClipData$Item;-><init>(Landroid/net/Uri;)V

    .line 81
    .line 82
    .line 83
    invoke-direct {p2, v1, v4}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    .line 84
    .line 85
    .line 86
    const/16 v1, 0x1f

    .line 87
    .line 88
    const/4 v4, 0x2

    .line 89
    if-lt v0, v1, :cond_2

    .line 90
    .line 91
    new-instance v0, LL/d;

    .line 92
    .line 93
    invoke-direct {v0, p2, v4}, LL/d;-><init>(Landroid/content/ClipData;I)V

    .line 94
    .line 95
    .line 96
    goto :goto_2

    .line 97
    :cond_2
    new-instance v0, LL/f;

    .line 98
    .line 99
    invoke-direct {v0, p2, v4}, LL/f;-><init>(Landroid/content/ClipData;I)V

    .line 100
    .line 101
    .line 102
    :goto_2
    invoke-interface {p1}, LO/h;->c()Landroid/net/Uri;

    .line 103
    .line 104
    .line 105
    move-result-object p1

    .line 106
    invoke-interface {v0, p1}, LL/e;->b(Landroid/net/Uri;)V

    .line 107
    .line 108
    .line 109
    invoke-interface {v0, p3}, LL/e;->a(Landroid/os/Bundle;)V

    .line 110
    .line 111
    .line 112
    invoke-interface {v0}, LL/e;->d()LL/h;

    .line 113
    .line 114
    .line 115
    move-result-object p1

    .line 116
    iget-object p2, p0, LJ0/n;->a:Ljava/lang/Object;

    .line 117
    .line 118
    check-cast p2, Ll/u;

    .line 119
    .line 120
    invoke-static {p2, p1}, LL/Z;->z(Landroid/view/View;LL/h;)LL/h;

    .line 121
    .line 122
    .line 123
    move-result-object p1

    .line 124
    if-nez p1, :cond_3

    .line 125
    .line 126
    const/4 v2, 0x1

    .line 127
    :cond_3
    :goto_3
    return v2
.end method
