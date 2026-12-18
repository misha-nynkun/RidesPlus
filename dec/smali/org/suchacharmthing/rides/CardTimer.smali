.class public final Lorg/suchacharmthing/rides/CardTimer;
.super Ljava/lang/Object;
.source "CardTimer.java"


# instance fields
.field public final busCounter:I

.field public final count:I

.field public final firstRide:J

.field public final metroCounter:I

.field public final name:Ljava/lang/String;

.field public final number:Ljava/lang/String;

.field public final paymentDate:J

.field public final paymentResource:J

.field public final resource:J

.field public final rideDate:J

.field public final rideResource:J

.field public final secondRide:J

.field public final thirdRide:J

.field public final type:I


# direct methods
.method private constructor <init>(JJJJJJJJIIIILjava/lang/String;Ljava/lang/String;)V
    .registers 23

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-wide p1, p0, Lorg/suchacharmthing/rides/CardTimer;->firstRide:J

    .line 27
    iput-wide p3, p0, Lorg/suchacharmthing/rides/CardTimer;->secondRide:J

    .line 28
    iput-wide p5, p0, Lorg/suchacharmthing/rides/CardTimer;->thirdRide:J

    .line 29
    iput-wide p7, p0, Lorg/suchacharmthing/rides/CardTimer;->rideDate:J

    .line 30
    iput-wide p9, p0, Lorg/suchacharmthing/rides/CardTimer;->rideResource:J

    .line 31
    iput-wide p11, p0, Lorg/suchacharmthing/rides/CardTimer;->paymentDate:J

    .line 32
    iput-wide p13, p0, Lorg/suchacharmthing/rides/CardTimer;->paymentResource:J

    .line 33
    move-wide p1, p15

    iput-wide p1, p0, Lorg/suchacharmthing/rides/CardTimer;->resource:J

    .line 34
    move/from16 p1, p17

    iput p1, p0, Lorg/suchacharmthing/rides/CardTimer;->count:I

    .line 35
    move/from16 p1, p18

    iput p1, p0, Lorg/suchacharmthing/rides/CardTimer;->busCounter:I

    .line 36
    move/from16 p1, p19

    iput p1, p0, Lorg/suchacharmthing/rides/CardTimer;->metroCounter:I

    .line 37
    move/from16 p1, p20

    iput p1, p0, Lorg/suchacharmthing/rides/CardTimer;->type:I

    .line 38
    move-object/from16 p1, p21

    iput-object p1, p0, Lorg/suchacharmthing/rides/CardTimer;->number:Ljava/lang/String;

    .line 39
    move-object/from16 p1, p22

    iput-object p1, p0, Lorg/suchacharmthing/rides/CardTimer;->name:Ljava/lang/String;

    .line 40
    return-void
.end method

.method public static from(Ljava/lang/Object;)Lorg/suchacharmthing/rides/CardTimer;
    .registers 28

    .line 43
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 45
    :cond_6
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 46
    new-instance v3, Lorg/suchacharmthing/rides/CardTimer;

    const-string v4, "m"

    .line 47
    invoke-static {v2, v0, v4}, Lorg/suchacharmthing/rides/CardTimer;->longField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v4

    const-string v6, "n"

    .line 48
    invoke-static {v2, v0, v6}, Lorg/suchacharmthing/rides/CardTimer;->longField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v6

    const-string v8, "o"

    .line 49
    invoke-static {v2, v0, v8}, Lorg/suchacharmthing/rides/CardTimer;->longField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v8

    const-string v10, "h"

    .line 50
    invoke-static {v2, v0, v10}, Lorg/suchacharmthing/rides/CardTimer;->longField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v10

    const-string v12, "i"

    .line 51
    invoke-static {v2, v0, v12}, Lorg/suchacharmthing/rides/CardTimer;->longField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v12

    const-string v14, "j"

    .line 52
    invoke-static {v2, v0, v14}, Lorg/suchacharmthing/rides/CardTimer;->longField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v14
    :try_end_30
    .catchall {:try_start_6 .. :try_end_30} :catchall_68

    move-object/from16 v26, v1

    :try_start_32
    const-string v1, "k"

    .line 53
    invoke-static {v2, v0, v1}, Lorg/suchacharmthing/rides/CardTimer;->longField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v16

    const-string v1, "e"

    .line 54
    invoke-static {v2, v0, v1}, Lorg/suchacharmthing/rides/CardTimer;->longField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v18

    const-string v1, "p"

    .line 55
    invoke-static {v2, v0, v1}, Lorg/suchacharmthing/rides/CardTimer;->intField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)I

    move-result v20

    const-string v1, "g"

    .line 56
    invoke-static {v2, v0, v1}, Lorg/suchacharmthing/rides/CardTimer;->intField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)I

    move-result v21

    const-string v1, "f"

    .line 57
    invoke-static {v2, v0, v1}, Lorg/suchacharmthing/rides/CardTimer;->intField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)I

    move-result v22

    const-string v1, "c"

    .line 58
    invoke-static {v2, v0, v1}, Lorg/suchacharmthing/rides/CardTimer;->intField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)I

    move-result v23

    const-string v1, "a"

    .line 59
    invoke-static {v2, v0, v1}, Lorg/suchacharmthing/rides/CardTimer;->stringField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    const-string v1, "d"

    .line 60
    invoke-static {v2, v0, v1}, Lorg/suchacharmthing/rides/CardTimer;->stringField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    invoke-direct/range {v3 .. v25}, Lorg/suchacharmthing/rides/CardTimer;-><init>(JJJJJJJJIIIILjava/lang/String;Ljava/lang/String;)V
    :try_end_65
    .catchall {:try_start_32 .. :try_end_65} :catchall_66

    .line 46
    return-object v3

    .line 61
    :catchall_66
    move-exception v0

    goto :goto_6b

    :catchall_68
    move-exception v0

    move-object/from16 v26, v1

    .line 62
    :goto_6b
    return-object v26
.end method

.method private static intField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    invoke-virtual {p0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 74
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 75
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_13

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_14

    :cond_13
    const/4 p0, 0x0

    :goto_14
    return p0
.end method

.method private static longField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)J
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")J"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 67
    invoke-virtual {p0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 68
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 69
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_13

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    goto :goto_15

    :cond_13
    const-wide/16 p0, 0x0

    :goto_15
    return-wide p0
.end method

.method private static stringField(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 80
    const-string v0, ""

    :try_start_2
    invoke-virtual {p0, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 81
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 82
    if-nez p0, :cond_d

    goto :goto_11

    :cond_d
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_2 .. :try_end_11} :catchall_12

    :goto_11
    return-object v0

    .line 83
    :catchall_12
    move-exception p0

    .line 84
    return-object v0
.end method


# virtual methods
.method public active()Z
    .registers 5

    .line 96
    iget-wide v0, p0, Lorg/suchacharmthing/rides/CardTimer;->firstRide:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_10

    invoke-virtual {p0}, Lorg/suchacharmthing/rides/CardTimer;->secondsLeft()I

    move-result v0

    if-lez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public matchesCurrentRide()Z
    .registers 7

    .line 105
    iget-wide v0, p0, Lorg/suchacharmthing/rides/CardTimer;->rideDate:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    if-gtz v0, :cond_a

    return v1

    .line 106
    :cond_a
    iget v0, p0, Lorg/suchacharmthing/rides/CardTimer;->count:I

    if-gt v0, v1, :cond_11

    iget-wide v4, p0, Lorg/suchacharmthing/rides/CardTimer;->firstRide:J

    goto :goto_1b

    :cond_11
    iget v0, p0, Lorg/suchacharmthing/rides/CardTimer;->count:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_19

    iget-wide v4, p0, Lorg/suchacharmthing/rides/CardTimer;->secondRide:J

    goto :goto_1b

    :cond_19
    iget-wide v4, p0, Lorg/suchacharmthing/rides/CardTimer;->thirdRide:J

    .line 107
    :goto_1b
    cmp-long v0, v4, v2

    if-lez v0, :cond_27

    iget-wide v2, p0, Lorg/suchacharmthing/rides/CardTimer;->rideDate:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_26

    goto :goto_27

    :cond_26
    const/4 v1, 0x0

    :cond_27
    :goto_27
    return v1
.end method

.method public nextFare()I
    .registers 3

    .line 101
    iget v0, p0, Lorg/suchacharmthing/rides/CardTimer;->count:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_7

    const/4 v0, 0x0

    goto :goto_9

    :cond_7
    const/16 v0, 0xe

    :goto_9
    return v0
.end method

.method public secondsLeft()I
    .registers 9

    .line 89
    iget-wide v0, p0, Lorg/suchacharmthing/rides/CardTimer;->firstRide:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-gtz v0, :cond_a

    return v1

    .line 90
    :cond_a
    iget-wide v4, p0, Lorg/suchacharmthing/rides/CardTimer;->firstRide:J

    const-wide/32 v6, 0x36ee80

    add-long/2addr v4, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v4, v6

    .line 91
    cmp-long v0, v4, v2

    if-gtz v0, :cond_1a

    return v1

    .line 92
    :cond_1a
    const-wide/16 v0, 0x3e8

    div-long/2addr v4, v0

    long-to-int v0, v4

    return v0
.end method
