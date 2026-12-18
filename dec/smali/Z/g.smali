.class public final LZ/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LZ/g;->a:I

    iput-object p2, p0, LZ/g;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object v1, p0, LZ/g;->b:Ljava/lang/Object;

    .line 3
    .line 4
    iget v2, p0, LZ/g;->a:I

    .line 5
    .line 6
    packed-switch v2, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    sget-object p1, Lorg/suchacharmthing/rides/CardActivity;->z:Lorg/suchacharmthing/rides/CardActivity;

    .line 10
    .line 11
    invoke-static {p1}, Le1/i;->d(Landroid/content/Context;)Le1/i;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    check-cast v1, Lorg/suchacharmthing/rides/CardActivity;

    .line 16
    .line 17
    iget-object p2, v1, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 18
    .line 19
    iget-object p2, p2, Le1/c;->a:Ljava/lang/String;

    .line 20
    .line 21
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    const/4 v2, 0x1

    .line 26
    new-array v2, v2, [Ljava/lang/String;

    .line 27
    .line 28
    aput-object p2, v2, v0

    .line 29
    .line 30
    const-string p2, "cards"

    .line 31
    .line 32
    const-string v3, "number=?"

    .line 33
    .line 34
    invoke-virtual {p1, p2, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 35
    .line 36
    .line 37
    sget-object p1, Lorg/suchacharmthing/rides/CardActivity;->z:Lorg/suchacharmthing/rides/CardActivity;

    .line 38
    .line 39
    invoke-static {p1}, LZ/z;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p2

    .line 43
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    iget-object p2, v1, Lorg/suchacharmthing/rides/CardActivity;->v:Le1/c;

    .line 52
    .line 53
    iget-object p2, p2, Le1/c;->a:Ljava/lang/String;

    .line 54
    .line 55
    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 56
    .line 57
    .line 58
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 59
    .line 60
    .line 61
    sget-object p1, Lorg/suchacharmthing/rides/CardActivity;->z:Lorg/suchacharmthing/rides/CardActivity;

    .line 62
    .line 63
    const p2, 0x7f100046

    .line 64
    .line 65
    .line 66
    invoke-virtual {v1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v1}, Lorg/suchacharmthing/rides/CardActivity;->onBackPressed()V

    .line 78
    .line 79
    .line 80
    return-void

    .line 81
    :pswitch_0
    check-cast v1, LZ/h;

    .line 82
    .line 83
    iput p2, v1, LZ/h;->p0:I

    .line 84
    .line 85
    const/4 p2, -0x1

    .line 86
    iput p2, v1, LZ/r;->o0:I

    .line 87
    .line 88
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    nop

    .line 93
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
