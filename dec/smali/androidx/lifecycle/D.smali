.class public final Landroidx/lifecycle/D;
.super LU0/d;
.source "SourceFile"


# instance fields
.field public final synthetic a:Landroidx/activity/i;


# direct methods
.method public constructor <init>(Landroidx/activity/i;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroidx/lifecycle/D;->a:Landroidx/activity/i;

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    invoke-direct {p0, p1}, LU0/d;-><init>(I)V

    .line 5
    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final c()Ljava/lang/Object;
    .locals 9

    .line 1
    iget-object v0, p0, Landroidx/lifecycle/D;->a:Landroidx/activity/i;

    .line 2
    .line 3
    new-instance v1, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 6
    .line 7
    .line 8
    sget-object v2, LU0/e;->a:LU0/f;

    .line 9
    .line 10
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    new-instance v2, LU0/b;

    .line 14
    .line 15
    const-class v3, Landroidx/lifecycle/F;

    .line 16
    .line 17
    invoke-direct {v2, v3}, LU0/b;-><init>(Ljava/lang/Class;)V

    .line 18
    .line 19
    .line 20
    new-instance v4, LX/d;

    .line 21
    .line 22
    invoke-interface {v2}, LU0/a;->a()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    const-string v5, "null cannot be cast to non-null type java.lang.Class<T of kotlin.jvm.JvmClassMappingKt.<get-java>>"

    .line 27
    .line 28
    invoke-static {v2, v5}, LU0/c;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    invoke-direct {v4, v2}, LX/d;-><init>(Ljava/lang/Class;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    const/4 v2, 0x0

    .line 38
    new-array v4, v2, [LX/d;

    .line 39
    .line 40
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    if-eqz v1, :cond_6

    .line 45
    .line 46
    check-cast v1, [LX/d;

    .line 47
    .line 48
    array-length v4, v1

    .line 49
    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    check-cast v1, [LX/d;

    .line 54
    .line 55
    const-string v4, "initializers"

    .line 56
    .line 57
    invoke-static {v1, v4}, LU0/c;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0}, Landroidx/activity/i;->c()Landroidx/lifecycle/I;

    .line 61
    .line 62
    .line 63
    move-result-object v4

    .line 64
    const-string v5, "owner.viewModelStore"

    .line 65
    .line 66
    invoke-static {v4, v5}, LU0/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    invoke-interface {v0}, Landroidx/lifecycle/h;->a()LX/b;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    const-string v5, "{\n        owner.defaultV\u2026ModelCreationExtras\n    }"

    .line 74
    .line 75
    invoke-static {v0, v5}, LU0/c;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    iget-object v4, v4, Landroidx/lifecycle/I;->a:Ljava/util/HashMap;

    .line 79
    .line 80
    const-string v5, "androidx.lifecycle.internal.SavedStateHandlesVM"

    .line 81
    .line 82
    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v6

    .line 86
    check-cast v6, Landroidx/lifecycle/G;

    .line 87
    .line 88
    invoke-virtual {v3, v6}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    move-result v7

    .line 92
    if-eqz v7, :cond_1

    .line 93
    .line 94
    if-eqz v6, :cond_0

    .line 95
    .line 96
    goto :goto_1

    .line 97
    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    .line 98
    .line 99
    const-string v1, "null cannot be cast to non-null type T of androidx.lifecycle.ViewModelProvider.get"

    .line 100
    .line 101
    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    throw v0

    .line 105
    :cond_1
    new-instance v6, LX/c;

    .line 106
    .line 107
    invoke-direct {v6, v0}, LX/c;-><init>(LX/b;)V

    .line 108
    .line 109
    .line 110
    sget-object v0, Landroidx/lifecycle/H;->b:Landroidx/lifecycle/H;

    .line 111
    .line 112
    iget-object v7, v6, LX/b;->a:Ljava/util/LinkedHashMap;

    .line 113
    .line 114
    invoke-interface {v7, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    :try_start_0
    array-length v0, v1

    .line 118
    const/4 v7, 0x0

    .line 119
    :goto_0
    if-ge v2, v0, :cond_3

    .line 120
    .line 121
    aget-object v8, v1, v2

    .line 122
    .line 123
    iget-object v8, v8, LX/d;->a:Ljava/lang/Class;

    .line 124
    .line 125
    invoke-virtual {v8, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 126
    .line 127
    .line 128
    move-result v8

    .line 129
    if-eqz v8, :cond_2

    .line 130
    .line 131
    sget-object v7, Landroidx/lifecycle/B;->a:Landroidx/lifecycle/B;

    .line 132
    .line 133
    invoke-virtual {v7, v6}, Landroidx/lifecycle/B;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object v7

    .line 137
    check-cast v7, Landroidx/lifecycle/G;
    :try_end_0
    .catch Ljava/lang/AbstractMethodError; {:try_start_0 .. :try_end_0} :catch_0

    .line 138
    .line 139
    :cond_2
    add-int/lit8 v2, v2, 0x1

    .line 140
    .line 141
    goto :goto_0

    .line 142
    :cond_3
    if-eqz v7, :cond_5

    .line 143
    .line 144
    invoke-virtual {v4, v5, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    check-cast v0, Landroidx/lifecycle/G;

    .line 149
    .line 150
    if-eqz v0, :cond_4

    .line 151
    .line 152
    invoke-virtual {v0}, Landroidx/lifecycle/G;->a()V

    .line 153
    .line 154
    .line 155
    :cond_4
    move-object v6, v7

    .line 156
    :goto_1
    check-cast v6, Landroidx/lifecycle/F;

    .line 157
    .line 158
    return-object v6

    .line 159
    :cond_5
    :try_start_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 160
    .line 161
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v1

    .line 165
    const-string v2, "No initializer set for given class "

    .line 166
    .line 167
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v1

    .line 171
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    throw v0
    :try_end_1
    .catch Ljava/lang/AbstractMethodError; {:try_start_1 .. :try_end_1} :catch_0

    .line 175
    :catch_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 176
    .line 177
    const-string v1, "Factory.create(String) is unsupported.  This Factory requires `CreationExtras` to be passed into `create` method."

    .line 178
    .line 179
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 180
    .line 181
    .line 182
    throw v0

    .line 183
    :cond_6
    new-instance v0, Ljava/lang/NullPointerException;

    .line 184
    .line 185
    const-string v1, "null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.toTypedArray>"

    .line 186
    .line 187
    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 188
    .line 189
    .line 190
    goto :goto_3

    .line 191
    :goto_2
    throw v0

    .line 192
    :goto_3
    goto :goto_2
.end method
