.class public final Lwq/facemask/TrackSignals;
.super Ljava/lang/Object;
.source "TrackSignals.java"


# static fields
.field private static final INDEX:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final KEYS:[Ljava/lang/String;

.field private static final LOCK:Ljava/lang/Object;

.field private static final SOURCES:[Ljava/lang/String;

.field private static volatile blendshapeMethod:Ljava/lang/reflect/Method;

.field private static volatile categoryName:Ljava/lang/reflect/Method;

.field private static volatile categoryScore:Ljava/lang/reflect/Method;

.field private static volatile emotionsEnabled:Z

.field private static volatile faceScores:Ljava/lang/String;

.field private static volatile flashUntilMs:J

.field private static volatile gestureError:Ljava/lang/String;

.field private static volatile gestureModelPath:Ljava/lang/String;

.field private static volatile gestureModelReady:Z

.field private static volatile gestureName:Ljava/lang/String;

.field private static volatile gestureRawName:Ljava/lang/String;

.field private static volatile gestureRawScore:F

.field private static volatile gestureScore:F

.field private static volatile gesturesEnabled:Z

.field private static volatile handLandmarks:[F

.field private static volatile hudEnabled:Z

.field private static volatile hudText:Ljava/lang/String;

.field private static volatile lastFaceError:Ljava/lang/String;

.field private static volatile optionalGet:Ljava/lang/reflect/Method;

.field private static volatile optionalPresent:Ljava/lang/reflect/Method;

.field private static volatile status:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 21

    .line 26
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/TrackSignals;->LOCK:Ljava/lang/Object;

    .line 28
    nop

    .line 29
    const-string v1, "smileL"

    const-string v2, "smileR"

    const-string v3, "frownL"

    const-string v4, "frownR"

    .line 30
    const-string v5, "browDownL"

    const-string v6, "browDownR"

    const-string v7, "browInnerUp"

    .line 31
    const-string v8, "jawOpen"

    const-string v9, "eyeWideL"

    const-string v10, "eyeWideR"

    .line 32
    const-string v11, "blinkL"

    const-string v12, "blinkR"

    const-string v13, "pucker"

    .line 33
    const-string v14, "sneerL"

    const-string v15, "sneerR"

    const-string v16, "cheekL"

    const-string v17, "cheekR"

    .line 34
    const-string v18, "stretchL"

    const-string v19, "stretchR"

    const-string v20, "mouthClose"

    filled-new-array/range {v1 .. v20}, [Ljava/lang/String;

    move-result-object v0

    .line 28
    sput-object v0, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    .line 37
    nop

    .line 38
    const-string v1, "mouthSmileLeft"

    const-string v2, "mouthSmileRight"

    const-string v3, "mouthFrownLeft"

    const-string v4, "mouthFrownRight"

    .line 39
    const-string v5, "browDownLeft"

    const-string v6, "browDownRight"

    const-string v7, "browInnerUp"

    .line 40
    const-string v8, "jawOpen"

    const-string v9, "eyeWideLeft"

    const-string v10, "eyeWideRight"

    .line 41
    const-string v11, "eyeBlinkLeft"

    const-string v12, "eyeBlinkRight"

    const-string v13, "mouthPucker"

    .line 42
    const-string v14, "noseSneerLeft"

    const-string v15, "noseSneerRight"

    const-string v16, "cheekSquintLeft"

    const-string v17, "cheekSquintRight"

    .line 43
    const-string v18, "mouthStretchLeft"

    const-string v19, "mouthStretchRight"

    const-string v20, "mouthClose"

    filled-new-array/range {v1 .. v20}, [Ljava/lang/String;

    move-result-object v0

    .line 37
    sput-object v0, Lwq/facemask/TrackSignals;->SOURCES:[Ljava/lang/String;

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lwq/facemask/TrackSignals;->INDEX:Ljava/util/Map;

    .line 48
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_6e
    sget-object v2, Lwq/facemask/TrackSignals;->SOURCES:[Ljava/lang/String;

    array-length v3, v2

    if-lt v1, v3, :cond_8a

    .line 57
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureModelPath:Ljava/lang/String;

    .line 60
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 61
    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 64
    sput-object v1, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 67
    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 69
    new-array v0, v0, [F

    sput-object v0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 70
    sput-object v1, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 71
    sput-object v1, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    .line 79
    sput-object v1, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    return-void

    .line 49
    :cond_8a
    sget-object v3, Lwq/facemask/TrackSignals;->INDEX:Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    add-int/lit8 v1, v1, 0x1

    goto :goto_6e
.end method

.method private constructor <init>()V
    .registers 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    return-void
.end method

.method public static clearGesture()V
    .registers 2

    .line 133
    const-string v0, ""

    sput-object v0, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 134
    const/4 v1, 0x0

    sput v1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 135
    sput-object v0, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 136
    sput v1, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 137
    return-void
.end method

.method public static clearHand()V
    .registers 1

    .line 166
    const/4 v0, 0x0

    new-array v0, v0, [F

    sput-object v0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 167
    return-void
.end method

.method public static configure(ZZZ)V
    .registers 5

    .line 86
    sget-boolean v0, Lwq/facemask/TrackSignals;->gesturesEnabled:Z

    .line 87
    sput-boolean p0, Lwq/facemask/TrackSignals;->emotionsEnabled:Z

    .line 88
    sput-boolean p1, Lwq/facemask/TrackSignals;->gesturesEnabled:Z

    .line 89
    sput-boolean p2, Lwq/facemask/TrackSignals;->hudEnabled:Z

    .line 90
    const-string v1, ""

    if-nez p0, :cond_e

    .line 91
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 93
    :cond_e
    const/4 p0, 0x0

    if-nez p1, :cond_23

    .line 94
    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 95
    const/4 p1, 0x0

    sput p1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 96
    sput-object v1, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 97
    sput p1, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 98
    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 99
    sput-boolean p0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 100
    new-array p0, p0, [F

    sput-object p0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    goto :goto_2a

    .line 101
    :cond_23
    if-nez v0, :cond_2a

    .line 103
    sput-boolean p0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 104
    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    goto :goto_2b

    .line 101
    :cond_2a
    :goto_2a
    nop

    .line 106
    :goto_2b
    if-nez p2, :cond_2f

    .line 107
    sput-object v1, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 109
    :cond_2f
    return-void
.end method

.method public static emotionsEnabled()Z
    .registers 1

    .line 120
    sget-boolean v0, Lwq/facemask/TrackSignals;->emotionsEnabled:Z

    return v0
.end method

.method public static flashAlpha()F
    .registers 5

    .line 331
    sget-wide v0, Lwq/facemask/TrackSignals;->flashUntilMs:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 332
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_f

    .line 333
    const/4 v0, 0x0

    return v0

    .line 335
    :cond_f
    long-to-float v0, v0

    const/high16 v1, 0x43820000    # 260.0f

    div-float/2addr v0, v1

    .line 336
    const v1, 0x3f59999a    # 0.85f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_1d

    .line 337
    const v0, 0x3f59999a    # 0.85f

    .line 339
    :cond_1d
    return v0
.end method

.method public static gestureModelPath()Ljava/lang/String;
    .registers 1

    .line 116
    sget-object v0, Lwq/facemask/TrackSignals;->gestureModelPath:Ljava/lang/String;

    return-object v0
.end method

.method public static gesturesEnabled()Z
    .registers 1

    .line 124
    sget-boolean v0, Lwq/facemask/TrackSignals;->gesturesEnabled:Z

    return v0
.end method

.method public static handLandmarks()[F
    .registers 1

    .line 170
    sget-object v0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    return-object v0
.end method

.method public static hudEnabled()Z
    .registers 1

    .line 128
    sget-boolean v0, Lwq/facemask/TrackSignals;->hudEnabled:Z

    return v0
.end method

.method public static hudText()Ljava/lang/String;
    .registers 1

    .line 315
    sget-object v0, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    return-object v0
.end method

.method public static publishFaceResult(Ljava/lang/Object;)V
    .registers 9

    .line 180
    sget-boolean v0, Lwq/facemask/TrackSignals;->emotionsEnabled:Z

    const-string v1, ""

    if-nez v0, :cond_9

    .line 181
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 182
    return-void

    .line 184
    :cond_9
    if-nez p0, :cond_e

    .line 185
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 186
    return-void

    .line 189
    :cond_e
    :try_start_e
    sget-object v0, Lwq/facemask/TrackSignals;->blendshapeMethod:Ljava/lang/reflect/Method;

    .line 190
    const/4 v2, 0x0

    if-nez v0, :cond_21

    .line 191
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "faceBlendshapes"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 192
    sput-object v0, Lwq/facemask/TrackSignals;->blendshapeMethod:Ljava/lang/reflect/Method;

    .line 194
    :cond_21
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 195
    if-nez p0, :cond_2c

    .line 196
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 197
    return-void

    .line 199
    :cond_2c
    sget-object v0, Lwq/facemask/TrackSignals;->optionalPresent:Ljava/lang/reflect/Method;

    .line 200
    if-nez v0, :cond_3e

    .line 201
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "isPresent"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 202
    sput-object v0, Lwq/facemask/TrackSignals;->optionalPresent:Ljava/lang/reflect/Method;

    .line 204
    :cond_3e
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 205
    instance-of v3, v0, Ljava/lang/Boolean;

    if-eqz v3, :cond_140

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_52

    goto/16 :goto_140

    .line 209
    :cond_52
    sget-object v0, Lwq/facemask/TrackSignals;->optionalGet:Ljava/lang/reflect/Method;

    .line 210
    if-nez v0, :cond_64

    .line 211
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "get"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 212
    sput-object v0, Lwq/facemask/TrackSignals;->optionalGet:Ljava/lang/reflect/Method;

    .line 214
    :cond_64
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 215
    instance-of v0, p0, Ljava/util/List;

    if-nez v0, :cond_71

    .line 216
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 217
    return-void

    .line 219
    :cond_71
    check-cast p0, Ljava/util/List;

    .line 220
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13d

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljava/util/List;

    if-nez v0, :cond_83

    goto/16 :goto_13d

    .line 224
    :cond_83
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 225
    sget-object v0, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [I

    .line 226
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_92
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_cd

    .line 260
    new-instance p0, Ljava/lang/StringBuilder;

    sget-object v3, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    array-length v3, v3

    mul-int/lit8 v3, v3, 0xc

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 261
    nop

    :goto_a3
    sget-object v3, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    array-length v4, v3

    if-lt v2, v4, :cond_b2

    .line 267
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 268
    sput-object v1, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    .line 269
    goto/16 :goto_171

    .line 262
    :cond_b2
    if-lez v2, :cond_b9

    .line 263
    const/16 v4, 0x2c

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 265
    :cond_b9
    aget-object v3, v3, v2

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x3a

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v4, v0, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 261
    add-int/lit8 v2, v2, 0x1

    goto :goto_a3

    .line 226
    :cond_cd
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 227
    if-nez v3, :cond_d4

    .line 228
    goto :goto_92

    .line 230
    :cond_d4
    sget-object v4, Lwq/facemask/TrackSignals;->categoryName:Ljava/lang/reflect/Method;

    .line 231
    if-nez v4, :cond_e6

    .line 232
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "categoryName"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 233
    sput-object v4, Lwq/facemask/TrackSignals;->categoryName:Ljava/lang/reflect/Method;

    .line 235
    :cond_e6
    sget-object v5, Lwq/facemask/TrackSignals;->categoryScore:Ljava/lang/reflect/Method;

    .line 236
    if-nez v5, :cond_f8

    .line 237
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "score"

    new-array v7, v2, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 238
    sput-object v5, Lwq/facemask/TrackSignals;->categoryScore:Ljava/lang/reflect/Method;

    .line 240
    :cond_f8
    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 241
    instance-of v6, v4, Ljava/lang/String;

    if-nez v6, :cond_103

    .line 242
    goto :goto_92

    .line 244
    :cond_103
    sget-object v6, Lwq/facemask/TrackSignals;->INDEX:Ljava/util/Map;

    check-cast v4, Ljava/lang/String;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 245
    if-nez v4, :cond_110

    .line 246
    goto :goto_92

    .line 248
    :cond_110
    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v5, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 249
    instance-of v5, v3, Ljava/lang/Number;

    if-nez v5, :cond_11c

    .line 250
    goto/16 :goto_92

    .line 252
    :cond_11c
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/high16 v5, 0x447a0000    # 1000.0f

    mul-float v3, v3, v5

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v3, v5

    float-to-int v3, v3

    .line 253
    if-gez v3, :cond_12f

    .line 254
    nop

    .line 255
    const/4 v3, 0x0

    goto :goto_135

    :cond_12f
    const/16 v5, 0x3e8

    if-le v3, v5, :cond_135

    .line 256
    const/16 v3, 0x3e8

    .line 258
    :cond_135
    :goto_135
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v3, v0, v4

    goto/16 :goto_92

    .line 221
    :cond_13d
    :goto_13d
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 222
    return-void

    .line 206
    :cond_140
    :goto_140
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;
    :try_end_142
    .catchall {:try_start_e .. :try_end_142} :catchall_143

    .line 207
    return-void

    .line 269
    :catchall_143
    move-exception p0

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "face "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 271
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 272
    sget-object v0, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_171

    .line 273
    sput-object p0, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tracking: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 277
    :cond_171
    :goto_171
    return-void
.end method

.method public static publishGesture(Ljava/lang/String;F)V
    .registers 3

    .line 281
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 282
    const-string v0, ""

    sput-object v0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 283
    if-nez p0, :cond_a

    move-object p0, v0

    :cond_a
    sput-object p0, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 284
    const/4 p0, 0x0

    cmpg-float v0, p1, p0

    if-gez v0, :cond_14

    .line 285
    nop

    .line 286
    const/4 p1, 0x0

    goto :goto_1c

    :cond_14
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, p0

    if-lez v0, :cond_1c

    .line 287
    const/high16 p1, 0x3f800000    # 1.0f

    .line 289
    :cond_1c
    :goto_1c
    sput p1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 290
    return-void
.end method

.method public static publishGestureRaw(Ljava/lang/String;F)V
    .registers 3

    .line 141
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 142
    const/4 p0, 0x0

    cmpg-float v0, p1, p0

    if-gez v0, :cond_e

    .line 143
    nop

    .line 144
    const/4 p1, 0x0

    goto :goto_16

    :cond_e
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, p0

    if-lez v0, :cond_16

    .line 145
    const/high16 p1, 0x3f800000    # 1.0f

    .line 147
    :cond_16
    :goto_16
    sput p1, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 148
    return-void
.end method

.method public static publishHand([F)V
    .registers 4

    .line 156
    const/4 v0, 0x0

    if-eqz p0, :cond_11

    array-length v1, p0

    const/16 v2, 0x2a

    if-ge v1, v2, :cond_9

    goto :goto_11

    .line 160
    :cond_9
    new-array v1, v2, [F

    .line 161
    invoke-static {p0, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 162
    sput-object v1, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 163
    return-void

    .line 157
    :cond_11
    :goto_11
    new-array p0, v0, [F

    sput-object p0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 158
    return-void
.end method

.method public static reset()V
    .registers 3

    .line 365
    sget-object v0, Lwq/facemask/TrackSignals;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 366
    :try_start_3
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 367
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 368
    const/4 v1, 0x0

    sput v1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 369
    const-string v2, ""

    sput-object v2, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 370
    sput v1, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 371
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 372
    const/4 v1, 0x0

    sput-boolean v1, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 373
    new-array v1, v1, [F

    sput-object v1, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 374
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    .line 375
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 376
    const-wide/16 v1, 0x0

    sput-wide v1, Lwq/facemask/TrackSignals;->flashUntilMs:J

    .line 377
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    .line 365
    monitor-exit v0

    .line 379
    return-void

    .line 365
    :catchall_31
    move-exception v1

    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_31

    throw v1
.end method

.method public static setGestureError(Ljava/lang/String;)V
    .registers 4

    .line 300
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 301
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 302
    const/4 v2, 0x0

    sput v2, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 303
    sput-object v1, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 304
    sput v2, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 305
    new-array v0, v0, [F

    sput-object v0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 306
    if-nez p0, :cond_15

    move-object p0, v1

    :cond_15
    sput-object p0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 307
    return-void
.end method

.method public static setGestureModelPath(Ljava/lang/String;)V
    .registers 1

    .line 112
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->gestureModelPath:Ljava/lang/String;

    .line 113
    return-void
.end method

.method public static setGestureReady(Z)V
    .registers 1

    .line 293
    sput-boolean p0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 294
    if-eqz p0, :cond_8

    .line 295
    const-string p0, ""

    sput-object p0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 297
    :cond_8
    return-void
.end method

.method public static setHudText(Ljava/lang/String;)V
    .registers 1

    .line 311
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 312
    return-void
.end method

.method public static setStatus(Ljava/lang/String;)V
    .registers 1

    .line 320
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    .line 321
    return-void
.end method

.method public static snapshot()Ljava/lang/String;
    .registers 4

    .line 347
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 348
    const-string v1, "face="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 349
    const-string v2, "|g="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 350
    const-string v2, "|gs="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lwq/facemask/TrackSignals;->gestureScore:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 351
    const-string v2, "|gr="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 352
    const-string v2, "|ge="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 353
    const-string v2, "|gt="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 354
    const-string v2, "|gts="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lwq/facemask/TrackSignals;->gestureRawScore:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 355
    const-string v2, "|gh="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lwq/facemask/TrackSignals;->handLandmarks:[F

    array-length v2, v2

    const/16 v3, 0x2a

    if-lt v2, v3, :cond_6a

    const/4 v2, 0x1

    goto :goto_6b

    :cond_6a
    const/4 v2, 0x0

    :goto_6b
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 356
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static status()Ljava/lang/String;
    .registers 1

    .line 360
    sget-object v0, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    return-object v0
.end method

.method public static triggerFlash(J)V
    .registers 5

    .line 325
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_9

    const-wide/16 p0, 0xdc

    goto :goto_f

    :cond_9
    const-wide/16 v0, 0x5dc

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    .line 326
    :goto_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p0

    sput-wide v0, Lwq/facemask/TrackSignals;->flashUntilMs:J

    .line 327
    return-void
.end method
