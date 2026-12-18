.class public final Lb0/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lb0/n;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    const/4 v2, -0x1

    .line 4
    iget v3, p0, Lb0/n;->a:I

    .line 5
    .line 6
    packed-switch v3, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    check-cast p1, Landroid/view/View;

    .line 10
    .line 11
    check-cast p2, Landroid/view/View;

    .line 12
    .line 13
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    .line 18
    .line 19
    .line 20
    move-result p2

    .line 21
    sub-int/2addr p1, p2

    .line 22
    return p1

    .line 23
    :pswitch_0
    check-cast p1, Landroid/view/View;

    .line 24
    .line 25
    check-cast p2, Landroid/view/View;

    .line 26
    .line 27
    sget-object v3, LL/Z;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 28
    .line 29
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 30
    .line 31
    const/4 v4, 0x0

    .line 32
    const/16 v5, 0x15

    .line 33
    .line 34
    if-lt v3, v5, :cond_0

    .line 35
    .line 36
    invoke-static {p1}, LL/M;->m(Landroid/view/View;)F

    .line 37
    .line 38
    .line 39
    move-result p1

    .line 40
    goto :goto_0

    .line 41
    :cond_0
    const/4 p1, 0x0

    .line 42
    :goto_0
    if-lt v3, v5, :cond_1

    .line 43
    .line 44
    invoke-static {p2}, LL/M;->m(Landroid/view/View;)F

    .line 45
    .line 46
    .line 47
    move-result v4

    .line 48
    :cond_1
    cmpl-float p2, p1, v4

    .line 49
    .line 50
    if-lez p2, :cond_2

    .line 51
    .line 52
    const/4 v0, -0x1

    .line 53
    goto :goto_1

    .line 54
    :cond_2
    cmpg-float p1, p1, v4

    .line 55
    .line 56
    if-gez p1, :cond_3

    .line 57
    .line 58
    const/4 v0, 0x1

    .line 59
    :cond_3
    :goto_1
    return v0

    .line 60
    :pswitch_1
    check-cast p1, Li0/c;

    .line 61
    .line 62
    check-cast p2, Li0/c;

    .line 63
    .line 64
    iget p1, p1, Li0/c;->b:I

    .line 65
    .line 66
    iget p2, p2, Li0/c;->b:I

    .line 67
    .line 68
    sub-int/2addr p1, p2

    .line 69
    return p1

    .line 70
    :pswitch_2
    check-cast p1, Le1/c;

    .line 71
    .line 72
    check-cast p2, Le1/c;

    .line 73
    .line 74
    iget-object p1, p1, Le1/c;->d:Ljava/lang/String;

    .line 75
    .line 76
    iget-object p2, p2, Le1/c;->d:Ljava/lang/String;

    .line 77
    .line 78
    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 79
    .line 80
    .line 81
    move-result p1

    .line 82
    mul-int/lit8 p1, p1, -0x1

    .line 83
    .line 84
    return p1

    .line 85
    :pswitch_3
    check-cast p1, Le1/c;

    .line 86
    .line 87
    check-cast p2, Le1/c;

    .line 88
    .line 89
    iget-object p1, p1, Le1/c;->d:Ljava/lang/String;

    .line 90
    .line 91
    iget-object p2, p2, Le1/c;->d:Ljava/lang/String;

    .line 92
    .line 93
    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 94
    .line 95
    .line 96
    move-result p1

    .line 97
    return p1

    .line 98
    :pswitch_4
    check-cast p1, Le1/c;

    .line 99
    .line 100
    check-cast p2, Le1/c;

    .line 101
    .line 102
    iget-object p1, p1, Le1/c;->b:Ljava/lang/Long;

    .line 103
    .line 104
    iget-object p2, p2, Le1/c;->b:Ljava/lang/Long;

    .line 105
    .line 106
    invoke-virtual {p1, p2}, Ljava/lang/Long;->compareTo(Ljava/lang/Long;)I

    .line 107
    .line 108
    .line 109
    move-result p1

    .line 110
    mul-int/lit8 p1, p1, -0x1

    .line 111
    .line 112
    return p1

    .line 113
    :pswitch_5
    check-cast p1, Le1/c;

    .line 114
    .line 115
    check-cast p2, Le1/c;

    .line 116
    .line 117
    iget-object p1, p1, Le1/c;->b:Ljava/lang/Long;

    .line 118
    .line 119
    iget-object p2, p2, Le1/c;->b:Ljava/lang/Long;

    .line 120
    .line 121
    invoke-virtual {p1, p2}, Ljava/lang/Long;->compareTo(Ljava/lang/Long;)I

    .line 122
    .line 123
    .line 124
    move-result p1

    .line 125
    return p1

    .line 126
    :pswitch_6
    check-cast p1, Lb0/p;

    .line 127
    .line 128
    check-cast p2, Lb0/p;

    .line 129
    .line 130
    iget-object v3, p1, Lb0/p;->d:Landroidx/recyclerview/widget/RecyclerView;

    .line 131
    .line 132
    if-nez v3, :cond_4

    .line 133
    .line 134
    const/4 v4, 0x1

    .line 135
    goto :goto_2

    .line 136
    :cond_4
    const/4 v4, 0x0

    .line 137
    :goto_2
    iget-object v5, p2, Lb0/p;->d:Landroidx/recyclerview/widget/RecyclerView;

    .line 138
    .line 139
    if-nez v5, :cond_5

    .line 140
    .line 141
    const/4 v5, 0x1

    .line 142
    goto :goto_3

    .line 143
    :cond_5
    const/4 v5, 0x0

    .line 144
    :goto_3
    if-eq v4, v5, :cond_8

    .line 145
    .line 146
    if-nez v3, :cond_7

    .line 147
    .line 148
    :cond_6
    const/4 v0, 0x1

    .line 149
    goto :goto_5

    .line 150
    :cond_7
    :goto_4
    const/4 v0, -0x1

    .line 151
    goto :goto_5

    .line 152
    :cond_8
    iget-boolean v3, p1, Lb0/p;->a:Z

    .line 153
    .line 154
    iget-boolean v4, p2, Lb0/p;->a:Z

    .line 155
    .line 156
    if-eq v3, v4, :cond_9

    .line 157
    .line 158
    if-eqz v3, :cond_6

    .line 159
    .line 160
    goto :goto_4

    .line 161
    :cond_9
    iget v1, p2, Lb0/p;->b:I

    .line 162
    .line 163
    iget v2, p1, Lb0/p;->b:I

    .line 164
    .line 165
    sub-int/2addr v1, v2

    .line 166
    if-eqz v1, :cond_a

    .line 167
    .line 168
    move v0, v1

    .line 169
    goto :goto_5

    .line 170
    :cond_a
    iget p1, p1, Lb0/p;->c:I

    .line 171
    .line 172
    iget p2, p2, Lb0/p;->c:I

    .line 173
    .line 174
    sub-int/2addr p1, p2

    .line 175
    if-eqz p1, :cond_b

    .line 176
    .line 177
    move v0, p1

    .line 178
    :cond_b
    :goto_5
    return v0

    .line 179
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
