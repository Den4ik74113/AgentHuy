.class public final Lwq/facemask/SwitchTrim;
.super Ljava/lang/Object;
.source "SwitchTrim.java"


# static fields
.field private static final DEFAULT_FRAME_US:J = 0x8235L

.field private static final GAP_MIN_US:J = 0x1d4c0L

.field private static final MAX_CUTS:I = 0x80

.field private static final MAX_FRAME_US:J = 0x186a0L

.field private static final MAX_GAP_TRIM_US:J = 0x989680L

.field private static final MAX_SWITCHES:I = 0x40

.field private static final MIN_FRAME_US:J = 0x1388L

.field private static final MIN_TRIM_US:J = 0x9c40L

.field private static final US:J = 0xf4240L

.field private static cutCount:I

.field private static cutEnds:[J

.field private static cutStarts:[J

.field private static enabled:Z

.field private static lastPtsUs:J

.field private static nominalFrameUs:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 39
    const/16 v0, 0x80

    new-array v1, v0, [J

    sput-object v1, Lwq/facemask/SwitchTrim;->cutStarts:[J

    .line 40
    new-array v0, v0, [J

    sput-object v0, Lwq/facemask/SwitchTrim;->cutEnds:[J

    .line 43
    const-wide/16 v0, -0x1

    sput-wide v0, Lwq/facemask/SwitchTrim;->lastPtsUs:J

    .line 44
    const-wide/32 v0, 0x8235

    sput-wide v0, Lwq/facemask/SwitchTrim;->nominalFrameUs:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    return-void
.end method

.method private static addCut(JJ)V
    .registers 11

    .line 141
    cmp-long v0, p2, p0

    if-gtz v0, :cond_5

    .line 142
    return-void

    .line 144
    :cond_5
    nop

    .line 145
    const/4 v0, 0x0

    :goto_7
    sget v1, Lwq/facemask/SwitchTrim;->cutCount:I

    if-ge v0, v1, :cond_17

    sget-object v1, Lwq/facemask/SwitchTrim;->cutEnds:[J

    aget-wide v2, v1, v0

    cmp-long v1, v2, p0

    if-ltz v1, :cond_14

    goto :goto_17

    .line 146
    :cond_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 148
    :cond_17
    :goto_17
    nop

    .line 149
    nop

    .line 150
    nop

    .line 151
    move v1, v0

    :goto_1b
    sget v2, Lwq/facemask/SwitchTrim;->cutCount:I

    if-ge v1, v2, :cond_45

    sget-object v2, Lwq/facemask/SwitchTrim;->cutStarts:[J

    aget-wide v3, v2, v1

    cmp-long v2, v3, p2

    if-lez v2, :cond_28

    goto :goto_45

    .line 152
    :cond_28
    sget-object v2, Lwq/facemask/SwitchTrim;->cutStarts:[J

    aget-wide v3, v2, v1

    cmp-long v2, v3, p0

    if-gez v2, :cond_35

    .line 153
    sget-object p0, Lwq/facemask/SwitchTrim;->cutStarts:[J

    aget-wide v2, p0, v1

    move-wide p0, v2

    .line 155
    :cond_35
    sget-object v2, Lwq/facemask/SwitchTrim;->cutEnds:[J

    aget-wide v3, v2, v1

    cmp-long v2, v3, p2

    if-lez v2, :cond_42

    .line 156
    sget-object p2, Lwq/facemask/SwitchTrim;->cutEnds:[J

    aget-wide v2, p2, v1

    move-wide p2, v2

    .line 158
    :cond_42
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 160
    :cond_45
    :goto_45
    sub-int v2, v1, v0

    .line 161
    if-nez v2, :cond_79

    .line 162
    sget v1, Lwq/facemask/SwitchTrim;->cutCount:I

    sget-object v2, Lwq/facemask/SwitchTrim;->cutStarts:[J

    array-length v2, v2

    if-lt v1, v2, :cond_51

    .line 163
    return-void

    .line 165
    :cond_51
    sget v1, Lwq/facemask/SwitchTrim;->cutCount:I

    :goto_53
    if-gt v1, v0, :cond_64

    .line 169
    sget-object v1, Lwq/facemask/SwitchTrim;->cutStarts:[J

    aput-wide p0, v1, v0

    .line 170
    sget-object p0, Lwq/facemask/SwitchTrim;->cutEnds:[J

    aput-wide p2, p0, v0

    .line 171
    sget p0, Lwq/facemask/SwitchTrim;->cutCount:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/SwitchTrim;->cutCount:I

    .line 172
    return-void

    .line 166
    :cond_64
    sget-object v2, Lwq/facemask/SwitchTrim;->cutStarts:[J

    sget-object v3, Lwq/facemask/SwitchTrim;->cutStarts:[J

    add-int/lit8 v4, v1, -0x1

    aget-wide v5, v3, v4

    aput-wide v5, v2, v1

    .line 167
    sget-object v2, Lwq/facemask/SwitchTrim;->cutEnds:[J

    sget-object v3, Lwq/facemask/SwitchTrim;->cutEnds:[J

    aget-wide v4, v3, v4

    aput-wide v4, v2, v1

    .line 165
    add-int/lit8 v1, v1, -0x1

    goto :goto_53

    .line 174
    :cond_79
    sget-object v3, Lwq/facemask/SwitchTrim;->cutStarts:[J

    aput-wide p0, v3, v0

    .line 175
    sget-object p0, Lwq/facemask/SwitchTrim;->cutEnds:[J

    aput-wide p2, p0, v0

    .line 176
    add-int/lit8 v2, v2, -0x1

    .line 177
    if-lez v2, :cond_a5

    .line 178
    nop

    :goto_86
    sget p0, Lwq/facemask/SwitchTrim;->cutCount:I

    if-lt v1, p0, :cond_90

    .line 182
    sget p0, Lwq/facemask/SwitchTrim;->cutCount:I

    sub-int/2addr p0, v2

    sput p0, Lwq/facemask/SwitchTrim;->cutCount:I

    goto :goto_a5

    .line 179
    :cond_90
    sget-object p0, Lwq/facemask/SwitchTrim;->cutStarts:[J

    sub-int p1, v1, v2

    sget-object p2, Lwq/facemask/SwitchTrim;->cutStarts:[J

    aget-wide v3, p2, v1

    aput-wide v3, p0, p1

    .line 180
    sget-object p0, Lwq/facemask/SwitchTrim;->cutEnds:[J

    sget-object p2, Lwq/facemask/SwitchTrim;->cutEnds:[J

    aget-wide v3, p2, v1

    aput-wide v3, p0, p1

    .line 178
    add-int/lit8 v1, v1, 0x1

    goto :goto_86

    .line 184
    :cond_a5
    :goto_a5
    return-void
.end method

.method public static declared-synchronized clear()V
    .registers 2

    const-class v0, Lwq/facemask/SwitchTrim;

    monitor-enter v0

    .line 133
    :try_start_3
    const-string v1, ""

    invoke-static {v1}, Lwq/facemask/SwitchTrim;->configure(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_a

    .line 134
    monitor-exit v0

    return-void

    .line 132
    :catchall_a
    move-exception v1

    :try_start_b
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v1
.end method

.method public static declared-synchronized configure(Ljava/lang/String;)V
    .registers 20

    const-class v1, Lwq/facemask/SwitchTrim;

    monitor-enter v1

    .line 51
    const/16 v2, 0x80

    :try_start_5
    new-array v0, v2, [J

    sput-object v0, Lwq/facemask/SwitchTrim;->cutStarts:[J

    .line 52
    new-array v0, v2, [J

    sput-object v0, Lwq/facemask/SwitchTrim;->cutEnds:[J

    .line 53
    const/4 v3, 0x0

    sput v3, Lwq/facemask/SwitchTrim;->cutCount:I

    .line 54
    sput-boolean v3, Lwq/facemask/SwitchTrim;->enabled:Z

    .line 55
    const-wide/16 v4, -0x1

    sput-wide v4, Lwq/facemask/SwitchTrim;->lastPtsUs:J

    .line 56
    const-wide/32 v4, 0x8235

    sput-wide v4, Lwq/facemask/SwitchTrim;->nominalFrameUs:J
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_f4

    .line 57
    if-nez p0, :cond_1f

    .line 58
    monitor-exit v1

    return-void

    .line 60
    :cond_1f
    :try_start_1f
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4
    :try_end_27
    .catchall {:try_start_1f .. :try_end_27} :catchall_f4

    if-nez v4, :cond_2b

    .line 62
    monitor-exit v1

    return-void

    .line 64
    :cond_2b
    :try_start_2b
    const-string v4, ";"

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4
    :try_end_31
    .catchall {:try_start_2b .. :try_end_31} :catchall_f4

    .line 67
    :try_start_31
    aget-object v0, v4, v3

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5
    :try_end_3b
    .catchall {:try_start_31 .. :try_end_3b} :catchall_f1

    .line 68
    nop

    .line 71
    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-gtz v0, :cond_44

    .line 72
    monitor-exit v1

    return-void

    .line 75
    :cond_44
    const-wide/16 v7, 0x2710

    cmp-long v0, v5, v7

    if-lez v0, :cond_4b

    .line 76
    move-wide v5, v7

    .line 78
    :cond_4b
    const-wide/16 v7, 0x3e8

    mul-long v5, v5, v7

    .line 79
    const/16 v7, 0x40

    :try_start_51
    new-array v8, v7, [J

    .line 80
    nop

    .line 81
    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x0

    :goto_57
    array-length v0, v4
    :try_end_58
    .catchall {:try_start_51 .. :try_end_58} :catchall_f4

    if-ge v10, v0, :cond_92

    if-lt v11, v7, :cond_5d

    goto :goto_92

    .line 83
    :cond_5d
    :try_start_5d
    aget-object v0, v4, v10

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v12

    .line 84
    const-wide/16 v14, 0x0

    cmpg-double v0, v12, v14

    if-ltz v0, :cond_8f

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_8f

    invoke-static {v12, v13}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0
    :try_end_77
    .catchall {:try_start_5d .. :try_end_77} :catchall_8e

    if-eqz v0, :cond_7a

    .line 85
    goto :goto_8f

    .line 87
    :cond_7a
    add-int/lit8 v14, v11, 0x1

    const-wide v15, 0x412e848000000000L    # 1000000.0

    mul-double v12, v12, v15

    const-wide/high16 v15, 0x3fe0000000000000L    # 0.5

    add-double/2addr v12, v15

    double-to-long v12, v12

    :try_start_87
    aput-wide v12, v8, v11
    :try_end_89
    .catchall {:try_start_87 .. :try_end_89} :catchall_8b

    .line 88
    move v11, v14

    goto :goto_8f

    :catchall_8b
    move-exception v0

    move v11, v14

    goto :goto_8f

    :catchall_8e
    move-exception v0

    .line 81
    :cond_8f
    :goto_8f
    add-int/lit8 v10, v10, 0x1

    goto :goto_57

    .line 91
    :cond_92
    :goto_92
    if-nez v11, :cond_96

    .line 92
    monitor-exit v1

    return-void

    .line 94
    :cond_96
    const/4 v0, 0x1

    :goto_97
    if-lt v0, v11, :cond_d3

    .line 103
    :try_start_99
    new-array v0, v2, [J

    .line 104
    new-array v4, v2, [J

    .line 105
    nop

    .line 106
    const/4 v7, 0x0

    :goto_9f
    if-lt v3, v11, :cond_a2

    goto :goto_bc

    .line 107
    :cond_a2
    aget-wide v12, v8, v3

    .line 108
    add-long v14, v12, v5

    .line 109
    if-lez v7, :cond_b9

    add-int/lit8 v10, v7, -0x1

    aget-wide v16, v4, v10

    cmp-long v18, v12, v16

    if-gtz v18, :cond_b9

    .line 110
    aget-wide v12, v4, v10

    cmp-long v16, v14, v12

    if-lez v16, :cond_d0

    .line 111
    aput-wide v14, v4, v10
    :try_end_b8
    .catchall {:try_start_99 .. :try_end_b8} :catchall_f4

    .line 113
    goto :goto_d0

    .line 115
    :cond_b9
    if-lt v7, v2, :cond_ca

    .line 116
    nop

    .line 122
    :goto_bc
    if-nez v7, :cond_c0

    .line 123
    monitor-exit v1

    return-void

    .line 125
    :cond_c0
    :try_start_c0
    sput-object v0, Lwq/facemask/SwitchTrim;->cutStarts:[J

    .line 126
    sput-object v4, Lwq/facemask/SwitchTrim;->cutEnds:[J

    .line 127
    sput v7, Lwq/facemask/SwitchTrim;->cutCount:I

    .line 128
    sput-boolean v9, Lwq/facemask/SwitchTrim;->enabled:Z
    :try_end_c8
    .catchall {:try_start_c0 .. :try_end_c8} :catchall_f4

    .line 129
    monitor-exit v1

    return-void

    .line 118
    :cond_ca
    :try_start_ca
    aput-wide v12, v0, v7

    .line 119
    aput-wide v14, v4, v7

    .line 120
    add-int/lit8 v7, v7, 0x1

    .line 106
    :cond_d0
    :goto_d0
    add-int/lit8 v3, v3, 0x1

    goto :goto_9f

    .line 95
    :cond_d3
    aget-wide v12, v8, v0

    .line 96
    add-int/lit8 v4, v0, -0x1

    .line 97
    nop

    :goto_d8
    if-ltz v4, :cond_ea

    aget-wide v14, v8, v4

    cmp-long v7, v14, v12

    if-gtz v7, :cond_e1

    goto :goto_ea

    .line 98
    :cond_e1
    add-int/lit8 v7, v4, 0x1

    aget-wide v14, v8, v4

    aput-wide v14, v8, v7

    .line 99
    add-int/lit8 v4, v4, -0x1

    goto :goto_d8

    .line 101
    :cond_ea
    :goto_ea
    add-int/lit8 v4, v4, 0x1

    aput-wide v12, v8, v4
    :try_end_ee
    .catchall {:try_start_ca .. :try_end_ee} :catchall_f4

    .line 94
    add-int/lit8 v0, v0, 0x1

    goto :goto_97

    .line 68
    :catchall_f1
    move-exception v0

    .line 69
    monitor-exit v1

    return-void

    .line 50
    :catchall_f4
    move-exception v0

    :try_start_f5
    monitor-exit v1
    :try_end_f6
    .catchall {:try_start_f5 .. :try_end_f6} :catchall_f4

    throw v0
.end method

.method public static keepAudio(Landroid/media/MediaCodec$BufferInfo;)Z
    .registers 1

    .line 251
    invoke-static {p0}, Lwq/facemask/SwitchTrim;->keepSample(Landroid/media/MediaCodec$BufferInfo;)Z

    move-result p0

    return p0
.end method

.method private static keepSample(Landroid/media/MediaCodec$BufferInfo;)Z
    .registers 15

    .line 256
    const/4 v0, 0x1

    if-eqz p0, :cond_36

    :try_start_3
    sget v1, Lwq/facemask/SwitchTrim;->cutCount:I

    if-nez v1, :cond_8

    goto :goto_36

    .line 259
    :cond_8
    iget-wide v1, p0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 260
    nop

    .line 261
    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    move-wide v7, v4

    const/4 v6, 0x0

    :goto_10
    sget v9, Lwq/facemask/SwitchTrim;->cutCount:I

    if-lt v6, v9, :cond_15

    goto :goto_1e

    .line 262
    :cond_15
    sget-object v9, Lwq/facemask/SwitchTrim;->cutStarts:[J

    aget-wide v10, v9, v6

    .line 263
    cmp-long v9, v1, v10

    if-gez v9, :cond_26

    .line 264
    nop

    .line 272
    :goto_1e
    cmp-long v3, v7, v4

    if-lez v3, :cond_25

    .line 273
    sub-long/2addr v1, v7

    iput-wide v1, p0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 275
    :cond_25
    return v0

    .line 266
    :cond_26
    sget-object v9, Lwq/facemask/SwitchTrim;->cutEnds:[J

    aget-wide v12, v9, v6
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_34

    .line 267
    cmp-long v9, v1, v12

    if-gez v9, :cond_2f

    .line 268
    return v3

    .line 270
    :cond_2f
    sub-long/2addr v12, v10

    add-long/2addr v7, v12

    .line 261
    add-int/lit8 v6, v6, 0x1

    goto :goto_10

    .line 276
    :catchall_34
    move-exception p0

    .line 277
    return v0

    .line 257
    :cond_36
    :goto_36
    return v0
.end method

.method public static keepVideo(Landroid/media/MediaCodec$BufferInfo;)Z
    .registers 1

    .line 246
    invoke-static {p0}, Lwq/facemask/SwitchTrim;->keepSample(Landroid/media/MediaCodec$BufferInfo;)Z

    move-result p0

    return p0
.end method

.method public static observe(Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec;)V
    .registers 12

    .line 193
    :try_start_0
    sget-boolean v0, Lwq/facemask/SwitchTrim;->enabled:Z

    if-eqz v0, :cond_7f

    if-nez p0, :cond_8

    goto/16 :goto_7f

    .line 196
    :cond_8
    iget-wide v0, p0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 197
    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gez p0, :cond_11

    .line 198
    return-void

    .line 200
    :cond_11
    sget-wide v4, Lwq/facemask/SwitchTrim;->lastPtsUs:J

    .line 201
    cmp-long p0, v4, v2

    if-ltz p0, :cond_50

    cmp-long p0, v0, v4

    if-lez p0, :cond_50

    .line 202
    sub-long v2, v0, v4

    .line 203
    const-wide/32 v6, 0x1d4c0

    cmp-long p0, v2, v6

    if-lez p0, :cond_3f

    .line 204
    sget-wide v2, Lwq/facemask/SwitchTrim;->nominalFrameUs:J

    add-long/2addr v2, v4

    .line 205
    nop

    .line 206
    sub-long v6, v0, v2

    const-wide/32 v8, 0x9c40

    cmp-long p0, v6, v8

    if-ltz p0, :cond_50

    .line 207
    const-wide/32 v8, 0x989680

    cmp-long p0, v6, v8

    if-lez p0, :cond_3a

    .line 208
    add-long/2addr v8, v2

    goto :goto_3b

    .line 207
    :cond_3a
    move-wide v8, v0

    .line 210
    :goto_3b
    invoke-static {v2, v3, v8, v9}, Lwq/facemask/SwitchTrim;->addCut(JJ)V

    goto :goto_4f

    .line 212
    :cond_3f
    const-wide/16 v6, 0x1388

    cmp-long p0, v2, v6

    if-ltz p0, :cond_4f

    .line 213
    const-wide/32 v6, 0x186a0

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    sput-wide v2, Lwq/facemask/SwitchTrim;->nominalFrameUs:J

    goto :goto_50

    .line 212
    :cond_4f
    :goto_4f
    nop

    .line 216
    :cond_50
    :goto_50
    sget-wide v2, Lwq/facemask/SwitchTrim;->lastPtsUs:J

    cmp-long p0, v0, v2

    if-lez p0, :cond_58

    .line 217
    sput-wide v0, Lwq/facemask/SwitchTrim;->lastPtsUs:J

    .line 219
    :cond_58
    if-eqz p1, :cond_81

    cmp-long p0, v0, v4

    if-lez p0, :cond_81

    .line 220
    const/4 p0, 0x0

    :goto_5f
    sget v2, Lwq/facemask/SwitchTrim;->cutCount:I

    if-lt p0, v2, :cond_64

    .line 228
    goto :goto_81

    .line 221
    :cond_64
    sget-object v2, Lwq/facemask/SwitchTrim;->cutEnds:[J

    aget-wide v6, v2, p0

    .line 222
    cmp-long v2, v6, v4

    if-lez v2, :cond_7c

    cmp-long v2, v6, v0

    if-gtz v2, :cond_7c

    sget-object v2, Lwq/facemask/SwitchTrim;->cutStarts:[J

    aget-wide v6, v2, p0

    cmp-long v2, v6, v0

    if-gez v2, :cond_7c

    .line 223
    invoke-static {p1}, Lwq/facemask/SwitchTrim;->requestSync(Landroid/media/MediaCodec;)V
    :try_end_7b
    .catchall {:try_start_0 .. :try_end_7b} :catchall_80

    .line 224
    goto :goto_81

    .line 220
    :cond_7c
    add-int/lit8 p0, p0, 0x1

    goto :goto_5f

    .line 194
    :cond_7f
    :goto_7f
    return-void

    .line 228
    :catchall_80
    move-exception p0

    .line 230
    :cond_81
    :goto_81
    return-void
.end method

.method private static requestSync(Landroid/media/MediaCodec;)V
    .registers 4

    .line 233
    if-nez p0, :cond_3

    .line 234
    return-void

    .line 237
    :cond_3
    :try_start_3
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 238
    const-string v1, "request-sync"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 239
    invoke-virtual {p0, v0}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_12

    goto :goto_13

    .line 240
    :catchall_12
    move-exception p0

    :goto_13
    nop

    .line 242
    return-void
.end method
