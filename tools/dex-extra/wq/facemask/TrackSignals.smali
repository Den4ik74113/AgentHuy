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
    .registers 36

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

    const-string v9, "jawLeft"

    const-string v10, "jawRight"

    .line 32
    const-string v11, "eyeWideL"

    const-string v12, "eyeWideR"

    const-string v13, "eyeSquintL"

    const-string v14, "eyeSquintR"

    .line 33
    const-string v15, "blinkL"

    const-string v16, "blinkR"

    const-string v17, "pucker"

    const-string v18, "mouthFunnel"

    .line 34
    const-string v19, "sneerL"

    const-string v20, "sneerR"

    const-string v21, "cheekL"

    const-string v22, "cheekR"

    const-string v23, "cheekPuff"

    .line 35
    const-string v24, "stretchL"

    const-string v25, "stretchR"

    const-string v26, "upperUpL"

    const-string v27, "upperUpR"

    .line 36
    const-string v28, "dimpleL"

    const-string v29, "dimpleR"

    const-string v30, "shrugUpper"

    const-string v31, "shrugLower"

    .line 37
    const-string v32, "rollLower"

    const-string v33, "rollUpper"

    const-string v34, "tongueOut"

    const-string v35, "mouthClose"

    filled-new-array/range {v1 .. v35}, [Ljava/lang/String;

    move-result-object v0

    .line 28
    sput-object v0, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    .line 40
    nop

    .line 41
    const-string v1, "mouthSmileLeft"

    const-string v2, "mouthSmileRight"

    const-string v3, "mouthFrownLeft"

    const-string v4, "mouthFrownRight"

    .line 42
    const-string v5, "browDownLeft"

    const-string v6, "browDownRight"

    const-string v7, "browInnerUp"

    .line 43
    const-string v8, "jawOpen"

    const-string v9, "jawLeft"

    const-string v10, "jawRight"

    .line 44
    const-string v11, "eyeWideLeft"

    const-string v12, "eyeWideRight"

    const-string v13, "eyeSquintLeft"

    const-string v14, "eyeSquintRight"

    .line 45
    const-string v15, "eyeBlinkLeft"

    const-string v16, "eyeBlinkRight"

    const-string v17, "mouthPucker"

    const-string v18, "mouthFunnel"

    .line 46
    const-string v19, "noseSneerLeft"

    const-string v20, "noseSneerRight"

    const-string v21, "cheekSquintLeft"

    const-string v22, "cheekSquintRight"

    .line 47
    const-string v23, "cheekPuff"

    .line 48
    const-string v24, "mouthStretchLeft"

    const-string v25, "mouthStretchRight"

    .line 49
    const-string v26, "mouthUpperUpLeft"

    const-string v27, "mouthUpperUpRight"

    .line 50
    const-string v28, "mouthDimpleLeft"

    const-string v29, "mouthDimpleRight"

    .line 51
    const-string v30, "mouthShrugUpper"

    const-string v31, "mouthShrugLower"

    .line 52
    const-string v32, "mouthRollLower"

    const-string v33, "mouthRollUpper"

    const-string v34, "tongueOut"

    const-string v35, "mouthClose"

    filled-new-array/range {v1 .. v35}, [Ljava/lang/String;

    move-result-object v0

    .line 40
    sput-object v0, Lwq/facemask/TrackSignals;->SOURCES:[Ljava/lang/String;

    .line 55
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lwq/facemask/TrackSignals;->INDEX:Ljava/util/Map;

    .line 57
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_aa
    sget-object v2, Lwq/facemask/TrackSignals;->SOURCES:[Ljava/lang/String;

    array-length v3, v2

    if-lt v1, v3, :cond_c6

    .line 66
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureModelPath:Ljava/lang/String;

    .line 69
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 70
    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 73
    sput-object v1, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 76
    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 78
    new-array v0, v0, [F

    sput-object v0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 79
    sput-object v1, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 80
    sput-object v1, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    .line 88
    sput-object v1, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    return-void

    .line 58
    :cond_c6
    sget-object v3, Lwq/facemask/TrackSignals;->INDEX:Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    add-int/lit8 v1, v1, 0x1

    goto :goto_aa
.end method

.method private constructor <init>()V
    .registers 1

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    return-void
.end method

.method public static clearGesture()V
    .registers 2

    .line 142
    const-string v0, ""

    sput-object v0, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 143
    const/4 v1, 0x0

    sput v1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 144
    sput-object v0, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 145
    sput v1, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 146
    return-void
.end method

.method public static clearHand()V
    .registers 1

    .line 175
    const/4 v0, 0x0

    new-array v0, v0, [F

    sput-object v0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 176
    return-void
.end method

.method public static configure(ZZZ)V
    .registers 5

    .line 95
    sget-boolean v0, Lwq/facemask/TrackSignals;->gesturesEnabled:Z

    .line 96
    sput-boolean p0, Lwq/facemask/TrackSignals;->emotionsEnabled:Z

    .line 97
    sput-boolean p1, Lwq/facemask/TrackSignals;->gesturesEnabled:Z

    .line 98
    sput-boolean p2, Lwq/facemask/TrackSignals;->hudEnabled:Z

    .line 99
    const-string v1, ""

    if-nez p0, :cond_e

    .line 100
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 102
    :cond_e
    const/4 p0, 0x0

    if-nez p1, :cond_23

    .line 103
    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 104
    const/4 p1, 0x0

    sput p1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 105
    sput-object v1, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 106
    sput p1, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 107
    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 108
    sput-boolean p0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 109
    new-array p0, p0, [F

    sput-object p0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    goto :goto_2a

    .line 110
    :cond_23
    if-nez v0, :cond_2a

    .line 112
    sput-boolean p0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 113
    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    goto :goto_2b

    .line 110
    :cond_2a
    :goto_2a
    nop

    .line 115
    :goto_2b
    if-nez p2, :cond_2f

    .line 116
    sput-object v1, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 118
    :cond_2f
    return-void
.end method

.method public static emotionsEnabled()Z
    .registers 1

    .line 129
    sget-boolean v0, Lwq/facemask/TrackSignals;->emotionsEnabled:Z

    return v0
.end method

.method public static flashAlpha()F
    .registers 5

    .line 340
    sget-wide v0, Lwq/facemask/TrackSignals;->flashUntilMs:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 341
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_f

    .line 342
    const/4 v0, 0x0

    return v0

    .line 344
    :cond_f
    long-to-float v0, v0

    const/high16 v1, 0x43820000    # 260.0f

    div-float/2addr v0, v1

    .line 345
    const v1, 0x3f59999a    # 0.85f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_1d

    .line 346
    const v0, 0x3f59999a    # 0.85f

    .line 348
    :cond_1d
    return v0
.end method

.method public static gestureModelPath()Ljava/lang/String;
    .registers 1

    .line 125
    sget-object v0, Lwq/facemask/TrackSignals;->gestureModelPath:Ljava/lang/String;

    return-object v0
.end method

.method public static gesturesEnabled()Z
    .registers 1

    .line 133
    sget-boolean v0, Lwq/facemask/TrackSignals;->gesturesEnabled:Z

    return v0
.end method

.method public static handLandmarks()[F
    .registers 1

    .line 179
    sget-object v0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    return-object v0
.end method

.method public static hudEnabled()Z
    .registers 1

    .line 137
    sget-boolean v0, Lwq/facemask/TrackSignals;->hudEnabled:Z

    return v0
.end method

.method public static hudText()Ljava/lang/String;
    .registers 1

    .line 324
    sget-object v0, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    return-object v0
.end method

.method public static publishFaceResult(Ljava/lang/Object;)V
    .registers 9

    .line 189
    sget-boolean v0, Lwq/facemask/TrackSignals;->emotionsEnabled:Z

    const-string v1, ""

    if-nez v0, :cond_9

    .line 190
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 191
    return-void

    .line 193
    :cond_9
    if-nez p0, :cond_e

    .line 194
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 195
    return-void

    .line 198
    :cond_e
    :try_start_e
    sget-object v0, Lwq/facemask/TrackSignals;->blendshapeMethod:Ljava/lang/reflect/Method;

    .line 199
    const/4 v2, 0x0

    if-nez v0, :cond_21

    .line 200
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "faceBlendshapes"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 201
    sput-object v0, Lwq/facemask/TrackSignals;->blendshapeMethod:Ljava/lang/reflect/Method;

    .line 203
    :cond_21
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 204
    if-nez p0, :cond_2c

    .line 205
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 206
    return-void

    .line 208
    :cond_2c
    sget-object v0, Lwq/facemask/TrackSignals;->optionalPresent:Ljava/lang/reflect/Method;

    .line 209
    if-nez v0, :cond_3e

    .line 210
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "isPresent"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 211
    sput-object v0, Lwq/facemask/TrackSignals;->optionalPresent:Ljava/lang/reflect/Method;

    .line 213
    :cond_3e
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 214
    instance-of v3, v0, Ljava/lang/Boolean;

    if-eqz v3, :cond_140

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_52

    goto/16 :goto_140

    .line 218
    :cond_52
    sget-object v0, Lwq/facemask/TrackSignals;->optionalGet:Ljava/lang/reflect/Method;

    .line 219
    if-nez v0, :cond_64

    .line 220
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "get"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 221
    sput-object v0, Lwq/facemask/TrackSignals;->optionalGet:Ljava/lang/reflect/Method;

    .line 223
    :cond_64
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 224
    instance-of v0, p0, Ljava/util/List;

    if-nez v0, :cond_71

    .line 225
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 226
    return-void

    .line 228
    :cond_71
    check-cast p0, Ljava/util/List;

    .line 229
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13d

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljava/util/List;

    if-nez v0, :cond_83

    goto/16 :goto_13d

    .line 233
    :cond_83
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 234
    sget-object v0, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [I

    .line 235
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_92
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_cd

    .line 269
    new-instance p0, Ljava/lang/StringBuilder;

    sget-object v3, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    array-length v3, v3

    mul-int/lit8 v3, v3, 0xc

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 270
    nop

    :goto_a3
    sget-object v3, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    array-length v4, v3

    if-lt v2, v4, :cond_b2

    .line 276
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 277
    sput-object v1, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    .line 278
    goto/16 :goto_171

    .line 271
    :cond_b2
    if-lez v2, :cond_b9

    .line 272
    const/16 v4, 0x2c

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 274
    :cond_b9
    aget-object v3, v3, v2

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x3a

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v4, v0, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 270
    add-int/lit8 v2, v2, 0x1

    goto :goto_a3

    .line 235
    :cond_cd
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 236
    if-nez v3, :cond_d4

    .line 237
    goto :goto_92

    .line 239
    :cond_d4
    sget-object v4, Lwq/facemask/TrackSignals;->categoryName:Ljava/lang/reflect/Method;

    .line 240
    if-nez v4, :cond_e6

    .line 241
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "categoryName"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 242
    sput-object v4, Lwq/facemask/TrackSignals;->categoryName:Ljava/lang/reflect/Method;

    .line 244
    :cond_e6
    sget-object v5, Lwq/facemask/TrackSignals;->categoryScore:Ljava/lang/reflect/Method;

    .line 245
    if-nez v5, :cond_f8

    .line 246
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "score"

    new-array v7, v2, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 247
    sput-object v5, Lwq/facemask/TrackSignals;->categoryScore:Ljava/lang/reflect/Method;

    .line 249
    :cond_f8
    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 250
    instance-of v6, v4, Ljava/lang/String;

    if-nez v6, :cond_103

    .line 251
    goto :goto_92

    .line 253
    :cond_103
    sget-object v6, Lwq/facemask/TrackSignals;->INDEX:Ljava/util/Map;

    check-cast v4, Ljava/lang/String;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 254
    if-nez v4, :cond_110

    .line 255
    goto :goto_92

    .line 257
    :cond_110
    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v5, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 258
    instance-of v5, v3, Ljava/lang/Number;

    if-nez v5, :cond_11c

    .line 259
    goto/16 :goto_92

    .line 261
    :cond_11c
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/high16 v5, 0x447a0000    # 1000.0f

    mul-float v3, v3, v5

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v3, v5

    float-to-int v3, v3

    .line 262
    if-gez v3, :cond_12f

    .line 263
    nop

    .line 264
    const/4 v3, 0x0

    goto :goto_135

    :cond_12f
    const/16 v5, 0x3e8

    if-le v3, v5, :cond_135

    .line 265
    const/16 v3, 0x3e8

    .line 267
    :cond_135
    :goto_135
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v3, v0, v4

    goto/16 :goto_92

    .line 230
    :cond_13d
    :goto_13d
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 231
    return-void

    .line 215
    :cond_140
    :goto_140
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;
    :try_end_142
    .catchall {:try_start_e .. :try_end_142} :catchall_143

    .line 216
    return-void

    .line 278
    :catchall_143
    move-exception p0

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "face "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 280
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 281
    sget-object v0, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_171

    .line 282
    sput-object p0, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    .line 283
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tracking: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 286
    :cond_171
    :goto_171
    return-void
.end method

.method public static publishGesture(Ljava/lang/String;F)V
    .registers 3

    .line 290
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 291
    const-string v0, ""

    sput-object v0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 292
    if-nez p0, :cond_a

    move-object p0, v0

    :cond_a
    sput-object p0, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 293
    const/4 p0, 0x0

    cmpg-float v0, p1, p0

    if-gez v0, :cond_14

    .line 294
    nop

    .line 295
    const/4 p1, 0x0

    goto :goto_1c

    :cond_14
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, p0

    if-lez v0, :cond_1c

    .line 296
    const/high16 p1, 0x3f800000    # 1.0f

    .line 298
    :cond_1c
    :goto_1c
    sput p1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 299
    return-void
.end method

.method public static publishGestureRaw(Ljava/lang/String;F)V
    .registers 3

    .line 150
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 151
    const/4 p0, 0x0

    cmpg-float v0, p1, p0

    if-gez v0, :cond_e

    .line 152
    nop

    .line 153
    const/4 p1, 0x0

    goto :goto_16

    :cond_e
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, p0

    if-lez v0, :cond_16

    .line 154
    const/high16 p1, 0x3f800000    # 1.0f

    .line 156
    :cond_16
    :goto_16
    sput p1, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 157
    return-void
.end method

.method public static publishHand([F)V
    .registers 4

    .line 165
    const/4 v0, 0x0

    if-eqz p0, :cond_11

    array-length v1, p0

    const/16 v2, 0x2a

    if-ge v1, v2, :cond_9

    goto :goto_11

    .line 169
    :cond_9
    new-array v1, v2, [F

    .line 170
    invoke-static {p0, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 171
    sput-object v1, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 172
    return-void

    .line 166
    :cond_11
    :goto_11
    new-array p0, v0, [F

    sput-object p0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 167
    return-void
.end method

.method public static reset()V
    .registers 3

    .line 374
    sget-object v0, Lwq/facemask/TrackSignals;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 375
    :try_start_3
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 376
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 377
    const/4 v1, 0x0

    sput v1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 378
    const-string v2, ""

    sput-object v2, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 379
    sput v1, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 380
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 381
    const/4 v1, 0x0

    sput-boolean v1, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 382
    new-array v1, v1, [F

    sput-object v1, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 383
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    .line 384
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 385
    const-wide/16 v1, 0x0

    sput-wide v1, Lwq/facemask/TrackSignals;->flashUntilMs:J

    .line 386
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    .line 374
    monitor-exit v0

    .line 388
    return-void

    .line 374
    :catchall_31
    move-exception v1

    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_31

    throw v1
.end method

.method public static setGestureError(Ljava/lang/String;)V
    .registers 4

    .line 309
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 310
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 311
    const/4 v2, 0x0

    sput v2, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 312
    sput-object v1, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    .line 313
    sput v2, Lwq/facemask/TrackSignals;->gestureRawScore:F

    .line 314
    new-array v0, v0, [F

    sput-object v0, Lwq/facemask/TrackSignals;->handLandmarks:[F

    .line 315
    if-nez p0, :cond_15

    move-object p0, v1

    :cond_15
    sput-object p0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 316
    return-void
.end method

.method public static setGestureModelPath(Ljava/lang/String;)V
    .registers 1

    .line 121
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->gestureModelPath:Ljava/lang/String;

    .line 122
    return-void
.end method

.method public static setGestureReady(Z)V
    .registers 1

    .line 302
    sput-boolean p0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 303
    if-eqz p0, :cond_8

    .line 304
    const-string p0, ""

    sput-object p0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 306
    :cond_8
    return-void
.end method

.method public static setHudText(Ljava/lang/String;)V
    .registers 1

    .line 320
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 321
    return-void
.end method

.method public static setStatus(Ljava/lang/String;)V
    .registers 1

    .line 329
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    .line 330
    return-void
.end method

.method public static snapshot()Ljava/lang/String;
    .registers 4

    .line 356
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 357
    const-string v1, "face="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 358
    const-string v2, "|g="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 359
    const-string v2, "|gs="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lwq/facemask/TrackSignals;->gestureScore:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 360
    const-string v2, "|gr="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 361
    const-string v2, "|ge="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 362
    const-string v2, "|gt="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lwq/facemask/TrackSignals;->gestureRawName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 363
    const-string v2, "|gts="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lwq/facemask/TrackSignals;->gestureRawScore:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 364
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

    .line 365
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static status()Ljava/lang/String;
    .registers 1

    .line 369
    sget-object v0, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    return-object v0
.end method

.method public static triggerFlash(J)V
    .registers 5

    .line 334
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_9

    const-wide/16 p0, 0xdc

    goto :goto_f

    :cond_9
    const-wide/16 v0, 0x5dc

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    .line 335
    :goto_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p0

    sput-wide v0, Lwq/facemask/TrackSignals;->flashUntilMs:J

    .line 336
    return-void
.end method
