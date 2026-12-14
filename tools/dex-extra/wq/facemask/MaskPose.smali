.class public final Lwq/facemask/MaskPose;
.super Ljava/lang/Object;
.source "MaskPose.java"


# static fields
.field private static final CAP:I = 0x8

.field private static final CX:[F

.field private static final CY:[F

.field private static final FADE:[F

.field private static final HOLD_MS:J = 0x12cL

.field private static final HW:[F

.field private static final PITCH:[F

.field private static final PREVIEW_PREDICT_FACTOR:F = 4.0f

.field private static final PREVIEW_PREDICT_MS:J = 0xb4L

.field private static final ROLL:[F

.field private static final TIME:[J

.field private static final YAW:[F

.field private static count:I

.field private static drawablePublished:I

.field private static head:I

.field private static originMs:J

.field private static published:I

.field private static source:I

.field private static volatile version:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 30
    const/16 v0, 0x8

    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->CX:[F

    .line 31
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->CY:[F

    .line 32
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->HW:[F

    .line 33
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->ROLL:[F

    .line 34
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->YAW:[F

    .line 35
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->PITCH:[F

    .line 36
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->FADE:[F

    .line 37
    new-array v0, v0, [J

    sput-object v0, Lwq/facemask/MaskPose;->TIME:[J

    .line 41
    const/16 v0, 0xc0

    sput v0, Lwq/facemask/MaskPose;->source:I

    .line 42
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/MaskPose;->originMs:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    return-void
.end method

.method public static declared-synchronized animationTime()F
    .registers 5

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 80
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sget-wide v3, Lwq/facemask/MaskPose;->originMs:J
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_12

    sub-long/2addr v1, v3

    long-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    monitor-exit v0

    return v1

    .line 80
    :goto_10
    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_12

    throw v1

    :catchall_12
    move-exception v1

    goto :goto_10
.end method

.method public static declared-synchronized clear()V
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 85
    const/4 v1, 0x0

    :try_start_4
    sput v1, Lwq/facemask/MaskPose;->count:I

    .line 86
    sput v1, Lwq/facemask/MaskPose;->head:I

    .line 87
    sget v1, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lwq/facemask/MaskPose;->version:I
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_12

    .line 88
    monitor-exit v0

    return-void

    .line 84
    :goto_10
    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_12

    throw v1

    :catchall_12
    move-exception v1

    goto :goto_10
.end method

.method public static declared-synchronized configure(ILjava/lang/String;)V
    .registers 4

    const-class p1, Lwq/facemask/MaskPose;

    monitor-enter p1

    .line 52
    if-gtz p0, :cond_7

    const/16 p0, 0xc0

    :cond_7
    :try_start_7
    sput p0, Lwq/facemask/MaskPose;->source:I

    .line 53
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/MaskPose;->originMs:J

    .line 54
    const/4 p0, 0x0

    sput p0, Lwq/facemask/MaskPose;->count:I

    .line 55
    sput p0, Lwq/facemask/MaskPose;->head:I

    .line 56
    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 57
    sput p0, Lwq/facemask/MaskPose;->published:I

    .line 58
    sput p0, Lwq/facemask/MaskPose;->version:I
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_1e

    .line 59
    monitor-exit p1

    return-void

    .line 51
    :goto_1c
    :try_start_1c
    monitor-exit p1
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1e

    throw p0

    :catchall_1e
    move-exception p0

    goto :goto_1c
.end method

.method private static copy(I[F)V
    .registers 4

    .line 196
    sget-object v0, Lwq/facemask/MaskPose;->CX:[F

    aget v0, v0, p0

    const/4 v1, 0x0

    aput v0, p1, v1

    .line 197
    sget-object v0, Lwq/facemask/MaskPose;->CY:[F

    aget v0, v0, p0

    const/4 v1, 0x1

    aput v0, p1, v1

    .line 198
    sget-object v0, Lwq/facemask/MaskPose;->HW:[F

    aget v0, v0, p0

    const/4 v1, 0x2

    aput v0, p1, v1

    .line 199
    sget-object v0, Lwq/facemask/MaskPose;->ROLL:[F

    aget v0, v0, p0

    const/4 v1, 0x3

    aput v0, p1, v1

    .line 200
    sget-object v0, Lwq/facemask/MaskPose;->YAW:[F

    aget v0, v0, p0

    const/4 v1, 0x4

    aput v0, p1, v1

    .line 201
    sget-object v0, Lwq/facemask/MaskPose;->PITCH:[F

    aget v0, v0, p0

    const/4 v1, 0x5

    aput v0, p1, v1

    .line 202
    sget-object v0, Lwq/facemask/MaskPose;->FADE:[F

    aget p0, v0, p0

    const/4 v0, 0x6

    aput p0, p1, v0

    .line 203
    return-void
.end method

.method private static drawable([F)Z
    .registers 3

    .line 206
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

    goto :goto_16

    :cond_15
    const/4 p0, 0x0

    :goto_16
    return p0
.end method

.method public static declared-synchronized drawablePublished()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 71
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->drawablePublished:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_9

    monitor-exit v0

    return v1

    .line 71
    :goto_7
    :try_start_7
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_9

    throw v1

    :catchall_9
    move-exception v1

    goto :goto_7
.end method

.method public static declared-synchronized publish(FFFFFFFJ)V
    .registers 12

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 94
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->head:I

    .line 95
    sget-object v2, Lwq/facemask/MaskPose;->CX:[F

    aput p0, v2, v1

    .line 96
    sget-object p0, Lwq/facemask/MaskPose;->CY:[F

    aput p1, p0, v1

    .line 97
    sget-object p0, Lwq/facemask/MaskPose;->HW:[F

    aput p2, p0, v1

    .line 98
    sget-object p0, Lwq/facemask/MaskPose;->ROLL:[F

    aput p3, p0, v1

    .line 99
    sget-object p0, Lwq/facemask/MaskPose;->YAW:[F

    aput p4, p0, v1

    .line 100
    sget-object p0, Lwq/facemask/MaskPose;->PITCH:[F

    aput p5, p0, v1

    .line 101
    sget-object p0, Lwq/facemask/MaskPose;->FADE:[F

    aput p6, p0, v1

    .line 102
    sget-object p0, Lwq/facemask/MaskPose;->TIME:[J

    aput-wide p7, p0, v1

    .line 103
    sget p0, Lwq/facemask/MaskPose;->head:I

    add-int/lit8 p0, p0, 0x1

    const/16 p1, 0x8

    rem-int/2addr p0, p1

    sput p0, Lwq/facemask/MaskPose;->head:I

    .line 104
    sget p0, Lwq/facemask/MaskPose;->count:I

    if-ge p0, p1, :cond_38

    .line 105
    sget p0, Lwq/facemask/MaskPose;->count:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->count:I

    .line 107
    :cond_38
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float p0, p2, p0

    if-lez p0, :cond_4b

    const p0, 0x3a83126f    # 0.001f

    cmpl-float p0, p6, p0

    if-lez p0, :cond_4b

    .line 108
    sget p0, Lwq/facemask/MaskPose;->drawablePublished:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 110
    :cond_4b
    sget p0, Lwq/facemask/MaskPose;->published:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->published:I

    .line 111
    sget p0, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->version:I
    :try_end_57
    .catchall {:try_start_3 .. :try_end_57} :catchall_5b

    .line 112
    monitor-exit v0

    return-void

    .line 93
    :goto_59
    :try_start_59
    monitor-exit v0
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_5b

    throw p0

    :catchall_5b
    move-exception p0

    goto :goto_59
.end method

.method public static declared-synchronized published()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 76
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->published:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_9

    monitor-exit v0

    return v1

    .line 76
    :goto_7
    :try_start_7
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_9

    throw v1

    :catchall_9
    move-exception v1

    goto :goto_7
.end method

.method public static declared-synchronized sample(J[F)I
    .registers 25

    move-object/from16 v0, p2

    const-class v1, Lwq/facemask/MaskPose;

    monitor-enter v1

    .line 119
    :try_start_5
    sget v2, Lwq/facemask/MaskPose;->count:I

    const/4 v3, 0x0

    if-eqz v2, :cond_1fd

    if-eqz v0, :cond_1fd

    array-length v2, v0

    const/4 v4, 0x7

    if-ge v2, v4, :cond_14

    const/16 v16, 0x0

    goto/16 :goto_1ff

    .line 122
    :cond_14
    sget v2, Lwq/facemask/MaskPose;->head:I

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x8

    rem-int/lit8 v2, v2, 0x8

    .line 123
    sget v5, Lwq/facemask/MaskPose;->head:I

    sget v6, Lwq/facemask/MaskPose;->count:I

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x8

    rem-int/lit8 v5, v5, 0x8

    .line 124
    sget-object v6, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v7, v6, v2
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_203

    sub-long v7, p0, v7

    const-wide/16 v9, 0x12c

    cmp-long v6, v7, v9

    if-lez v6, :cond_33

    .line 127
    monitor-exit v1

    return v3

    .line 130
    :cond_33
    nop

    .line 131
    nop

    .line 132
    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v9, -0x1

    :goto_39
    :try_start_39
    sget v10, Lwq/facemask/MaskPose;->count:I

    if-ge v7, v10, :cond_58

    .line 133
    add-int v10, v5, v7

    rem-int/lit8 v10, v10, 0x8

    .line 134
    sget-object v11, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v12, v11, v10

    cmp-long v11, v12, p0

    if-gtz v11, :cond_4a

    .line 135
    move v8, v10

    .line 137
    :cond_4a
    sget-object v11, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v12, v11, v10

    cmp-long v11, v12, p0

    if-ltz v11, :cond_55

    if-ne v9, v6, :cond_55

    .line 138
    move v9, v10

    .line 132
    :cond_55
    add-int/lit8 v7, v7, 0x1

    goto :goto_39

    .line 142
    :cond_58
    if-ne v8, v6, :cond_63

    .line 143
    invoke-static {v5, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 144
    invoke-static {v0}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_61
    .catchall {:try_start_39 .. :try_end_61} :catchall_203

    monitor-exit v1

    return v0

    .line 146
    :cond_63
    const/4 v7, 0x4

    const/4 v13, 0x2

    const/4 v14, 0x6

    const/4 v15, 0x0

    if-ne v9, v6, :cond_140

    .line 147
    add-int/lit8 v6, v2, -0x1

    add-int/lit8 v6, v6, 0x8

    :try_start_6d
    rem-int/lit8 v6, v6, 0x8

    .line 148
    sget-object v8, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v16, v8, v2

    sget-object v8, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v18, v8, v6

    sub-long v8, v16, v18

    .line 149
    sget-object v16, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v17, v16, v2

    const/16 v16, 0x0

    const/16 v19, 0x1

    sub-long v3, p0, v17

    .line 150
    const/16 v17, 0x5

    sget v5, Lwq/facemask/MaskPose;->count:I

    if-lt v5, v13, :cond_137

    const-wide/16 v20, 0x10

    cmp-long v5, v8, v20

    if-ltz v5, :cond_137

    const/4 v5, 0x3

    const-wide/16 v20, 0x0

    const-wide/16 v10, 0xb4

    cmp-long v12, v8, v10

    if-gez v12, :cond_137

    cmp-long v12, v3, v20

    if-lez v12, :cond_137

    .line 154
    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-float v3, v3

    long-to-float v4, v8

    div-float/2addr v3, v4

    .line 155
    const/high16 v4, 0x40800000    # 4.0f

    cmpl-float v8, v3, v4

    if-lez v8, :cond_ab

    .line 156
    const/high16 v3, 0x40800000    # 4.0f

    .line 158
    :cond_ab
    sget-object v4, Lwq/facemask/MaskPose;->CX:[F

    aget v4, v4, v2

    sget-object v8, Lwq/facemask/MaskPose;->CX:[F

    aget v8, v8, v2

    sget-object v9, Lwq/facemask/MaskPose;->CX:[F

    aget v9, v9, v6

    sub-float/2addr v8, v9

    mul-float v8, v8, v3

    add-float/2addr v4, v8

    aput v4, v0, v16

    .line 159
    sget-object v4, Lwq/facemask/MaskPose;->CY:[F

    aget v4, v4, v2

    sget-object v8, Lwq/facemask/MaskPose;->CY:[F

    aget v8, v8, v2

    sget-object v9, Lwq/facemask/MaskPose;->CY:[F

    aget v9, v9, v6

    sub-float/2addr v8, v9

    mul-float v8, v8, v3

    add-float/2addr v4, v8

    aput v4, v0, v19

    .line 160
    sget-object v4, Lwq/facemask/MaskPose;->HW:[F

    aget v4, v4, v2

    sget-object v8, Lwq/facemask/MaskPose;->HW:[F

    aget v8, v8, v2

    sget-object v9, Lwq/facemask/MaskPose;->HW:[F

    aget v9, v9, v6

    sub-float/2addr v8, v9

    mul-float v8, v8, v3

    add-float/2addr v4, v8

    aput v4, v0, v13

    .line 161
    sget-object v4, Lwq/facemask/MaskPose;->ROLL:[F

    aget v4, v4, v2

    sget-object v8, Lwq/facemask/MaskPose;->ROLL:[F

    aget v8, v8, v2

    sget-object v9, Lwq/facemask/MaskPose;->ROLL:[F

    aget v9, v9, v6

    sub-float/2addr v8, v9

    mul-float v8, v8, v3

    add-float/2addr v4, v8

    aput v4, v0, v5

    .line 162
    sget-object v4, Lwq/facemask/MaskPose;->YAW:[F

    aget v4, v4, v2

    sget-object v5, Lwq/facemask/MaskPose;->YAW:[F

    aget v5, v5, v2

    sget-object v8, Lwq/facemask/MaskPose;->YAW:[F

    aget v8, v8, v6

    sub-float/2addr v5, v8

    mul-float v5, v5, v3

    add-float/2addr v4, v5

    aput v4, v0, v7

    .line 163
    sget-object v4, Lwq/facemask/MaskPose;->PITCH:[F

    aget v4, v4, v2

    sget-object v5, Lwq/facemask/MaskPose;->PITCH:[F

    aget v5, v5, v2

    sget-object v7, Lwq/facemask/MaskPose;->PITCH:[F

    aget v7, v7, v6

    sub-float/2addr v5, v7

    mul-float v5, v5, v3

    add-float/2addr v4, v5

    aput v4, v0, v17

    .line 164
    sget-object v4, Lwq/facemask/MaskPose;->FADE:[F

    aget v4, v4, v2

    sget-object v5, Lwq/facemask/MaskPose;->FADE:[F

    aget v2, v5, v2

    sget-object v5, Lwq/facemask/MaskPose;->FADE:[F

    aget v5, v5, v6

    sub-float/2addr v2, v5

    mul-float v2, v2, v3

    add-float/2addr v4, v2

    aput v4, v0, v14

    .line 165
    aget v2, v0, v14

    cmpg-float v2, v2, v15

    if-gez v2, :cond_131

    .line 166
    aput v15, v0, v14

    .line 168
    :cond_131
    invoke-static {v0}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_135
    .catchall {:try_start_6d .. :try_end_135} :catchall_203

    monitor-exit v1

    return v0

    .line 170
    :cond_137
    :try_start_137
    invoke-static {v2, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 171
    invoke-static {v0}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_13e
    .catchall {:try_start_137 .. :try_end_13e} :catchall_203

    monitor-exit v1

    return v0

    .line 173
    :cond_140
    const/4 v5, 0x3

    const/16 v16, 0x0

    const/16 v17, 0x5

    const/16 v19, 0x1

    const-wide/16 v20, 0x0

    if-ne v8, v9, :cond_154

    .line 174
    :try_start_14b
    invoke-static {v8, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 175
    invoke-static {v0}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_152
    .catchall {:try_start_14b .. :try_end_152} :catchall_203

    monitor-exit v1

    return v0

    .line 178
    :cond_154
    :try_start_154
    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v3, v2, v9

    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v10, v2, v8

    sub-long/2addr v3, v10

    .line 179
    cmp-long v2, v3, v20

    if-lez v2, :cond_16b

    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v10, v2, v8

    sub-long v10, p0, v10

    long-to-float v2, v10

    long-to-float v3, v3

    div-float/2addr v2, v3

    goto :goto_16c

    :cond_16b
    const/4 v2, 0x0

    .line 180
    :goto_16c
    cmpg-float v3, v2, v15

    if-gez v3, :cond_171

    .line 181
    goto :goto_179

    .line 182
    :cond_171
    const/high16 v15, 0x3f800000    # 1.0f

    cmpl-float v3, v2, v15

    if-lez v3, :cond_178

    .line 183
    goto :goto_179

    .line 182
    :cond_178
    move v15, v2

    .line 185
    :goto_179
    sget-object v2, Lwq/facemask/MaskPose;->CX:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->CX:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->CX:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v15

    add-float/2addr v2, v3

    aput v2, v0, v16

    .line 186
    sget-object v2, Lwq/facemask/MaskPose;->CY:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->CY:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->CY:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v15

    add-float/2addr v2, v3

    aput v2, v0, v19

    .line 187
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

    .line 188
    sget-object v2, Lwq/facemask/MaskPose;->ROLL:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->ROLL:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->ROLL:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v15

    add-float/2addr v2, v3

    aput v2, v0, v5

    .line 189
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

    .line 190
    sget-object v2, Lwq/facemask/MaskPose;->PITCH:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->PITCH:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->PITCH:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v15

    add-float/2addr v2, v3

    aput v2, v0, v17

    .line 191
    sget-object v2, Lwq/facemask/MaskPose;->FADE:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->FADE:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->FADE:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v15

    add-float/2addr v2, v3

    aput v2, v0, v14

    .line 192
    invoke-static {v0}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_1fb
    .catchall {:try_start_154 .. :try_end_1fb} :catchall_203

    monitor-exit v1

    return v0

    .line 119
    :cond_1fd
    const/16 v16, 0x0

    .line 120
    :goto_1ff
    monitor-exit v1

    return v16

    .line 118
    :goto_201
    :try_start_201
    monitor-exit v1
    :try_end_202
    .catchall {:try_start_201 .. :try_end_202} :catchall_203

    throw v0

    :catchall_203
    move-exception v0

    goto :goto_201
.end method

.method public static declared-synchronized sourceSize()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 62
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->source:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_9

    monitor-exit v0

    return v1

    .line 62
    :goto_7
    :try_start_7
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_9

    throw v1

    :catchall_9
    move-exception v1

    goto :goto_7
.end method

.method public static declared-synchronized version()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 66
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->version:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_9

    monitor-exit v0

    return v1

    .line 66
    :goto_7
    :try_start_7
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_9

    throw v1

    :catchall_9
    move-exception v1

    goto :goto_7
.end method
