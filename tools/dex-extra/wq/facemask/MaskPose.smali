.class public final Lwq/facemask/MaskPose;
.super Ljava/lang/Object;
.source "MaskPose.java"


# static fields
.field private static final CAP:I = 0x8

.field private static final CX:[F

.field private static final CY:[F

.field private static final FADE:[F

.field private static final HW:[F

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

    .line 15
    const/16 v0, 0x8

    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->CX:[F

    .line 16
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->CY:[F

    .line 17
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->HW:[F

    .line 18
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->ROLL:[F

    .line 19
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->YAW:[F

    .line 20
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->PITCH:[F

    .line 21
    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskPose;->FADE:[F

    .line 22
    new-array v0, v0, [J

    sput-object v0, Lwq/facemask/MaskPose;->TIME:[J

    .line 26
    const/16 v0, 0xc0

    sput v0, Lwq/facemask/MaskPose;->source:I

    .line 27
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/MaskPose;->originMs:J

    .line 28
    const-string v0, ""

    sput-object v0, Lwq/facemask/MaskPose;->config:Ljava/lang/String;

    .line 30
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    return-void
.end method

.method public static declared-synchronized animationTime()F
    .registers 5

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 63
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

    .line 63
    :catchall_10
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized clear()V
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 68
    const/4 v1, 0x0

    :try_start_4
    sput v1, Lwq/facemask/MaskPose;->count:I

    .line 69
    sput v1, Lwq/facemask/MaskPose;->head:I

    .line 70
    sget v1, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lwq/facemask/MaskPose;->version:I
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_10

    .line 71
    monitor-exit v0

    return-void

    .line 67
    :catchall_10
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized config()Ljava/lang/String;
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 46
    :try_start_3
    sget-object v1, Lwq/facemask/MaskPose;->config:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return-object v1

    .line 46
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized configure(ILjava/lang/String;)V
    .registers 3

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 36
    if-lez p0, :cond_6

    goto :goto_8

    :cond_6
    const/16 p0, 0xc0

    :goto_8
    :try_start_8
    sput p0, Lwq/facemask/MaskPose;->source:I

    .line 37
    if-eqz p1, :cond_d

    goto :goto_f

    :cond_d
    const-string p1, ""

    :goto_f
    sput-object p1, Lwq/facemask/MaskPose;->config:Ljava/lang/String;

    .line 38
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sput-wide p0, Lwq/facemask/MaskPose;->originMs:J

    .line 39
    const/4 p0, 0x0

    sput p0, Lwq/facemask/MaskPose;->count:I

    .line 40
    sput p0, Lwq/facemask/MaskPose;->head:I

    .line 41
    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 42
    sput p0, Lwq/facemask/MaskPose;->version:I
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_22

    .line 43
    monitor-exit v0

    return-void

    .line 35
    :catchall_22
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static copy(I[F)V
    .registers 4

    .line 166
    sget-object v0, Lwq/facemask/MaskPose;->CX:[F

    aget v0, v0, p0

    const/4 v1, 0x0

    aput v0, p1, v1

    .line 167
    sget-object v0, Lwq/facemask/MaskPose;->CY:[F

    aget v0, v0, p0

    const/4 v1, 0x1

    aput v0, p1, v1

    .line 168
    sget-object v0, Lwq/facemask/MaskPose;->HW:[F

    aget v0, v0, p0

    const/4 v1, 0x2

    aput v0, p1, v1

    .line 169
    sget-object v0, Lwq/facemask/MaskPose;->ROLL:[F

    aget v0, v0, p0

    const/4 v1, 0x3

    aput v0, p1, v1

    .line 170
    sget-object v0, Lwq/facemask/MaskPose;->YAW:[F

    aget v0, v0, p0

    const/4 v1, 0x4

    aput v0, p1, v1

    .line 171
    sget-object v0, Lwq/facemask/MaskPose;->PITCH:[F

    aget v0, v0, p0

    const/4 v1, 0x5

    aput v0, p1, v1

    .line 172
    sget-object v0, Lwq/facemask/MaskPose;->FADE:[F

    aget p0, v0, p0

    const/4 v0, 0x6

    aput p0, p1, v0

    .line 173
    return-void
.end method

.method private static drawable([F)Z
    .registers 3

    .line 176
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

    .line 59
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->drawablePublished:I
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

.method public static declared-synchronized publish(FFFFFFFJ)V
    .registers 12

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 76
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->head:I

    .line 77
    sget-object v2, Lwq/facemask/MaskPose;->CX:[F

    aput p0, v2, v1

    .line 78
    sget-object p0, Lwq/facemask/MaskPose;->CY:[F

    aput p1, p0, v1

    .line 79
    sget-object p0, Lwq/facemask/MaskPose;->HW:[F

    aput p2, p0, v1

    .line 80
    sget-object p0, Lwq/facemask/MaskPose;->ROLL:[F

    aput p3, p0, v1

    .line 81
    sget-object p0, Lwq/facemask/MaskPose;->YAW:[F

    aput p4, p0, v1

    .line 82
    sget-object p0, Lwq/facemask/MaskPose;->PITCH:[F

    aput p5, p0, v1

    .line 83
    sget-object p0, Lwq/facemask/MaskPose;->FADE:[F

    aput p6, p0, v1

    .line 84
    sget-object p0, Lwq/facemask/MaskPose;->TIME:[J

    aput-wide p7, p0, v1

    .line 85
    add-int/lit8 v1, v1, 0x1

    const/16 p0, 0x8

    rem-int/2addr v1, p0

    sput v1, Lwq/facemask/MaskPose;->head:I

    .line 86
    sget p1, Lwq/facemask/MaskPose;->count:I

    if-ge p1, p0, :cond_34

    .line 87
    add-int/lit8 p1, p1, 0x1

    sput p1, Lwq/facemask/MaskPose;->count:I

    .line 89
    :cond_34
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float p0, p2, p0

    if-lez p0, :cond_47

    const p0, 0x3a83126f    # 0.001f

    cmpl-float p0, p6, p0

    if-lez p0, :cond_47

    .line 90
    sget p0, Lwq/facemask/MaskPose;->drawablePublished:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->drawablePublished:I

    .line 92
    :cond_47
    sget p0, Lwq/facemask/MaskPose;->version:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lwq/facemask/MaskPose;->version:I
    :try_end_4d
    .catchall {:try_start_3 .. :try_end_4d} :catchall_4f

    .line 93
    monitor-exit v0

    return-void

    .line 75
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

    .line 100
    :try_start_5
    sget v2, Lwq/facemask/MaskPose;->count:I

    const/4 v3, 0x0

    if-eqz v2, :cond_179

    if-eqz v0, :cond_179

    array-length v4, v0

    const/4 v5, 0x7

    if-ge v4, v5, :cond_12

    goto/16 :goto_179

    .line 103
    :cond_12
    sget v4, Lwq/facemask/MaskPose;->head:I

    add-int/lit8 v5, v4, -0x1

    add-int/lit8 v5, v5, 0x8

    rem-int/lit8 v5, v5, 0x8

    .line 104
    sub-int/2addr v4, v2

    add-int/lit8 v4, v4, 0x8

    rem-int/lit8 v4, v4, 0x8

    .line 106
    nop

    .line 107
    nop

    .line 108
    const/4 v2, -0x1

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v8, -0x1

    :goto_25
    sget v9, Lwq/facemask/MaskPose;->count:I

    if-lt v6, v9, :cond_161

    .line 118
    if-ne v7, v2, :cond_34

    .line 119
    invoke-static {v4, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 120
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_32
    .catchall {:try_start_5 .. :try_end_32} :catchall_17b

    monitor-exit v1

    return v0

    .line 122
    :cond_34
    const/4 v4, 0x5

    const/4 v6, 0x4

    const/4 v12, 0x2

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1

    if-ne v8, v2, :cond_d9

    .line 123
    add-int/lit8 v2, v5, -0x1

    add-int/lit8 v2, v2, 0x8

    :try_start_42
    rem-int/lit8 v2, v2, 0x8

    .line 124
    sget-object v7, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v17, v7, v5

    aget-wide v19, v7, v2

    sub-long v7, v17, v19

    .line 125
    sub-long v10, p0, v17

    .line 126
    if-lt v9, v12, :cond_d0

    cmp-long v9, v7, v13

    if-lez v9, :cond_d0

    const-wide/16 v17, 0xa0

    cmp-long v9, v7, v17

    if-gez v9, :cond_d0

    cmp-long v9, v10, v13

    if-lez v9, :cond_d0

    const-wide/16 v13, 0x3c

    cmp-long v9, v10, v13

    if-gtz v9, :cond_d0

    .line 127
    long-to-float v9, v10

    long-to-float v7, v7

    div-float/2addr v9, v7

    .line 128
    sget-object v7, Lwq/facemask/MaskPose;->CX:[F

    aget v8, v7, v5

    aget v7, v7, v2

    sub-float v7, v8, v7

    mul-float v7, v7, v9

    add-float/2addr v8, v7

    aput v8, v0, v3

    .line 129
    sget-object v3, Lwq/facemask/MaskPose;->CY:[F

    aget v7, v3, v5

    aget v3, v3, v2

    sub-float v3, v7, v3

    mul-float v3, v3, v9

    add-float/2addr v7, v3

    aput v7, v0, v16

    .line 130
    sget-object v3, Lwq/facemask/MaskPose;->HW:[F

    aget v7, v3, v5

    aget v3, v3, v2

    sub-float v3, v7, v3

    mul-float v3, v3, v9

    add-float/2addr v7, v3

    aput v7, v0, v12

    .line 131
    sget-object v3, Lwq/facemask/MaskPose;->ROLL:[F

    aget v7, v3, v5

    aget v3, v3, v2

    sub-float v3, v7, v3

    mul-float v3, v3, v9

    add-float/2addr v7, v3

    const/4 v3, 0x3

    aput v7, v0, v3

    .line 132
    sget-object v3, Lwq/facemask/MaskPose;->YAW:[F

    aget v7, v3, v5

    aget v3, v3, v2

    sub-float v3, v7, v3

    mul-float v3, v3, v9

    add-float/2addr v7, v3

    aput v7, v0, v6

    .line 133
    sget-object v3, Lwq/facemask/MaskPose;->PITCH:[F

    aget v6, v3, v5

    aget v3, v3, v2

    sub-float v3, v6, v3

    mul-float v3, v3, v9

    add-float/2addr v6, v3

    aput v6, v0, v4

    .line 134
    sget-object v3, Lwq/facemask/MaskPose;->FADE:[F

    aget v4, v3, v5

    aget v2, v3, v2

    sub-float v2, v4, v2

    mul-float v2, v2, v9

    add-float/2addr v4, v2

    const/4 v2, 0x6

    aput v4, v0, v2

    .line 135
    cmpg-float v3, v4, v15

    if-gez v3, :cond_ca

    .line 136
    aput v15, v0, v2

    .line 138
    :cond_ca
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_ce
    .catchall {:try_start_42 .. :try_end_ce} :catchall_17b

    monitor-exit v1

    return v0

    .line 140
    :cond_d0
    :try_start_d0
    invoke-static {v5, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 141
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_d7
    .catchall {:try_start_d0 .. :try_end_d7} :catchall_17b

    monitor-exit v1

    return v0

    .line 143
    :cond_d9
    if-ne v7, v8, :cond_e4

    .line 144
    :try_start_db
    invoke-static {v7, v0}, Lwq/facemask/MaskPose;->copy(I[F)V

    .line 145
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_e2
    .catchall {:try_start_db .. :try_end_e2} :catchall_17b

    monitor-exit v1

    return v0

    .line 148
    :cond_e4
    :try_start_e4
    sget-object v2, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v9, v2, v8

    aget-wide v17, v2, v7

    sub-long v9, v9, v17

    .line 149
    cmp-long v2, v9, v13

    if-lez v2, :cond_f6

    sub-long v13, p0, v17

    long-to-float v2, v13

    long-to-float v5, v9

    div-float/2addr v2, v5

    goto :goto_f7

    :cond_f6
    const/4 v2, 0x0

    .line 150
    :goto_f7
    cmpg-float v5, v2, v15

    if-gez v5, :cond_fd

    .line 151
    nop

    .line 152
    goto :goto_105

    :cond_fd
    const/high16 v15, 0x3f800000    # 1.0f

    cmpl-float v5, v2, v15

    if-lez v5, :cond_104

    .line 153
    goto :goto_105

    .line 152
    :cond_104
    move v15, v2

    .line 155
    :goto_105
    sget-object v2, Lwq/facemask/MaskPose;->CX:[F

    aget v5, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v5

    mul-float v2, v2, v15

    add-float/2addr v5, v2

    aput v5, v0, v3

    .line 156
    sget-object v2, Lwq/facemask/MaskPose;->CY:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    aput v3, v0, v16

    .line 157
    sget-object v2, Lwq/facemask/MaskPose;->HW:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    aput v3, v0, v12

    .line 158
    sget-object v2, Lwq/facemask/MaskPose;->ROLL:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    const/4 v2, 0x3

    aput v3, v0, v2

    .line 159
    sget-object v2, Lwq/facemask/MaskPose;->YAW:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    aput v3, v0, v6

    .line 160
    sget-object v2, Lwq/facemask/MaskPose;->PITCH:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    aput v3, v0, v4

    .line 161
    sget-object v2, Lwq/facemask/MaskPose;->FADE:[F

    aget v3, v2, v7

    aget v2, v2, v8

    sub-float/2addr v2, v3

    mul-float v2, v2, v15

    add-float/2addr v3, v2

    const/4 v2, 0x6

    aput v3, v0, v2

    .line 162
    invoke-static/range {p2 .. p2}, Lwq/facemask/MaskPose;->drawable([F)Z

    move-result v0
    :try_end_15f
    .catchall {:try_start_e4 .. :try_end_15f} :catchall_17b

    monitor-exit v1

    return v0

    .line 109
    :cond_161
    add-int v9, v4, v6

    :try_start_163
    rem-int/lit8 v9, v9, 0x8

    .line 110
    sget-object v10, Lwq/facemask/MaskPose;->TIME:[J

    aget-wide v11, v10, v9
    :try_end_169
    .catchall {:try_start_163 .. :try_end_169} :catchall_17b

    cmp-long v10, v11, p0

    if-gtz v10, :cond_16e

    .line 111
    move v7, v9

    .line 113
    :cond_16e
    cmp-long v10, v11, p0

    if-ltz v10, :cond_175

    if-ne v8, v2, :cond_175

    .line 114
    move v8, v9

    .line 108
    :cond_175
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_25

    .line 101
    :cond_179
    :goto_179
    monitor-exit v1

    return v3

    .line 99
    :catchall_17b
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized sourceSize()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 50
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->source:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 50
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized version()I
    .registers 2

    const-class v0, Lwq/facemask/MaskPose;

    monitor-enter v0

    .line 54
    :try_start_3
    sget v1, Lwq/facemask/MaskPose;->version:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return v1

    .line 54
    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method
