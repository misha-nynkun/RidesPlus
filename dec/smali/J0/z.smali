.class public final LJ0/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LJ0/z;->a:I

    iput-object p2, p0, LJ0/z;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 8

    .line 1
    iget p1, p0, LJ0/z;->a:I

    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object p1, p0, LJ0/z;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p1, Landroidx/appcompat/widget/SearchView;

    .line 9
    .line 10
    invoke-virtual {p1, p3}, Landroidx/appcompat/widget/SearchView;->p(I)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    iget-object p1, p0, LJ0/z;->b:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p1, Ll/P;

    .line 17
    .line 18
    iget-object p4, p1, Ll/P;->H:Ll/T;

    .line 19
    .line 20
    invoke-virtual {p4, p3}, Landroid/widget/AdapterView;->setSelection(I)V

    .line 21
    .line 22
    .line 23
    iget-object p4, p1, Ll/P;->H:Ll/T;

    .line 24
    .line 25
    invoke-virtual {p4}, Landroid/widget/AdapterView;->getOnItemClickListener()Landroid/widget/AdapterView$OnItemClickListener;

    .line 26
    .line 27
    .line 28
    move-result-object p5

    .line 29
    if-eqz p5, :cond_0

    .line 30
    .line 31
    iget-object p5, p1, Ll/P;->E:Ll/N;

    .line 32
    .line 33
    invoke-virtual {p5, p3}, Ll/N;->getItemId(I)J

    .line 34
    .line 35
    .line 36
    move-result-wide v0

    .line 37
    invoke-virtual {p4, p2, p3, v0, v1}, Landroid/widget/AdapterView;->performItemClick(Landroid/view/View;IJ)Z

    .line 38
    .line 39
    .line 40
    :cond_0
    invoke-virtual {p1}, Ll/K0;->dismiss()V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :pswitch_1
    iget-object p1, p0, LJ0/z;->b:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast p1, Lorg/suchacharmthing/rides/MainActivity;

    .line 47
    .line 48
    iget-object p2, p1, Lorg/suchacharmthing/rides/MainActivity;->x:Le1/h;

    .line 49
    .line 50
    iget-object p2, p2, Le1/h;->c:Ljava/util/ArrayList;

    .line 51
    .line 52
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object p2

    .line 56
    check-cast p2, Le1/c;

    .line 57
    .line 58
    new-instance p3, Landroid/content/Intent;

    .line 59
    .line 60
    const-class p4, Lorg/suchacharmthing/rides/CardActivity;

    .line 61
    .line 62
    invoke-direct {p3, p1, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 63
    .line 64
    .line 65
    const-string p4, "cardNumber"

    .line 66
    .line 67
    iget-object p2, p2, Le1/c;->a:Ljava/lang/String;

    .line 68
    .line 69
    invoke-virtual {p3, p4, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1, p3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 73
    .line 74
    .line 75
    const p2, 0x7f01002d

    .line 76
    .line 77
    .line 78
    const p3, 0x7f01002e

    .line 79
    .line 80
    .line 81
    invoke-virtual {p1, p2, p3}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 82
    .line 83
    .line 84
    return-void

    .line 85
    :pswitch_2
    const/4 p1, 0x0

    .line 86
    iget-object v0, p0, LJ0/z;->b:Ljava/lang/Object;

    .line 87
    .line 88
    check-cast v0, LJ0/B;

    .line 89
    .line 90
    if-gez p3, :cond_2

    .line 91
    .line 92
    iget-object v1, v0, LJ0/B;->e:Ll/K0;

    .line 93
    .line 94
    iget-object v2, v1, Ll/K0;->z:Ll/A;

    .line 95
    .line 96
    invoke-virtual {v2}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 97
    .line 98
    .line 99
    move-result v2

    .line 100
    if-nez v2, :cond_1

    .line 101
    .line 102
    move-object v1, p1

    .line 103
    goto :goto_0

    .line 104
    :cond_1
    iget-object v1, v1, Ll/K0;->c:Ll/z0;

    .line 105
    .line 106
    invoke-virtual {v1}, Landroid/widget/AdapterView;->getSelectedItem()Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v1

    .line 110
    goto :goto_0

    .line 111
    :cond_2
    invoke-virtual {v0}, Landroid/widget/AutoCompleteTextView;->getAdapter()Landroid/widget/ListAdapter;

    .line 112
    .line 113
    .line 114
    move-result-object v1

    .line 115
    invoke-interface {v1, p3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v1

    .line 119
    :goto_0
    invoke-static {v0, v1}, LJ0/B;->a(LJ0/B;Ljava/lang/Object;)V

    .line 120
    .line 121
    .line 122
    invoke-virtual {v0}, Landroid/widget/AutoCompleteTextView;->getOnItemClickListener()Landroid/widget/AdapterView$OnItemClickListener;

    .line 123
    .line 124
    .line 125
    move-result-object v2

    .line 126
    iget-object v0, v0, LJ0/B;->e:Ll/K0;

    .line 127
    .line 128
    if-eqz v2, :cond_8

    .line 129
    .line 130
    if-eqz p2, :cond_4

    .line 131
    .line 132
    if-gez p3, :cond_3

    .line 133
    .line 134
    goto :goto_2

    .line 135
    :cond_3
    :goto_1
    move-object v4, p2

    .line 136
    move v5, p3

    .line 137
    move-wide v6, p4

    .line 138
    goto :goto_6

    .line 139
    :cond_4
    :goto_2
    iget-object p2, v0, Ll/K0;->z:Ll/A;

    .line 140
    .line 141
    invoke-virtual {p2}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 142
    .line 143
    .line 144
    move-result p2

    .line 145
    if-nez p2, :cond_5

    .line 146
    .line 147
    :goto_3
    move-object p2, p1

    .line 148
    goto :goto_4

    .line 149
    :cond_5
    iget-object p1, v0, Ll/K0;->c:Ll/z0;

    .line 150
    .line 151
    invoke-virtual {p1}, Landroid/widget/AdapterView;->getSelectedView()Landroid/view/View;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    goto :goto_3

    .line 156
    :goto_4
    iget-object p1, v0, Ll/K0;->z:Ll/A;

    .line 157
    .line 158
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 159
    .line 160
    .line 161
    move-result p1

    .line 162
    if-nez p1, :cond_6

    .line 163
    .line 164
    const/4 p1, -0x1

    .line 165
    const/4 p3, -0x1

    .line 166
    goto :goto_5

    .line 167
    :cond_6
    iget-object p1, v0, Ll/K0;->c:Ll/z0;

    .line 168
    .line 169
    invoke-virtual {p1}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    .line 170
    .line 171
    .line 172
    move-result p1

    .line 173
    move p3, p1

    .line 174
    :goto_5
    iget-object p1, v0, Ll/K0;->z:Ll/A;

    .line 175
    .line 176
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    .line 177
    .line 178
    .line 179
    move-result p1

    .line 180
    if-nez p1, :cond_7

    .line 181
    .line 182
    const-wide/high16 p4, -0x8000000000000000L

    .line 183
    .line 184
    goto :goto_1

    .line 185
    :cond_7
    iget-object p1, v0, Ll/K0;->c:Ll/z0;

    .line 186
    .line 187
    invoke-virtual {p1}, Landroid/widget/AdapterView;->getSelectedItemId()J

    .line 188
    .line 189
    .line 190
    move-result-wide p4

    .line 191
    goto :goto_1

    .line 192
    :goto_6
    iget-object v3, v0, Ll/K0;->c:Ll/z0;

    .line 193
    .line 194
    invoke-interface/range {v2 .. v7}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 195
    .line 196
    .line 197
    :cond_8
    invoke-virtual {v0}, Ll/K0;->dismiss()V

    .line 198
    .line 199
    .line 200
    return-void

    .line 201
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
