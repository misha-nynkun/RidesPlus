.class public final LA/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/view/View;Ljava/lang/Long;I)V
    .locals 0

    const/4 p3, 0x5

    iput p3, p0, LA/d;->a:I

    .line 3
    iput-object p1, p0, LA/d;->b:Ljava/lang/Object;

    iput-object p2, p0, LA/d;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, LA/d;->a:I

    iput-object p1, p0, LA/d;->b:Ljava/lang/Object;

    iput-object p3, p0, LA/d;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V
    .locals 0

    .line 2
    iput p3, p0, LA/d;->a:I

    iput-object p1, p0, LA/d;->c:Ljava/lang/Object;

    iput-object p2, p0, LA/d;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 1
    const/4 v0, 0x2

    .line 2
    const/4 v1, 0x1

    .line 3
    const/4 v2, 0x0

    .line 4
    iget-object v3, p0, LA/d;->c:Ljava/lang/Object;

    .line 5
    .line 6
    iget-object v4, p0, LA/d;->b:Ljava/lang/Object;

    .line 7
    .line 8
    iget v5, p0, LA/d;->a:I

    .line 9
    .line 10
    packed-switch v5, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    check-cast v4, Landroid/view/View;

    .line 14
    .line 15
    const v0, 0x7f0900fd

    .line 16
    .line 17
    .line 18
    invoke-virtual {v4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    check-cast v0, Landroid/widget/LinearLayout;

    .line 23
    .line 24
    if-eqz v0, :cond_1

    .line 25
    .line 26
    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lorg/suchacharmthing/rides/CardTint;->applyBalance(Landroid/widget/LinearLayout;J)V

    return-void

    :cond_1
    return-void

    .line 63
    :pswitch_0
    check-cast v4, LI/g;

    .line 64
    .line 65
    invoke-virtual {v4, v3}, LI/g;->a(Ljava/lang/Object;)V

    .line 66
    .line 67
    .line 68
    return-void

    .line 69
    :pswitch_1
    check-cast v4, LD/g;

    .line 70
    .line 71
    iget-object v0, v4, LD/g;->b:Ljava/lang/Object;

    .line 72
    .line 73
    check-cast v0, LC/b;

    .line 74
    .line 75
    if-eqz v0, :cond_2

    .line 76
    .line 77
    check-cast v3, Landroid/graphics/Typeface;

    .line 78
    .line 79
    invoke-virtual {v0, v3}, LC/b;->j(Landroid/graphics/Typeface;)V

    .line 80
    .line 81
    .line 82
    :cond_2
    return-void

    .line 83
    :pswitch_2
    :try_start_0
    sget-object v5, LA/f;->d:Ljava/lang/reflect/Method;

    .line 84
    .line 85
    if-eqz v5, :cond_3

    .line 86
    .line 87
    const/4 v6, 0x3

    .line 88
    new-array v6, v6, [Ljava/lang/Object;

    .line 89
    .line 90
    aput-object v4, v6, v2

    .line 91
    .line 92
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 93
    .line 94
    aput-object v2, v6, v1

    .line 95
    .line 96
    const-string v1, "AppCompat recreation"

    .line 97
    .line 98
    aput-object v1, v6, v0

    .line 99
    .line 100
    invoke-virtual {v5, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    goto :goto_3

    .line 104
    :catchall_0
    move-exception v0

    .line 105
    goto :goto_1

    .line 106
    :catch_0
    move-exception v0

    .line 107
    goto :goto_2

    .line 108
    :cond_3
    sget-object v5, LA/f;->e:Ljava/lang/reflect/Method;

    .line 109
    .line 110
    new-array v0, v0, [Ljava/lang/Object;

    .line 111
    .line 112
    aput-object v4, v0, v2

    .line 113
    .line 114
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 115
    .line 116
    aput-object v2, v0, v1

    .line 117
    .line 118
    invoke-virtual {v5, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 119
    .line 120
    .line 121
    goto :goto_3

    .line 122
    :goto_1
    const-string v1, "ActivityRecreator"

    .line 123
    .line 124
    const-string v2, "Exception while invoking performStopActivity"

    .line 125
    .line 126
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 127
    .line 128
    .line 129
    goto :goto_3

    .line 130
    :goto_2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 131
    .line 132
    .line 133
    move-result-object v1

    .line 134
    const-class v2, Ljava/lang/RuntimeException;

    .line 135
    .line 136
    if-ne v1, v2, :cond_5

    .line 137
    .line 138
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v1

    .line 142
    if-eqz v1, :cond_5

    .line 143
    .line 144
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object v1

    .line 148
    const-string v2, "Unable to stop"

    .line 149
    .line 150
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 151
    .line 152
    .line 153
    move-result v1

    .line 154
    if-nez v1, :cond_4

    .line 155
    .line 156
    goto :goto_3

    .line 157
    :cond_4
    throw v0

    .line 158
    :cond_5
    :goto_3
    return-void

    .line 159
    :pswitch_3
    check-cast v3, Landroid/app/Application;

    .line 160
    .line 161
    check-cast v4, LA/e;

    .line 162
    .line 163
    invoke-virtual {v3, v4}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 164
    .line 165
    .line 166
    return-void

    .line 167
    :pswitch_4
    check-cast v4, LA/e;

    .line 168
    .line 169
    iput-object v3, v4, LA/e;->a:Ljava/lang/Object;

    .line 170
    .line 171
    return-void

    .line 172
    nop

    .line 173
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
