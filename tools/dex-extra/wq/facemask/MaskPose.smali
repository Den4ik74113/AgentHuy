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

    .line 31
    const-wide/16 v0, 0xb4

    sput-wide v0, Lwq/facemask/MaskPose;->maxPredictMs:J

    .line 32
    const/high16 v0, 0x40800000    # 4.0f

    sput v0, Lwq/facemask/MaskPose;->maxPredictFactor:F

    .line 33
    const/16 v0, 0x8

    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->CX:[F

    .line 34
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->CY:[F

    .line 35
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->HW:[F

    .line 36
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->ROLL:[F

    .line 37
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->YAW:[F

    .line 38
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->PITCH:[F

    .line 39
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->FADE:[F

    .line 40
    new-array v0, v0, [J

    sput-object v0, Lwq/facemask/MaskPose;->TIME:[J

    .line 44
    const/16 v0, 0xc0

    sput v0, Lwq/facemask/MaskPose;->source:I

    .line 45
    sput v0, Lwq/facemask/MaskPose;->previewSource:I

    .line 46
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/MaskPose;->originMs:J

    .line 47
    const-string v0, ""

    sput-object v0, Lwq/facemask/MaskPose;->config:Ljava/lang/String;

    .line 54
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    return-void
.end method

.method public static declared-synchronized animationTime()F
    .registers 5

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 126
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

    .line 126
    :catchall_10
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized clear()V
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 131
    :try_start_3
    sget-boolean v1, Lwq/facemask/MaskPose;->encoderMode:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_e

    if-eqz v1, :cond_9

    .line 132
    monitor-exit v0

    return-void

    .line 134
    :cond_9
    :try_start_9
    invoke-static {}, Lwq/facemask/MaskPose;->clearLocked()V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_e

    .line 135
    monitor-exit v0

    return-void

    .line 130
    :catchall_e
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized clearEncoder()V
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 139
    :try_start_3
    invoke-static {}, Lwq/facemask/MaskPose;->clearLocked()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 140
    monitor-exit v0

    return-void

    .line 138
    :catchall_8
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static clearLocked()V
    .registers 1

    .line 143
    const/4 v0, 0x0

    sput v0, Lwq/facemask/MaskPose;->count:I

    .line 144
    sput v0, Lwq/facemask/MaskPose;->head:I

    .line 145
    sget v0, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lwq/facemask/MaskPose;->version:I

    .line 146
    return-void
.end method

.method public static declared-synchronized config()Ljava/lang/String;
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 109
    :try_start_3
    sget-object v1, Lwq/facemask/MaskPose;->config:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return-object v1

    .line 109
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized configure(ILjava/lang/String;)V
    .registers 3

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 60
    if-lez p0, :cond_6

    goto :goto_8

    :cond_6
    const/16 p0, 0xc0

    :goto_8
    :try_start_8
    sput p0, Lwq/facemask/MaskPose;->previewSource:I

    .line 61
    sget-boolean p0, Lwq/facemask/MaskPose;->encoderMode:Z

    if-eqz p0, :cond_17

    .line 64
    if-eqz p1, :cond_11

    goto :goto_13

    :cond_11
    const-string p1, ""

    :goto_13
    sput-object p1, Lwq/facemask/MaskPose;->config:Ljava/lang/String;
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_33

    .line 65
    monitor-exit v0

    return-void

    .line 67
    :cond_17
    :try_start_17
    sget p0, Lwq/facemask/MaskPose;->previewSource:I

    sput p0, Lwq/facemask/MaskPose;->source:I

    .line 68
    if-eqz p1, :cond_1e

    goto :goto_20

    :cond_1e
    const-string p1, ""

    :goto_20
    sput-object p1, Lwq/facemask/MaskPose;->config:Ljava/lang/String;

    .line 69
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sput-wide p0, Lwq/facemask/MaskPose;->originMs:J

    .line 70
    const/4 p0, 0x0

    sput p0, Lwq/facemask/MaskPose;->count:I

    .line 71
    sput p0, Lwq/facemask/MaskPose;->head:I

    .line 72
    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 73
    sput p0, Lwq/facemask/MaskPose;->version:I
    :try_end_31
    .catchall {:try_start_17 .. :try_end_31} :catchall_33

    .line 74
    monitor-exit v0

    return-void

    .line 59
    :catchall_33
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static copy(I[F)V
    .registers 4

    .line 264
    sget-object v0, Lwq/facemask/MaskPose;->CX:[F

    aget v0, v0, p0

    const/4 v1, 0x0

    aput v0, p1, v1

    .line 265
    sget-object v0, Lwq/facemask/MaskPose;->CY:[F

    aget v0, v0, p0

    const/4 v1, 0x1

    aput v0, p1, v1

    .line 266
    sget-object v0, Lwq/facemask/MaskPose;->HW:[F

    aget v0, v0, p0

    const/4 v1, 0x2

    aput v0, p1, v1

    .line 267
    sget-object v0, Lwq/facemask/MaskPose;->ROLL:[F

    aget v0, v0, p0

    const/4 v1, 0x3

    aput v0, p1, v1

    .line 268
    sget-object v0, Lwq/facemask/MaskPose;->YAW:[F

    aget v0, v0, p0

    const/4 v1, 0x4

    aput v0, p1, v1

    .line 269
    sget-object v0, Lwq/facemask/MaskPose;->PITCH:[F

    aget v0, v0, p0

    const/4 v1, 0x5

    aput v0, p1, v1

    .line 270
    sget-object v0, Lwq/facemask/MaskPose;->FADE:[F

    aget p0, v0, p0

    const/4 v0, 0x6

    aput p0, p1, v0

    .line 271
    return-void
.end method

.method private static drawable([F)Z
    .registers 3

    .line 274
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

    .line 122
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->drawablePublished:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 122
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized encoderMode()Z
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 105
    :try_start_3
    sget-boolean v1, Lwq/facemask/MaskPose;->encoderMode:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 105
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized publish(FFFFFFFJ)V
    .registers 11

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 152
    :try_start_3
    sget-boolean v1, Lwq/facemask/MaskPose;->encoderMode:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_e

    if-eqz v1, :cond_9

    .line 153
    monitor-exit v0

    return-void

    .line 155
    :cond_9
    :try_start_9
    invoke-static/range {p0 .. p8}, Lwq/facemask/MaskPose;->publishLocked(FFFFFFFJ)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_e

    .line 156
    monitor-exit v0

    return-void

    .line 151
    :catchall_e
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized publishEncoder(FFFFFFFJ)V
    .registers 10

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 162
    :try_start_3
    invoke-static/range {p0 .. p8}, Lwq/facemask/MaskPose;->publishLocked(FFFFFFFJ)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 163
    monitor-exit v0

    return-void

    .line 161
    :catchall_8
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static publishLocked(FFFFFFFJ)V
    .registers 11

    .line 168
    sget v0, Lwq/facemask/MaskPose;->head:I

    .line 169
    sget-object v1, Lwq/facemask/MaskPose;->CX:[F

    aput p0, v1, v0

    .line 170
    sget-object p0, Lwq/facemask/MaskPose;->CY:[F

    aput p1, p0, v0

    .line 171
    sget-object p0, Lwq/facemask/MaskPose;->HW:[F

    aput p2, p0, v0

    .line 172
    sget-object p0, Lwq/facemask/MaskPose;->ROLL:[F

    aput p3, p0, v0

    .line 173
    sget-object p0, Lwq/facemask/MaskPose;->YAW:[F

    aput p4, p0, v0

    .line 174
    sget-object p0, Lwq/facemask/MaskPose;->PITCH:[F

    aput p5, p0, v0

    .line 175
    sget-object p0, Lwq/facemask/MaskPose;->FADE:[F

    aput p6, p0, v0

    .line 176
    sget-object p0, Lwq/facemask/MaskPose;->TIME:[J

    aput-wide p7, p0, v0

    .line 177
    sget p0, Lwq/facemask/MaskPose;->head:I

    add-int/lit8 p0, p0, 0x1

    const/16 p1, 0x8

    rem-int/2addr p0, p1

    sput p0, Lwq/facemask/MaskPose;->head:I

    .line 178
    sget p0, Lwq/facemask/MaskPose;->count:I

    if-ge p0, p1, :cond_35

    .line 179
    sget p0, Lwq/facemask/MaskPose;->count:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->count:I

    .line 181
    :cond_35
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float p0, p2, p0

    if-lez p0, :cond_48

    const p0, 0x3a83126f    # 0.001f

    cmpl-float p0, p6, p0

    if-lez p0, :cond_48

    .line 182
    sget p0, Lwq/facemask/MaskPose;->drawablePublished:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 184
    :cond_48
    sget p0, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->version:I

    .line 185
    return-void
.end method

.method public static declared-synchronized releaseEncoder()V
    .registers 4

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 92
    :try_start_3
    sget-boolean v1, Lwq/facemask/MaskPose;->encoderMode:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_24

    if-nez v1, :cond_9

    .line 93
    monitor-exit v0

    return-void

    .line 95
    :cond_9
    const/4 v1, 0x0

    :try_start_a
    sput-boolean v1, Lwq/facemask/MaskPose;->encoderMode:Z

    .line 96
    sget v2, Lwq/facemask/MaskPose;->previewSource:I

    sput v2, Lwq/facemask/MaskPose;->source:I

    .line 97
    const-wide/16 v2, 0xb4

    sput-wide v2, Lwq/facemask/MaskPose;->maxPredictMs:J

    .line 98
    const/high16 v2, 0x40800000    # 4.0f

    sput v2, Lwq/facemask/MaskPose;->maxPredictFactor:F

    .line 99
    sput v1, Lwq/facemask/MaskPose;->count:I

    .line 100
    sput v1, Lwq/facemask/MaskPose;->head:I

    .line 101
    sget v1, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lwq/facemask/MaskPose;->version:I
    :try_end_22
    .catchall {:try_start_a .. :try_end_22} :catchall_24

    .line 102
    monitor-exit v0

    return-void

    .line 91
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

    .line 192
    :try_start_5
    sget v2, Lwq/facemask/MaskPose;->count:I

    const/4 v3, 0x0

    if-eqz v2, :cond_1e7

    if-eqz v0, :cond_1e7

    array-length v2, v0

    const/4 v4, 0x7

    if-ge v2, v4, :cond_12

    goto/16 :goto_1e7

    .line 195
    :cond_12
    sget v2, Lwq/facemask/MaskPose;->head:I

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x8

    rem-int/lit8 v2, v2, 0x8

    .line 196
    sget v5, Lwq/facemask/MaskPose;->head:I

    sget v6, Lwq/facemask/MaskPose;->count:I

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x8

    rem-int/lit8 v5, v5, 0x8

    .line 198
    nop

    .line 199
    nop

    .line 200
    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v9, -0x1

    :goto_29
    sget v10, Lwq/facemask/MaskPose;->count:I

    if-lt v7, v10, :cond_1cb

    .line 210
    if-ne v8, v6, :cond_38

    .line 211
    invoke-static {v5, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 212
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_36
    .catchall {:try_start_5 .. :try_end_36} :catchall_1e9

    monitor-exit v1

    return v0

    .line 214
    :cond_38
    const/4 v7, 0x4

    const/4 v10, 0x3

    const-wide/16 v11, 0x0

    const/4 v13, 0x2

    if-ne v9, v6, :cond_112

    .line 215
    add-int/lit8 v6, v2, -0x1

    add-int/lit8 v6, v6, 0x8

    :try_start_43
    rem-int/lit8 v6, v6, 0x8

    .line 216
    sget-object v8, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v16, v8, v2

    sget-object v8, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v18, v8, v6

    sub-long v8, v16, v18

    .line 217
    sget-object v16, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v17, v16, v2

    sub-long v14, p0, v17

    .line 218
    sget v5, Lwq/facemask/MaskPose;->count:I

    if-lt v5, v13, :cond_109

    const-wide/16 v20, 0x10

    cmp-long v5, v8, v20

    if-ltz v5, :cond_109

    const-wide/16 v20, 0xb4

    cmp-long v5, v8, v20

    if-gez v5, :cond_109

    cmp-long v5, v14, v11

    if-lez v5, :cond_109

    .line 222
    sget-wide v11, Lwq/facemask/MaskPose;->maxPredictMs:J

    invoke-static {v14, v15, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    long-to-float v5, v11

    long-to-float v8, v8

    div-float/2addr v5, v8

    .line 223
    sget v8, Lwq/facemask/MaskPose;->maxPredictFactor:F

    cmpl-float v8, v5, v8

    if-lez v8, :cond_7a

    .line 224
    sget v5, Lwq/facemask/MaskPose;->maxPredictFactor:F

    .line 226
    :cond_7a
    sget-object v8, Lwq/facemask/MaskPose;->CX:[F

    aget v8, v8, v2

    sget-object v9, Lwq/facemask/MaskPose;->CX:[F

    aget v9, v9, v2

    sget-object v11, Lwq/facemask/MaskPose;->CX:[F

    aget v11, v11, v6

    sub-float/2addr v9, v11

    mul-float v9, v9, v5

    add-float/2addr v8, v9

    aput v8, v0, v3

    .line 227
    sget-object v3, Lwq/facemask/MaskPose;->CY:[F

    aget v3, v3, v2

    sget-object v8, Lwq/facemask/MaskPose;->CY:[F

    aget v8, v8, v2

    sget-object v9, Lwq/facemask/MaskPose;->CY:[F

    aget v9, v9, v6

    sub-float/2addr v8, v9

    mul-float v8, v8, v5

    add-float/2addr v3, v8

    aput v3, v0, v4

    .line 228
    sget-object v3, Lwq/facemask/MaskPose;->HW:[F

    aget v3, v3, v2

    sget-object v4, Lwq/facemask/MaskPose;->HW:[F

    aget v4, v4, v2

    sget-object v8, Lwq/facemask/MaskPose;->HW:[F

    aget v8, v8, v6

    sub-float/2addr v4, v8

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    aput v3, v0, v13

    .line 229
    sget-object v3, Lwq/facemask/MaskPose;->ROLL:[F

    aget v3, v3, v2

    sget-object v4, Lwq/facemask/MaskPose;->ROLL:[F

    aget v4, v4, v2

    sget-object v8, Lwq/facemask/MaskPose;->ROLL:[F

    aget v8, v8, v6

    sub-float/2addr v4, v8

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    aput v3, v0, v10

    .line 230
    sget-object v3, Lwq/facemask/MaskPose;->YAW:[F

    aget v3, v3, v2

    sget-object v4, Lwq/facemask/MaskPose;->YAW:[F

    aget v4, v4, v2

    sget-object v8, Lwq/facemask/MaskPose;->YAW:[F

    aget v8, v8, v6

    sub-float/2addr v4, v8

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    aput v3, v0, v7

    .line 231
    sget-object v3, Lwq/facemask/MaskPose;->PITCH:[F

    aget v3, v3, v2

    sget-object v4, Lwq/facemask/MaskPose;->PITCH:[F

    aget v4, v4, v2

    sget-object v7, Lwq/facemask/MaskPose;->PITCH:[F

    aget v7, v7, v6

    sub-float/2addr v4, v7

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    const/4 v4, 0x5

    aput v3, v0, v4

    .line 232
    sget-object v3, Lwq/facemask/MaskPose;->FADE:[F

    aget v3, v3, v2

    sget-object v4, Lwq/facemask/MaskPose;->FADE:[F

    aget v2, v4, v2

    sget-object v4, Lwq/facemask/MaskPose;->FADE:[F

    aget v4, v4, v6

    sub-float/2addr v2, v4

    mul-float v2, v2, v5

    add-float/2addr v3, v2

    const/4 v2, 0x6

    aput v3, v0, v2

    .line 233
    aget v3, v0, v2

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_103

    .line 234
    aput v4, v0, v2

    .line 236
    :cond_103
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_107
    .catchall {:try_start_43 .. :try_end_107} :catchall_1e9

    monitor-exit v1

    return v0

    .line 238
    :cond_109
    :try_start_109
    invoke-static {v2, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 239
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_110
    .catchall {:try_start_109 .. :try_end_110} :catchall_1e9

    monitor-exit v1

    return v0

    .line 241
    :cond_112
    if-ne v8, v9, :cond_11d

    .line 242
    :try_start_114
    invoke-static {v8, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 243
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_11b
    .catchall {:try_start_114 .. :try_end_11b} :catchall_1e9

    monitor-exit v1

    return v0

    .line 246
    :cond_11d
    :try_start_11d
    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v5, v2, v9

    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v14, v2, v8

    sub-long/2addr v5, v14

    .line 247
    cmp-long v2, v5, v11

    if-lez v2, :cond_134

    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v11, v2, v8

    sub-long v11, p0, v11

    long-to-float v2, v11

    long-to-float v5, v5

    div-float/2addr v2, v5

    goto :goto_135

    :cond_134
    const/4 v2, 0x0

    .line 248
    :goto_135
    const/4 v5, 0x0

    cmpg-float v6, v2, v5

    if-gez v6, :cond_13d

    .line 249
    nop

    .line 250
    const/4 v15, 0x0

    goto :goto_145

    :cond_13d
    const/high16 v15, 0x3f800000    # 1.0f

    cmpl-float v5, v2, v15

    if-lez v5, :cond_144

    .line 251
    goto :goto_145

    .line 250
    :cond_144
    move v15, v2

    .line 253
    :goto_145
    sget-object v2, Lwq/facemask/MaskPose;->CX:[F

    aget v2, v2, v8

    sget-object v5, Lwq/facemask/MaskPose;->CX:[F

    aget v5, v5, v9

    sget-object v6, Lwq/facemask/MaskPose;->CX:[F

    aget v6, v6, v8

    sub-float/2addr v5, v6

    mul-float v5, v5, v15

    add-float/2addr v2, v5

    aput v2, v0, v3

    .line 254
    sget-object v2, Lwq/facemask/MaskPose;->CY:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->CY:[F

    aget v3, v3, v9

    sget-object v5, Lwq/facemask/MaskPose;->CY:[F

    aget v5, v5, v8

    sub-float/2addr v3, v5

    mul-float v3, v3, v15

    add-float/2addr v2, v3

    aput v2, v0, v4

    .line 255
    sget-object v2, Lwq/facemask/MaskPose;->HW:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->HW:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->HW:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v15

    add-float/2addr v2, v3

    aput v2, v0, v13

    .line 256
    sget-object v2, Lwq/facemask/MaskPose;->ROLL:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->ROLL:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->ROLL:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v15

    add-float/2addr v2, v3

    aput v2, v0, v10

    .line 257
    sget-object v2, Lwq/facemask/MaskPose;->YAW:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->YAW:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->YAW:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v15

    add-float/2addr v2, v3

    aput v2, v0, v7

    .line 258
    sget-object v2, Lwq/facemask/MaskPose;->PITCH:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->PITCH:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->PITCH:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v15

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aput v2, v0, v3

    .line 259
    sget-object v2, Lwq/facemask/MaskPose;->FADE:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->FADE:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->FADE:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v15

    add-float/2addr v2, v3

    const/4 v3, 0x6

    aput v2, v0, v3

    .line 260
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_1c9
    .catchall {:try_start_11d .. :try_end_1c9} :catchall_1e9

    monitor-exit v1

    return v0

    .line 201
    :cond_1cb
    add-int v10, v5, v7

    :try_start_1cd
    rem-int/lit8 v10, v10, 0x8

    .line 202
    sget-object v11, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v12, v11, v10

    cmp-long v11, v12, p0

    if-gtz v11, :cond_1d8

    .line 203
    move v8, v10

    .line 205
    :cond_1d8
    sget-object v11, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v12, v11, v10
    :try_end_1dc
    .catchall {:try_start_1cd .. :try_end_1dc} :catchall_1e9

    cmp-long v11, v12, p0

    if-ltz v11, :cond_1e3

    if-ne v9, v6, :cond_1e3

    .line 206
    move v9, v10

    .line 200
    :cond_1e3
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_29

    .line 193
    :cond_1e7
    :goto_1e7
    monitor-exit v1

    return v3

    .line 191
    :catchall_1e9
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized sourceSize()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 113
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->source:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 113
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized useEncoder(ILjava/lang/String;)V
    .registers 4

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 78
    const/4 v1, 0x1

    :try_start_4
    sput-boolean v1, Lwq/facemask/MaskPose;->encoderMode:Z

    .line 79
    if-lez p0, :cond_9

    goto :goto_b

    :cond_9
    const/16 p0, 0xe0

    :goto_b
    sput p0, Lwq/facemask/MaskPose;->source:I

    .line 80
    if-eqz p1, :cond_10

    goto :goto_12

    :cond_10
    const-string p1, ""

    :goto_12
    sput-object p1, Lwq/facemask/MaskPose;->config:Ljava/lang/String;

    .line 81
    const-wide/16 p0, 0x64

    sput-wide p0, Lwq/facemask/MaskPose;->maxPredictMs:J

    .line 82
    const/high16 p0, 0x40000000    # 2.0f

    sput p0, Lwq/facemask/MaskPose;->maxPredictFactor:F

    .line 83
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sput-wide p0, Lwq/facemask/MaskPose;->originMs:J

    .line 84
    const/4 p0, 0x0

    sput p0, Lwq/facemask/MaskPose;->count:I

    .line 85
    sput p0, Lwq/facemask/MaskPose;->head:I

    .line 86
    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 87
    sget p0, Lwq/facemask/MaskPose;->version:I

    add-int/2addr p0, v1

    sput p0, Lwq/facemask/MaskPose;->version:I
    :try_end_2e
    .catchall {:try_start_4 .. :try_end_2e} :catchall_30

    .line 88
    monitor-exit v0

    return-void

    .line 77
    :catchall_30
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized version()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 117
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->version:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 117
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method
