.class public final Lwq/facemask/GestureTracker;
.super Ljava/lang/Object;
.source "GestureTracker.java"


# static fields
.field private static final FALLBACK_SCORE:F = 0.72f

.field public static final GESTURE_INTERVAL_MS:J = 0x96L

.field private static final MIN_MODEL_BYTES:J = 0x186a0L

.field private static final TAG:Ljava/lang/String; = "facemask-gesture"


# instance fields
.field private final categoryName:Ljava/lang/reflect/Method;

.field private final categoryScore:Ljava/lang/reflect/Method;

.field private final closeMethod:Ljava/lang/reflect/Method;

.field private final gesturesMethod:Ljava/lang/reflect/Method;

.field private final imageBuild:Ljava/lang/reflect/Method;

.field private final imageBuilderCtor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private final landmarkX:Ljava/lang/reflect/Method;

.field private final landmarkY:Ljava/lang/reflect/Method;

.field private final landmarksMethod:Ljava/lang/reflect/Method;

.field private lastDiag:Ljava/lang/String;

.field private final recognize:Ljava/lang/reflect/Method;

.field private final recognizer:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    const-string v0, ""

    iput-object v0, p0, Lwq/facemask/GestureTracker;->lastDiag:Ljava/lang/String;

    .line 60
    if-eqz p1, :cond_214

    .line 63
    if-eqz p2, :cond_20c

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_20c

    .line 66
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 67
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_204

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x186a0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_204

    .line 70
    const-class v0, Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 73
    nop

    .line 72
    const-string v1, "com.google.mediapipe.tasks.core.BaseOptions"

    const/4 v2, 0x1

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 75
    nop

    .line 74
    const-string v3, "com.google.mediapipe.tasks.core.BaseOptions$Builder"

    invoke-static {v3, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 76
    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    const-string v6, "builder"

    invoke-virtual {v1, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v7, v4, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-virtual {v5, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 77
    new-array v7, v2, [Ljava/lang/Class;

    const-class v9, Ljava/lang/String;

    aput-object v9, v7, v4

    const-string v9, "setModelAssetPath"

    invoke-virtual {v3, v9, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 78
    new-array v9, v2, [Ljava/lang/Object;

    aput-object p2, v9, v4

    invoke-virtual {v7, v5, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    nop

    .line 79
    const-string p2, "com.google.mediapipe.tasks.core.Delegate"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 81
    const-string v7, "CPU"

    invoke-virtual {p2, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 82
    new-array v9, v2, [Ljava/lang/Class;

    aput-object p2, v9, v4

    const-string p2, "setDelegate"

    invoke-virtual {v3, p2, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 83
    new-array v9, v2, [Ljava/lang/Object;

    aput-object v7, v9, v4

    invoke-virtual {p2, v5, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    new-array p2, v4, [Ljava/lang/Class;

    const-string v7, "build"

    invoke-virtual {v3, v7, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {p2, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 87
    nop

    .line 88
    nop

    .line 86
    const-string v3, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer$GestureRecognizerOptions"

    invoke-static {v3, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 90
    nop

    .line 91
    nop

    .line 89
    const-string v5, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer$GestureRecognizerOptions$Builder"

    invoke-static {v5, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 92
    new-array v9, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v6, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v9, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v8, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 93
    new-array v9, v2, [Ljava/lang/Class;

    aput-object v1, v9, v4

    const-string v1, "setBaseOptions"

    invoke-virtual {v5, v1, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 94
    new-array v9, v2, [Ljava/lang/Object;

    aput-object p2, v9, v4

    invoke-virtual {v1, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    nop

    .line 95
    const-string p2, "com.google.mediapipe.tasks.vision.core.RunningMode"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 97
    const-string v1, "IMAGE"

    invoke-virtual {p2, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 98
    new-array v9, v2, [Ljava/lang/Class;

    aput-object p2, v9, v4

    const-string p2, "setRunningMode"

    invoke-virtual {v5, p2, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 99
    new-array v9, v2, [Ljava/lang/Object;

    aput-object v1, v9, v4

    invoke-virtual {p2, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Integer;

    aput-object v1, p2, v4

    const-string v1, "setNumHands"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 101
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v1, v4

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Float;

    aput-object v1, p2, v4

    const-string v1, "setMinHandDetectionConfidence"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 103
    new-array v1, v2, [Ljava/lang/Object;

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    aput-object v10, v1, v4

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Float;

    aput-object v1, p2, v4

    const-string v1, "setMinHandPresenceConfidence"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 105
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    aput-object v10, v1, v4

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Float;

    aput-object v1, p2, v4

    const-string v1, "setMinTrackingConfidence"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 107
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v1, v4

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    new-array p2, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v7, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array v1, v4, [Ljava/lang/Object;

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 111
    nop

    .line 112
    nop

    .line 110
    const-string v1, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer"

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 113
    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    .line 114
    const-class v9, Landroid/content/Context;

    aput-object v9, v6, v4

    aput-object v3, v6, v2

    .line 113
    const-string v3, "createFromOptions"

    invoke-virtual {v1, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 114
    new-array v5, v5, [Ljava/lang/Object;

    aput-object p1, v5, v4

    aput-object p2, v5, v2

    invoke-virtual {v3, v8, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 113
    iput-object p1, p0, Lwq/facemask/GestureTracker;->recognizer:Ljava/lang/Object;

    .line 115
    if-eqz p1, :cond_1fc

    .line 120
    nop

    .line 119
    const-string p1, "com.google.mediapipe.framework.image.MPImage"

    invoke-static {p1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 122
    nop

    .line 121
    const-string p2, "com.google.mediapipe.framework.image.BitmapImageBuilder"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 123
    new-array v3, v2, [Ljava/lang/Class;

    const-class v5, Landroid/graphics/Bitmap;

    aput-object v5, v3, v4

    invoke-virtual {p2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    iput-object v3, p0, Lwq/facemask/GestureTracker;->imageBuilderCtor:Ljava/lang/reflect/Constructor;

    .line 124
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {p2, v7, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lwq/facemask/GestureTracker;->imageBuild:Ljava/lang/reflect/Method;

    .line 125
    new-array p2, v2, [Ljava/lang/Class;

    aput-object p1, p2, v4

    const-string p1, "recognize"

    invoke-virtual {v1, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->recognize:Ljava/lang/reflect/Method;

    .line 128
    nop

    .line 129
    nop

    .line 127
    const-string p1, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizerResult"

    invoke-static {p1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 131
    nop

    .line 130
    const-string p2, "com.google.mediapipe.tasks.components.containers.Category"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 132
    const-string v3, "gestures"

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {p1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, p0, Lwq/facemask/GestureTracker;->gesturesMethod:Ljava/lang/reflect/Method;

    .line 133
    const-string v3, "categoryName"

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {p2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, p0, Lwq/facemask/GestureTracker;->categoryName:Ljava/lang/reflect/Method;

    .line 134
    const-string v3, "score"

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {p2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lwq/facemask/GestureTracker;->categoryScore:Ljava/lang/reflect/Method;

    .line 137
    const-string p2, "landmarks"

    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {p1, p2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->landmarksMethod:Ljava/lang/reflect/Method;

    .line 139
    nop

    .line 140
    nop

    .line 138
    const-string p1, "com.google.mediapipe.tasks.components.containers.NormalizedLandmark"

    invoke-static {p1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 141
    const-string p2, "x"

    new-array v0, v4, [Ljava/lang/Class;

    invoke-virtual {p1, p2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lwq/facemask/GestureTracker;->landmarkX:Ljava/lang/reflect/Method;

    .line 142
    const-string p2, "y"

    new-array v0, v4, [Ljava/lang/Class;

    invoke-virtual {p1, p2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->landmarkY:Ljava/lang/reflect/Method;

    .line 143
    const-string p1, "close"

    new-array p2, v4, [Ljava/lang/Class;

    invoke-virtual {v1, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->closeMethod:Ljava/lang/reflect/Method;

    .line 144
    invoke-static {v2}, Lwq/facemask/TrackSignals;->setGestureReady(Z)V

    .line 145
    return-void

    .line 116
    :cond_1fc
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "GestureRecognizer.createFromOptions \u0420\u0406\u0420\u00b5\u0421\u0402\u0420\u0405\u0421\u0453\u0420\u00bb null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 68
    :cond_204
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u0420\u0405\u0420\u00b5\u0421\u201a \u0420\u0458\u0420\u0455\u0420\u0491\u0420\u00b5\u0420\u00bb\u0420\u0451 gesture_recognizer.task"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 64
    :cond_20c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u0420\u0405\u0420\u00b5 \u0420\u00b7\u0420\u00b0\u0420\u0491\u0420\u00b0\u0420\u0405\u0420\u00b0 \u0420\u0458\u0420\u0455\u0420\u0491\u0420\u00b5\u0420\u00bb\u0421\u040a gesture_recognizer.task"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 61
    :cond_214
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "context is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static classifyHand([F)Ljava/lang/String;
    .registers 15

    .line 303
    const/4 v0, 0x6

    const/16 v1, 0x8

    invoke-static {p0, v1, v0}, Lwq/facemask/GestureTracker;->extended([FII)Z

    move-result v0

    .line 304
    const/16 v2, 0xa

    const/16 v3, 0xc

    invoke-static {p0, v3, v2}, Lwq/facemask/GestureTracker;->extended([FII)Z

    move-result v2

    .line 305
    const/16 v4, 0x10

    const/16 v5, 0xe

    invoke-static {p0, v4, v5}, Lwq/facemask/GestureTracker;->extended([FII)Z

    move-result v4

    .line 306
    const/16 v5, 0x14

    const/16 v6, 0x12

    invoke-static {p0, v5, v6}, Lwq/facemask/GestureTracker;->extended([FII)Z

    move-result v5

    .line 307
    invoke-static {p0}, Lwq/facemask/GestureTracker;->thumbExtended([F)Z

    move-result v7

    .line 311
    const/4 v8, 0x5

    const/16 v9, 0x11

    invoke-static {p0, v8, v9}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result v8

    .line 312
    const/4 v9, 0x1

    const/4 v10, 0x0

    if-nez v0, :cond_36

    if-nez v2, :cond_36

    if-nez v4, :cond_36

    if-nez v5, :cond_36

    const/4 v11, 0x1

    goto :goto_37

    :cond_36
    const/4 v11, 0x0

    .line 313
    :goto_37
    const v12, 0x3f0ccccd    # 0.55f

    const v13, 0x38d1b717    # 1.0E-4f

    if-eqz v11, :cond_8f

    .line 316
    aget v0, p0, v6

    aget v2, p0, v10

    sub-float/2addr v0, v2

    .line 317
    const/16 v3, 0x13

    aget v3, p0, v3

    aget v4, p0, v9

    sub-float/2addr v3, v4

    .line 318
    aget v1, p0, v1

    sub-float/2addr v1, v2

    .line 319
    const/16 v2, 0x9

    aget p0, p0, v2

    sub-float/2addr p0, v4

    .line 320
    mul-float v2, v0, v0

    mul-float v4, v3, v3

    add-float/2addr v2, v4

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v2, v4

    .line 321
    mul-float v4, v1, v1

    mul-float v5, p0, p0

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 322
    if-eqz v7, :cond_8c

    cmpl-float v5, v2, v13

    if-lez v5, :cond_8c

    cmpl-float v5, v4, v13

    if-lez v5, :cond_8c

    .line 323
    mul-float v0, v0, v1

    mul-float v3, v3, p0

    add-float/2addr v0, v3

    mul-float v2, v2, v4

    div-float/2addr v0, v2

    .line 324
    cmpl-float p0, v0, v12

    if-lez p0, :cond_82

    .line 325
    const-string p0, "Thumb_Up"

    return-object p0

    .line 327
    :cond_82
    const p0, -0x40f33333    # -0.55f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_8c

    .line 328
    const-string p0, "Thumb_Down"

    return-object p0

    .line 331
    :cond_8c
    const-string p0, "Closed_Fist"

    return-object p0

    .line 336
    :cond_8f
    const/4 v6, 0x4

    if-eqz v2, :cond_aa

    if-eqz v4, :cond_aa

    if-eqz v5, :cond_aa

    cmpl-float v9, v8, v13

    if-lez v9, :cond_aa

    .line 337
    invoke-static {p0, v6, v1}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result v9

    const v10, 0x3ee66666    # 0.45f

    mul-float v10, v10, v8

    cmpg-float v9, v9, v10

    if-gez v9, :cond_aa

    .line 338
    const-string p0, "OK"

    return-object p0

    .line 340
    :cond_aa
    if-eqz v0, :cond_b5

    if-eqz v2, :cond_b5

    if-eqz v4, :cond_b5

    if-eqz v5, :cond_b5

    .line 341
    const-string p0, "Open_Palm"

    return-object p0

    .line 345
    :cond_b5
    if-eqz v2, :cond_c0

    if-nez v0, :cond_c0

    if-nez v4, :cond_c0

    if-nez v5, :cond_c0

    .line 346
    const-string p0, "Middle_Finger"

    return-object p0

    .line 350
    :cond_c0
    if-eqz v7, :cond_cd

    if-eqz v0, :cond_cd

    if-eqz v5, :cond_cd

    if-nez v2, :cond_cd

    if-nez v4, :cond_cd

    .line 351
    const-string p0, "ILoveYou"

    return-object p0

    .line 354
    :cond_cd
    if-eqz v0, :cond_d8

    if-eqz v5, :cond_d8

    if-nez v2, :cond_d8

    if-nez v4, :cond_d8

    .line 355
    const-string p0, "Rock_On"

    return-object p0

    .line 358
    :cond_d8
    if-eqz v7, :cond_e5

    if-eqz v5, :cond_e5

    if-nez v0, :cond_e5

    if-nez v2, :cond_e5

    if-nez v4, :cond_e5

    .line 359
    const-string p0, "Shaka"

    return-object p0

    .line 363
    :cond_e5
    if-eqz v7, :cond_fc

    if-eqz v0, :cond_fc

    if-nez v2, :cond_fc

    if-nez v4, :cond_fc

    if-nez v5, :cond_fc

    .line 364
    invoke-static {p0, v6, v1}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result v6

    mul-float v12, v12, v8

    cmpl-float v6, v6, v12

    if-lez v6, :cond_fc

    .line 365
    const-string p0, "Pistol"

    return-object p0

    .line 368
    :cond_fc
    if-eqz v0, :cond_107

    if-eqz v2, :cond_107

    if-eqz v4, :cond_107

    if-nez v5, :cond_107

    .line 369
    const-string p0, "Three_Fingers"

    return-object p0

    .line 371
    :cond_107
    const-string v6, ""

    if-eqz v0, :cond_121

    if-eqz v2, :cond_121

    if-nez v4, :cond_121

    if-nez v5, :cond_121

    .line 372
    invoke-static {p0, v1, v3}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result p0

    .line 373
    const v0, 0x3eb33333    # 0.35f

    mul-float v8, v8, v0

    cmpl-float p0, p0, v8

    if-lez p0, :cond_120

    const-string v6, "Victory"

    :cond_120
    return-object v6

    .line 375
    :cond_121
    if-eqz v0, :cond_12c

    if-nez v2, :cond_12c

    if-nez v4, :cond_12c

    if-nez v5, :cond_12c

    .line 376
    const-string p0, "Pointing_Up"

    return-object p0

    .line 378
    :cond_12c
    return-object v6
.end method

.method private static distance([FII)F
    .registers 5

    .line 400
    mul-int/lit8 p1, p1, 0x2

    aget v0, p0, p1

    mul-int/lit8 p2, p2, 0x2

    aget v1, p0, p2

    sub-float/2addr v0, v1

    .line 401
    add-int/lit8 p1, p1, 0x1

    aget p1, p0, p1

    add-int/lit8 p2, p2, 0x1

    aget p0, p0, p2

    sub-float/2addr p1, p0

    .line 402
    mul-float v0, v0, v0

    mul-float p1, p1, p1

    add-float/2addr v0, p1

    float-to-double p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method private static extended([FII)Z
    .registers 4

    .line 392
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result p1

    invoke-static {p0, p2, v0}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result p0

    const p2, 0x3f933333    # 1.15f

    mul-float p0, p0, p2

    cmpl-float p0, p1, p0

    if-lez p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    return v0
.end method

.method private static isCustomGesture(Ljava/lang/String;)Z
    .registers 2

    .line 383
    const-string v0, "Middle_Finger"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 384
    const-string v0, "Rock_On"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 385
    const-string v0, "Shaka"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 386
    const-string v0, "OK"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 387
    const-string v0, "Pistol"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 388
    const-string v0, "Three_Fingers"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32

    .line 383
    const/4 p0, 0x0

    return p0

    :cond_32
    const/4 p0, 0x1

    return p0
.end method

.method private readHand(Ljava/lang/Object;)[F
    .registers 11

    .line 262
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lwq/facemask/GestureTracker;->landmarksMethod:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 263
    instance-of v1, p1, Ljava/util/List;

    if-nez v1, :cond_f

    .line 264
    return-object v0

    .line 266
    :cond_f
    check-cast p1, Ljava/util/List;

    .line 267
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6f

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/util/List;

    if-nez v1, :cond_20

    goto :goto_6f

    .line 270
    :cond_20
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 271
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v3, 0x15

    if-ge v1, v3, :cond_2f

    .line 272
    return-object v0

    .line 274
    :cond_2f
    const/16 v1, 0x2a

    new-array v1, v1, [F

    .line 275
    const/4 v4, 0x0

    :goto_34
    if-lt v4, v3, :cond_37

    .line 288
    return-object v1

    .line 276
    :cond_37
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 277
    if-nez v5, :cond_3e

    .line 278
    return-object v0

    .line 280
    :cond_3e
    iget-object v6, p0, Lwq/facemask/GestureTracker;->landmarkX:Ljava/lang/reflect/Method;

    new-array v7, v2, [Ljava/lang/Object;

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 281
    iget-object v7, p0, Lwq/facemask/GestureTracker;->landmarkY:Ljava/lang/reflect/Method;

    new-array v8, v2, [Ljava/lang/Object;

    invoke-virtual {v7, v5, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 282
    instance-of v7, v6, Ljava/lang/Number;

    if-eqz v7, :cond_6e

    instance-of v7, v5, Ljava/lang/Number;

    if-nez v7, :cond_57

    goto :goto_6e

    .line 285
    :cond_57
    mul-int/lit8 v7, v4, 0x2

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    aput v6, v1, v7

    .line 286
    add-int/lit8 v7, v7, 0x1

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    aput v5, v1, v7
    :try_end_6b
    .catchall {:try_start_1 .. :try_end_6b} :catchall_70

    .line 275
    add-int/lit8 v4, v4, 0x1

    goto :goto_34

    .line 283
    :cond_6e
    :goto_6e
    return-object v0

    .line 268
    :cond_6f
    :goto_6f
    return-object v0

    .line 289
    :catchall_70
    move-exception p1

    .line 290
    const-string v1, "facemask-gesture"

    const-string v2, "landmarks"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 291
    return-object v0
.end method

.method private static thumbExtended([F)Z
    .registers 4

    .line 396
    const/4 v0, 0x4

    const/16 v1, 0x11

    invoke-static {p0, v0, v1}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result v0

    const/4 v2, 0x2

    invoke-static {p0, v2, v1}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result p0

    const/high16 v1, 0x3fa00000    # 1.25f

    mul-float p0, p0, v1

    cmpl-float p0, v0, p0

    if-lez p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public close()V
    .registers 4

    .line 408
    :try_start_0
    iget-object v0, p0, Lwq/facemask/GestureTracker;->closeMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lwq/facemask/GestureTracker;->recognizer:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 409
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 411
    return-void
.end method

.method public detect(Landroid/graphics/Bitmap;J)Ljava/lang/String;
    .registers 15

    .line 154
    const-string p2, "gesture: "

    const-string p3, ""

    if-eqz p1, :cond_189

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_189

    .line 168
    :cond_e
    :try_start_e
    iget-object v0, p0, Lwq/facemask/GestureTracker;->imageBuilderCtor:Ljava/lang/reflect/Constructor;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 169
    iget-object v0, p0, Lwq/facemask/GestureTracker;->imageBuild:Ljava/lang/reflect/Method;

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 170
    iget-object v0, p0, Lwq/facemask/GestureTracker;->recognize:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lwq/facemask/GestureTracker;->recognizer:Ljava/lang/Object;

    new-array v4, v1, [Ljava/lang/Object;

    aput-object p1, v4, v3

    invoke-virtual {v0, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 171
    nop

    .line 172
    nop

    .line 173
    nop

    .line 174
    nop

    .line 175
    nop

    .line 176
    const/4 v0, 0x0

    if-eqz p1, :cond_ba

    .line 177
    invoke-direct {p0, p1}, Lwq/facemask/GestureTracker;->readHand(Ljava/lang/Object;)[F

    move-result-object v2

    .line 178
    iget-object v4, p0, Lwq/facemask/GestureTracker;->gesturesMethod:Ljava/lang/reflect/Method;

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, p1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 179
    instance-of v4, p1, Ljava/util/List;

    if-eqz v4, :cond_b6

    .line 180
    check-cast p1, Ljava/util/List;

    .line 181
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_b6

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Ljava/util/List;

    if-eqz v4, :cond_b6

    .line 182
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 183
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v5, p3

    move-object v6, v5

    const/4 v4, 0x0

    :cond_63
    :goto_63
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_6a

    goto :goto_be

    :cond_6a
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 184
    if-nez v7, :cond_71

    .line 185
    goto :goto_63

    .line 187
    :cond_71
    iget-object v8, p0, Lwq/facemask/GestureTracker;->categoryName:Ljava/lang/reflect/Method;

    new-array v9, v3, [Ljava/lang/Object;

    invoke-virtual {v8, v7, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 188
    iget-object v9, p0, Lwq/facemask/GestureTracker;->categoryScore:Ljava/lang/reflect/Method;

    new-array v10, v3, [Ljava/lang/Object;

    invoke-virtual {v9, v7, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 189
    instance-of v9, v8, Ljava/lang/String;

    if-eqz v9, :cond_63

    instance-of v9, v7, Ljava/lang/Number;

    if-nez v9, :cond_8a

    .line 190
    goto :goto_63

    .line 192
    :cond_8a
    check-cast v8, Ljava/lang/String;

    .line 193
    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    .line 197
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_9f

    cmpl-float v9, v7, v4

    if-lez v9, :cond_9f

    .line 198
    nop

    .line 199
    move v4, v7

    move-object v6, v8

    .line 201
    :cond_9f
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-eqz v9, :cond_63

    const-string v9, "None"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ae

    .line 202
    goto :goto_63

    .line 204
    :cond_ae
    cmpl-float v9, v7, v0

    if-lez v9, :cond_63

    .line 205
    nop

    .line 206
    move v0, v7

    move-object v5, v8

    goto :goto_63

    .line 212
    :cond_b6
    move-object v5, p3

    move-object v6, v5

    const/4 v4, 0x0

    goto :goto_be

    .line 176
    :cond_ba
    const/4 v2, 0x0

    move-object v5, p3

    move-object v6, v5

    const/4 v4, 0x0

    .line 212
    :goto_be
    if-eqz v2, :cond_c4

    .line 213
    invoke-static {v2}, Lwq/facemask/TrackSignals;->publishHand([F)V

    .line 214
    goto :goto_c7

    .line 215
    :cond_c4
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 217
    :goto_c7
    if-nez v2, :cond_cb

    move-object p1, p3

    goto :goto_cf

    :cond_cb
    invoke-static {v2}, Lwq/facemask/GestureTracker;->classifyHand([F)Ljava/lang/String;

    move-result-object p1

    .line 224
    :goto_cf
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_ef

    .line 225
    invoke-static {p1}, Lwq/facemask/GestureTracker;->isCustomGesture(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_ed

    .line 226
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_ed

    .line 227
    const/high16 v7, 0x3f000000    # 0.5f

    cmpg-float v7, v0, v7

    if-ltz v7, :cond_ed

    .line 228
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ef

    .line 224
    :cond_ed
    const/4 v7, 0x1

    goto :goto_f0

    :cond_ef
    const/4 v7, 0x0

    .line 229
    :goto_f0
    if-eqz v7, :cond_102

    .line 230
    nop

    .line 232
    const v5, 0x3f3851ec    # 0.72f

    cmpg-float v7, v0, v5

    if-gez v7, :cond_fd

    .line 233
    const v0, 0x3f3851ec    # 0.72f

    .line 235
    :cond_fd
    invoke-static {p1, v0}, Lwq/facemask/TrackSignals;->publishGesture(Ljava/lang/String;F)V

    .line 236
    move-object v5, p1

    goto :goto_10f

    :cond_102
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_10c

    .line 237
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 238
    goto :goto_10f

    .line 239
    :cond_10c
    invoke-static {v5, v0}, Lwq/facemask/TrackSignals;->publishGesture(Ljava/lang/String;F)V

    .line 243
    :goto_10f
    invoke-static {v6, v4}, Lwq/facemask/TrackSignals;->publishGestureRaw(Ljava/lang/String;F)V

    .line 244
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "raw="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 245
    const-string v0, " hand="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eqz v2, :cond_130

    goto :goto_131

    :cond_130
    const/4 v1, 0x0

    :goto_131
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " best="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 244
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 246
    iget-object v0, p0, Lwq/facemask/GestureTracker;->lastDiag:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15d

    .line 247
    iput-object p1, p0, Lwq/facemask/GestureTracker;->lastDiag:Ljava/lang/String;

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_15d
    .catchall {:try_start_e .. :try_end_15d} :catchall_15e

    .line 250
    :cond_15d
    return-object v5

    .line 251
    :catchall_15e
    move-exception p1

    .line 252
    const-string v0, "facemask-gesture"

    const-string v1, "recognize"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 253
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gesture "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 254
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 255
    return-object p3

    .line 155
    :cond_189
    :goto_189
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 156
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 157
    return-object p3
.end method
