.class public final Lwq/facemask/MaskPose;
.super Ljava/lang/Object;
.source "MaskPose.java"


# static fields
.field private static final CAP:I = 0x8

.field private static final CX:[F

.field private static final CY:[F

.field private static final ENCODER_PREDICT_FACTOR:F = 2.0f

.field private static final ENCODER_PREDICT_MS:J = 0x64L

.field private static final FADE:[F

.field private static final HOLD_MS:J = 0x12cL

.field private static final HW:[F

.field private static final PITCH:[F

.field private static final PREVIEW_PREDICT_FACTOR:F = 4.0f

.field private static final PREVIEW_PREDICT_MS:J = 0xb4L

.field private static final ROLL:[F

.field private static final TIME:[J

.field private static final YAW:[F

.field private static config:Ljava/lang/String;

.field private static count:I

.field private static drawablePublished:I

.field private static volatile encoderMode:Z

.field private static head:I

.field private static maxPredictFactor:F

.field private static maxPredictMs:J

.field private static originMs:J

.field private static previewSource:I

.field private static source:I

.field private static volatile version:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 37
    const-wide/16 v0, 0xb4

    sput-wide v0, Lwq/facemask/MaskPose;->maxPredictMs:J

    .line 38
    const/high16 v0, 0x40800000    # 4.0f

    sput v0, Lwq/facemask/MaskPose;->maxPredictFactor:F

    .line 39
    const/16 v0, 0x8

    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->CX:[F

    .line 40
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->CY:[F

    .line 41
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->HW:[F

    .line 42
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->ROLL:[F

    .line 43
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->YAW:[F

    .line 44
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->PITCH:[F

    .line 45
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->FADE:[F

    .line 46
    new-array v0, v0, [J

    sput-object v0, Lwq/facemask/MaskPose;->TIME:[J

    .line 50
    const/16 v0, 0xc0

    sput v0, Lwq/facemask/MaskPose;->source:I

    .line 51
    sput v0, Lwq/facemask/MaskPose;->previewSource:I

    .line 52
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/MaskPose;->originMs:J

    .line 53
    const-string v0, ""

    sput-object v0, Lwq/facemask/MaskPose;->config:Ljava/lang/String;

    .line 60
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    return-void
.end method

.method public static declared-synchronized animationTime()F
    .registers 5

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 132
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sget-wide v3, Lwq/facemask/MaskPose;->originMs:J
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_10

    sub-long/2addr v1, v3

    long-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    monitor-exit v0

    return v1

    .line 132
    :catchall_10
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized clear()V
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 137
    :try_start_3
    sget-boolean v1, Lwq/facemask/MaskPose;->encoderMode:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_e

    if-eqz v1, :cond_9

    .line 138
    monitor-exit v0

    return-void

    .line 140
    :cond_9
    :try_start_9
    invoke-static {}, Lwq/facemask/MaskPose;->clearLocked()V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_e

    .line 141
    monitor-exit v0

    return-void

    .line 136
    :catchall_e
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized clearEncoder()V
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 145
    :try_start_3
    invoke-static {}, Lwq/facemask/MaskPose;->clearLocked()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 146
    monitor-exit v0

    return-void

    .line 144
    :catchall_8
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static clearLocked()V
    .registers 1

    .line 149
    const/4 v0, 0x0

    sput v0, Lwq/facemask/MaskPose;->count:I

    .line 150
    sput v0, Lwq/facemask/MaskPose;->head:I

    .line 151
    sget v0, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lwq/facemask/MaskPose;->version:I

    .line 152
    return-void
.end method

.method public static declared-synchronized config()Ljava/lang/String;
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 115
    :try_start_3
    sget-object v1, Lwq/facemask/MaskPose;->config:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return-object v1

    .line 115
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized configure(ILjava/lang/String;)V
    .registers 3

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 66
    if-lez p0, :cond_6

    goto :goto_8

    :cond_6
    const/16 p0, 0xc0

    :goto_8
    :try_start_8
    sput p0, Lwq/facemask/MaskPose;->previewSource:I

    .line 67
    sget-boolean p0, Lwq/facemask/MaskPose;->encoderMode:Z

    if-eqz p0, :cond_17

    .line 70
    if-eqz p1, :cond_11

    goto :goto_13

    :cond_11
    const-string p1, ""

    :goto_13
    sput-object p1, Lwq/facemask/MaskPose;->config:Ljava/lang/String;
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_33

    .line 71
    monitor-exit v0

    return-void

    .line 73
    :cond_17
    :try_start_17
    sget p0, Lwq/facemask/MaskPose;->previewSource:I

    sput p0, Lwq/facemask/MaskPose;->source:I

    .line 74
    if-eqz p1, :cond_1e

    goto :goto_20

    :cond_1e
    const-string p1, ""

    :goto_20
    sput-object p1, Lwq/facemask/MaskPose;->config:Ljava/lang/String;

    .line 75
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sput-wide p0, Lwq/facemask/MaskPose;->originMs:J

    .line 76
    const/4 p0, 0x0

    sput p0, Lwq/facemask/MaskPose;->count:I

    .line 77
    sput p0, Lwq/facemask/MaskPose;->head:I

    .line 78
    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 79
    sput p0, Lwq/facemask/MaskPose;->version:I
    :try_end_31
    .catchall {:try_start_17 .. :try_end_31} :catchall_33

    .line 80
    monitor-exit v0

    return-void

    .line 65
    :catchall_33
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static copy(I[F)V
    .registers 4

    .line 275
    sget-object v0, Lwq/facemask/MaskPose;->CX:[F

    aget v0, v0, p0

    const/4 v1, 0x0

    aput v0, p1, v1

    .line 276
    sget-object v0, Lwq/facemask/MaskPose;->CY:[F

    aget v0, v0, p0

    const/4 v1, 0x1

    aput v0, p1, v1

    .line 277
    sget-object v0, Lwq/facemask/MaskPose;->HW:[F

    aget v0, v0, p0

    const/4 v1, 0x2

    aput v0, p1, v1

    .line 278
    sget-object v0, Lwq/facemask/MaskPose;->ROLL:[F

    aget v0, v0, p0

    const/4 v1, 0x3

    aput v0, p1, v1

    .line 279
    sget-object v0, Lwq/facemask/MaskPose;->YAW:[F

    aget v0, v0, p0

    const/4 v1, 0x4

    aput v0, p1, v1

    .line 280
    sget-object v0, Lwq/facemask/MaskPose;->PITCH:[F

    aget v0, v0, p0

    const/4 v1, 0x5

    aput v0, p1, v1

    .line 281
    sget-object v0, Lwq/facemask/MaskPose;->FADE:[F

    aget p0, v0, p0

    const/4 v0, 0x6

    aput p0, p1, v0

    .line 282
    return-void
.end method

.method private static drawable([F)Z
    .registers 3

    .line 285
    const/4 v0, 0x2

    aget v0, p0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_15

    const/4 v0, 0x6

    aget p0, p0, v0

    const v0, 0x3a83126f    # 0.001f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public static declared-synchronized drawablePublished()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 128
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->drawablePublished:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 128
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized encoderMode()Z
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 111
    :try_start_3
    sget-boolean v1, Lwq/facemask/MaskPose;->encoderMode:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 111
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized publish(FFFFFFFJ)V
    .registers 11

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 158
    :try_start_3
    sget-boolean v1, Lwq/facemask/MaskPose;->encoderMode:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_e

    if-eqz v1, :cond_9

    .line 159
    monitor-exit v0

    return-void

    .line 161
    :cond_9
    :try_start_9
    invoke-static/range {p0 .. p8}, Lwq/facemask/MaskPose;->publishLocked(FFFFFFFJ)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_e

    .line 162
    monitor-exit v0

    return-void

    .line 157
    :catchall_e
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized publishEncoder(FFFFFFFJ)V
    .registers 10

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 168
    :try_start_3
    invoke-static/range {p0 .. p8}, Lwq/facemask/MaskPose;->publishLocked(FFFFFFFJ)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 169
    monitor-exit v0

    return-void

    .line 167
    :catchall_8
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static publishLocked(FFFFFFFJ)V
    .registers 11

    .line 174
    sget v0, Lwq/facemask/MaskPose;->head:I

    .line 175
    sget-object v1, Lwq/facemask/MaskPose;->CX:[F

    aput p0, v1, v0

    .line 176
    sget-object p0, Lwq/facemask/MaskPose;->CY:[F

    aput p1, p0, v0

    .line 177
    sget-object p0, Lwq/facemask/MaskPose;->HW:[F

    aput p2, p0, v0

    .line 178
    sget-object p0, Lwq/facemask/MaskPose;->ROLL:[F

    aput p3, p0, v0

    .line 179
    sget-object p0, Lwq/facemask/MaskPose;->YAW:[F

    aput p4, p0, v0

    .line 180
    sget-object p0, Lwq/facemask/MaskPose;->PITCH:[F

    aput p5, p0, v0

    .line 181
    sget-object p0, Lwq/facemask/MaskPose;->FADE:[F

    aput p6, p0, v0

    .line 182
    sget-object p0, Lwq/facemask/MaskPose;->TIME:[J

    aput-wide p7, p0, v0

    .line 183
    sget p0, Lwq/facemask/MaskPose;->head:I

    add-int/lit8 p0, p0, 0x1

    const/16 p1, 0x8

    rem-int/2addr p0, p1

    sput p0, Lwq/facemask/MaskPose;->head:I

    .line 184
    sget p0, Lwq/facemask/MaskPose;->count:I

    if-ge p0, p1, :cond_35

    .line 185
    sget p0, Lwq/facemask/MaskPose;->count:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->count:I

    .line 187
    :cond_35
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float p0, p2, p0

    if-lez p0, :cond_48

    const p0, 0x3a83126f    # 0.001f

    cmpl-float p0, p6, p0

    if-lez p0, :cond_48

    .line 188
    sget p0, Lwq/facemask/MaskPose;->drawablePublished:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 190
    :cond_48
    sget p0, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->version:I

    .line 191
    return-void
.end method

.method public static declared-synchronized releaseEncoder()V
    .registers 4

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 98
    :try_start_3
    sget-boolean v1, Lwq/facemask/MaskPose;->encoderMode:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_24

    if-nez v1, :cond_9

    .line 99
    monitor-exit v0

    return-void

    .line 101
    :cond_9
    const/4 v1, 0x0

    :try_start_a
    sput-boolean v1, Lwq/facemask/MaskPose;->encoderMode:Z

    .line 102
    sget v2, Lwq/facemask/MaskPose;->previewSource:I

    sput v2, Lwq/facemask/MaskPose;->source:I

    .line 103
    const-wide/16 v2, 0xb4

    sput-wide v2, Lwq/facemask/MaskPose;->maxPredictMs:J

    .line 104
    const/high16 v2, 0x40800000    # 4.0f

    sput v2, Lwq/facemask/MaskPose;->maxPredictFactor:F

    .line 105
    sput v1, Lwq/facemask/MaskPose;->count:I

    .line 106
    sput v1, Lwq/facemask/MaskPose;->head:I

    .line 107
    sget v1, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lwq/facemask/MaskPose;->version:I
    :try_end_22
    .catchall {:try_start_a .. :try_end_22} :catchall_24

    .line 108
    monitor-exit v0

    return-void

    .line 97
    :catchall_24
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized sample(J[F)I
    .registers 25

    move-object/from16 v0, p2

    const-class v1, Lwq/facemask/MaskPose;

    monitor-enter v1

    .line 198
    :try_start_5
    sget v2, Lwq/facemask/MaskPose;->count:I

    const/4 v3, 0x0

    if-eqz v2, :cond_1e7

    if-eqz v0, :cond_1e7

    array-length v2, v0

    const/4 v4, 0x7

    if-ge v2, v4, :cond_12

    goto/16 :goto_1e7

    .line 201
    :cond_12
    sget v2, Lwq/facemask/MaskPose;->head:I

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x8

    rem-int/lit8 v2, v2, 0x8

    .line 202
    sget v5, Lwq/facemask/MaskPose;->head:I

    sget v6, Lwq/facemask/MaskPose;->count:I

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x8

    rem-int/lit8 v5, v5, 0x8

    .line 203
    sget-object v6, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v7, v6, v2
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_1e9

    sub-long v6, p0, v7

    const-wide/16 v8, 0x12c

    cmp-long v6, v6, v8

    if-lez v6, :cond_31

    .line 206
    monitor-exit v1

    return v3

    .line 209
    :cond_31
    nop

    .line 210
    nop

    .line 211
    const/4 v6, -0x1

    move v7, v3

    move v8, v6

    move v9, v8

    :goto_37
    :try_start_37
    sget v10, Lwq/facemask/MaskPose;->count:I

    if-lt v7, v10, :cond_1cb

    .line 221
    if-ne v8, v6, :cond_46

    .line 222
    invoke-static {v5, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 223
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_44
    .catchall {:try_start_37 .. :try_end_44} :catchall_1e9

    monitor-exit v1

    return v0

    .line 225
    :cond_46
    const/4 v7, 0x4

    const/4 v10, 0x3

    const-wide/16 v11, 0x0

    const/4 v13, 0x2

    if-ne v9, v6, :cond_119

    .line 226
    add-int/lit8 v6, v2, -0x1

    add-int/lit8 v6, v6, 0x8

    :try_start_51
    rem-int/lit8 v6, v6, 0x8

    .line 227
    sget-object v8, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v16, v8, v2

    sget-object v8, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v18, v8, v6

    sub-long v8, v16, v18

    .line 228
    sget-object v16, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v17, v16, v2

    sub-long v14, p0, v17

    .line 229
    sget v5, Lwq/facemask/MaskPose;->count:I

    if-lt v5, v13, :cond_110

    const-wide/16 v20, 0x10

    cmp-long v5, v8, v20

    if-ltz v5, :cond_110

    const-wide/16 v20, 0xb4

    cmp-long v5, v8, v20

    if-gez v5, :cond_110

    cmp-long v5, v14, v11

    if-lez v5, :cond_110

    .line 233
    sget-wide v11, Lwq/facemask/MaskPose;->maxPredictMs:J

    invoke-static {v14, v15, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    long-to-float v5, v11

    long-to-float v8, v8

    div-float/2addr v5, v8

    .line 234
    sget v8, Lwq/facemask/MaskPose;->maxPredictFactor:F

    cmpl-float v8, v5, v8

    if-lez v8, :cond_88

    .line 235
    sget v5, Lwq/facemask/MaskPose;->maxPredictFactor:F

    .line 237
    :cond_88
    sget-object v8, Lwq/facemask/MaskPose;->CX:[F

    aget v8, v8, v2

    sget-object v9, Lwq/facemask/MaskPose;->CX:[F

    aget v9, v9, v2

    sget-object v11, Lwq/facemask/MaskPose;->CX:[F

    aget v11, v11, v6

    sub-float/2addr v9, v11

    mul-float/2addr v9, v5

    add-float/2addr v8, v9

    aput v8, v0, v3

    .line 238
    sget-object v3, Lwq/facemask/MaskPose;->CY:[F

    aget v3, v3, v2

    sget-object v8, Lwq/facemask/MaskPose;->CY:[F

    aget v8, v8, v2

    sget-object v9, Lwq/facemask/MaskPose;->CY:[F

    aget v9, v9, v6

    sub-float/2addr v8, v9

    mul-float/2addr v8, v5

    add-float/2addr v3, v8

    aput v3, v0, v4

    .line 239
    sget-object v3, Lwq/facemask/MaskPose;->HW:[F

    aget v3, v3, v2

    sget-object v4, Lwq/facemask/MaskPose;->HW:[F

    aget v4, v4, v2

    sget-object v8, Lwq/facemask/MaskPose;->HW:[F

    aget v8, v8, v6

    sub-float/2addr v4, v8

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    aput v3, v0, v13

    .line 240
    sget-object v3, Lwq/facemask/MaskPose;->ROLL:[F

    aget v3, v3, v2

    sget-object v4, Lwq/facemask/MaskPose;->ROLL:[F

    aget v4, v4, v2

    sget-object v8, Lwq/facemask/MaskPose;->ROLL:[F

    aget v8, v8, v6

    sub-float/2addr v4, v8

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    aput v3, v0, v10

    .line 241
    sget-object v3, Lwq/facemask/MaskPose;->YAW:[F

    aget v3, v3, v2

    sget-object v4, Lwq/facemask/MaskPose;->YAW:[F

    aget v4, v4, v2

    sget-object v8, Lwq/facemask/MaskPose;->YAW:[F

    aget v8, v8, v6

    sub-float/2addr v4, v8

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    aput v3, v0, v7

    .line 242
    sget-object v3, Lwq/facemask/MaskPose;->PITCH:[F

    aget v3, v3, v2

    sget-object v4, Lwq/facemask/MaskPose;->PITCH:[F

    aget v4, v4, v2

    sget-object v7, Lwq/facemask/MaskPose;->PITCH:[F

    aget v7, v7, v6

    sub-float/2addr v4, v7

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    const/4 v4, 0x5

    aput v3, v0, v4

    .line 243
    sget-object v3, Lwq/facemask/MaskPose;->FADE:[F

    aget v3, v3, v2

    sget-object v4, Lwq/facemask/MaskPose;->FADE:[F

    aget v2, v4, v2

    sget-object v4, Lwq/facemask/MaskPose;->FADE:[F

    aget v4, v4, v6

    sub-float/2addr v2, v4

    mul-float/2addr v2, v5

    add-float/2addr v3, v2

    const/4 v2, 0x6

    aput v3, v0, v2

    .line 244
    aget v3, v0, v2

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_10a

    .line 245
    aput v4, v0, v2

    .line 247
    :cond_10a
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_10e
    .catchall {:try_start_51 .. :try_end_10e} :catchall_1e9

    monitor-exit v1

    return v0

    .line 249
    :cond_110
    :try_start_110
    invoke-static {v2, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 250
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_117
    .catchall {:try_start_110 .. :try_end_117} :catchall_1e9

    monitor-exit v1

    return v0

    .line 252
    :cond_119
    if-ne v8, v9, :cond_124

    .line 253
    :try_start_11b
    invoke-static {v8, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 254
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_122
    .catchall {:try_start_11b .. :try_end_122} :catchall_1e9

    monitor-exit v1

    return v0

    .line 257
    :cond_124
    :try_start_124
    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v5, v2, v9

    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v14, v2, v8

    sub-long/2addr v5, v14

    .line 258
    cmp-long v2, v5, v11

    if-lez v2, :cond_13b

    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v11, v2, v8

    sub-long v11, p0, v11

    long-to-float v2, v11

    long-to-float v5, v5

    div-float/2addr v2, v5

    goto :goto_13c

    :cond_13b
    const/4 v2, 0x0

    .line 259
    :goto_13c
    const/4 v5, 0x0

    cmpg-float v6, v2, v5

    if-gez v6, :cond_144

    .line 260
    nop

    .line 261
    move v15, v5

    goto :goto_14c

    :cond_144
    const/high16 v15, 0x3f800000    # 1.0f

    cmpl-float v5, v2, v15

    if-lez v5, :cond_14b

    .line 262
    goto :goto_14c

    .line 261
    :cond_14b
    move v15, v2

    .line 264
    :goto_14c
    sget-object v2, Lwq/facemask/MaskPose;->CX:[F

    aget v2, v2, v8

    sget-object v5, Lwq/facemask/MaskPose;->CX:[F

    aget v5, v5, v9

    sget-object v6, Lwq/facemask/MaskPose;->CX:[F

    aget v6, v6, v8

    sub-float/2addr v5, v6

    mul-float/2addr v5, v15

    add-float/2addr v2, v5

    aput v2, v0, v3

    .line 265
    sget-object v2, Lwq/facemask/MaskPose;->CY:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->CY:[F

    aget v3, v3, v9

    sget-object v5, Lwq/facemask/MaskPose;->CY:[F

    aget v5, v5, v8

    sub-float/2addr v3, v5

    mul-float/2addr v3, v15

    add-float/2addr v2, v3

    aput v2, v0, v4

    .line 266
    sget-object v2, Lwq/facemask/MaskPose;->HW:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->HW:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->HW:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float/2addr v3, v15

    add-float/2addr v2, v3

    aput v2, v0, v13

    .line 267
    sget-object v2, Lwq/facemask/MaskPose;->ROLL:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->ROLL:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->ROLL:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float/2addr v3, v15

    add-float/2addr v2, v3

    aput v2, v0, v10

    .line 268
    sget-object v2, Lwq/facemask/MaskPose;->YAW:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->YAW:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->YAW:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float/2addr v3, v15

    add-float/2addr v2, v3

    aput v2, v0, v7

    .line 269
    sget-object v2, Lwq/facemask/MaskPose;->PITCH:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->PITCH:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->PITCH:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float/2addr v3, v15

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aput v2, v0, v3

    .line 270
    sget-object v2, Lwq/facemask/MaskPose;->FADE:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->FADE:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->FADE:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float/2addr v3, v15

    add-float/2addr v2, v3

    const/4 v3, 0x6

    aput v2, v0, v3

    .line 271
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_1c9
    .catchall {:try_start_124 .. :try_end_1c9} :catchall_1e9

    monitor-exit v1

    return v0

    .line 212
    :cond_1cb
    add-int v10, v5, v7

    :try_start_1cd
    rem-int/lit8 v10, v10, 0x8

    .line 213
    sget-object v11, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v12, v11, v10

    cmp-long v11, v12, p0

    if-gtz v11, :cond_1d8

    .line 214
    move v8, v10

    .line 216
    :cond_1d8
    sget-object v11, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v12, v11, v10
    :try_end_1dc
    .catchall {:try_start_1cd .. :try_end_1dc} :catchall_1e9

    cmp-long v11, v12, p0

    if-ltz v11, :cond_1e3

    if-ne v9, v6, :cond_1e3

    .line 217
    move v9, v10

    .line 211
    :cond_1e3
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_37

    .line 199
    :cond_1e7
    :goto_1e7
    monitor-exit v1

    return v3

    .line 197
    :catchall_1e9
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized sourceSize()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 119
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->source:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 119
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized useEncoder(ILjava/lang/String;)V
    .registers 4

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 84
    const/4 v1, 0x1

    :try_start_4
    sput-boolean v1, Lwq/facemask/MaskPose;->encoderMode:Z

    .line 85
    if-lez p0, :cond_9

    goto :goto_b

    :cond_9
    const/16 p0, 0xe0

    :goto_b
    sput p0, Lwq/facemask/MaskPose;->source:I

    .line 86
    if-eqz p1, :cond_10

    goto :goto_12

    :cond_10
    const-string p1, ""

    :goto_12
    sput-object p1, Lwq/facemask/MaskPose;->config:Ljava/lang/String;

    .line 87
    const-wide/16 p0, 0x64

    sput-wide p0, Lwq/facemask/MaskPose;->maxPredictMs:J

    .line 88
    const/high16 p0, 0x40000000    # 2.0f

    sput p0, Lwq/facemask/MaskPose;->maxPredictFactor:F

    .line 89
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sput-wide p0, Lwq/facemask/MaskPose;->originMs:J

    .line 90
    const/4 p0, 0x0

    sput p0, Lwq/facemask/MaskPose;->count:I

    .line 91
    sput p0, Lwq/facemask/MaskPose;->head:I

    .line 92
    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 93
    sget p0, Lwq/facemask/MaskPose;->version:I

    add-int/2addr p0, v1

    sput p0, Lwq/facemask/MaskPose;->version:I
    :try_end_2e
    .catchall {:try_start_4 .. :try_end_2e} :catchall_30

    .line 94
    monitor-exit v0

    return-void

    .line 83
    :catchall_30
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized version()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 123
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->version:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 123
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method
