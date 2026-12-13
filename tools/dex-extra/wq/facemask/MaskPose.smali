.class public final Lwq/facemask/MaskPose;
.super Ljava/lang/Object;
.source "MaskPose.java"


# static fields
.field private static final CAP:I = 0x8

.field private static final CX:[F

.field private static final CY:[F

.field private static final FADE:[F

.field private static final HW:[F

.field private static final MAX_PREDICT_MS:J = 0xb4L

.field private static final PITCH:[F

.field private static final ROLL:[F

.field private static final TIME:[J

.field private static final YAW:[F

.field private static config:Ljava/lang/String;

.field private static count:I

.field private static drawablePublished:I

.field private static head:I

.field private static originMs:J

.field private static source:I

.field private static volatile version:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 23
    const/16 v0, 0x8

    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->CX:[F

    .line 24
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->CY:[F

    .line 25
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->HW:[F

    .line 26
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->ROLL:[F

    .line 27
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->YAW:[F

    .line 28
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->PITCH:[F

    .line 29
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->FADE:[F

    .line 30
    new-array v0, v0, [J

    sput-object v0, Lwq/facemask/MaskPose;->TIME:[J

    .line 34
    const/16 v0, 0xc0

    sput v0, Lwq/facemask/MaskPose;->source:I

    .line 35
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/MaskPose;->originMs:J

    .line 36
    const-string v0, ""

    sput-object v0, Lwq/facemask/MaskPose;->config:Ljava/lang/String;

    .line 38
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    return-void
.end method

.method public static declared-synchronized animationTime()F
    .registers 5

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 71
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

    .line 71
    :catchall_10
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized clear()V
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 76
    const/4 v1, 0x0

    :try_start_4
    sput v1, Lwq/facemask/MaskPose;->count:I

    .line 77
    sput v1, Lwq/facemask/MaskPose;->head:I

    .line 78
    sget v1, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lwq/facemask/MaskPose;->version:I
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_10

    .line 79
    monitor-exit v0

    return-void

    .line 75
    :catchall_10
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized config()Ljava/lang/String;
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 54
    :try_start_3
    sget-object v1, Lwq/facemask/MaskPose;->config:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return-object v1

    .line 54
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized configure(ILjava/lang/String;)V
    .registers 3

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 44
    if-lez p0, :cond_6

    goto :goto_8

    :cond_6
    const/16 p0, 0xc0

    :goto_8
    :try_start_8
    sput p0, Lwq/facemask/MaskPose;->source:I

    .line 45
    if-eqz p1, :cond_d

    goto :goto_f

    :cond_d
    const-string p1, ""

    :goto_f
    sput-object p1, Lwq/facemask/MaskPose;->config:Ljava/lang/String;

    .line 46
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sput-wide p0, Lwq/facemask/MaskPose;->originMs:J

    .line 47
    const/4 p0, 0x0

    sput p0, Lwq/facemask/MaskPose;->count:I

    .line 48
    sput p0, Lwq/facemask/MaskPose;->head:I

    .line 49
    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 50
    sput p0, Lwq/facemask/MaskPose;->version:I
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_22

    .line 51
    monitor-exit v0

    return-void

    .line 43
    :catchall_22
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static copy(I[F)V
    .registers 4

    .line 180
    sget-object v0, Lwq/facemask/MaskPose;->CX:[F

    aget v0, v0, p0

    const/4 v1, 0x0

    aput v0, p1, v1

    .line 181
    sget-object v0, Lwq/facemask/MaskPose;->CY:[F

    aget v0, v0, p0

    const/4 v1, 0x1

    aput v0, p1, v1

    .line 182
    sget-object v0, Lwq/facemask/MaskPose;->HW:[F

    aget v0, v0, p0

    const/4 v1, 0x2

    aput v0, p1, v1

    .line 183
    sget-object v0, Lwq/facemask/MaskPose;->ROLL:[F

    aget v0, v0, p0

    const/4 v1, 0x3

    aput v0, p1, v1

    .line 184
    sget-object v0, Lwq/facemask/MaskPose;->YAW:[F

    aget v0, v0, p0

    const/4 v1, 0x4

    aput v0, p1, v1

    .line 185
    sget-object v0, Lwq/facemask/MaskPose;->PITCH:[F

    aget v0, v0, p0

    const/4 v1, 0x5

    aput v0, p1, v1

    .line 186
    sget-object v0, Lwq/facemask/MaskPose;->FADE:[F

    aget p0, v0, p0

    const/4 v0, 0x6

    aput p0, p1, v0

    .line 187
    return-void
.end method

.method private static drawable([F)Z
    .registers 3

    .line 190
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

    .line 67
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->drawablePublished:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 67
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized publish(FFFFFFFJ)V
    .registers 12

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 84
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->head:I

    .line 85
    sget-object v2, Lwq/facemask/MaskPose;->CX:[F

    aput p0, v2, v1

    .line 86
    sget-object p0, Lwq/facemask/MaskPose;->CY:[F

    aput p1, p0, v1

    .line 87
    sget-object p0, Lwq/facemask/MaskPose;->HW:[F

    aput p2, p0, v1

    .line 88
    sget-object p0, Lwq/facemask/MaskPose;->ROLL:[F

    aput p3, p0, v1

    .line 89
    sget-object p0, Lwq/facemask/MaskPose;->YAW:[F

    aput p4, p0, v1

    .line 90
    sget-object p0, Lwq/facemask/MaskPose;->PITCH:[F

    aput p5, p0, v1

    .line 91
    sget-object p0, Lwq/facemask/MaskPose;->FADE:[F

    aput p6, p0, v1

    .line 92
    sget-object p0, Lwq/facemask/MaskPose;->TIME:[J

    aput-wide p7, p0, v1

    .line 93
    add-int/lit8 v1, v1, 0x1

    const/16 p0, 0x8

    rem-int/2addr v1, p0

    sput v1, Lwq/facemask/MaskPose;->head:I

    .line 94
    sget p1, Lwq/facemask/MaskPose;->count:I

    if-ge p1, p0, :cond_34

    .line 95
    add-int/lit8 p1, p1, 0x1

    sput p1, Lwq/facemask/MaskPose;->count:I

    .line 97
    :cond_34
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float p0, p2, p0

    if-lez p0, :cond_47

    const p0, 0x3a83126f    # 0.001f

    cmpl-float p0, p6, p0

    if-lez p0, :cond_47

    .line 98
    sget p0, Lwq/facemask/MaskPose;->drawablePublished:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 100
    :cond_47
    sget p0, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->version:I
    :try_end_4d
    .catchall {:try_start_3 .. :try_end_4d} :catchall_4f

    .line 101
    monitor-exit v0

    return-void

    .line 83
    :catchall_4f
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized sample(J[F)I
    .registers 24

    move-object/from16 v0, p2

    const-class v1, Lwq/facemask/MaskPose;

    monitor-enter v1

    .line 108
    :try_start_5
    sget v2, Lwq/facemask/MaskPose;->count:I

    if-eqz v2, :cond_183

    if-eqz v0, :cond_183

    array-length v4, v0

    const/4 v5, 0x7

    if-ge v4, v5, :cond_11

    goto/16 :goto_183

    .line 111
    :cond_11
    sget v4, Lwq/facemask/MaskPose;->head:I

    add-int/lit8 v5, v4, -0x1

    add-int/lit8 v5, v5, 0x8

    rem-int/lit8 v5, v5, 0x8

    .line 112
    sub-int/2addr v4, v2

    add-int/lit8 v4, v4, 0x8

    rem-int/lit8 v4, v4, 0x8

    .line 114
    nop

    .line 115
    nop

    .line 116
    const/4 v2, -0x1

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v8, -0x1

    :goto_24
    sget v9, Lwq/facemask/MaskPose;->count:I

    if-lt v6, v9, :cond_16b

    .line 126
    if-ne v7, v2, :cond_33

    .line 127
    invoke-static {v4, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 128
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_31
    .catchall {:try_start_5 .. :try_end_31} :catchall_186

    monitor-exit v1

    return v0

    .line 130
    :cond_33
    const/4 v6, 0x4

    const/4 v10, 0x3

    const-wide/16 v11, 0x0

    const/4 v14, 0x2

    const/4 v15, 0x0

    const/16 v16, 0x1

    if-ne v8, v2, :cond_e2

    .line 131
    add-int/lit8 v2, v5, -0x1

    add-int/lit8 v2, v2, 0x8

    :try_start_41
    rem-int/lit8 v2, v2, 0x8

    .line 132
    sget-object v7, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v17, v7, v5

    aget-wide v19, v7, v2

    sub-long v7, v17, v19

    .line 133
    sub-long v3, p0, v17

    .line 134
    if-lt v9, v14, :cond_d9

    const-wide/16 v17, 0x10

    cmp-long v9, v7, v17

    if-ltz v9, :cond_d9

    const-wide/16 v13, 0xb4

    cmp-long v18, v7, v13

    if-gez v18, :cond_d9

    cmp-long v18, v3, v11

    if-lez v18, :cond_d9

    .line 138
    invoke-static {v3, v4, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-float v3, v3

    long-to-float v4, v7

    div-float/2addr v3, v4

    .line 139
    const/high16 v4, 0x40800000    # 4.0f

    cmpl-float v7, v3, v4

    if-lez v7, :cond_6e

    .line 140
    const/high16 v3, 0x40800000    # 4.0f

    .line 142
    :cond_6e
    sget-object v4, Lwq/facemask/MaskPose;->CX:[F

    aget v7, v4, v5

    aget v4, v4, v2

    sub-float v4, v7, v4

    mul-float v4, v4, v3

    add-float/2addr v7, v4

    const/4 v4, 0x0

    aput v7, v0, v4

    .line 143
    sget-object v4, Lwq/facemask/MaskPose;->CY:[F

    aget v7, v4, v5

    aget v4, v4, v2

    sub-float v4, v7, v4

    mul-float v4, v4, v3

    add-float/2addr v7, v4

    aput v7, v0, v16

    .line 144
    sget-object v4, Lwq/facemask/MaskPose;->HW:[F

    aget v7, v4, v5

    aget v4, v4, v2

    sub-float v4, v7, v4

    mul-float v4, v4, v3

    add-float/2addr v7, v4

    const/4 v4, 0x2

    aput v7, v0, v4

    .line 145
    sget-object v4, Lwq/facemask/MaskPose;->ROLL:[F

    aget v7, v4, v5

    aget v4, v4, v2

    sub-float v4, v7, v4

    mul-float v4, v4, v3

    add-float/2addr v7, v4

    aput v7, v0, v10

    .line 146
    sget-object v4, Lwq/facemask/MaskPose;->YAW:[F

    aget v7, v4, v5

    aget v4, v4, v2

    sub-float v4, v7, v4

    mul-float v4, v4, v3

    add-float/2addr v7, v4

    aput v7, v0, v6

    .line 147
    sget-object v4, Lwq/facemask/MaskPose;->PITCH:[F

    aget v6, v4, v5

    aget v4, v4, v2

    sub-float v4, v6, v4

    mul-float v4, v4, v3

    add-float/2addr v6, v4

    const/4 v4, 0x5

    aput v6, v0, v4

    .line 148
    sget-object v4, Lwq/facemask/MaskPose;->FADE:[F

    aget v5, v4, v5

    aget v2, v4, v2

    sub-float v2, v5, v2

    mul-float v2, v2, v3

    add-float/2addr v5, v2

    const/4 v2, 0x6

    aput v5, v0, v2

    .line 149
    cmpg-float v3, v5, v15

    if-gez v3, :cond_d3

    .line 150
    aput v15, v0, v2

    .line 152
    :cond_d3
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_d7
    .catchall {:try_start_41 .. :try_end_d7} :catchall_186

    monitor-exit v1

    return v0

    .line 154
    :cond_d9
    :try_start_d9
    invoke-static {v5, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 155
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_e0
    .catchall {:try_start_d9 .. :try_end_e0} :catchall_186

    monitor-exit v1

    return v0

    .line 157
    :cond_e2
    if-ne v7, v8, :cond_ed

    .line 158
    :try_start_e4
    invoke-static {v7, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 159
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_eb
    .catchall {:try_start_e4 .. :try_end_eb} :catchall_186

    monitor-exit v1

    return v0

    .line 162
    :cond_ed
    :try_start_ed
    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v3, v2, v8

    aget-wide v13, v2, v7

    sub-long/2addr v3, v13

    .line 163
    cmp-long v2, v3, v11

    if-lez v2, :cond_fe

    sub-long v11, p0, v13

    long-to-float v2, v11

    long-to-float v3, v3

    div-float/2addr v2, v3

    goto :goto_ff

    :cond_fe
    const/4 v2, 0x0

    .line 164
    :goto_ff
    cmpg-float v3, v2, v15

    if-gez v3, :cond_105

    .line 165
    nop

    .line 166
    goto :goto_10d

    :cond_105
    const/high16 v15, 0x3f800000    # 1.0f

    cmpl-float v3, v2, v15

    if-lez v3, :cond_10c

    .line 167
    goto :goto_10d

    .line 166
    :cond_10c
    move v15, v2

    .line 169
    :goto_10d
    sget-object v2, Lwq/facemask/MaskPose;->CX:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    const/4 v2, 0x0

    aput v3, v0, v2

    .line 170
    sget-object v2, Lwq/facemask/MaskPose;->CY:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    aput v3, v0, v16

    .line 171
    sget-object v2, Lwq/facemask/MaskPose;->HW:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    const/4 v2, 0x2

    aput v3, v0, v2

    .line 172
    sget-object v2, Lwq/facemask/MaskPose;->ROLL:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    aput v3, v0, v10

    .line 173
    sget-object v2, Lwq/facemask/MaskPose;->YAW:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    aput v3, v0, v6

    .line 174
    sget-object v2, Lwq/facemask/MaskPose;->PITCH:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    const/4 v2, 0x5

    aput v3, v0, v2

    .line 175
    sget-object v2, Lwq/facemask/MaskPose;->FADE:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    const/4 v2, 0x6

    aput v3, v0, v2

    .line 176
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_169
    .catchall {:try_start_ed .. :try_end_169} :catchall_186

    monitor-exit v1

    return v0

    .line 117
    :cond_16b
    add-int v3, v4, v6

    :try_start_16d
    rem-int/lit8 v3, v3, 0x8

    .line 118
    sget-object v9, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v10, v9, v3
    :try_end_173
    .catchall {:try_start_16d .. :try_end_173} :catchall_186

    cmp-long v9, v10, p0

    if-gtz v9, :cond_178

    .line 119
    move v7, v3

    .line 121
    :cond_178
    cmp-long v9, v10, p0

    if-ltz v9, :cond_17f

    if-ne v8, v2, :cond_17f

    .line 122
    move v8, v3

    .line 116
    :cond_17f
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_24

    .line 109
    :cond_183
    :goto_183
    monitor-exit v1

    const/4 v0, 0x0

    return v0

    .line 107
    :catchall_186
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized sourceSize()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 58
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->source:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 58
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized version()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 62
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->version:I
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
