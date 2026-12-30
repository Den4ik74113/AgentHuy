.class public final Lwq/facemask/SwitchTrim;
.super Ljava/lang/Object;
.source "SwitchTrim.java"


# static fields
.field private static final GRID:I = 0x18

.field private static final MAX_SWITCHES:I = 0x20

.field private static final US:J = 0xf4240L

.field private static cutActive:Z

.field private static cutCapUs:J

.field private static cutCount:I

.field private static cutEnds:[J

.field private static cutStartUs:J

.field private static cutStarts:[J

.field private static maxCutUs:J

.field private static nextSwitch:I

.field private static prevHeight:I

.field private static prevSample:[B

.field private static prevValid:Z

.field private static prevWidth:I

.field private static switchCount:I

.field private static switchesUs:[J

.field private static windowActive:Z

.field private static windowSwitchUs:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 34
    const/4 v0, 0x0

    new-array v1, v0, [J

    sput-object v1, Lwq/facemask/SwitchTrim;->switchesUs:[J

    .line 46
    new-array v1, v0, [J

    sput-object v1, Lwq/facemask/SwitchTrim;->cutStarts:[J

    .line 47
    new-array v1, v0, [J

    sput-object v1, Lwq/facemask/SwitchTrim;->cutEnds:[J

    .line 51
    new-array v0, v0, [B

    sput-object v0, Lwq/facemask/SwitchTrim;->prevSample:[B

    .line 53
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    return-void
.end method

.method private static armIfDue(J)V
    .registers 8

    .line 206
    nop

    :cond_1
    sget-boolean v0, Lwq/facemask/SwitchTrim;->windowActive:Z

    if-nez v0, :cond_2d

    sget-boolean v0, Lwq/facemask/SwitchTrim;->cutActive:Z

    if-nez v0, :cond_2d

    sget v0, Lwq/facemask/SwitchTrim;->nextSwitch:I

    sget v1, Lwq/facemask/SwitchTrim;->switchCount:I

    if-lt v0, v1, :cond_10

    goto :goto_2d

    .line 207
    :cond_10
    sget-object v0, Lwq/facemask/SwitchTrim;->switchesUs:[J

    sget v1, Lwq/facemask/SwitchTrim;->nextSwitch:I

    aget-wide v1, v0, v1

    .line 208
    cmp-long v0, v1, p0

    if-lez v0, :cond_1b

    .line 209
    goto :goto_2d

    .line 211
    :cond_1b
    sget v0, Lwq/facemask/SwitchTrim;->nextSwitch:I

    const/4 v3, 0x1

    add-int/2addr v0, v3

    sput v0, Lwq/facemask/SwitchTrim;->nextSwitch:I

    .line 212
    sget-wide v4, Lwq/facemask/SwitchTrim;->maxCutUs:J

    add-long/2addr v4, v1

    cmp-long v0, p0, v4

    if-gez v0, :cond_1

    .line 213
    sput-boolean v3, Lwq/facemask/SwitchTrim;->windowActive:Z

    .line 214
    sput-wide v1, Lwq/facemask/SwitchTrim;->windowSwitchUs:J

    .line 215
    nop

    .line 218
    :cond_2d
    :goto_2d
    return-void
.end method

.method public static declared-synchronized clear()V
    .registers 2

    const-class v0, Lwq/facemask/SwitchTrim;

    monitor-enter v0

    .line 124
    :try_start_3
    const-string v1, ""

    invoke-static {v1}, Lwq/facemask/SwitchTrim;->configure(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_a

    .line 125
    monitor-exit v0

    return-void

    .line 123
    :catchall_a
    move-exception v1

    :try_start_b
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v1
.end method

.method private static closeCut(J)Z
    .registers 7

    .line 239
    sget-boolean v0, Lwq/facemask/SwitchTrim;->cutActive:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 240
    return v1

    .line 242
    :cond_6
    sput-boolean v1, Lwq/facemask/SwitchTrim;->cutActive:Z

    .line 243
    sget-wide v2, Lwq/facemask/SwitchTrim;->cutStartUs:J

    cmp-long v0, p0, v2

    if-gtz v0, :cond_f

    .line 244
    return v1

    .line 246
    :cond_f
    sget v0, Lwq/facemask/SwitchTrim;->cutCount:I

    sget-object v2, Lwq/facemask/SwitchTrim;->cutStarts:[J

    array-length v2, v2

    if-lt v0, v2, :cond_37

    .line 247
    sget v0, Lwq/facemask/SwitchTrim;->cutCount:I

    if-nez v0, :cond_1d

    const/16 v0, 0x8

    goto :goto_21

    :cond_1d
    sget v0, Lwq/facemask/SwitchTrim;->cutCount:I

    mul-int/lit8 v0, v0, 0x2

    .line 248
    :goto_21
    new-array v2, v0, [J

    .line 249
    new-array v0, v0, [J

    .line 250
    sget-object v3, Lwq/facemask/SwitchTrim;->cutStarts:[J

    sget v4, Lwq/facemask/SwitchTrim;->cutCount:I

    invoke-static {v3, v1, v2, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 251
    sget-object v3, Lwq/facemask/SwitchTrim;->cutEnds:[J

    sget v4, Lwq/facemask/SwitchTrim;->cutCount:I

    invoke-static {v3, v1, v0, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 252
    sput-object v2, Lwq/facemask/SwitchTrim;->cutStarts:[J

    .line 253
    sput-object v0, Lwq/facemask/SwitchTrim;->cutEnds:[J

    .line 255
    :cond_37
    sget-object v0, Lwq/facemask/SwitchTrim;->cutStarts:[J

    sget v1, Lwq/facemask/SwitchTrim;->cutCount:I

    sget-wide v2, Lwq/facemask/SwitchTrim;->cutStartUs:J

    aput-wide v2, v0, v1

    .line 256
    sget-object v0, Lwq/facemask/SwitchTrim;->cutEnds:[J

    sget v1, Lwq/facemask/SwitchTrim;->cutCount:I

    aput-wide p0, v0, v1

    .line 257
    sget p0, Lwq/facemask/SwitchTrim;->cutCount:I

    const/4 p1, 0x1

    add-int/2addr p0, p1

    sput p0, Lwq/facemask/SwitchTrim;->cutCount:I

    .line 258
    return p1
.end method

.method public static declared-synchronized configure(Ljava/lang/String;)V
    .registers 15

    const-class v0, Lwq/facemask/SwitchTrim;

    monitor-enter v0

    .line 60
    :try_start_3
    invoke-static {}, Lwq/facemask/SwitchTrim;->resetCutState()V

    .line 61
    const/4 v1, 0x0

    new-array v2, v1, [J

    sput-object v2, Lwq/facemask/SwitchTrim;->switchesUs:[J

    .line 62
    sput v1, Lwq/facemask/SwitchTrim;->switchCount:I

    .line 63
    sput v1, Lwq/facemask/SwitchTrim;->nextSwitch:I

    .line 64
    const-wide/16 v2, 0x0

    sput-wide v2, Lwq/facemask/SwitchTrim;->maxCutUs:J
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_d7

    .line 65
    if-nez p0, :cond_17

    .line 66
    monitor-exit v0

    return-void

    .line 68
    :cond_17
    :try_start_17
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 69
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4
    :try_end_1f
    .catchall {:try_start_17 .. :try_end_1f} :catchall_d7

    if-nez v4, :cond_23

    .line 70
    monitor-exit v0

    return-void

    .line 72
    :cond_23
    :try_start_23
    const-string v4, ";"

    invoke-virtual {p0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0
    :try_end_29
    .catchall {:try_start_23 .. :try_end_29} :catchall_d7

    .line 75
    :try_start_29
    aget-object v4, p0, v1

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4
    :try_end_33
    .catchall {:try_start_29 .. :try_end_33} :catchall_d4

    .line 76
    nop

    .line 79
    cmp-long v6, v4, v2

    if-gtz v6, :cond_3a

    .line 80
    monitor-exit v0

    return-void

    .line 83
    :cond_3a
    const-wide/16 v2, 0x2710

    cmp-long v6, v4, v2

    if-lez v6, :cond_41

    .line 84
    move-wide v4, v2

    .line 86
    :cond_41
    const/16 v2, 0x20

    :try_start_43
    new-array v3, v2, [J

    .line 87
    nop

    .line 88
    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x0

    :goto_49
    array-length v9, p0
    :try_end_4a
    .catchall {:try_start_43 .. :try_end_4a} :catchall_d7

    if-ge v7, v9, :cond_84

    if-lt v8, v2, :cond_4f

    goto :goto_84

    .line 90
    :cond_4f
    :try_start_4f
    aget-object v9, p0, v7

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v9

    .line 91
    const-wide/16 v11, 0x0

    cmpg-double v13, v9, v11

    if-ltz v13, :cond_81

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    move-result v11

    if-nez v11, :cond_81

    invoke-static {v9, v10}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v11
    :try_end_69
    .catchall {:try_start_4f .. :try_end_69} :catchall_80

    if-eqz v11, :cond_6c

    .line 92
    goto :goto_81

    .line 94
    :cond_6c
    add-int/lit8 v11, v8, 0x1

    const-wide v12, 0x412e848000000000L    # 1000000.0

    mul-double v9, v9, v12

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    add-double/2addr v9, v12

    double-to-long v9, v9

    :try_start_79
    aput-wide v9, v3, v8
    :try_end_7b
    .catchall {:try_start_79 .. :try_end_7b} :catchall_7d

    .line 95
    move v8, v11

    goto :goto_81

    :catchall_7d
    move-exception v8

    move v8, v11

    goto :goto_81

    :catchall_80
    move-exception v9

    .line 88
    :cond_81
    :goto_81
    add-int/lit8 v7, v7, 0x1

    goto :goto_49

    .line 98
    :cond_84
    :goto_84
    if-nez v8, :cond_88

    .line 99
    monitor-exit v0

    return-void

    .line 101
    :cond_88
    nop

    :goto_89
    if-lt v6, v8, :cond_b6

    .line 110
    nop

    .line 111
    const/4 p0, 0x0

    :goto_8d
    if-lt v1, v8, :cond_9b

    .line 117
    :try_start_8f
    sput-object v3, Lwq/facemask/SwitchTrim;->switchesUs:[J

    .line 118
    sput p0, Lwq/facemask/SwitchTrim;->switchCount:I

    .line 119
    const-wide/16 v1, 0x3e8

    mul-long v4, v4, v1

    sput-wide v4, Lwq/facemask/SwitchTrim;->maxCutUs:J
    :try_end_99
    .catchall {:try_start_8f .. :try_end_99} :catchall_d7

    .line 120
    monitor-exit v0

    return-void

    .line 112
    :cond_9b
    if-lez p0, :cond_ac

    :try_start_9d
    aget-wide v6, v3, v1

    add-int/lit8 v2, p0, -0x1

    aget-wide v9, v3, v2

    sub-long/2addr v6, v9

    const-wide/32 v9, 0xc350

    cmp-long v2, v6, v9

    if-gez v2, :cond_ac

    .line 113
    goto :goto_b3

    .line 115
    :cond_ac
    add-int/lit8 v2, p0, 0x1

    aget-wide v6, v3, v1

    aput-wide v6, v3, p0

    move p0, v2

    .line 111
    :goto_b3
    add-int/lit8 v1, v1, 0x1

    goto :goto_8d

    .line 102
    :cond_b6
    aget-wide v9, v3, v6

    .line 103
    add-int/lit8 p0, v6, -0x1

    .line 104
    nop

    :goto_bb
    if-ltz p0, :cond_cd

    aget-wide v11, v3, p0

    cmp-long v2, v11, v9

    if-gtz v2, :cond_c4

    goto :goto_cd

    .line 105
    :cond_c4
    add-int/lit8 v2, p0, 0x1

    aget-wide v11, v3, p0

    aput-wide v11, v3, v2

    .line 106
    add-int/lit8 p0, p0, -0x1

    goto :goto_bb

    .line 108
    :cond_cd
    :goto_cd
    add-int/lit8 p0, p0, 0x1

    aput-wide v9, v3, p0
    :try_end_d1
    .catchall {:try_start_9d .. :try_end_d1} :catchall_d7

    .line 101
    add-int/lit8 v6, v6, 0x1

    goto :goto_89

    .line 76
    :catchall_d4
    move-exception p0

    .line 77
    monitor-exit v0

    return-void

    .line 59
    :catchall_d7
    move-exception p0

    :try_start_d8
    monitor-exit v0
    :try_end_d9
    .catchall {:try_start_d8 .. :try_end_d9} :catchall_d7

    throw p0
.end method

.method private static consumeSwitchesBefore(J)V
    .registers 5

    .line 221
    nop

    :goto_1
    sget v0, Lwq/facemask/SwitchTrim;->nextSwitch:I

    sget v1, Lwq/facemask/SwitchTrim;->switchCount:I

    if-ge v0, v1, :cond_19

    sget-object v0, Lwq/facemask/SwitchTrim;->switchesUs:[J

    sget v1, Lwq/facemask/SwitchTrim;->nextSwitch:I

    aget-wide v1, v0, v1

    cmp-long v0, v1, p0

    if-ltz v0, :cond_12

    goto :goto_19

    .line 222
    :cond_12
    sget v0, Lwq/facemask/SwitchTrim;->nextSwitch:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lwq/facemask/SwitchTrim;->nextSwitch:I

    goto :goto_1

    .line 224
    :cond_19
    :goto_19
    return-void
.end method

.method private static isDropped(J)Z
    .registers 8

    .line 291
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    sget v2, Lwq/facemask/SwitchTrim;->cutCount:I

    const/4 v3, 0x1

    if-lt v1, v2, :cond_19

    .line 296
    sget-boolean v1, Lwq/facemask/SwitchTrim;->cutActive:Z

    if-eqz v1, :cond_18

    sget-wide v1, Lwq/facemask/SwitchTrim;->cutStartUs:J

    cmp-long v4, p0, v1

    if-ltz v4, :cond_18

    sget-wide v1, Lwq/facemask/SwitchTrim;->cutCapUs:J

    cmp-long v4, p0, v1

    if-gez v4, :cond_18

    return v3

    :cond_18
    return v0

    .line 292
    :cond_19
    sget-object v2, Lwq/facemask/SwitchTrim;->cutStarts:[J

    aget-wide v4, v2, v1

    cmp-long v2, p0, v4

    if-ltz v2, :cond_2a

    sget-object v2, Lwq/facemask/SwitchTrim;->cutEnds:[J

    aget-wide v4, v2, v1

    cmp-long v2, p0, v4

    if-gez v2, :cond_2a

    .line 293
    return v3

    .line 291
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private static isStatic([B[B)Z
    .registers 8

    .line 361
    const/4 v0, 0x0

    if-eqz p0, :cond_32

    if-eqz p1, :cond_32

    array-length v1, p0

    if-eqz v1, :cond_32

    array-length v1, p0

    array-length v2, p1

    if-eq v1, v2, :cond_d

    goto :goto_32

    .line 364
    :cond_d
    nop

    .line 365
    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_11
    array-length v4, p0

    if-lt v3, v4, :cond_21

    .line 373
    const-wide/16 v3, 0x2

    mul-long v1, v1, v3

    array-length p0, p0

    int-to-long p0, p0

    cmp-long v3, v1, p0

    if-gtz v3, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    return v0

    .line 366
    :cond_21
    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    aget-byte v5, p1, v3

    and-int/lit16 v5, v5, 0xff

    sub-int/2addr v4, v5

    .line 367
    if-gez v4, :cond_2d

    .line 368
    neg-int v4, v4

    .line 370
    :cond_2d
    int-to-long v4, v4

    add-long/2addr v1, v4

    .line 365
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 362
    :cond_32
    :goto_32
    return v0
.end method

.method public static keepAudio(Landroid/media/MediaCodec$BufferInfo;)Z
    .registers 1

    .line 268
    invoke-static {p0}, Lwq/facemask/SwitchTrim;->keepSample(Landroid/media/MediaCodec$BufferInfo;)Z

    move-result p0

    return p0
.end method

.method private static keepSample(Landroid/media/MediaCodec$BufferInfo;)Z
    .registers 9

    .line 273
    const/4 v0, 0x1

    if-eqz p0, :cond_2c

    :try_start_3
    sget-wide v1, Lwq/facemask/SwitchTrim;->maxCutUs:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_2c

    sget v1, Lwq/facemask/SwitchTrim;->cutCount:I

    if-nez v1, :cond_14

    sget-boolean v1, Lwq/facemask/SwitchTrim;->cutActive:Z

    if-nez v1, :cond_14

    goto :goto_2c

    .line 276
    :cond_14
    iget-wide v1, p0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 277
    invoke-static {v1, v2}, Lwq/facemask/SwitchTrim;->isDropped(J)Z

    move-result v5

    if-eqz v5, :cond_1e

    .line 278
    const/4 p0, 0x0

    return p0

    .line 280
    :cond_1e
    invoke-static {v1, v2}, Lwq/facemask/SwitchTrim;->removedBefore(J)J

    move-result-wide v5

    .line 281
    cmp-long v7, v5, v3

    if-lez v7, :cond_29

    .line 282
    sub-long/2addr v1, v5

    iput-wide v1, p0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_2a

    .line 284
    :cond_29
    return v0

    .line 285
    :catchall_2a
    move-exception p0

    .line 286
    return v0

    .line 274
    :cond_2c
    :goto_2c
    return v0
.end method

.method public static keepVideo(Landroid/media/MediaCodec$BufferInfo;)Z
    .registers 1

    .line 263
    invoke-static {p0}, Lwq/facemask/SwitchTrim;->keepSample(Landroid/media/MediaCodec$BufferInfo;)Z

    move-result p0

    return p0
.end method

.method public static observe(Landroid/media/Image;Landroid/media/MediaCodec$BufferInfo;Landroid/media/MediaCodec;)V
    .registers 11

    .line 149
    if-eqz p0, :cond_9e

    if-eqz p1, :cond_9e

    :try_start_4
    sget-wide v0, Lwq/facemask/SwitchTrim;->maxCutUs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_9e

    sget v0, Lwq/facemask/SwitchTrim;->switchCount:I

    if-nez v0, :cond_12

    goto/16 :goto_9e

    .line 152
    :cond_12
    iget-wide v0, p1, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 153
    cmp-long p1, v0, v2

    if-gez p1, :cond_19

    .line 154
    return-void

    .line 156
    :cond_19
    invoke-virtual {p0}, Landroid/media/Image;->getWidth()I

    move-result p1

    .line 157
    invoke-virtual {p0}, Landroid/media/Image;->getHeight()I

    move-result v2

    .line 158
    invoke-static {p0, p1, v2}, Lwq/facemask/SwitchTrim;->sampleLuma(Landroid/media/Image;II)[B

    move-result-object p0

    .line 159
    if-nez p0, :cond_28

    .line 160
    return-void

    .line 162
    :cond_28
    nop

    .line 163
    sget-boolean v3, Lwq/facemask/SwitchTrim;->prevValid:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_43

    sget v3, Lwq/facemask/SwitchTrim;->prevWidth:I

    if-ne v3, p1, :cond_43

    sget v3, Lwq/facemask/SwitchTrim;->prevHeight:I

    if-ne v3, v2, :cond_43

    .line 164
    sget-object v3, Lwq/facemask/SwitchTrim;->prevSample:[B

    array-length v3, v3

    array-length v5, p0

    if-ne v3, v5, :cond_43

    .line 165
    sget-object v3, Lwq/facemask/SwitchTrim;->prevSample:[B

    invoke-static {v3, p0}, Lwq/facemask/SwitchTrim;->isStatic([B[B)Z

    move-result v3

    goto :goto_44

    .line 167
    :cond_43
    const/4 v3, 0x0

    :goto_44
    const/4 v5, 0x1

    sput-boolean v5, Lwq/facemask/SwitchTrim;->prevValid:Z

    .line 168
    sput p1, Lwq/facemask/SwitchTrim;->prevWidth:I

    .line 169
    sput v2, Lwq/facemask/SwitchTrim;->prevHeight:I

    .line 170
    sput-object p0, Lwq/facemask/SwitchTrim;->prevSample:[B

    .line 172
    sget-boolean p0, Lwq/facemask/SwitchTrim;->cutActive:Z

    if-eqz p0, :cond_77

    .line 173
    sget-wide p0, Lwq/facemask/SwitchTrim;->cutCapUs:J

    cmp-long v2, v0, p0

    if-ltz v2, :cond_68

    .line 174
    sget-wide p0, Lwq/facemask/SwitchTrim;->cutCapUs:J

    invoke-static {p0, p1}, Lwq/facemask/SwitchTrim;->closeCut(J)Z

    move-result p0

    if-eqz p0, :cond_62

    .line 175
    invoke-static {p2}, Lwq/facemask/SwitchTrim;->requestSync(Landroid/media/MediaCodec;)V

    .line 177
    :cond_62
    sget-wide p0, Lwq/facemask/SwitchTrim;->cutCapUs:J

    invoke-static {p0, p1}, Lwq/facemask/SwitchTrim;->consumeSwitchesBefore(J)V

    .line 178
    goto :goto_77

    :cond_68
    if-eqz v3, :cond_6b

    .line 179
    return-void

    .line 181
    :cond_6b
    invoke-static {v0, v1}, Lwq/facemask/SwitchTrim;->closeCut(J)Z

    move-result p0

    if-eqz p0, :cond_74

    .line 182
    invoke-static {p2}, Lwq/facemask/SwitchTrim;->requestSync(Landroid/media/MediaCodec;)V

    .line 184
    :cond_74
    invoke-static {v0, v1}, Lwq/facemask/SwitchTrim;->consumeSwitchesBefore(J)V

    .line 187
    :cond_77
    :goto_77
    invoke-static {v0, v1}, Lwq/facemask/SwitchTrim;->armIfDue(J)V

    .line 188
    sget-boolean p0, Lwq/facemask/SwitchTrim;->windowActive:Z

    if-nez p0, :cond_7f

    .line 189
    return-void

    .line 191
    :cond_7f
    sget-wide p0, Lwq/facemask/SwitchTrim;->windowSwitchUs:J

    sget-wide v6, Lwq/facemask/SwitchTrim;->maxCutUs:J

    add-long/2addr p0, v6

    cmp-long p2, v0, p0

    if-ltz p2, :cond_8b

    .line 192
    sput-boolean v4, Lwq/facemask/SwitchTrim;->windowActive:Z

    .line 193
    return-void

    .line 195
    :cond_8b
    if-eqz v3, :cond_9d

    .line 196
    sput-boolean v5, Lwq/facemask/SwitchTrim;->cutActive:Z

    .line 197
    sput-wide v0, Lwq/facemask/SwitchTrim;->cutStartUs:J

    .line 198
    sget-wide p0, Lwq/facemask/SwitchTrim;->windowSwitchUs:J

    sget-wide v0, Lwq/facemask/SwitchTrim;->maxCutUs:J

    add-long/2addr p0, v0

    sput-wide p0, Lwq/facemask/SwitchTrim;->cutCapUs:J

    .line 199
    sput-boolean v4, Lwq/facemask/SwitchTrim;->windowActive:Z
    :try_end_9a
    .catchall {:try_start_4 .. :try_end_9a} :catchall_9b

    goto :goto_9c

    .line 201
    :catchall_9b
    move-exception p0

    :goto_9c
    nop

    .line 203
    :cond_9d
    return-void

    .line 150
    :cond_9e
    :goto_9e
    return-void
.end method

.method private static removedBefore(J)J
    .registers 10

    .line 300
    nop

    .line 301
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_4
    sget v3, Lwq/facemask/SwitchTrim;->cutCount:I

    if-lt v2, v3, :cond_26

    .line 314
    sget-boolean v2, Lwq/facemask/SwitchTrim;->cutActive:Z

    if-eqz v2, :cond_25

    sget-wide v2, Lwq/facemask/SwitchTrim;->cutStartUs:J

    cmp-long v4, p0, v2

    if-lez v4, :cond_25

    .line 315
    sget-wide v2, Lwq/facemask/SwitchTrim;->cutCapUs:J

    cmp-long v4, p0, v2

    if-gez v4, :cond_19

    goto :goto_1b

    :cond_19
    sget-wide p0, Lwq/facemask/SwitchTrim;->cutCapUs:J

    .line 316
    :goto_1b
    sget-wide v2, Lwq/facemask/SwitchTrim;->cutStartUs:J

    cmp-long v4, p0, v2

    if-lez v4, :cond_25

    .line 317
    sget-wide v2, Lwq/facemask/SwitchTrim;->cutStartUs:J

    sub-long/2addr p0, v2

    add-long/2addr v0, p0

    .line 320
    :cond_25
    return-wide v0

    .line 302
    :cond_26
    sget-object v3, Lwq/facemask/SwitchTrim;->cutStarts:[J

    aget-wide v4, v3, v2

    .line 303
    cmp-long v3, p0, v4

    if-gtz v3, :cond_2f

    .line 304
    goto :goto_3e

    .line 306
    :cond_2f
    sget-object v3, Lwq/facemask/SwitchTrim;->cutEnds:[J

    aget-wide v6, v3, v2

    .line 307
    cmp-long v3, v6, p0

    if-lez v3, :cond_38

    .line 308
    move-wide v6, p0

    .line 310
    :cond_38
    cmp-long v3, v6, v4

    if-lez v3, :cond_3e

    .line 311
    sub-long/2addr v6, v4

    add-long/2addr v0, v6

    .line 301
    :cond_3e
    :goto_3e
    add-int/lit8 v2, v2, 0x1

    goto :goto_4
.end method

.method private static requestSync(Landroid/media/MediaCodec;)V
    .registers 4

    .line 227
    if-nez p0, :cond_3

    .line 228
    return-void

    .line 231
    :cond_3
    :try_start_3
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 232
    const-string v1, "request-sync"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 233
    invoke-virtual {p0, v0}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_12

    goto :goto_13

    .line 234
    :catchall_12
    move-exception p0

    :goto_13
    nop

    .line 236
    return-void
.end method

.method private static resetCutState()V
    .registers 3

    .line 128
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/SwitchTrim;->windowActive:Z

    .line 129
    const-wide/16 v1, 0x0

    sput-wide v1, Lwq/facemask/SwitchTrim;->windowSwitchUs:J

    .line 130
    sput-boolean v0, Lwq/facemask/SwitchTrim;->cutActive:Z

    .line 131
    sput-wide v1, Lwq/facemask/SwitchTrim;->cutStartUs:J

    .line 132
    sput-wide v1, Lwq/facemask/SwitchTrim;->cutCapUs:J

    .line 133
    new-array v1, v0, [J

    sput-object v1, Lwq/facemask/SwitchTrim;->cutStarts:[J

    .line 134
    new-array v1, v0, [J

    sput-object v1, Lwq/facemask/SwitchTrim;->cutEnds:[J

    .line 135
    sput v0, Lwq/facemask/SwitchTrim;->cutCount:I

    .line 136
    sput-boolean v0, Lwq/facemask/SwitchTrim;->prevValid:Z

    .line 137
    new-array v1, v0, [B

    sput-object v1, Lwq/facemask/SwitchTrim;->prevSample:[B

    .line 138
    sput v0, Lwq/facemask/SwitchTrim;->prevWidth:I

    .line 139
    sput v0, Lwq/facemask/SwitchTrim;->prevHeight:I

    .line 140
    return-void
.end method

.method private static sampleLuma(Landroid/media/Image;II)[B
    .registers 22

    .line 325
    move/from16 v0, p1

    move/from16 v1, p2

    const/4 v2, 0x0

    :try_start_5
    invoke-virtual/range {p0 .. p0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v3

    .line 326
    if-eqz v3, :cond_9f

    array-length v4, v3

    if-nez v4, :cond_12

    move-object/from16 v16, v2

    goto/16 :goto_a1

    .line 329
    :cond_12
    const/4 v4, 0x0

    aget-object v3, v3, v4

    .line 330
    invoke-virtual {v3}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 331
    if-nez v5, :cond_1c

    .line 332
    return-object v2

    .line 334
    :cond_1c
    invoke-virtual {v3}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v6

    .line 335
    invoke-virtual {v3}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v3

    .line 336
    if-lez v6, :cond_9c

    if-lez v3, :cond_9c

    if-lez v0, :cond_9c

    if-gtz v1, :cond_30

    move-object/from16 v16, v2

    goto/16 :goto_9e

    .line 339
    :cond_30
    const/16 v7, 0x18

    if-ge v0, v7, :cond_36

    move v8, v0

    goto :goto_38

    :cond_36
    const/16 v8, 0x18

    .line 340
    :goto_38
    if-ge v1, v7, :cond_3b

    move v7, v1

    .line 341
    :cond_3b
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->limit()I

    move-result v9

    .line 342
    mul-int v10, v8, v7

    new-array v10, v10, [B
    :try_end_43
    .catchall {:try_start_5 .. :try_end_43} :catchall_a2

    .line 343
    const/4 v11, 0x0

    :goto_44
    if-lt v11, v7, :cond_47

    .line 354
    return-object v10

    .line 344
    :cond_47
    const/4 v12, 0x1

    if-ne v7, v12, :cond_50

    move-object/from16 v16, v2

    move/from16 p0, v3

    const/4 v2, 0x0

    goto :goto_5f

    :cond_50
    int-to-long v13, v11

    add-int/lit8 v15, v1, -0x1

    move-object/from16 v16, v2

    move/from16 p0, v3

    int-to-long v2, v15

    mul-long v13, v13, v2

    add-int/lit8 v2, v7, -0x1

    int-to-long v2, v2

    :try_start_5d
    div-long/2addr v13, v2

    long-to-int v2, v13

    .line 345
    :goto_5f
    mul-int v2, v2, v6

    .line 346
    const/4 v3, 0x0

    :goto_62
    if-lt v3, v8, :cond_6b

    .line 343
    add-int/lit8 v11, v11, 0x1

    move/from16 v3, p0

    move-object/from16 v2, v16

    goto :goto_44

    .line 347
    :cond_6b
    if-ne v8, v12, :cond_70

    move-object/from16 v17, v5

    goto :goto_7f

    :cond_70
    int-to-long v13, v3

    add-int/lit8 v15, v0, -0x1

    move-wide/from16 v17, v13

    int-to-long v12, v15

    mul-long v13, v17, v12

    add-int/lit8 v12, v8, -0x1

    move-object/from16 v17, v5

    int-to-long v4, v12

    div-long/2addr v13, v4

    long-to-int v4, v13

    .line 348
    :goto_7f
    mul-int v4, v4, p0

    add-int/2addr v4, v2

    .line 349
    if-ltz v4, :cond_92

    if-ge v4, v9, :cond_92

    .line 350
    mul-int v5, v11, v8

    add-int/2addr v5, v3

    move-object/from16 v12, v17

    invoke-virtual {v12, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    aput-byte v4, v10, v5
    :try_end_91
    .catchall {:try_start_5d .. :try_end_91} :catchall_9a

    goto :goto_94

    .line 349
    :cond_92
    move-object/from16 v12, v17

    .line 346
    :goto_94
    add-int/lit8 v3, v3, 0x1

    move-object v5, v12

    const/4 v4, 0x0

    const/4 v12, 0x1

    goto :goto_62

    .line 355
    :catchall_9a
    move-exception v0

    goto :goto_a5

    .line 336
    :cond_9c
    move-object/from16 v16, v2

    .line 337
    :goto_9e
    return-object v16

    .line 326
    :cond_9f
    move-object/from16 v16, v2

    .line 327
    :goto_a1
    return-object v16

    .line 355
    :catchall_a2
    move-exception v0

    move-object/from16 v16, v2

    .line 356
    :goto_a5
    return-object v16
.end method
