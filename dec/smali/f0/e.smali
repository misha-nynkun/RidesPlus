.class public final Lf0/e;
.super Landroid/util/Property;
.source "SourceFile"


# instance fields
.field public final synthetic a:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 1
    iput p1, p0, Lf0/e;->a:I

    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    const-class p1, Landroid/graphics/PointF;

    .line 7
    .line 8
    const-string v0, "topLeft"

    .line 9
    .line 10
    invoke-direct {p0, p1, v0}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    const-class p1, Ljava/lang/Float;

    .line 15
    .line 16
    const-string v0, "thumbPos"

    .line 17
    .line 18
    invoke-direct {p0, p1, v0}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_1
    const-class p1, Landroid/graphics/Rect;

    .line 23
    .line 24
    const-string v0, "clipBounds"

    .line 25
    .line 26
    invoke-direct {p0, p1, v0}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :pswitch_2
    const-class p1, Ljava/lang/Float;

    .line 31
    .line 32
    const-string v0, "translationAlpha"

    .line 33
    .line 34
    invoke-direct {p0, p1, v0}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :pswitch_3
    const-class p1, Landroid/graphics/PointF;

    .line 39
    .line 40
    const-string v0, "position"

    .line 41
    .line 42
    invoke-direct {p0, p1, v0}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :pswitch_4
    const-class p1, Landroid/graphics/PointF;

    .line 47
    .line 48
    const-string v0, "topLeft"

    .line 49
    .line 50
    invoke-direct {p0, p1, v0}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :pswitch_5
    const-class p1, Landroid/graphics/PointF;

    .line 55
    .line 56
    const-string v0, "bottomRight"

    .line 57
    .line 58
    invoke-direct {p0, p1, v0}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    return-void

    .line 62
    :pswitch_6
    const-class p1, Landroid/graphics/PointF;

    .line 63
    .line 64
    const-string v0, "bottomRight"

    .line 65
    .line 66
    invoke-direct {p0, p1, v0}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    nop

    .line 71
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    iget v1, p0, Lf0/e;->a:I

    .line 3
    .line 4
    packed-switch v1, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    check-cast p1, Landroidx/appcompat/widget/SwitchCompat;

    .line 8
    .line 9
    iget p1, p1, Landroidx/appcompat/widget/SwitchCompat;->z:F

    .line 10
    .line 11
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    return-object p1

    .line 16
    :pswitch_0
    check-cast p1, Landroid/view/View;

    .line 17
    .line 18
    sget-object v1, LL/Z;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 19
    .line 20
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 21
    .line 22
    const/16 v2, 0x12

    .line 23
    .line 24
    if-lt v1, v2, :cond_0

    .line 25
    .line 26
    invoke-static {p1}, LL/I;->a(Landroid/view/View;)Landroid/graphics/Rect;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    :cond_0
    return-object v0

    .line 31
    :pswitch_1
    check-cast p1, Landroid/view/View;

    .line 32
    .line 33
    sget-object v0, Lf0/x;->a:LF0/e;

    .line 34
    .line 35
    invoke-virtual {v0, p1}, LF0/e;->l(Landroid/view/View;)F

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    return-object p1

    .line 44
    :pswitch_2
    check-cast p1, Landroid/view/View;

    .line 45
    .line 46
    return-object v0

    .line 47
    :pswitch_3
    check-cast p1, Landroid/view/View;

    .line 48
    .line 49
    return-object v0

    .line 50
    :pswitch_4
    check-cast p1, Landroid/view/View;

    .line 51
    .line 52
    return-object v0

    .line 53
    :pswitch_5
    check-cast p1, Lf0/h;

    .line 54
    .line 55
    return-object v0

    .line 56
    :pswitch_6
    check-cast p1, Lf0/h;

    .line 57
    .line 58
    return-object v0

    .line 59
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

.method public final set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    iget v1, p0, Lf0/e;->a:I

    .line 3
    .line 4
    packed-switch v1, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    check-cast p1, Landroidx/appcompat/widget/SwitchCompat;

    .line 8
    .line 9
    check-cast p2, Ljava/lang/Float;

    .line 10
    .line 11
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    .line 12
    .line 13
    .line 14
    move-result p2

    .line 15
    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/SwitchCompat;->setThumbPosition(F)V

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :pswitch_0
    check-cast p1, Landroid/view/View;

    .line 20
    .line 21
    check-cast p2, Landroid/graphics/Rect;

    .line 22
    .line 23
    sget-object v0, LL/Z;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 24
    .line 25
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 26
    .line 27
    const/16 v1, 0x12

    .line 28
    .line 29
    if-lt v0, v1, :cond_0

    .line 30
    .line 31
    invoke-static {p1, p2}, LL/I;->c(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 32
    .line 33
    .line 34
    :cond_0
    return-void

    .line 35
    :pswitch_1
    check-cast p1, Landroid/view/View;

    .line 36
    .line 37
    check-cast p2, Ljava/lang/Float;

    .line 38
    .line 39
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    .line 40
    .line 41
    .line 42
    move-result p2

    .line 43
    sget-object v0, Lf0/x;->a:LF0/e;

    .line 44
    .line 45
    invoke-virtual {v0, p1, p2}, LF0/e;->A(Landroid/view/View;F)V

    .line 46
    .line 47
    .line 48
    return-void

    .line 49
    :pswitch_2
    check-cast p1, Landroid/view/View;

    .line 50
    .line 51
    check-cast p2, Landroid/graphics/PointF;

    .line 52
    .line 53
    iget v0, p2, Landroid/graphics/PointF;->x:F

    .line 54
    .line 55
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    .line 56
    .line 57
    .line 58
    move-result v0

    .line 59
    iget p2, p2, Landroid/graphics/PointF;->y:F

    .line 60
    .line 61
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    .line 62
    .line 63
    .line 64
    move-result p2

    .line 65
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    .line 66
    .line 67
    .line 68
    move-result v1

    .line 69
    add-int/2addr v1, v0

    .line 70
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    .line 71
    .line 72
    .line 73
    move-result v2

    .line 74
    add-int/2addr v2, p2

    .line 75
    invoke-static {p1, v0, p2, v1, v2}, Lf0/x;->a(Landroid/view/View;IIII)V

    .line 76
    .line 77
    .line 78
    return-void

    .line 79
    :pswitch_3
    check-cast p1, Landroid/view/View;

    .line 80
    .line 81
    check-cast p2, Landroid/graphics/PointF;

    .line 82
    .line 83
    iget v0, p2, Landroid/graphics/PointF;->x:F

    .line 84
    .line 85
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    .line 86
    .line 87
    .line 88
    move-result v0

    .line 89
    iget p2, p2, Landroid/graphics/PointF;->y:F

    .line 90
    .line 91
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    .line 92
    .line 93
    .line 94
    move-result p2

    .line 95
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    .line 96
    .line 97
    .line 98
    move-result v1

    .line 99
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    .line 100
    .line 101
    .line 102
    move-result v2

    .line 103
    invoke-static {p1, v0, p2, v1, v2}, Lf0/x;->a(Landroid/view/View;IIII)V

    .line 104
    .line 105
    .line 106
    return-void

    .line 107
    :pswitch_4
    check-cast p1, Landroid/view/View;

    .line 108
    .line 109
    check-cast p2, Landroid/graphics/PointF;

    .line 110
    .line 111
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    .line 112
    .line 113
    .line 114
    move-result v0

    .line 115
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    .line 116
    .line 117
    .line 118
    move-result v1

    .line 119
    iget v2, p2, Landroid/graphics/PointF;->x:F

    .line 120
    .line 121
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    .line 122
    .line 123
    .line 124
    move-result v2

    .line 125
    iget p2, p2, Landroid/graphics/PointF;->y:F

    .line 126
    .line 127
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    .line 128
    .line 129
    .line 130
    move-result p2

    .line 131
    invoke-static {p1, v0, v1, v2, p2}, Lf0/x;->a(Landroid/view/View;IIII)V

    .line 132
    .line 133
    .line 134
    return-void

    .line 135
    :pswitch_5
    check-cast p1, Lf0/h;

    .line 136
    .line 137
    check-cast p2, Landroid/graphics/PointF;

    .line 138
    .line 139
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 140
    .line 141
    .line 142
    iget v1, p2, Landroid/graphics/PointF;->x:F

    .line 143
    .line 144
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    .line 145
    .line 146
    .line 147
    move-result v1

    .line 148
    iput v1, p1, Lf0/h;->c:I

    .line 149
    .line 150
    iget p2, p2, Landroid/graphics/PointF;->y:F

    .line 151
    .line 152
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    .line 153
    .line 154
    .line 155
    move-result p2

    .line 156
    iput p2, p1, Lf0/h;->d:I

    .line 157
    .line 158
    iget v1, p1, Lf0/h;->g:I

    .line 159
    .line 160
    add-int/lit8 v1, v1, 0x1

    .line 161
    .line 162
    iput v1, p1, Lf0/h;->g:I

    .line 163
    .line 164
    iget v2, p1, Lf0/h;->f:I

    .line 165
    .line 166
    if-ne v2, v1, :cond_1

    .line 167
    .line 168
    iget v1, p1, Lf0/h;->a:I

    .line 169
    .line 170
    iget v2, p1, Lf0/h;->b:I

    .line 171
    .line 172
    iget v3, p1, Lf0/h;->c:I

    .line 173
    .line 174
    iget-object v4, p1, Lf0/h;->e:Landroid/view/View;

    .line 175
    .line 176
    invoke-static {v4, v1, v2, v3, p2}, Lf0/x;->a(Landroid/view/View;IIII)V

    .line 177
    .line 178
    .line 179
    iput v0, p1, Lf0/h;->f:I

    .line 180
    .line 181
    iput v0, p1, Lf0/h;->g:I

    .line 182
    .line 183
    :cond_1
    return-void

    .line 184
    :pswitch_6
    check-cast p1, Lf0/h;

    .line 185
    .line 186
    check-cast p2, Landroid/graphics/PointF;

    .line 187
    .line 188
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 189
    .line 190
    .line 191
    iget v1, p2, Landroid/graphics/PointF;->x:F

    .line 192
    .line 193
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    .line 194
    .line 195
    .line 196
    move-result v1

    .line 197
    iput v1, p1, Lf0/h;->a:I

    .line 198
    .line 199
    iget p2, p2, Landroid/graphics/PointF;->y:F

    .line 200
    .line 201
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    .line 202
    .line 203
    .line 204
    move-result p2

    .line 205
    iput p2, p1, Lf0/h;->b:I

    .line 206
    .line 207
    iget v1, p1, Lf0/h;->f:I

    .line 208
    .line 209
    add-int/lit8 v1, v1, 0x1

    .line 210
    .line 211
    iput v1, p1, Lf0/h;->f:I

    .line 212
    .line 213
    iget v2, p1, Lf0/h;->g:I

    .line 214
    .line 215
    if-ne v1, v2, :cond_2

    .line 216
    .line 217
    iget v1, p1, Lf0/h;->a:I

    .line 218
    .line 219
    iget v2, p1, Lf0/h;->c:I

    .line 220
    .line 221
    iget v3, p1, Lf0/h;->d:I

    .line 222
    .line 223
    iget-object v4, p1, Lf0/h;->e:Landroid/view/View;

    .line 224
    .line 225
    invoke-static {v4, v1, p2, v2, v3}, Lf0/x;->a(Landroid/view/View;IIII)V

    .line 226
    .line 227
    .line 228
    iput v0, p1, Lf0/h;->f:I

    .line 229
    .line 230
    iput v0, p1, Lf0/h;->g:I

    .line 231
    .line 232
    :cond_2
    return-void

    .line 233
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
