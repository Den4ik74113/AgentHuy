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

    .line 44
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    return-void
.end method

.method public static declared-synchronized animationTime()F
    .registers 5

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 72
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

    .line 72
    :catchall_10
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized clear()V
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 77
    const/4 v1, 0x0

    :try_start_4
    sput v1, Lwq/facemask/MaskPose;->count:I

    .line 78
    sput v1, Lwq/facemask/MaskPose;->head:I

    .line 79
    sget v1, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lwq/facemask/MaskPose;->version:I
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_10

    .line 80
    monitor-exit v0

    return-void

    .line 76
    :catchall_10
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized configure(ILjava/lang/String;)V
    .registers 4

    const-class p1, Lwq/facemask/MaskPose;

    monitor-enter p1

    .line 50
    if-lez p0, :cond_6

    goto :goto_8

    :cond_6
    const/16 p0, 0xc0

    :goto_8
    :try_start_8
    sput p0, Lwq/facemask/MaskPose;->source:I

    .line 51
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/MaskPose;->originMs:J

    .line 52
    const/4 p0, 0x0

    sput p0, Lwq/facemask/MaskPose;->count:I

    .line 53
    sput p0, Lwq/facemask/MaskPose;->head:I

    .line 54
    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 55
    sput p0, Lwq/facemask/MaskPose;->version:I
    :try_end_19
    .catchall {:try_start_8 .. :try_end_19} :catchall_1b

    .line 56
    monitor-exit p1

    return-void

    .line 49
    :catchall_1b
    move-exception p0

    monitor-exit p1

    throw p0
.end method

.method private static copy(I[F)V
    .registers 4

    .line 187
    sget-object v0, Lwq/facemask/MaskPose;->CX:[F

    aget v0, v0, p0

    const/4 v1, 0x0

    aput v0, p1, v1

    .line 188
    sget-object v0, Lwq/facemask/MaskPose;->CY:[F

    aget v0, v0, p0

    const/4 v1, 0x1

    aput v0, p1, v1

    .line 189
    sget-object v0, Lwq/facemask/MaskPose;->HW:[F

    aget v0, v0, p0

    const/4 v1, 0x2

    aput v0, p1, v1

    .line 190
    sget-object v0, Lwq/facemask/MaskPose;->ROLL:[F

    aget v0, v0, p0

    const/4 v1, 0x3

    aput v0, p1, v1

    .line 191
    sget-object v0, Lwq/facemask/MaskPose;->YAW:[F

    aget v0, v0, p0

    const/4 v1, 0x4

    aput v0, p1, v1

    .line 192
    sget-object v0, Lwq/facemask/MaskPose;->PITCH:[F

    aget v0, v0, p0

    const/4 v1, 0x5

    aput v0, p1, v1

    .line 193
    sget-object v0, Lwq/facemask/MaskPose;->FADE:[F

    aget p0, v0, p0

    const/4 v0, 0x6

    aput p0, p1, v0

    .line 194
    return-void
.end method

.method private static drawable([F)Z
    .registers 3

    .line 197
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

    .line 68
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->drawablePublished:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 68
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized publish(FFFFFFFJ)V
    .registers 12

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 86
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->head:I

    .line 87
    sget-object v2, Lwq/facemask/MaskPose;->CX:[F

    aput p0, v2, v1

    .line 88
    sget-object p0, Lwq/facemask/MaskPose;->CY:[F

    aput p1, p0, v1

    .line 89
    sget-object p0, Lwq/facemask/MaskPose;->HW:[F

    aput p2, p0, v1

    .line 90
    sget-object p0, Lwq/facemask/MaskPose;->ROLL:[F

    aput p3, p0, v1

    .line 91
    sget-object p0, Lwq/facemask/MaskPose;->YAW:[F

    aput p4, p0, v1

    .line 92
    sget-object p0, Lwq/facemask/MaskPose;->PITCH:[F

    aput p5, p0, v1

    .line 93
    sget-object p0, Lwq/facemask/MaskPose;->FADE:[F

    aput p6, p0, v1

    .line 94
    sget-object p0, Lwq/facemask/MaskPose;->TIME:[J

    aput-wide p7, p0, v1

    .line 95
    sget p0, Lwq/facemask/MaskPose;->head:I

    add-int/lit8 p0, p0, 0x1

    const/16 p1, 0x8

    rem-int/2addr p0, p1

    sput p0, Lwq/facemask/MaskPose;->head:I

    .line 96
    sget p0, Lwq/facemask/MaskPose;->count:I

    if-ge p0, p1, :cond_38

    .line 97
    sget p0, Lwq/facemask/MaskPose;->count:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->count:I

    .line 99
    :cond_38
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float p0, p2, p0

    if-lez p0, :cond_4b

    const p0, 0x3a83126f    # 0.001f

    cmpl-float p0, p6, p0

    if-lez p0, :cond_4b

    .line 100
    sget p0, Lwq/facemask/MaskPose;->drawablePublished:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 102
    :cond_4b
    sget p0, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->version:I
    :try_end_51
    .catchall {:try_start_3 .. :try_end_51} :catchall_53

    .line 103
    monitor-exit v0

    return-void

    .line 85
    :catchall_53
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized sample(J[F)I
    .registers 25

    move-object/from16 v0, p2

    const-class v1, Lwq/facemask/MaskPose;

    monitor-enter v1

    .line 110
    :try_start_5
    sget v2, Lwq/facemask/MaskPose;->count:I

    const/4 v3, 0x0

    if-eqz v2, :cond_1f6

    if-eqz v0, :cond_1f6

    array-length v2, v0

    const/4 v4, 0x7

    if-ge v2, v4, :cond_12

    goto/16 :goto_1f6

    .line 113
    :cond_12
    sget v2, Lwq/facemask/MaskPose;->head:I

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x8

    rem-int/lit8 v2, v2, 0x8

    .line 114
    sget v5, Lwq/facemask/MaskPose;->head:I

    sget v6, Lwq/facemask/MaskPose;->count:I

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x8

    rem-int/lit8 v5, v5, 0x8

    .line 115
    sget-object v6, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v7, v6, v2
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_1f8

    sub-long v6, p0, v7

    const-wide/16 v8, 0x12c

    cmp-long v10, v6, v8

    if-lez v10, :cond_31

    .line 118
    monitor-exit v1

    return v3

    .line 121
    :cond_31
    nop

    .line 122
    nop

    .line 123
    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v9, -0x1

    :goto_37
    :try_start_37
    sget v10, Lwq/facemask/MaskPose;->count:I

    if-lt v7, v10, :cond_1da

    .line 133
    if-ne v8, v6, :cond_46

    .line 134
    invoke-static {v5, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 135
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_44
    .catchall {:try_start_37 .. :try_end_44} :catchall_1f8

    monitor-exit v1

    return v0

    .line 137
    :cond_46
    const/4 v7, 0x4

    const/4 v10, 0x3

    const-wide/16 v11, 0x0

    const/4 v13, 0x2

    if-ne v9, v6, :cond_11f

    .line 138
    add-int/lit8 v6, v2, -0x1

    add-int/lit8 v6, v6, 0x8

    :try_start_51
    rem-int/lit8 v6, v6, 0x8

    .line 139
    sget-object v8, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v16, v8, v2

    sget-object v8, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v18, v8, v6

    sub-long v8, v16, v18

    .line 140
    sget-object v16, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v17, v16, v2

    sub-long v14, p0, v17

    .line 141
    sget v5, Lwq/facemask/MaskPose;->count:I

    if-lt v5, v13, :cond_116

    const-wide/16 v20, 0x10

    cmp-long v5, v8, v20

    if-ltz v5, :cond_116

    const-wide/16 v4, 0xb4

    cmp-long v20, v8, v4

    if-gez v20, :cond_116

    cmp-long v20, v14, v11

    if-lez v20, :cond_116

    .line 145
    invoke-static {v14, v15, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-float v4, v4

    long-to-float v5, v8

    div-float/2addr v4, v5

    .line 146
    const/high16 v5, 0x40800000    # 4.0f

    cmpl-float v8, v4, v5

    if-lez v8, :cond_86

    .line 147
    const/high16 v4, 0x40800000    # 4.0f

    .line 149
    :cond_86
    sget-object v5, Lwq/facemask/MaskPose;->CX:[F

    aget v5, v5, v2

    sget-object v8, Lwq/facemask/MaskPose;->CX:[F

    aget v8, v8, v2

    sget-object v9, Lwq/facemask/MaskPose;->CX:[F

    aget v9, v9, v6

    sub-float/2addr v8, v9

    mul-float v8, v8, v4

    add-float/2addr v5, v8

    aput v5, v0, v3

    .line 150
    sget-object v3, Lwq/facemask/MaskPose;->CY:[F

    aget v3, v3, v2

    sget-object v5, Lwq/facemask/MaskPose;->CY:[F

    aget v5, v5, v2

    sget-object v8, Lwq/facemask/MaskPose;->CY:[F

    aget v8, v8, v6

    sub-float/2addr v5, v8

    mul-float v5, v5, v4

    add-float/2addr v3, v5

    const/4 v5, 0x1

    aput v3, v0, v5

    .line 151
    sget-object v3, Lwq/facemask/MaskPose;->HW:[F

    aget v3, v3, v2

    sget-object v5, Lwq/facemask/MaskPose;->HW:[F

    aget v5, v5, v2

    sget-object v8, Lwq/facemask/MaskPose;->HW:[F

    aget v8, v8, v6

    sub-float/2addr v5, v8

    mul-float v5, v5, v4

    add-float/2addr v3, v5

    aput v3, v0, v13

    .line 152
    sget-object v3, Lwq/facemask/MaskPose;->ROLL:[F

    aget v3, v3, v2

    sget-object v5, Lwq/facemask/MaskPose;->ROLL:[F

    aget v5, v5, v2

    sget-object v8, Lwq/facemask/MaskPose;->ROLL:[F

    aget v8, v8, v6

    sub-float/2addr v5, v8

    mul-float v5, v5, v4

    add-float/2addr v3, v5

    aput v3, v0, v10

    .line 153
    sget-object v3, Lwq/facemask/MaskPose;->YAW:[F

    aget v3, v3, v2

    sget-object v5, Lwq/facemask/MaskPose;->YAW:[F

    aget v5, v5, v2

    sget-object v8, Lwq/facemask/MaskPose;->YAW:[F

    aget v8, v8, v6

    sub-float/2addr v5, v8

    mul-float v5, v5, v4

    add-float/2addr v3, v5

    aput v3, v0, v7

    .line 154
    sget-object v3, Lwq/facemask/MaskPose;->PITCH:[F

    aget v3, v3, v2

    sget-object v5, Lwq/facemask/MaskPose;->PITCH:[F

    aget v5, v5, v2

    sget-object v7, Lwq/facemask/MaskPose;->PITCH:[F

    aget v7, v7, v6

    sub-float/2addr v5, v7

    mul-float v5, v5, v4

    add-float/2addr v3, v5

    const/4 v5, 0x5

    aput v3, v0, v5

    .line 155
    sget-object v3, Lwq/facemask/MaskPose;->FADE:[F

    aget v3, v3, v2

    sget-object v5, Lwq/facemask/MaskPose;->FADE:[F

    aget v2, v5, v2

    sget-object v5, Lwq/facemask/MaskPose;->FADE:[F

    aget v5, v5, v6

    sub-float/2addr v2, v5

    mul-float v2, v2, v4

    add-float/2addr v3, v2

    const/4 v2, 0x6

    aput v3, v0, v2

    .line 156
    aget v3, v0, v2

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_110

    .line 157
    aput v4, v0, v2

    .line 159
    :cond_110
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_114
    .catchall {:try_start_51 .. :try_end_114} :catchall_1f8

    monitor-exit v1

    return v0

    .line 161
    :cond_116
    :try_start_116
    invoke-static {v2, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 162
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_11d
    .catchall {:try_start_116 .. :try_end_11d} :catchall_1f8

    monitor-exit v1

    return v0

    .line 164
    :cond_11f
    if-ne v8, v9, :cond_12a

    .line 165
    :try_start_121
    invoke-static {v8, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 166
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_128
    .catchall {:try_start_121 .. :try_end_128} :catchall_1f8

    monitor-exit v1

    return v0

    .line 169
    :cond_12a
    :try_start_12a
    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v4, v2, v9

    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v14, v2, v8

    sub-long/2addr v4, v14

    .line 170
    cmp-long v2, v4, v11

    if-lez v2, :cond_142

    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v11, v2, v8

    sub-long v11, p0, v11

    long-to-float v2, v11

    long-to-float v4, v4

    div-float v4, v2, v4

    goto :goto_143

    :cond_142
    const/4 v4, 0x0

    .line 171
    :goto_143
    const/4 v2, 0x0

    cmpg-float v5, v4, v2

    if-gez v5, :cond_14b

    .line 172
    nop

    .line 173
    const/4 v15, 0x0

    goto :goto_153

    :cond_14b
    const/high16 v15, 0x3f800000    # 1.0f

    cmpl-float v2, v4, v15

    if-lez v2, :cond_152

    .line 174
    goto :goto_153

    .line 173
    :cond_152
    move v15, v4

    .line 176
    :goto_153
    sget-object v2, Lwq/facemask/MaskPose;->CX:[F

    aget v2, v2, v8

    sget-object v4, Lwq/facemask/MaskPose;->CX:[F

    aget v4, v4, v9

    sget-object v5, Lwq/facemask/MaskPose;->CX:[F

    aget v5, v5, v8

    sub-float/2addr v4, v5

    mul-float v4, v4, v15

    add-float/2addr v2, v4

    aput v2, v0, v3

    .line 177
    sget-object v2, Lwq/facemask/MaskPose;->CY:[F

    aget v2, v2, v8

    sget-object v3, Lwq/facemask/MaskPose;->CY:[F

    aget v3, v3, v9

    sget-object v4, Lwq/facemask/MaskPose;->CY:[F

    aget v4, v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v15

    add-float/2addr v2, v3

    const/4 v4, 0x1

    aput v2, v0, v4

    .line 178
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

    .line 179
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

    .line 180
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

    .line 181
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

    .line 182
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

    .line 183
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_1d8
    .catchall {:try_start_12a .. :try_end_1d8} :catchall_1f8

    monitor-exit v1

    return v0

    .line 124
    :cond_1da
    add-int v10, v5, v7

    :try_start_1dc
    rem-int/lit8 v10, v10, 0x8

    .line 125
    sget-object v11, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v12, v11, v10

    cmp-long v11, v12, p0

    if-gtz v11, :cond_1e7

    .line 126
    move v8, v10

    .line 128
    :cond_1e7
    sget-object v11, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v12, v11, v10
    :try_end_1eb
    .catchall {:try_start_1dc .. :try_end_1eb} :catchall_1f8

    cmp-long v11, v12, p0

    if-ltz v11, :cond_1f2

    if-ne v9, v6, :cond_1f2

    .line 129
    move v9, v10

    .line 123
    :cond_1f2
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_37

    .line 111
    :cond_1f6
    :goto_1f6
    monitor-exit v1

    return v3

    .line 109
    :catchall_1f8
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized sourceSize()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 59
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->source:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 59
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized version()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 63
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->version:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 63
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method
