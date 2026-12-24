.class public final Lwq/facemask/TrackSignals;
.super Ljava/lang/Object;
.source "TrackSignals.java"


# static fields
.field public static final GESTURE_TTL_MS:J = 0x226L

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

.field private static volatile gestureStampMs:J

.field private static volatile gesturesEnabled:Z

.field private static volatile handLandmarks:[F

.field private static volatile handStampMs:J

.field private static volatile hudEnabled:Z

.field private static volatile hudText:Ljava/lang/String;

.field private static volatile lastFaceError:Ljava/lang/String;

.field private static volatile optionalGet:Ljava/lang/reflect/Method;

.field private static volatile optionalPresent:Ljava/lang/reflect/Method;

.field private static volatile status:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 36

    .line 26
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/TrackSignals;->LOCK:Ljava/lang/Object;

    .line 35
    nop

    .line 36
    nop

    .line 37
    nop

    .line 38
    nop

    .line 39
    nop

    .line 40
    nop

    .line 41
    nop

    .line 42
    nop

    .line 43
    nop

    .line 44
    const-string v34, "tongueOut"

    const-string v35, "mouthClose"

    const-string v1, "smileL"

    const-string v2, "smileR"

    const-string v3, "frownL"

    const-string v4, "frownR"

    const-string v5, "browDownL"

    const-string v6, "browDownR"

    const-string v7, "browInnerUp"

    const-string v8, "jawOpen"

    const-string v9, "jawLeft"

    const-string v10, "jawRight"

    const-string v11, "eyeWideL"

    const-string v12, "eyeWideR"

    const-string v13, "eyeSquintL"

    const-string v14, "eyeSquintR"

    const-string v15, "blinkL"

    const-string v16, "blinkR"

    const-string v17, "pucker"

    const-string v18, "mouthFunnel"

    const-string v19, "sneerL"

    const-string v20, "sneerR"

    const-string v21, "cheekL"

    const-string v22, "cheekR"

    const-string v23, "cheekPuff"

    const-string v24, "stretchL"

    const-string v25, "stretchR"

    const-string v26, "upperUpL"

    const-string v27, "upperUpR"

    const-string v28, "dimpleL"

    const-string v29, "dimpleR"

    const-string v30, "shrugUpper"

    const-string v31, "shrugLower"

    const-string v32, "rollLower"

    const-string v33, "rollUpper"

    filled-new-array/range {v1 .. v35}, [Ljava/lang/String;

    move-result-object v0

    .line 35
    sput-object v0, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    .line 47
    nop

    .line 48
    nop

    .line 49
    nop

    .line 50
    nop

    .line 51
    nop

    .line 52
    nop

    .line 53
    nop

    .line 54
    nop

    .line 55
    nop

    .line 56
    nop

    .line 57
    nop

    .line 58
    nop

    .line 59
    const-string v34, "tongueOut"

    const-string v35, "mouthClose"

    const-string v1, "mouthSmileLeft"

    const-string v2, "mouthSmileRight"

    const-string v3, "mouthFrownLeft"

    const-string v4, "mouthFrownRight"

    const-string v5, "browDownLeft"

    const-string v6, "browDownRight"

    const-string v7, "browInnerUp"

    const-string v8, "jawOpen"

    const-string v9, "jawLeft"

    const-string v10, "jawRight"

    const-string v11, "eyeWideLeft"

    const-string v12, "eyeWideRight"

    const-string v13, "eyeSquintLeft"

    const-string v14, "eyeSquintRight"

    const-string v15, "eyeBlinkLeft"

    const-string v16, "eyeBlinkRight"

    const-string v17, "mouthPucker"

    const-string v18, "mouthFunnel"

    const-string v19, "noseSneerLeft"

    const-string v20, "noseSneerRight"

    const-string v21, "cheekSquintLeft"

    const-string v22, "cheekSquintRight"

    const-string v23, "cheekPuff"

    const-string v24, "mouthStretchLeft"

    const-string v25, "mouthStretchRight"

    const-string v26, "mouthUpperUpLeft"

    const-string v27, "mouthUpperUpRight"

    const-string v28, "mouthDimpleLeft"

    const-string v29, "mouthDimpleRight"

    const-string v30, "mouthShrugUpper"

    const-string v31, "mouthShrugLower"

    const-string v32, "mouthRollLower"

    const-string v33, "mouthRollUpper"

    filled-new-array/range {v1 .. v35}, [Ljava/lang/String;

    move-result-object v0

    .line 47
    sput-object v0, Lwq/facemask/TrackSignals;->SOURCES:[Ljava/lang/String;

    .line 62
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lwq/facemask/TrackSignals;->INDEX:Ljava/util/Map;

    .line 64
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_bd
    sget-object v2, Lwq/facemask/TrackSignals;->SOURCES:[Ljava/lang/String;

    array-length v2, v2

    if-lt v1, v2, :cond_d9

    .line 73
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureModelPath:Ljava/lang/String;

    .line 76
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 77
    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 82
    sput-object v1, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 85
    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 87
    new-array v0, v0, [F

    sput-object v0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 90
    sput-object v1, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 91
    sput-object v1, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    .line 99
    sput-object v1, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    return-void

    .line 65
    :cond_d9
    sget-object v2, Lwq/facemask/TrackSignals;->INDEX:Ljava/util/Map;

    sget-object v3, Lwq/facemask/TrackSignals;->SOURCES:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    add-int/lit8 v1, v1, 0x1

    goto :goto_bd
.end method

.method private constructor <init>()V
    .registers 1

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    return-void
.end method

.method public static clearGesture()V
    .registers 4

    .line 159
    const-string v0, ""

    sput-object v0, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 160
    const/4 v1, 0x0

    sput v1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 161
    const-wide/16 v2, 0x0

    sput-wide v2, Lwq/facemask/TrackSignals;->gestureStampMs:J

    .line 162
    sput-object v0, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 163
    sput v1, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 164
    return-void
.end method

.method public static clearHand()V
    .registers 2

    .line 195
    const/4 v0, 0x0

    new-array v0, v0, [F

    sput-object v0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 196
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/TrackSignals;->handStampMs:J

    .line 197
    return-void
.end method

.method public static configure(ZZZ)V
    .registers 7

    .line 106
    sget-boolean v0, Lwq/facemask/TrackSignals;->gesturesEnabled:Z

    .line 107
    sput-boolean p0, Lwq/facemask/TrackSignals;->emotionsEnabled:Z

    .line 108
    sput-boolean p1, Lwq/facemask/TrackSignals;->gesturesEnabled:Z

    .line 109
    sput-boolean p2, Lwq/facemask/TrackSignals;->hudEnabled:Z

    .line 110
    const-string v1, ""

    if-nez p0, :cond_e

    .line 111
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 113
    :cond_e
    const/4 p0, 0x0

    if-nez p1, :cond_29

    .line 114
    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 115
    const/4 p1, 0x0

    sput p1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 116
    const-wide/16 v2, 0x0

    sput-wide v2, Lwq/facemask/TrackSignals;->gestureStampMs:J

    .line 117
    sput-object v1, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 118
    sput p1, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 119
    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 120
    sput-boolean p0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 121
    new-array p0, p0, [F

    sput-object p0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 122
    sput-wide v2, Lwq/facemask/TrackSignals;->handStampMs:J

    goto :goto_30

    .line 123
    :cond_29
    if-nez v0, :cond_30

    .line 125
    sput-boolean p0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 126
    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    goto :goto_31

    .line 123
    :cond_30
    :goto_30
    nop

    .line 128
    :goto_31
    if-nez p2, :cond_35

    .line 129
    sput-object v1, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 131
    :cond_35
    return-void
.end method

.method public static emotionsEnabled()Z
    .registers 1

    .line 146
    sget-boolean v0, Lwq/facemask/TrackSignals;->emotionsEnabled:Z

    return v0
.end method

.method public static flashAlpha()F
    .registers 5

    .line 368
    sget-wide v0, Lwq/facemask/TrackSignals;->flashUntilMs:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 369
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_f

    .line 370
    const/4 v0, 0x0

    return v0

    .line 372
    :cond_f
    long-to-float v0, v0

    const/high16 v1, 0x43820000    # 260.0f

    div-float/2addr v0, v1

    .line 373
    const v1, 0x3f59999a    # 0.85f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_1d

    .line 374
    const v0, 0x3f59999a    # 0.85f

    .line 376
    :cond_1d
    return v0
.end method

.method public static gestureError()Ljava/lang/String;
    .registers 1

    .line 142
    sget-object v0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    return-object v0
.end method

.method public static gestureModelPath()Ljava/lang/String;
    .registers 1

    .line 138
    sget-object v0, Lwq/facemask/TrackSignals;->gestureModelPath:Ljava/lang/String;

    return-object v0
.end method

.method public static gesturesEnabled()Z
    .registers 1

    .line 150
    sget-boolean v0, Lwq/facemask/TrackSignals;->gesturesEnabled:Z

    return v0
.end method

.method public static handLandmarks()[F
    .registers 1

    .line 200
    sget-object v0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    return-object v0
.end method

.method public static handStampMs()J
    .registers 2

    .line 204
    sget-wide v0, Lwq/facemask/TrackSignals;->handStampMs:J

    return-wide v0
.end method

.method public static hudEnabled()Z
    .registers 1

    .line 154
    sget-boolean v0, Lwq/facemask/TrackSignals;->hudEnabled:Z

    return v0
.end method

.method public static hudText()Ljava/lang/String;
    .registers 1

    .line 352
    sget-object v0, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    return-object v0
.end method

.method public static publishFaceResult(Ljava/lang/Object;)V
    .registers 9

    .line 214
    sget-boolean v0, Lwq/facemask/TrackSignals;->emotionsEnabled:Z

    const-string v1, ""

    if-nez v0, :cond_9

    .line 215
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 216
    return-void

    .line 218
    :cond_9
    if-nez p0, :cond_e

    .line 219
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 220
    return-void

    .line 223
    :cond_e
    :try_start_e
    sget-object v0, Lwq/facemask/TrackSignals;->blendshapeMethod:Ljava/lang/reflect/Method;

    .line 224
    const/4 v2, 0x0

    if-nez v0, :cond_21

    .line 225
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "faceBlendshapes"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 226
    sput-object v0, Lwq/facemask/TrackSignals;->blendshapeMethod:Ljava/lang/reflect/Method;

    .line 228
    :cond_21
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 229
    if-nez p0, :cond_2c

    .line 230
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 231
    return-void

    .line 233
    :cond_2c
    sget-object v0, Lwq/facemask/TrackSignals;->optionalPresent:Ljava/lang/reflect/Method;

    .line 234
    if-nez v0, :cond_3e

    .line 235
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "isPresent"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 236
    sput-object v0, Lwq/facemask/TrackSignals;->optionalPresent:Ljava/lang/reflect/Method;

    .line 238
    :cond_3e
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 239
    instance-of v3, v0, Ljava/lang/Boolean;

    if-eqz v3, :cond_142

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_52

    goto/16 :goto_142

    .line 243
    :cond_52
    sget-object v0, Lwq/facemask/TrackSignals;->optionalGet:Ljava/lang/reflect/Method;

    .line 244
    if-nez v0, :cond_64

    .line 245
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "get"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 246
    sput-object v0, Lwq/facemask/TrackSignals;->optionalGet:Ljava/lang/reflect/Method;

    .line 248
    :cond_64
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 249
    instance-of v0, p0, Ljava/util/List;

    if-nez v0, :cond_71

    .line 250
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 251
    return-void

    .line 253
    :cond_71
    check-cast p0, Ljava/util/List;

    .line 254
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13f

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljava/util/List;

    if-nez v0, :cond_83

    goto/16 :goto_13f

    .line 258
    :cond_83
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 259
    sget-object v0, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [I

    .line 260
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_92
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_cf

    .line 294
    new-instance p0, Ljava/lang/StringBuilder;

    sget-object v3, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    array-length v3, v3

    mul-int/lit8 v3, v3, 0xc

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 295
    nop

    :goto_a3
    sget-object v3, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    array-length v3, v3

    if-lt v2, v3, :cond_b2

    .line 301
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 302
    sput-object v1, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    .line 303
    goto/16 :goto_173

    .line 296
    :cond_b2
    if-lez v2, :cond_b9

    .line 297
    const/16 v3, 0x2c

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 299
    :cond_b9
    sget-object v3, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x3a

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v4, v0, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 295
    add-int/lit8 v2, v2, 0x1

    goto :goto_a3

    .line 260
    :cond_cf
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 261
    if-nez v3, :cond_d6

    .line 262
    goto :goto_92

    .line 264
    :cond_d6
    sget-object v4, Lwq/facemask/TrackSignals;->categoryName:Ljava/lang/reflect/Method;

    .line 265
    if-nez v4, :cond_e8

    .line 266
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "categoryName"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 267
    sput-object v4, Lwq/facemask/TrackSignals;->categoryName:Ljava/lang/reflect/Method;

    .line 269
    :cond_e8
    sget-object v5, Lwq/facemask/TrackSignals;->categoryScore:Ljava/lang/reflect/Method;

    .line 270
    if-nez v5, :cond_fa

    .line 271
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "score"

    new-array v7, v2, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 272
    sput-object v5, Lwq/facemask/TrackSignals;->categoryScore:Ljava/lang/reflect/Method;

    .line 274
    :cond_fa
    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 275
    instance-of v6, v4, Ljava/lang/String;

    if-nez v6, :cond_105

    .line 276
    goto :goto_92

    .line 278
    :cond_105
    sget-object v6, Lwq/facemask/TrackSignals;->INDEX:Ljava/util/Map;

    check-cast v4, Ljava/lang/String;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 279
    if-nez v4, :cond_112

    .line 280
    goto :goto_92

    .line 282
    :cond_112
    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v5, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 283
    instance-of v5, v3, Ljava/lang/Number;

    if-nez v5, :cond_11e

    .line 284
    goto/16 :goto_92

    .line 286
    :cond_11e
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/high16 v5, 0x447a0000    # 1000.0f

    mul-float v3, v3, v5

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v3, v5

    float-to-int v3, v3

    .line 287
    if-gez v3, :cond_131

    .line 288
    nop

    .line 289
    const/4 v3, 0x0

    goto :goto_137

    :cond_131
    const/16 v5, 0x3e8

    if-le v3, v5, :cond_137

    .line 290
    const/16 v3, 0x3e8

    .line 292
    :cond_137
    :goto_137
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v3, v0, v4

    goto/16 :goto_92

    .line 255
    :cond_13f
    :goto_13f
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 256
    return-void

    .line 240
    :cond_142
    :goto_142
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;
    :try_end_144
    .catchall {:try_start_e .. :try_end_144} :catchall_145

    .line 241
    return-void

    .line 303
    :catchall_145
    move-exception p0

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "face "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 305
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 306
    sget-object v0, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_173

    .line 307
    sput-object p0, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tracking: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 311
    :cond_173
    :goto_173
    return-void
.end method

.method public static publishGesture(Ljava/lang/String;F)V
    .registers 3

    .line 315
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 316
    const-string v0, ""

    sput-object v0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 317
    if-nez p0, :cond_a

    move-object p0, v0

    :cond_a
    sput-object p0, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 318
    const/4 p0, 0x0

    cmpg-float v0, p1, p0

    if-gez v0, :cond_14

    .line 319
    nop

    .line 320
    const/4 p1, 0x0

    goto :goto_1c

    :cond_14
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, p0

    if-lez v0, :cond_1c

    .line 321
    const/high16 p1, 0x3f800000    # 1.0f

    .line 323
    :cond_1c
    :goto_1c
    sput p1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 324
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sput-wide p0, Lwq/facemask/TrackSignals;->gestureStampMs:J

    .line 325
    return-void
.end method

.method public static publishGestureRaw(Ljava/lang/String;F)V
    .registers 3

    .line 168
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 169
    const/4 p0, 0x0

    cmpg-float v0, p1, p0

    if-gez v0, :cond_e

    .line 170
    nop

    .line 171
    const/4 p1, 0x0

    goto :goto_16

    :cond_e
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, p0

    if-lez v0, :cond_16

    .line 172
    const/high16 p1, 0x3f800000    # 1.0f

    .line 174
    :cond_16
    :goto_16
    sput p1, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 175
    return-void
.end method

.method public static publishHand([F)V
    .registers 4

    .line 183
    const/4 v0, 0x0

    if-eqz p0, :cond_17

    array-length v1, p0

    const/16 v2, 0x2a

    if-ge v1, v2, :cond_9

    goto :goto_17

    .line 188
    :cond_9
    new-array v1, v2, [F

    .line 189
    invoke-static {p0, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 190
    sput-object v1, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 191
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/TrackSignals;->handStampMs:J

    .line 192
    return-void

    .line 184
    :cond_17
    :goto_17
    new-array p0, v0, [F

    sput-object p0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 185
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/TrackSignals;->handStampMs:J

    .line 186
    return-void
.end method

.method public static reset()V
    .registers 5

    .line 409
    sget-object v0, Lwq/facemask/TrackSignals;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 410
    :try_start_3
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 411
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 412
    const/4 v1, 0x0

    sput v1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 413
    const-wide/16 v2, 0x0

    sput-wide v2, Lwq/facemask/TrackSignals;->gestureStampMs:J

    .line 414
    const-string v4, ""

    sput-object v4, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 415
    sput v1, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 416
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 417
    const/4 v1, 0x0

    sput-boolean v1, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 418
    new-array v1, v1, [F

    sput-object v1, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 419
    sput-wide v2, Lwq/facemask/TrackSignals;->handStampMs:J

    .line 420
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    .line 421
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 422
    sput-wide v2, Lwq/facemask/TrackSignals;->flashUntilMs:J

    .line 423
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    .line 409
    monitor-exit v0

    .line 425
    return-void

    .line 409
    :catchall_35
    move-exception v1

    monitor-exit v0
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_35

    throw v1
.end method

.method public static setGestureError(Ljava/lang/String;)V
    .registers 6

    .line 335
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 336
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 337
    const/4 v2, 0x0

    sput v2, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 338
    const-wide/16 v3, 0x0

    sput-wide v3, Lwq/facemask/TrackSignals;->gestureStampMs:J

    .line 339
    sput-object v1, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 340
    sput v2, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 341
    new-array v0, v0, [F

    sput-object v0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 342
    sput-wide v3, Lwq/facemask/TrackSignals;->handStampMs:J

    .line 343
    if-nez p0, :cond_1b

    move-object p0, v1

    :cond_1b
    sput-object p0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 344
    return-void
.end method

.method public static setGestureModelPath(Ljava/lang/String;)V
    .registers 1

    .line 134
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->gestureModelPath:Ljava/lang/String;

    .line 135
    return-void
.end method

.method public static setGestureReady(Z)V
    .registers 1

    .line 328
    sput-boolean p0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 329
    if-eqz p0, :cond_8

    .line 330
    const-string p0, ""

    sput-object p0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 332
    :cond_8
    return-void
.end method

.method public static setHudText(Ljava/lang/String;)V
    .registers 1

    .line 348
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 349
    return-void
.end method

.method public static setStatus(Ljava/lang/String;)V
    .registers 1

    .line 357
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    .line 358
    return-void
.end method

.method public static snapshot()Ljava/lang/String;
    .registers 9

    .line 386
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 387
    sget-object v2, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_21

    .line 388
    sget-wide v5, Lwq/facemask/TrackSignals;->gestureStampMs:J

    const-wide/16 v7, 0x0

    cmp-long v2, v5, v7

    if-eqz v2, :cond_1f

    sget-wide v5, Lwq/facemask/TrackSignals;->gestureStampMs:J

    sub-long/2addr v0, v5

    .line 387
    const-wide/16 v5, 0x226

    cmp-long v2, v0, v5

    if-lez v2, :cond_21

    :cond_1f
    const/4 v0, 0x1

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    .line 389
    :goto_22
    if-eqz v0, :cond_27

    const-string v1, ""

    goto :goto_29

    :cond_27
    sget-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 390
    :goto_29
    if-eqz v0, :cond_2d

    const/4 v0, 0x0

    goto :goto_2f

    :cond_2d
    sget v0, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 391
    :goto_2f
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v5, 0x100

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 392
    const-string v5, "face="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 393
    const-string v6, "|g="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 394
    const-string v5, "|gs="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 395
    const-string v1, "|gr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 396
    const-string v1, "|ge="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 397
    const-string v1, "|gt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 398
    const-string v1, "|gts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lwq/facemask/TrackSignals;->gestureRawScore:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 399
    const-string v1, "|gh="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lwq/facemask/TrackSignals;->handLandmarks:[F

    array-length v1, v1

    const/16 v5, 0x2a

    if-lt v1, v5, :cond_94

    goto :goto_95

    :cond_94
    const/4 v3, 0x0

    :goto_95
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 400
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static status()Ljava/lang/String;
    .registers 1

    .line 404
    sget-object v0, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    return-object v0
.end method

.method public static triggerFlash(J)V
    .registers 5

    .line 362
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_9

    const-wide/16 p0, 0xdc

    goto :goto_f

    :cond_9
    const-wide/16 v0, 0x5dc

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    .line 363
    :goto_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p0

    sput-wide v0, Lwq/facemask/TrackSignals;->flashUntilMs:J

    .line 364
    return-void
.end method
