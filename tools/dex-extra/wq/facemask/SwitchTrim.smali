.class public final Lwq/facemask/SwitchTrim;
.super Ljava/lang/Object;
.source "SwitchTrim.java"


# static fields
.field private static final MAX_SWITCHES:I = 0x40

.field private static final US:J = 0xf4240L

.field private static cutCount:I

.field private static cutEnds:[J

.field private static cutStarts:[J

.field private static syncNext:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 24
    const/4 v0, 0x0

    new-array v1, v0, [J

    sput-object v1, Lwq/facemask/SwitchTrim;->cutStarts:[J

    .line 25
    new-array v0, v0, [J

    sput-object v0, Lwq/facemask/SwitchTrim;->cutEnds:[J

    .line 27
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method public static declared-synchronized clear()V
    .registers 2

    const-class v0, Lwq/facemask/SwitchTrim;

    monitor-enter v0

    .line 107
    :try_start_3
    const-string v1, ""

    invoke-static {v1}, Lwq/facemask/SwitchTrim;->configure(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_a

    .line 108
    monitor-exit v0

    return-void

    .line 106
    :catchall_a
    move-exception v1

    :try_start_b
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v1
.end method

.method public static declared-synchronized configure(Ljava/lang/String;)V
    .registers 18

    const-class v1, Lwq/facemask/SwitchTrim;

    monitor-enter v1

    .line 34
    const/4 v2, 0x0

    :try_start_4
    new-array v0, v2, [J

    sput-object v0, Lwq/facemask/SwitchTrim;->cutStarts:[J

    .line 35
    new-array v0, v2, [J

    sput-object v0, Lwq/facemask/SwitchTrim;->cutEnds:[J

    .line 36
    sput v2, Lwq/facemask/SwitchTrim;->cutCount:I

    .line 37
    sput v2, Lwq/facemask/SwitchTrim;->syncNext:I
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_df

    .line 38
    if-nez p0, :cond_14

    .line 39
    monitor-exit v1

    return-void

    .line 41
    :cond_14
    :try_start_14
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 42
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3
    :try_end_1c
    .catchall {:try_start_14 .. :try_end_1c} :catchall_df

    if-nez v3, :cond_20

    .line 43
    monitor-exit v1

    return-void

    .line 45
    :cond_20
    :try_start_20
    const-string v3, ";"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3
    :try_end_26
    .catchall {:try_start_20 .. :try_end_26} :catchall_df

    .line 48
    :try_start_26
    aget-object v0, v3, v2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4
    :try_end_30
    .catchall {:try_start_26 .. :try_end_30} :catchall_dc

    .line 49
    nop

    .line 52
    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-gtz v0, :cond_39

    .line 53
    monitor-exit v1

    return-void

    .line 56
    :cond_39
    const-wide/16 v6, 0x2710

    cmp-long v0, v4, v6

    if-lez v0, :cond_40

    .line 57
    move-wide v4, v6

    .line 59
    :cond_40
    const-wide/16 v6, 0x3e8

    mul-long v4, v4, v6

    .line 60
    const/16 v6, 0x40

    :try_start_46
    new-array v7, v6, [J

    .line 61
    nop

    .line 62
    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v10, 0x0

    :goto_4c
    array-length v0, v3
    :try_end_4d
    .catchall {:try_start_46 .. :try_end_4d} :catchall_df

    if-ge v9, v0, :cond_87

    if-lt v10, v6, :cond_52

    goto :goto_87

    .line 64
    :cond_52
    :try_start_52
    aget-object v0, v3, v9

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v11

    .line 65
    const-wide/16 v13, 0x0

    cmpg-double v0, v11, v13

    if-ltz v0, :cond_84

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_84

    invoke-static {v11, v12}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0
    :try_end_6c
    .catchall {:try_start_52 .. :try_end_6c} :catchall_83

    if-eqz v0, :cond_6f

    .line 66
    goto :goto_84

    .line 68
    :cond_6f
    add-int/lit8 v13, v10, 0x1

    const-wide v14, 0x412e848000000000L    # 1000000.0

    mul-double v11, v11, v14

    const-wide/high16 v14, 0x3fe0000000000000L    # 0.5

    add-double/2addr v11, v14

    double-to-long v11, v11

    :try_start_7c
    aput-wide v11, v7, v10
    :try_end_7e
    .catchall {:try_start_7c .. :try_end_7e} :catchall_80

    .line 69
    move v10, v13

    goto :goto_84

    :catchall_80
    move-exception v0

    move v10, v13

    goto :goto_84

    :catchall_83
    move-exception v0

    .line 62
    :cond_84
    :goto_84
    add-int/lit8 v9, v9, 0x1

    goto :goto_4c

    .line 72
    :cond_87
    :goto_87
    if-nez v10, :cond_8b

    .line 73
    monitor-exit v1

    return-void

    .line 75
    :cond_8b
    nop

    :goto_8c
    if-lt v8, v10, :cond_be

    .line 84
    :try_start_8e
    new-array v0, v10, [J

    .line 85
    new-array v3, v10, [J

    .line 86
    nop

    .line 87
    const/4 v6, 0x0

    :goto_94
    if-lt v2, v10, :cond_9e

    .line 100
    sput-object v0, Lwq/facemask/SwitchTrim;->cutStarts:[J

    .line 101
    sput-object v3, Lwq/facemask/SwitchTrim;->cutEnds:[J

    .line 102
    sput v6, Lwq/facemask/SwitchTrim;->cutCount:I
    :try_end_9c
    .catchall {:try_start_8e .. :try_end_9c} :catchall_df

    .line 103
    monitor-exit v1

    return-void

    .line 88
    :cond_9e
    :try_start_9e
    aget-wide v8, v7, v2

    .line 89
    add-long v11, v8, v4

    .line 90
    if-lez v6, :cond_b5

    add-int/lit8 v13, v6, -0x1

    aget-wide v14, v3, v13

    cmp-long v16, v8, v14

    if-gtz v16, :cond_b5

    .line 91
    aget-wide v8, v3, v13

    cmp-long v14, v11, v8

    if-lez v14, :cond_bb

    .line 92
    aput-wide v11, v3, v13

    .line 94
    goto :goto_bb

    .line 96
    :cond_b5
    aput-wide v8, v0, v6

    .line 97
    aput-wide v11, v3, v6

    .line 98
    add-int/lit8 v6, v6, 0x1

    .line 87
    :cond_bb
    :goto_bb
    add-int/lit8 v2, v2, 0x1

    goto :goto_94

    .line 76
    :cond_be
    aget-wide v11, v7, v8

    .line 77
    add-int/lit8 v0, v8, -0x1

    .line 78
    nop

    :goto_c3
    if-ltz v0, :cond_d5

    aget-wide v13, v7, v0

    cmp-long v3, v13, v11

    if-gtz v3, :cond_cc

    goto :goto_d5

    .line 79
    :cond_cc
    add-int/lit8 v3, v0, 0x1

    aget-wide v13, v7, v0

    aput-wide v13, v7, v3

    .line 80
    add-int/lit8 v0, v0, -0x1

    goto :goto_c3

    .line 82
    :cond_d5
    :goto_d5
    add-int/lit8 v0, v0, 0x1

    aput-wide v11, v7, v0
    :try_end_d9
    .catchall {:try_start_9e .. :try_end_d9} :catchall_df

    .line 75
    add-int/lit8 v8, v8, 0x1

    goto :goto_8c

    .line 49
    :catchall_dc
    move-exception v0

    .line 50
    monitor-exit v1

    return-void

    .line 33
    :catchall_df
    move-exception v0

    :try_start_e0
    monitor-exit v1
    :try_end_e1
    .catchall {:try_start_e0 .. :try_end_e1} :catchall_df

    throw v0
.end method

.method public static keepAudio(Landroid/media/MediaCodec$BufferInfo;)Z
    .registers 1

    .line 150
    invoke-static {p0}, Lwq/facemask/SwitchTrim;->keepSample(Landroid/media/MediaCodec$BufferInfo;)Z

    move-result p0

    return p0
.end method

.method private static keepSample(Landroid/media/MediaCodec$BufferInfo;)Z
    .registers 15

    .line 155
    const/4 v0, 0x1

    if-eqz p0, :cond_36

    :try_start_3
    sget v1, Lwq/facemask/SwitchTrim;->cutCount:I

    if-nez v1, :cond_8

    goto :goto_36

    .line 158
    :cond_8
    iget-wide v1, p0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 159
    nop

    .line 160
    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-wide v7, v4

    const/4 v6, 0x0

    :goto_10
    sget v9, Lwq/facemask/SwitchTrim;->cutCount:I

    if-lt v6, v9, :cond_15

    goto :goto_1e

    .line 161
    :cond_15
    sget-object v9, Lwq/facemask/SwitchTrim;->cutStarts:[J

    aget-wide v10, v9, v6

    .line 162
    cmp-long v9, v1, v10

    if-gez v9, :cond_26

    .line 163
    nop

    .line 171
    :goto_1e
    cmp-long v3, v7, v4

    if-lez v3, :cond_25

    .line 172
    sub-long/2addr v1, v7

    iput-wide v1, p0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 174
    :cond_25
    return v0

    .line 165
    :cond_26
    sget-object v9, Lwq/facemask/SwitchTrim;->cutEnds:[J

    aget-wide v12, v9, v6
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_34

    .line 166
    cmp-long v9, v1, v12

    if-gez v9, :cond_2f

    .line 167
    return v3

    .line 169
    :cond_2f
    sub-long/2addr v12, v10

    add-long/2addr v7, v12

    .line 160
    add-int/lit8 v6, v6, 0x1

    goto :goto_10

    .line 175
    :catchall_34
    move-exception p0

    .line 176
    return v0

    .line 156
    :cond_36
    :goto_36
    return v0
.end method

.method public static keepVideo(Landroid/media/MediaCodec$BufferInfo;)Z
    .registers 1

    .line 145
    invoke-static {p0}, Lwq/facemask/SwitchTrim;->keepSample(Landroid/media/MediaCodec$BufferInfo;)Z

    move-result p0

    return p0
.end method

.method public static observe(Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec;)V
    .registers 6

    .line 116
    if-eqz p0, :cond_2d

    :try_start_2
    sget v0, Lwq/facemask/SwitchTrim;->cutCount:I

    if-nez v0, :cond_7

    goto :goto_2d

    .line 119
    :cond_7
    iget-wide v0, p0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 120
    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gez p0, :cond_10

    .line 121
    return-void

    .line 123
    :cond_10
    :goto_10
    sget p0, Lwq/facemask/SwitchTrim;->syncNext:I

    sget v2, Lwq/facemask/SwitchTrim;->cutCount:I

    if-ge p0, v2, :cond_2c

    sget-object p0, Lwq/facemask/SwitchTrim;->cutEnds:[J

    sget v2, Lwq/facemask/SwitchTrim;->syncNext:I

    aget-wide v2, p0, v2

    cmp-long p0, v0, v2

    if-gez p0, :cond_21

    .line 127
    goto :goto_2c

    .line 124
    :cond_21
    invoke-static {p1}, Lwq/facemask/SwitchTrim;->requestSync(Landroid/media/MediaCodec;)V

    .line 125
    sget p0, Lwq/facemask/SwitchTrim;->syncNext:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/SwitchTrim;->syncNext:I
    :try_end_2a
    .catchall {:try_start_2 .. :try_end_2a} :catchall_2b

    goto :goto_10

    .line 127
    :catchall_2b
    move-exception p0

    .line 129
    :cond_2c
    :goto_2c
    return-void

    .line 117
    :cond_2d
    :goto_2d
    return-void
.end method

.method private static requestSync(Landroid/media/MediaCodec;)V
    .registers 4

    .line 132
    if-nez p0, :cond_3

    .line 133
    return-void

    .line 136
    :cond_3
    :try_start_3
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 137
    const-string v1, "request-sync"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 138
    invoke-virtual {p0, v0}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_12

    goto :goto_13

    .line 139
    :catchall_12
    move-exception p0

    :goto_13
    nop

    .line 141
    return-void
.end method
