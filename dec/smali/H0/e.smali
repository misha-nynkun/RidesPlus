.class public final LH0/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .locals 8

    .line 1
    const/4 v0, 0x2

    .line 2
    const/4 v1, 0x0

    .line 3
    iget v2, p1, Landroid/os/Message;->what:I

    .line 4
    .line 5
    const/4 v3, 0x1

    .line 6
    if-eqz v2, :cond_5

    .line 7
    .line 8
    if-eq v2, v3, :cond_0

    .line 9
    .line 10
    return v1

    .line 11
    :cond_0
    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v2, LH0/l;

    .line 14
    .line 15
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 16
    .line 17
    iget-object v4, v2, LH0/l;->s:Landroid/view/accessibility/AccessibilityManager;

    .line 18
    .line 19
    if-nez v4, :cond_1

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_1
    invoke-virtual {v4, v3}, Landroid/view/accessibility/AccessibilityManager;->getEnabledAccessibilityServiceList(I)Ljava/util/List;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    if-eqz v4, :cond_4

    .line 27
    .line 28
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 29
    .line 30
    .line 31
    move-result v4

    .line 32
    if-eqz v4, :cond_4

    .line 33
    .line 34
    :goto_0
    iget-object v4, v2, LH0/l;->i:LH0/k;

    .line 35
    .line 36
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    .line 37
    .line 38
    .line 39
    move-result v5

    .line 40
    if-nez v5, :cond_4

    .line 41
    .line 42
    invoke-virtual {v4}, LH0/k;->getAnimationMode()I

    .line 43
    .line 44
    .line 45
    move-result v5

    .line 46
    if-ne v5, v3, :cond_2

    .line 47
    .line 48
    new-array v0, v0, [F

    .line 49
    .line 50
    fill-array-data v0, :array_0

    .line 51
    .line 52
    .line 53
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    iget-object v4, v2, LH0/l;->d:Landroid/animation/TimeInterpolator;

    .line 58
    .line 59
    invoke-virtual {v0, v4}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 60
    .line 61
    .line 62
    new-instance v4, LH0/c;

    .line 63
    .line 64
    invoke-direct {v4, v2, v1}, LH0/c;-><init>(LH0/l;I)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 68
    .line 69
    .line 70
    iget v4, v2, LH0/l;->b:I

    .line 71
    .line 72
    int-to-long v4, v4

    .line 73
    invoke-virtual {v0, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 74
    .line 75
    .line 76
    new-instance v4, LH0/b;

    .line 77
    .line 78
    invoke-direct {v4, v2, p1, v1}, LH0/b;-><init>(LH0/l;II)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0, v4}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 85
    .line 86
    .line 87
    goto :goto_1

    .line 88
    :cond_2
    new-instance v5, Landroid/animation/ValueAnimator;

    .line 89
    .line 90
    invoke-direct {v5}, Landroid/animation/ValueAnimator;-><init>()V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    .line 94
    .line 95
    .line 96
    move-result v6

    .line 97
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 98
    .line 99
    .line 100
    move-result-object v4

    .line 101
    instance-of v7, v4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 102
    .line 103
    if-eqz v7, :cond_3

    .line 104
    .line 105
    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 106
    .line 107
    iget v4, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 108
    .line 109
    add-int/2addr v6, v4

    .line 110
    :cond_3
    filled-new-array {v1, v6}, [I

    .line 111
    .line 112
    .line 113
    move-result-object v1

    .line 114
    invoke-virtual {v5, v1}, Landroid/animation/ValueAnimator;->setIntValues([I)V

    .line 115
    .line 116
    .line 117
    iget-object v1, v2, LH0/l;->e:Landroid/animation/TimeInterpolator;

    .line 118
    .line 119
    invoke-virtual {v5, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 120
    .line 121
    .line 122
    iget v1, v2, LH0/l;->c:I

    .line 123
    .line 124
    int-to-long v6, v1

    .line 125
    invoke-virtual {v5, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 126
    .line 127
    .line 128
    new-instance v1, LH0/b;

    .line 129
    .line 130
    invoke-direct {v1, v2, p1, v0}, LH0/b;-><init>(LH0/l;II)V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v5, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 134
    .line 135
    .line 136
    new-instance p1, LH0/d;

    .line 137
    .line 138
    invoke-direct {p1, v2}, LH0/d;-><init>(LH0/l;)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v5, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 142
    .line 143
    .line 144
    invoke-virtual {v5}, Landroid/animation/ValueAnimator;->start()V

    .line 145
    .line 146
    .line 147
    goto :goto_1

    .line 148
    :cond_4
    invoke-virtual {v2}, LH0/l;->b()V

    .line 149
    .line 150
    .line 151
    :goto_1
    return v3

    .line 152
    :cond_5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 153
    .line 154
    check-cast p1, LH0/l;

    .line 155
    .line 156
    iget-object v0, p1, LH0/l;->i:LH0/k;

    .line 157
    .line 158
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 159
    .line 160
    .line 161
    move-result-object v2

    .line 162
    if-nez v2, :cond_9

    .line 163
    .line 164
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    .line 165
    .line 166
    .line 167
    move-result-object v2

    .line 168
    instance-of v4, v2, Ly/d;

    .line 169
    .line 170
    if-eqz v4, :cond_8

    .line 171
    .line 172
    check-cast v2, Ly/d;

    .line 173
    .line 174
    new-instance v4, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;

    .line 175
    .line 176
    invoke-direct {v4}, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;-><init>()V

    .line 177
    .line 178
    .line 179
    iget-object v5, v4, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;->i:LD/g;

    .line 180
    .line 181
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 182
    .line 183
    .line 184
    iget-object v6, p1, LH0/l;->t:LH0/i;

    .line 185
    .line 186
    iput-object v6, v5, LD/g;->b:Ljava/lang/Object;

    .line 187
    .line 188
    new-instance v5, LH0/g;

    .line 189
    .line 190
    invoke-direct {v5, p1}, LH0/g;-><init>(LH0/l;)V

    .line 191
    .line 192
    .line 193
    iput-object v5, v4, Lcom/google/android/material/behavior/SwipeDismissBehavior;->b:LH0/g;

    .line 194
    .line 195
    iget-object v5, v2, Ly/d;->a:Ly/a;

    .line 196
    .line 197
    if-eq v5, v4, :cond_7

    .line 198
    .line 199
    if-eqz v5, :cond_6

    .line 200
    .line 201
    invoke-virtual {v5}, Ly/a;->e()V

    .line 202
    .line 203
    .line 204
    :cond_6
    iput-object v4, v2, Ly/d;->a:Ly/a;

    .line 205
    .line 206
    iput-boolean v3, v2, Ly/d;->b:Z

    .line 207
    .line 208
    :cond_7
    const/16 v4, 0x50

    .line 209
    .line 210
    iput v4, v2, Ly/d;->g:I

    .line 211
    .line 212
    :cond_8
    iput-boolean v3, v0, LH0/k;->k:Z

    .line 213
    .line 214
    iget-object v2, p1, LH0/l;->g:Landroid/view/ViewGroup;

    .line 215
    .line 216
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 217
    .line 218
    .line 219
    iput-boolean v1, v0, LH0/k;->k:Z

    .line 220
    .line 221
    invoke-virtual {p1}, LH0/l;->e()V

    .line 222
    .line 223
    .line 224
    const/4 v1, 0x4

    .line 225
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 226
    .line 227
    .line 228
    :cond_9
    invoke-static {v0}, LL/Z;->u(Landroid/view/View;)Z

    .line 229
    .line 230
    .line 231
    move-result v0

    .line 232
    if-eqz v0, :cond_a

    .line 233
    .line 234
    invoke-virtual {p1}, LH0/l;->d()V

    .line 235
    .line 236
    .line 237
    goto :goto_2

    .line 238
    :cond_a
    iput-boolean v3, p1, LH0/l;->r:Z

    .line 239
    .line 240
    :goto_2
    return v3

    .line 241
    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method
