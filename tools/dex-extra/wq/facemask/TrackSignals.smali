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

.field private static volatile gestureScore:F

.field private static volatile gesturesEnabled:Z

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

    :goto_6d
    sget-object v1, Lwq/facemask/TrackSignals;->SOURCES:[Ljava/lang/String;

    array-length v2, v1

    if-lt v0, v2, :cond_83

    .line 57
    const-string v0, ""

    sput-object v0, Lwq/facemask/TrackSignals;->gestureModelPath:Ljava/lang/String;

    .line 60
    sput-object v0, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 61
    sput-object v0, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 64
    sput-object v0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 65
    sput-object v0, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 66
    sput-object v0, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    .line 74
    sput-object v0, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    return-void

    .line 49
    :cond_83
    sget-object v2, Lwq/facemask/TrackSignals;->INDEX:Ljava/util/Map;

    aget-object v1, v1, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    add-int/lit8 v0, v0, 0x1

    goto :goto_6d
.end method

.method private constructor <init>()V
    .registers 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    return-void
.end method

.method public static clearGesture()V
    .registers 1

    .line 125
    const-string v0, ""

    sput-object v0, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 126
    const/4 v0, 0x0

    sput v0, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 127
    return-void
.end method

.method public static configure(ZZZ)V
    .registers 5

    .line 81
    sget-boolean v0, Lwq/facemask/TrackSignals;->gesturesEnabled:Z

    .line 82
    sput-boolean p0, Lwq/facemask/TrackSignals;->emotionsEnabled:Z

    .line 83
    sput-boolean p1, Lwq/facemask/TrackSignals;->gesturesEnabled:Z

    .line 84
    sput-boolean p2, Lwq/facemask/TrackSignals;->hudEnabled:Z

    .line 85
    const-string v1, ""

    if-nez p0, :cond_e

    .line 86
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 88
    :cond_e
    const/4 p0, 0x0

    if-nez p1, :cond_1b

    .line 89
    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 90
    const/4 p1, 0x0

    sput p1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 91
    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 92
    sput-boolean p0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    goto :goto_22

    .line 93
    :cond_1b
    if-nez v0, :cond_22

    .line 95
    sput-boolean p0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 96
    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    goto :goto_23

    .line 93
    :cond_22
    :goto_22
    nop

    .line 98
    :goto_23
    if-nez p2, :cond_27

    .line 99
    sput-object v1, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 101
    :cond_27
    return-void
.end method

.method public static emotionsEnabled()Z
    .registers 1

    .line 112
    sget-boolean v0, Lwq/facemask/TrackSignals;->emotionsEnabled:Z

    return v0
.end method

.method public static flashAlpha()F
    .registers 5

    .line 284
    sget-wide v0, Lwq/facemask/TrackSignals;->flashUntilMs:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 285
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_f

    .line 286
    const/4 v0, 0x0

    return v0

    .line 288
    :cond_f
    long-to-float v0, v0

    const/high16 v1, 0x43820000    # 260.0f

    div-float/2addr v0, v1

    .line 289
    const v1, 0x3f59999a    # 0.85f

    cmpl-float v2, v0, v1

    if-lez v2, :cond_1d

    .line 290
    const v0, 0x3f59999a    # 0.85f

    .line 292
    :cond_1d
    return v0
.end method

.method public static gestureModelPath()Ljava/lang/String;
    .registers 1

    .line 108
    sget-object v0, Lwq/facemask/TrackSignals;->gestureModelPath:Ljava/lang/String;

    return-object v0
.end method

.method public static gesturesEnabled()Z
    .registers 1

    .line 116
    sget-boolean v0, Lwq/facemask/TrackSignals;->gesturesEnabled:Z

    return v0
.end method

.method public static hudEnabled()Z
    .registers 1

    .line 120
    sget-boolean v0, Lwq/facemask/TrackSignals;->hudEnabled:Z

    return v0
.end method

.method public static hudText()Ljava/lang/String;
    .registers 1

    .line 268
    sget-object v0, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    return-object v0
.end method

.method public static publishFaceResult(Ljava/lang/Object;)V
    .registers 9

    .line 136
    sget-boolean v0, Lwq/facemask/TrackSignals;->emotionsEnabled:Z

    const-string v1, ""

    if-nez v0, :cond_9

    .line 137
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 138
    return-void

    .line 140
    :cond_9
    if-nez p0, :cond_e

    .line 141
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 142
    return-void

    .line 145
    :cond_e
    :try_start_e
    sget-object v0, Lwq/facemask/TrackSignals;->blendshapeMethod:Ljava/lang/reflect/Method;

    .line 146
    const/4 v2, 0x0

    if-nez v0, :cond_21

    .line 147
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "faceBlendshapes"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 148
    sput-object v0, Lwq/facemask/TrackSignals;->blendshapeMethod:Ljava/lang/reflect/Method;

    .line 150
    :cond_21
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 151
    if-nez p0, :cond_2c

    .line 152
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 153
    return-void

    .line 155
    :cond_2c
    sget-object v0, Lwq/facemask/TrackSignals;->optionalPresent:Ljava/lang/reflect/Method;

    .line 156
    if-nez v0, :cond_3e

    .line 157
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "isPresent"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 158
    sput-object v0, Lwq/facemask/TrackSignals;->optionalPresent:Ljava/lang/reflect/Method;

    .line 160
    :cond_3e
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 161
    instance-of v3, v0, Ljava/lang/Boolean;

    if-eqz v3, :cond_140

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_52

    goto/16 :goto_140

    .line 165
    :cond_52
    sget-object v0, Lwq/facemask/TrackSignals;->optionalGet:Ljava/lang/reflect/Method;

    .line 166
    if-nez v0, :cond_64

    .line 167
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "get"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 168
    sput-object v0, Lwq/facemask/TrackSignals;->optionalGet:Ljava/lang/reflect/Method;

    .line 170
    :cond_64
    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 171
    instance-of v0, p0, Ljava/util/List;

    if-nez v0, :cond_71

    .line 172
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 173
    return-void

    .line 175
    :cond_71
    check-cast p0, Ljava/util/List;

    .line 176
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13d

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Ljava/util/List;

    if-nez v0, :cond_83

    goto/16 :goto_13d

    .line 180
    :cond_83
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 181
    sget-object v0, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [I

    .line 182
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_92
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_cd

    .line 216
    new-instance p0, Ljava/lang/StringBuilder;

    sget-object v3, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    array-length v3, v3

    mul-int/lit8 v3, v3, 0xc

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 217
    nop

    :goto_a3
    sget-object v3, Lwq/facemask/TrackSignals;->KEYS:[Ljava/lang/String;

    array-length v4, v3

    if-lt v2, v4, :cond_b2

    .line 223
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 224
    sput-object v1, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    .line 225
    goto/16 :goto_171

    .line 218
    :cond_b2
    if-lez v2, :cond_b9

    .line 219
    const/16 v4, 0x2c

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 221
    :cond_b9
    aget-object v3, v3, v2

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x3a

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v4, v0, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 217
    add-int/lit8 v2, v2, 0x1

    goto :goto_a3

    .line 182
    :cond_cd
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 183
    if-nez v3, :cond_d4

    .line 184
    goto :goto_92

    .line 186
    :cond_d4
    sget-object v4, Lwq/facemask/TrackSignals;->categoryName:Ljava/lang/reflect/Method;

    .line 187
    if-nez v4, :cond_e6

    .line 188
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "categoryName"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 189
    sput-object v4, Lwq/facemask/TrackSignals;->categoryName:Ljava/lang/reflect/Method;

    .line 191
    :cond_e6
    sget-object v5, Lwq/facemask/TrackSignals;->categoryScore:Ljava/lang/reflect/Method;

    .line 192
    if-nez v5, :cond_f8

    .line 193
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "score"

    new-array v7, v2, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 194
    sput-object v5, Lwq/facemask/TrackSignals;->categoryScore:Ljava/lang/reflect/Method;

    .line 196
    :cond_f8
    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 197
    instance-of v6, v4, Ljava/lang/String;

    if-nez v6, :cond_103

    .line 198
    goto :goto_92

    .line 200
    :cond_103
    sget-object v6, Lwq/facemask/TrackSignals;->INDEX:Ljava/util/Map;

    check-cast v4, Ljava/lang/String;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 201
    if-nez v4, :cond_110

    .line 202
    goto :goto_92

    .line 204
    :cond_110
    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v5, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 205
    instance-of v5, v3, Ljava/lang/Number;

    if-nez v5, :cond_11c

    .line 206
    goto/16 :goto_92

    .line 208
    :cond_11c
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const/high16 v5, 0x447a0000    # 1000.0f

    mul-float v3, v3, v5

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v3, v5

    float-to-int v3, v3

    .line 209
    if-gez v3, :cond_12f

    .line 210
    nop

    .line 211
    const/4 v3, 0x0

    goto :goto_135

    :cond_12f
    const/16 v5, 0x3e8

    if-le v3, v5, :cond_135

    .line 212
    const/16 v3, 0x3e8

    .line 214
    :cond_135
    :goto_135
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v3, v0, v4

    goto/16 :goto_92

    .line 177
    :cond_13d
    :goto_13d
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 178
    return-void

    .line 162
    :cond_140
    :goto_140
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;
    :try_end_142
    .catchall {:try_start_e .. :try_end_142} :catchall_143

    .line 163
    return-void

    .line 225
    :catchall_143
    move-exception p0

    .line 226
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "face "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 227
    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 228
    sget-object v0, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_171

    .line 229
    sput-object p0, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tracking: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 233
    :cond_171
    :goto_171
    return-void
.end method

.method public static publishGesture(Ljava/lang/String;F)V
    .registers 3

    .line 237
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 238
    const-string v0, ""

    sput-object v0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 239
    if-nez p0, :cond_a

    move-object p0, v0

    :cond_a
    sput-object p0, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 240
    const/4 p0, 0x0

    cmpg-float v0, p1, p0

    if-gez v0, :cond_14

    .line 241
    nop

    .line 242
    const/4 p1, 0x0

    goto :goto_1c

    :cond_14
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, p0

    if-lez v0, :cond_1c

    .line 243
    const/high16 p1, 0x3f800000    # 1.0f

    .line 245
    :cond_1c
    :goto_1c
    sput p1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 246
    return-void
.end method

.method public static reset()V
    .registers 3

    .line 315
    sget-object v0, Lwq/facemask/TrackSignals;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 316
    :try_start_3
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    .line 317
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 318
    const/4 v1, 0x0

    sput v1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 319
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 320
    const/4 v1, 0x0

    sput-boolean v1, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 321
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    .line 322
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 323
    const-wide/16 v1, 0x0

    sput-wide v1, Lwq/facemask/TrackSignals;->flashUntilMs:J

    .line 324
    const-string v1, ""

    sput-object v1, Lwq/facemask/TrackSignals;->lastFaceError:Ljava/lang/String;

    .line 315
    monitor-exit v0

    .line 326
    return-void

    .line 315
    :catchall_27
    move-exception v1

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_27

    throw v1
.end method

.method public static setGestureError(Ljava/lang/String;)V
    .registers 3

    .line 256
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 257
    const-string v0, ""

    sput-object v0, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    .line 258
    const/4 v1, 0x0

    sput v1, Lwq/facemask/TrackSignals;->gestureScore:F

    .line 259
    if-nez p0, :cond_d

    move-object p0, v0

    :cond_d
    sput-object p0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 260
    return-void
.end method

.method public static setGestureModelPath(Ljava/lang/String;)V
    .registers 1

    .line 104
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->gestureModelPath:Ljava/lang/String;

    .line 105
    return-void
.end method

.method public static setGestureReady(Z)V
    .registers 1

    .line 249
    sput-boolean p0, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    .line 250
    if-eqz p0, :cond_8

    .line 251
    const-string p0, ""

    sput-object p0, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    .line 253
    :cond_8
    return-void
.end method

.method public static setHudText(Ljava/lang/String;)V
    .registers 1

    .line 264
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->hudText:Ljava/lang/String;

    .line 265
    return-void
.end method

.method public static setStatus(Ljava/lang/String;)V
    .registers 1

    .line 273
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    sput-object p0, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    .line 274
    return-void
.end method

.method public static snapshot()Ljava/lang/String;
    .registers 3

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 301
    const-string v1, "face="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lwq/facemask/TrackSignals;->faceScores:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 302
    const-string v2, "|g="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lwq/facemask/TrackSignals;->gestureName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 303
    const-string v2, "|gs="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lwq/facemask/TrackSignals;->gestureScore:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 304
    const-string v2, "|gr="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, Lwq/facemask/TrackSignals;->gestureModelReady:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 305
    const-string v2, "|ge="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lwq/facemask/TrackSignals;->gestureError:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static status()Ljava/lang/String;
    .registers 1

    .line 310
    sget-object v0, Lwq/facemask/TrackSignals;->status:Ljava/lang/String;

    return-object v0
.end method

.method public static triggerFlash(J)V
    .registers 5

    .line 278
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_9

    const-wide/16 p0, 0xdc

    goto :goto_f

    :cond_9
    const-wide/16 v0, 0x5dc

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    .line 279
    :goto_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p0

    sput-wide v0, Lwq/facemask/TrackSignals;->flashUntilMs:J

    .line 280
    return-void
.end method
