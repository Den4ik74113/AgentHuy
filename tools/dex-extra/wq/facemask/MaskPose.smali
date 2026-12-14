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

.field private static final PREVIEW_PREDICT_FACTOR:F = 2.5f

.field private static final PREVIEW_PREDICT_MS:J = 0x96L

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

    .line 46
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
    .catchall {:try_start_3 .. :try_end_9} :catchall_10

    sub-long/2addr v1, v3

    long-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    monitor-exit v0

    return v1

    .line 80
    :catchall_10
    move-exception v1

    monitor-exit v0

    throw v1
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
    .catchall {:try_start_4 .. :try_end_e} :catchall_10

    .line 88
    monitor-exit v0

    return-void

    .line 84
    :catchall_10
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized configure(ILjava/lang/String;)V
    .registers 4

    const-class p1, Lwq/facemask/MaskPose;

    monitor-enter p1

    .line 52
    if-lez p0, :cond_6

    goto :goto_8

    :cond_6
    const/16 p0, 0xc0

    :goto_8
    :try_start_8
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
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_1d

    .line 59
    monitor-exit p1

    return-void

    .line 51
    :catchall_1d
    move-exception p0

    monitor-exit p1

    throw p0
.end method

.method private static copy(I[F)V
    .registers 4

    .line 220
    sget-object v0, Lwq/facemask/MaskPose;->CX:[F

    aget v0, v0, p0

    const/4 v1, 0x0

    aput v0, p1, v1

    .line 221
    sget-object v0, Lwq/facemask/MaskPose;->CY:[F

    aget v0, v0, p0

    const/4 v1, 0x1

    aput v0, p1, v1

    .line 222
    sget-object v0, Lwq/facemask/MaskPose;->HW:[F

    aget v0, v0, p0

    const/4 v1, 0x2

    aput v0, p1, v1

    .line 223
    sget-object v0, Lwq/facemask/MaskPose;->ROLL:[F

    aget v0, v0, p0

    const/4 v1, 0x3

    aput v0, p1, v1

    .line 224
    sget-object v0, Lwq/facemask/MaskPose;->YAW:[F

    aget v0, v0, p0

    const/4 v1, 0x4

    aput v0, p1, v1

    .line 225
    sget-object v0, Lwq/facemask/MaskPose;->PITCH:[F

    aget v0, v0, p0

    const/4 v1, 0x5

    aput v0, p1, v1

    .line 226
    sget-object v0, Lwq/facemask/MaskPose;->FADE:[F

    aget p0, v0, p0

    const/4 v0, 0x6

    aput p0, p1, v0

    .line 227
    return-void
.end method

.method private static drawable([F)Z
    .registers 3

    .line 230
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

    .line 71
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->drawablePublished:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 71
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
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
    add-int/lit8 v1, v1, 0x1

    const/16 p0, 0x8

    rem-int/2addr v1, p0

    sput v1, Lwq/facemask/MaskPose;->head:I

    .line 104
    sget p1, Lwq/facemask/MaskPose;->count:I

    if-ge p1, p0, :cond_34

    .line 105
    add-int/lit8 p1, p1, 0x1

    sput p1, Lwq/facemask/MaskPose;->count:I

    .line 107
    :cond_34
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float p0, p2, p0

    if-lez p0, :cond_47

    const p0, 0x3a83126f    # 0.001f

    cmpl-float p0, p6, p0

    if-lez p0, :cond_47

    .line 108
    sget p0, Lwq/facemask/MaskPose;->drawablePublished:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 110
    :cond_47
    sget p0, Lwq/facemask/MaskPose;->published:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->published:I

    .line 111
    sget p0, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->version:I
    :try_end_53
    .catchall {:try_start_3 .. :try_end_53} :catchall_55

    .line 112
    monitor-exit v0

    return-void

    .line 93
    :catchall_55
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized published()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 76
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->published:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 76
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized sample(J[F)I
    .registers 46

    move-object/from16 v0, p2

    const-class v1, Lwq/facemask/MaskPose;

    monitor-enter v1

    .line 119
    :try_start_5
    sget v2, Lwq/facemask/MaskPose;->count:I

    const/4 v3, 0x0

    if-eqz v2, :cond_21a

    if-eqz v0, :cond_21a

    array-length v4, v0

    const/4 v5, 0x7

    if-ge v4, v5, :cond_12

    goto/16 :goto_21a

    .line 122
    :cond_12
    sget v4, Lwq/facemask/MaskPose;->head:I

    add-int/lit8 v5, v4, -0x1

    add-int/lit8 v5, v5, 0x8

    rem-int/lit8 v5, v5, 0x8

    .line 123
    sub-int/2addr v4, v2

    add-int/lit8 v4, v4, 0x8

    rem-int/lit8 v4, v4, 0x8

    .line 124
    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v6, v2, v5
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_21d

    sub-long v6, p0, v6

    const-wide/16 v8, 0x12c

    cmp-long v2, v6, v8

    if-lez v2, :cond_2d

    .line 127
    monitor-exit v1

    return v3

    .line 130
    :cond_2d
    nop

    .line 131
    nop

    .line 132
    const/4 v2, -0x1

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v8, -0x1

    :goto_33
    :try_start_33
    sget v9, Lwq/facemask/MaskPose;->count:I

    if-lt v6, v9, :cond_201

    .line 142
    if-ne v7, v2, :cond_42

    .line 143
    invoke-static {v4, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 144
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_40
    .catchall {:try_start_33 .. :try_end_40} :catchall_21d

    monitor-exit v1

    return v0

    .line 146
    :cond_42
    const-wide/16 v10, 0x0

    const/4 v13, 0x3

    const/4 v14, 0x2

    const/16 v16, 0x1

    if-ne v8, v2, :cond_174

    .line 147
    add-int/lit8 v2, v5, -0x1

    add-int/lit8 v2, v2, 0x8

    :try_start_4e
    rem-int/lit8 v2, v2, 0x8

    .line 148
    sget-object v7, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v17, v7, v5

    aget-wide v19, v7, v2

    sub-long v3, v17, v19

    .line 149
    move-object v8, v7

    sub-long v6, p0, v17

    .line 150
    if-lt v9, v14, :cond_16b

    const-wide/16 v17, 0x10

    cmp-long v9, v3, v17

    if-ltz v9, :cond_16b

    const-wide/16 v21, 0xb4

    cmp-long v9, v3, v21

    if-gez v9, :cond_16b

    cmp-long v9, v6, v10

    if-lez v9, :cond_16b

    .line 156
    const-wide/16 v9, 0x96

    invoke-static {v6, v7, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-float v6, v6

    long-to-float v3, v3

    div-float/2addr v6, v3

    .line 157
    const/high16 v4, 0x40200000    # 2.5f

    cmpl-float v7, v6, v4

    if-lez v7, :cond_7e

    .line 158
    const/high16 v6, 0x40200000    # 2.5f

    .line 160
    :cond_7e
    sget-object v4, Lwq/facemask/MaskPose;->CX:[F

    aget v7, v4, v5

    aget v9, v4, v2

    sub-float v10, v7, v9

    .line 161
    sget-object v11, Lwq/facemask/MaskPose;->CY:[F

    aget v20, v11, v5

    aget v23, v11, v2

    sub-float v20, v20, v23

    .line 162
    sget-object v24, Lwq/facemask/MaskPose;->HW:[F

    aget v25, v24, v5

    aget v26, v24, v2

    sub-float v25, v25, v26

    .line 163
    sget-object v27, Lwq/facemask/MaskPose;->ROLL:[F

    aget v28, v27, v5

    aget v29, v27, v2

    sub-float v28, v28, v29

    .line 164
    sget-object v30, Lwq/facemask/MaskPose;->YAW:[F

    aget v31, v30, v5

    aget v32, v30, v2

    sub-float v31, v31, v32

    .line 165
    sget-object v33, Lwq/facemask/MaskPose;->PITCH:[F

    aget v34, v33, v5

    aget v35, v33, v2

    sub-float v34, v34, v35

    .line 166
    sget-object v36, Lwq/facemask/MaskPose;->FADE:[F

    aget v37, v36, v5

    aget v38, v36, v2

    sub-float v37, v37, v38

    .line 167
    sget v15, Lwq/facemask/MaskPose;->count:I

    if-lt v15, v13, :cond_124

    .line 168
    add-int/lit8 v15, v2, -0x1

    add-int/lit8 v15, v15, 0x8

    rem-int/lit8 v15, v15, 0x8

    .line 169
    aget-wide v39, v8, v2

    aget-wide v41, v8, v15

    sub-long v12, v39, v41

    .line 170
    cmp-long v2, v12, v17

    if-ltz v2, :cond_124

    cmp-long v2, v12, v21

    if-gez v2, :cond_124

    .line 171
    nop

    .line 172
    long-to-float v2, v12

    div-float/2addr v3, v2

    .line 173
    aget v2, v4, v15

    sub-float/2addr v9, v2

    mul-float v9, v9, v3

    sub-float/2addr v9, v10

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v9, v9, v2

    add-float/2addr v10, v9

    .line 174
    aget v4, v11, v15

    sub-float v23, v23, v4

    mul-float v23, v23, v3

    sub-float v23, v23, v20

    mul-float v23, v23, v2

    add-float v20, v20, v23

    .line 175
    aget v4, v24, v15

    sub-float v26, v26, v4

    mul-float v26, v26, v3

    sub-float v26, v26, v25

    mul-float v26, v26, v2

    add-float v25, v25, v26

    .line 176
    aget v4, v27, v15

    sub-float v29, v29, v4

    mul-float v29, v29, v3

    sub-float v29, v29, v28

    mul-float v29, v29, v2

    add-float v28, v28, v29

    .line 177
    aget v4, v30, v15

    sub-float v32, v32, v4

    mul-float v32, v32, v3

    sub-float v32, v32, v31

    mul-float v32, v32, v2

    add-float v31, v31, v32

    .line 178
    aget v4, v33, v15

    sub-float v35, v35, v4

    mul-float v35, v35, v3

    sub-float v35, v35, v34

    mul-float v35, v35, v2

    add-float v34, v34, v35

    .line 179
    aget v4, v36, v15

    sub-float v38, v38, v4

    mul-float v38, v38, v3

    sub-float v38, v38, v37

    mul-float v38, v38, v2

    add-float v37, v37, v38

    .line 182
    :cond_124
    mul-float v10, v10, v6

    add-float/2addr v7, v10

    const/4 v2, 0x0

    aput v7, v0, v2

    .line 183
    aget v2, v11, v5

    mul-float v20, v20, v6

    add-float v2, v2, v20

    aput v2, v0, v16

    .line 184
    aget v2, v24, v5

    mul-float v25, v25, v6

    add-float v2, v2, v25

    aput v2, v0, v14

    .line 185
    aget v2, v27, v5

    mul-float v28, v28, v6

    add-float v2, v2, v28

    const/4 v3, 0x3

    aput v2, v0, v3

    .line 186
    aget v2, v30, v5

    mul-float v31, v31, v6

    add-float v2, v2, v31

    const/4 v3, 0x4

    aput v2, v0, v3

    .line 187
    aget v2, v33, v5

    mul-float v34, v34, v6

    add-float v2, v2, v34

    const/4 v3, 0x5

    aput v2, v0, v3

    .line 188
    aget v2, v36, v5

    mul-float v37, v37, v6

    add-float v2, v2, v37

    const/4 v3, 0x6

    aput v2, v0, v3

    .line 189
    const/4 v4, 0x0

    cmpg-float v2, v2, v4

    if-gez v2, :cond_165

    .line 190
    aput v4, v0, v3

    .line 192
    :cond_165
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_169
    .catchall {:try_start_4e .. :try_end_169} :catchall_21d

    monitor-exit v1

    return v0

    .line 194
    :cond_16b
    :try_start_16b
    invoke-static {v5, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 195
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_172
    .catchall {:try_start_16b .. :try_end_172} :catchall_21d

    monitor-exit v1

    return v0

    .line 197
    :cond_174
    if-ne v7, v8, :cond_17f

    .line 198
    :try_start_176
    invoke-static {v7, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 199
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_17d
    .catchall {:try_start_176 .. :try_end_17d} :catchall_21d

    monitor-exit v1

    return v0

    .line 202
    :cond_17f
    :try_start_17f
    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v3, v2, v8

    aget-wide v5, v2, v7

    sub-long/2addr v3, v5

    .line 203
    cmp-long v2, v3, v10

    if-lez v2, :cond_191

    sub-long v5, p0, v5

    long-to-float v2, v5

    long-to-float v3, v3

    div-float v4, v2, v3

    goto :goto_192

    :cond_191
    const/4 v4, 0x0

    .line 204
    :goto_192
    const/4 v2, 0x0

    cmpg-float v3, v4, v2

    if-gez v3, :cond_19a

    .line 205
    nop

    .line 206
    const/4 v15, 0x0

    goto :goto_1a2

    :cond_19a
    const/high16 v15, 0x3f800000    # 1.0f

    cmpl-float v2, v4, v15

    if-lez v2, :cond_1a1

    .line 207
    goto :goto_1a2

    .line 206
    :cond_1a1
    move v15, v4

    .line 209
    :goto_1a2
    sget-object v2, Lwq/facemask/MaskPose;->CX:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    const/4 v2, 0x0

    aput v3, v0, v2

    .line 210
    sget-object v2, Lwq/facemask/MaskPose;->CY:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    aput v3, v0, v16

    .line 211
    sget-object v2, Lwq/facemask/MaskPose;->HW:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    aput v3, v0, v14

    .line 212
    sget-object v2, Lwq/facemask/MaskPose;->ROLL:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    const/4 v2, 0x3

    aput v3, v0, v2

    .line 213
    sget-object v2, Lwq/facemask/MaskPose;->YAW:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    const/4 v2, 0x4

    aput v3, v0, v2

    .line 214
    sget-object v2, Lwq/facemask/MaskPose;->PITCH:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    const/4 v2, 0x5

    aput v3, v0, v2

    .line 215
    sget-object v2, Lwq/facemask/MaskPose;->FADE:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    const/4 v2, 0x6

    aput v3, v0, v2

    .line 216
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_1ff
    .catchall {:try_start_17f .. :try_end_1ff} :catchall_21d

    monitor-exit v1

    return v0

    .line 133
    :cond_201
    add-int v3, v4, v6

    :try_start_203
    rem-int/lit8 v3, v3, 0x8

    .line 134
    sget-object v9, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v10, v9, v3
    :try_end_209
    .catchall {:try_start_203 .. :try_end_209} :catchall_21d

    cmp-long v9, v10, p0

    if-gtz v9, :cond_20e

    .line 135
    move v7, v3

    .line 137
    :cond_20e
    cmp-long v9, v10, p0

    if-ltz v9, :cond_215

    if-ne v8, v2, :cond_215

    .line 138
    move v8, v3

    .line 132
    :cond_215
    add-int/lit8 v6, v6, 0x1

    const/4 v3, 0x0

    goto/16 :goto_33

    .line 120
    :cond_21a
    :goto_21a
    monitor-exit v1

    const/4 v0, 0x0

    return v0

    .line 118
    :catchall_21d
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized sourceSize()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 62
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->source:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 62
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized version()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 66
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->version:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 66
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method
