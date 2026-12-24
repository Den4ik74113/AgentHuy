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

.field private volatile failed:Z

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

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    const-string v0, ""

    iput-object v0, p0, Lwq/facemask/GestureTracker;->lastDiag:Ljava/lang/String;

    .line 66
    if-eqz p1, :cond_216

    .line 69
    if-eqz p2, :cond_20e

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_20e

    .line 72
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 73
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_206

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x186a0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_206

    .line 76
    const-class v0, Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 79
    nop

    .line 78
    const-string v1, "com.google.mediapipe.tasks.core.BaseOptions"

    const/4 v2, 0x1

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 81
    nop

    .line 80
    const-string v3, "com.google.mediapipe.tasks.core.BaseOptions$Builder"

    invoke-static {v3, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 82
    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    const-string v6, "builder"

    invoke-virtual {v1, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v7, v4, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-virtual {v5, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 83
    new-array v7, v2, [Ljava/lang/Class;

    const-class v9, Ljava/lang/String;

    aput-object v9, v7, v4

    const-string v9, "setModelAssetPath"

    invoke-virtual {v3, v9, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 84
    new-array v9, v2, [Ljava/lang/Object;

    aput-object p2, v9, v4

    invoke-virtual {v7, v5, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    nop

    .line 85
    const-string p2, "com.google.mediapipe.tasks.core.Delegate"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 87
    const-string v7, "CPU"

    invoke-virtual {p2, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 88
    new-array v9, v2, [Ljava/lang/Class;

    aput-object p2, v9, v4

    const-string p2, "setDelegate"

    invoke-virtual {v3, p2, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 89
    new-array v9, v2, [Ljava/lang/Object;

    aput-object v7, v9, v4

    invoke-virtual {p2, v5, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    new-array p2, v4, [Ljava/lang/Class;

    const-string v7, "build"

    invoke-virtual {v3, v7, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {p2, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 93
    nop

    .line 94
    nop

    .line 92
    const-string v3, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer$GestureRecognizerOptions"

    invoke-static {v3, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 96
    nop

    .line 97
    nop

    .line 95
    const-string v5, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer$GestureRecognizerOptions$Builder"

    invoke-static {v5, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 98
    new-array v9, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v6, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v9, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v8, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 99
    new-array v9, v2, [Ljava/lang/Class;

    aput-object v1, v9, v4

    const-string v1, "setBaseOptions"

    invoke-virtual {v5, v1, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 100
    new-array v9, v2, [Ljava/lang/Object;

    aput-object p2, v9, v4

    invoke-virtual {v1, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    nop

    .line 101
    const-string p2, "com.google.mediapipe.tasks.vision.core.RunningMode"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 103
    const-string v1, "IMAGE"

    invoke-virtual {p2, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 104
    new-array v9, v2, [Ljava/lang/Class;

    aput-object p2, v9, v4

    const-string p2, "setRunningMode"

    invoke-virtual {v5, p2, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 105
    new-array v9, v2, [Ljava/lang/Object;

    aput-object v1, v9, v4

    invoke-virtual {p2, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Integer;

    aput-object v1, p2, v4

    const-string v1, "setNumHands"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 107
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v9, v2, [Ljava/lang/Object;

    aput-object v1, v9, v4

    invoke-virtual {p2, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Float;

    aput-object v1, p2, v4

    const-string v1, "setMinHandDetectionConfidence"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 109
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    new-array v10, v2, [Ljava/lang/Object;

    aput-object v9, v10, v4

    invoke-virtual {p2, v6, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    new-array p2, v2, [Ljava/lang/Class;

    const-class v9, Ljava/lang/Float;

    aput-object v9, p2, v4

    const-string v9, "setMinHandPresenceConfidence"

    invoke-virtual {v5, v9, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 111
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    new-array v10, v2, [Ljava/lang/Object;

    aput-object v9, v10, v4

    invoke-virtual {p2, v6, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    new-array p2, v2, [Ljava/lang/Class;

    const-class v9, Ljava/lang/Float;

    aput-object v9, p2, v4

    const-string v9, "setMinTrackingConfidence"

    invoke-virtual {v5, v9, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 113
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    new-array v9, v2, [Ljava/lang/Object;

    aput-object v1, v9, v4

    invoke-virtual {p2, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    new-array p2, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v7, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array v1, v4, [Ljava/lang/Object;

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 117
    nop

    .line 118
    nop

    .line 116
    const-string v1, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer"

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 119
    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    .line 120
    const-class v9, Landroid/content/Context;

    aput-object v9, v6, v4

    aput-object v3, v6, v2

    .line 119
    const-string v3, "createFromOptions"

    invoke-virtual {v1, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 120
    new-array v5, v5, [Ljava/lang/Object;

    aput-object p1, v5, v4

    aput-object p2, v5, v2

    invoke-virtual {v3, v8, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 119
    iput-object p1, p0, Lwq/facemask/GestureTracker;->recognizer:Ljava/lang/Object;

    .line 121
    iget-object p1, p0, Lwq/facemask/GestureTracker;->recognizer:Ljava/lang/Object;

    if-eqz p1, :cond_1fe

    .line 126
    nop

    .line 125
    const-string p1, "com.google.mediapipe.framework.image.MPImage"

    invoke-static {p1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 128
    nop

    .line 127
    const-string p2, "com.google.mediapipe.framework.image.BitmapImageBuilder"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 129
    new-array v3, v2, [Ljava/lang/Class;

    const-class v5, Landroid/graphics/Bitmap;

    aput-object v5, v3, v4

    invoke-virtual {p2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    iput-object v3, p0, Lwq/facemask/GestureTracker;->imageBuilderCtor:Ljava/lang/reflect/Constructor;

    .line 130
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {p2, v7, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lwq/facemask/GestureTracker;->imageBuild:Ljava/lang/reflect/Method;

    .line 131
    new-array p2, v2, [Ljava/lang/Class;

    aput-object p1, p2, v4

    const-string p1, "recognize"

    invoke-virtual {v1, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->recognize:Ljava/lang/reflect/Method;

    .line 134
    nop

    .line 135
    nop

    .line 133
    const-string p1, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizerResult"

    invoke-static {p1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 137
    nop

    .line 136
    const-string p2, "com.google.mediapipe.tasks.components.containers.Category"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 138
    const-string v3, "gestures"

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {p1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, p0, Lwq/facemask/GestureTracker;->gesturesMethod:Ljava/lang/reflect/Method;

    .line 139
    const-string v3, "categoryName"

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {p2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, p0, Lwq/facemask/GestureTracker;->categoryName:Ljava/lang/reflect/Method;

    .line 140
    const-string v3, "score"

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {p2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lwq/facemask/GestureTracker;->categoryScore:Ljava/lang/reflect/Method;

    .line 143
    const-string p2, "landmarks"

    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {p1, p2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->landmarksMethod:Ljava/lang/reflect/Method;

    .line 145
    nop

    .line 146
    nop

    .line 144
    const-string p1, "com.google.mediapipe.tasks.components.containers.NormalizedLandmark"

    invoke-static {p1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 147
    const-string p2, "x"

    new-array v0, v4, [Ljava/lang/Class;

    invoke-virtual {p1, p2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lwq/facemask/GestureTracker;->landmarkX:Ljava/lang/reflect/Method;

    .line 148
    const-string p2, "y"

    new-array v0, v4, [Ljava/lang/Class;

    invoke-virtual {p1, p2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->landmarkY:Ljava/lang/reflect/Method;

    .line 149
    const-string p1, "close"

    new-array p2, v4, [Ljava/lang/Class;

    invoke-virtual {v1, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->closeMethod:Ljava/lang/reflect/Method;

    .line 150
    invoke-static {v2}, Lwq/facemask/TrackSignals;->setGestureReady(Z)V

    .line 151
    return-void

    .line 122
    :cond_1fe
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "GestureRecognizer.createFromOptions \u0432\u0435\u0440\u043d\u0443\u043b null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 74
    :cond_206
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u043d\u0435\u0442 \u043c\u043e\u0434\u0435\u043b\u0438 gesture_recognizer.task"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 70
    :cond_20e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u043d\u0435 \u0437\u0430\u0434\u0430\u043d\u0430 \u043c\u043e\u0434\u0435\u043b\u044c gesture_recognizer.task"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 67
    :cond_216
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "context is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static classifyHand([F)Ljava/lang/String;
    .registers 15

    .line 317
    const/4 v0, 0x6

    const/16 v1, 0x8

    invoke-static {p0, v1, v0}, Lwq/facemask/GestureTracker;->extended([FII)Z

    move-result v0

    .line 318
    const/16 v2, 0xa

    const/16 v3, 0xc

    invoke-static {p0, v3, v2}, Lwq/facemask/GestureTracker;->extended([FII)Z

    move-result v2

    .line 319
    const/16 v4, 0x10

    const/16 v5, 0xe

    invoke-static {p0, v4, v5}, Lwq/facemask/GestureTracker;->extended([FII)Z

    move-result v4

    .line 320
    const/16 v5, 0x14

    const/16 v6, 0x12

    invoke-static {p0, v5, v6}, Lwq/facemask/GestureTracker;->extended([FII)Z

    move-result v5

    .line 321
    invoke-static {p0}, Lwq/facemask/GestureTracker;->thumbExtended([F)Z

    move-result v7

    .line 325
    const/4 v8, 0x5

    const/16 v9, 0x11

    invoke-static {p0, v8, v9}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result v8

    .line 326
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

    .line 327
    :goto_37
    const v12, 0x3f0ccccd    # 0.55f

    const v13, 0x38d1b717    # 1.0E-4f

    if-eqz v11, :cond_93

    .line 330
    aget v0, p0, v6

    aget v2, p0, v10

    sub-float/2addr v0, v2

    .line 331
    const/16 v2, 0x13

    aget v2, p0, v2

    aget v3, p0, v9

    sub-float/2addr v2, v3

    .line 332
    aget v1, p0, v1

    aget v3, p0, v10

    sub-float/2addr v1, v3

    .line 333
    const/16 v3, 0x9

    aget v3, p0, v3

    aget p0, p0, v9

    sub-float/2addr v3, p0

    .line 334
    mul-float p0, v0, v0

    mul-float v4, v2, v2

    add-float/2addr p0, v4

    float-to-double v4, p0

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float p0, v4

    .line 335
    mul-float v4, v1, v1

    mul-float v5, v3, v3

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 336
    if-eqz v7, :cond_90

    cmpl-float v5, p0, v13

    if-lez v5, :cond_90

    cmpl-float v5, v4, v13

    if-lez v5, :cond_90

    .line 337
    mul-float v0, v0, v1

    mul-float v2, v2, v3

    add-float/2addr v0, v2

    mul-float p0, p0, v4

    div-float/2addr v0, p0

    .line 338
    cmpl-float p0, v0, v12

    if-lez p0, :cond_86

    .line 339
    const-string p0, "Thumb_Up"

    return-object p0

    .line 341
    :cond_86
    const p0, -0x40f33333    # -0.55f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_90

    .line 342
    const-string p0, "Thumb_Down"

    return-object p0

    .line 345
    :cond_90
    const-string p0, "Closed_Fist"

    return-object p0

    .line 350
    :cond_93
    const/4 v6, 0x4

    if-eqz v2, :cond_ae

    if-eqz v4, :cond_ae

    if-eqz v5, :cond_ae

    cmpl-float v9, v8, v13

    if-lez v9, :cond_ae

    .line 351
    invoke-static {p0, v6, v1}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result v9

    const v10, 0x3ee66666    # 0.45f

    mul-float v10, v10, v8

    cmpg-float v9, v9, v10

    if-gez v9, :cond_ae

    .line 352
    const-string p0, "OK"

    return-object p0

    .line 354
    :cond_ae
    if-eqz v0, :cond_b9

    if-eqz v2, :cond_b9

    if-eqz v4, :cond_b9

    if-eqz v5, :cond_b9

    .line 355
    const-string p0, "Open_Palm"

    return-object p0

    .line 359
    :cond_b9
    if-eqz v2, :cond_c4

    if-nez v0, :cond_c4

    if-nez v4, :cond_c4

    if-nez v5, :cond_c4

    .line 360
    const-string p0, "Middle_Finger"

    return-object p0

    .line 364
    :cond_c4
    if-eqz v7, :cond_d1

    if-eqz v0, :cond_d1

    if-eqz v5, :cond_d1

    if-nez v2, :cond_d1

    if-nez v4, :cond_d1

    .line 365
    const-string p0, "ILoveYou"

    return-object p0

    .line 368
    :cond_d1
    if-eqz v0, :cond_dc

    if-eqz v5, :cond_dc

    if-nez v2, :cond_dc

    if-nez v4, :cond_dc

    .line 369
    const-string p0, "Rock_On"

    return-object p0

    .line 372
    :cond_dc
    if-eqz v7, :cond_e9

    if-eqz v5, :cond_e9

    if-nez v0, :cond_e9

    if-nez v2, :cond_e9

    if-nez v4, :cond_e9

    .line 373
    const-string p0, "Shaka"

    return-object p0

    .line 377
    :cond_e9
    if-eqz v7, :cond_100

    if-eqz v0, :cond_100

    if-nez v2, :cond_100

    if-nez v4, :cond_100

    if-nez v5, :cond_100

    .line 378
    invoke-static {p0, v6, v1}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result v6

    mul-float v12, v12, v8

    cmpl-float v6, v6, v12

    if-lez v6, :cond_100

    .line 379
    const-string p0, "Pistol"

    return-object p0

    .line 382
    :cond_100
    if-eqz v0, :cond_10b

    if-eqz v2, :cond_10b

    if-eqz v4, :cond_10b

    if-nez v5, :cond_10b

    .line 383
    const-string p0, "Three_Fingers"

    return-object p0

    .line 385
    :cond_10b
    const-string v6, ""

    if-eqz v0, :cond_125

    if-eqz v2, :cond_125

    if-nez v4, :cond_125

    if-nez v5, :cond_125

    .line 386
    invoke-static {p0, v1, v3}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result p0

    .line 387
    const v0, 0x3eb33333    # 0.35f

    mul-float v8, v8, v0

    cmpl-float p0, p0, v8

    if-lez p0, :cond_124

    const-string v6, "Victory"

    :cond_124
    return-object v6

    .line 389
    :cond_125
    if-eqz v0, :cond_130

    if-nez v2, :cond_130

    if-nez v4, :cond_130

    if-nez v5, :cond_130

    .line 390
    const-string p0, "Pointing_Up"

    return-object p0

    .line 392
    :cond_130
    return-object v6
.end method

.method private static distance([FII)F
    .registers 5

    .line 414
    mul-int/lit8 p1, p1, 0x2

    aget v0, p0, p1

    mul-int/lit8 p2, p2, 0x2

    aget v1, p0, p2

    sub-float/2addr v0, v1

    .line 415
    add-int/lit8 p1, p1, 0x1

    aget p1, p0, p1

    add-int/lit8 p2, p2, 0x1

    aget p0, p0, p2

    sub-float/2addr p1, p0

    .line 416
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

    .line 406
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

    .line 397
    const-string v0, "Middle_Finger"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 398
    const-string v0, "Rock_On"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 399
    const-string v0, "Shaka"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 400
    const-string v0, "OK"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 401
    const-string v0, "Pistol"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    .line 402
    const-string v0, "Three_Fingers"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32

    .line 397
    const/4 p0, 0x0

    return p0

    :cond_32
    const/4 p0, 0x1

    return p0
.end method

.method private readHand(Ljava/lang/Object;)[F
    .registers 11

    .line 276
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lwq/facemask/GestureTracker;->landmarksMethod:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 277
    instance-of v1, p1, Ljava/util/List;

    if-nez v1, :cond_f

    .line 278
    return-object v0

    .line 280
    :cond_f
    check-cast p1, Ljava/util/List;

    .line 281
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6f

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/util/List;

    if-nez v1, :cond_20

    goto :goto_6f

    .line 284
    :cond_20
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 285
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v3, 0x15

    if-ge v1, v3, :cond_2f

    .line 286
    return-object v0

    .line 288
    :cond_2f
    const/16 v1, 0x2a

    new-array v1, v1, [F

    .line 289
    const/4 v4, 0x0

    :goto_34
    if-lt v4, v3, :cond_37

    .line 302
    return-object v1

    .line 290
    :cond_37
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 291
    if-nez v5, :cond_3e

    .line 292
    return-object v0

    .line 294
    :cond_3e
    iget-object v6, p0, Lwq/facemask/GestureTracker;->landmarkX:Ljava/lang/reflect/Method;

    new-array v7, v2, [Ljava/lang/Object;

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 295
    iget-object v7, p0, Lwq/facemask/GestureTracker;->landmarkY:Ljava/lang/reflect/Method;

    new-array v8, v2, [Ljava/lang/Object;

    invoke-virtual {v7, v5, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 296
    instance-of v7, v6, Ljava/lang/Number;

    if-eqz v7, :cond_6e

    instance-of v7, v5, Ljava/lang/Number;

    if-nez v7, :cond_57

    goto :goto_6e

    .line 299
    :cond_57
    mul-int/lit8 v7, v4, 0x2

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    aput v6, v1, v7

    .line 300
    add-int/lit8 v7, v7, 0x1

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    aput v5, v1, v7
    :try_end_6b
    .catchall {:try_start_1 .. :try_end_6b} :catchall_70

    .line 289
    add-int/lit8 v4, v4, 0x1

    goto :goto_34

    .line 297
    :cond_6e
    :goto_6e
    return-object v0

    .line 282
    :cond_6f
    :goto_6f
    return-object v0

    .line 303
    :catchall_70
    move-exception p1

    .line 304
    const-string v1, "facemask-gesture"

    const-string v2, "landmarks"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 305
    return-object v0
.end method

.method private static thumbExtended([F)Z
    .registers 4

    .line 410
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

    .line 422
    :try_start_0
    iget-object v0, p0, Lwq/facemask/GestureTracker;->closeMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lwq/facemask/GestureTracker;->recognizer:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 423
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 425
    return-void
.end method

.method public detect(Landroid/graphics/Bitmap;J)Ljava/lang/String;
    .registers 15

    .line 160
    const-string p2, "gesture: "

    const-string p3, ""

    if-eqz p1, :cond_18d

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_18d

    .line 174
    :cond_e
    const/4 v0, 0x1

    :try_start_f
    iget-object v1, p0, Lwq/facemask/GestureTracker;->imageBuilderCtor:Ljava/lang/reflect/Constructor;

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 175
    iget-object v1, p0, Lwq/facemask/GestureTracker;->imageBuild:Ljava/lang/reflect/Method;

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 176
    iget-object v1, p0, Lwq/facemask/GestureTracker;->recognize:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lwq/facemask/GestureTracker;->recognizer:Ljava/lang/Object;

    new-array v4, v0, [Ljava/lang/Object;

    aput-object p1, v4, v3

    invoke-virtual {v1, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 177
    nop

    .line 178
    nop

    .line 179
    nop

    .line 180
    nop

    .line 181
    nop

    .line 182
    const/4 v1, 0x0

    if-eqz p1, :cond_ba

    .line 183
    invoke-direct {p0, p1}, Lwq/facemask/GestureTracker;->readHand(Ljava/lang/Object;)[F

    move-result-object v2

    .line 184
    iget-object v4, p0, Lwq/facemask/GestureTracker;->gesturesMethod:Ljava/lang/reflect/Method;

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, p1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 185
    instance-of v4, p1, Ljava/util/List;

    if-eqz v4, :cond_b6

    .line 186
    check-cast p1, Ljava/util/List;

    .line 187
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_b6

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Ljava/util/List;

    if-eqz v4, :cond_b6

    .line 188
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 189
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

    .line 190
    if-nez v7, :cond_71

    .line 191
    goto :goto_63

    .line 193
    :cond_71
    iget-object v8, p0, Lwq/facemask/GestureTracker;->categoryName:Ljava/lang/reflect/Method;

    new-array v9, v3, [Ljava/lang/Object;

    invoke-virtual {v8, v7, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 194
    iget-object v9, p0, Lwq/facemask/GestureTracker;->categoryScore:Ljava/lang/reflect/Method;

    new-array v10, v3, [Ljava/lang/Object;

    invoke-virtual {v9, v7, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 195
    instance-of v9, v8, Ljava/lang/String;

    if-eqz v9, :cond_63

    instance-of v9, v7, Ljava/lang/Number;

    if-nez v9, :cond_8a

    .line 196
    goto :goto_63

    .line 198
    :cond_8a
    check-cast v8, Ljava/lang/String;

    .line 199
    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    .line 203
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_9f

    cmpl-float v9, v7, v4

    if-lez v9, :cond_9f

    .line 204
    nop

    .line 205
    move v4, v7

    move-object v6, v8

    .line 207
    :cond_9f
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-eqz v9, :cond_63

    const-string v9, "None"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ae

    .line 208
    goto :goto_63

    .line 210
    :cond_ae
    cmpl-float v9, v7, v1

    if-lez v9, :cond_63

    .line 211
    nop

    .line 212
    move v1, v7

    move-object v5, v8

    goto :goto_63

    .line 218
    :cond_b6
    move-object v5, p3

    move-object v6, v5

    const/4 v4, 0x0

    goto :goto_be

    .line 182
    :cond_ba
    const/4 v2, 0x0

    move-object v5, p3

    move-object v6, v5

    const/4 v4, 0x0

    .line 218
    :goto_be
    if-eqz v2, :cond_c4

    .line 219
    invoke-static {v2}, Lwq/facemask/TrackSignals;->publishHand([F)V

    .line 220
    goto :goto_c7

    .line 221
    :cond_c4
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 225
    :goto_c7
    invoke-static {}, Lwq/facemask/TrackSignals;->gesturesEnabled()Z

    move-result p1

    if-nez p1, :cond_ce

    .line 226
    return-object p3

    .line 228
    :cond_ce
    if-nez v2, :cond_d2

    move-object p1, p3

    goto :goto_d6

    :cond_d2
    invoke-static {v2}, Lwq/facemask/GestureTracker;->classifyHand([F)Ljava/lang/String;

    move-result-object p1

    .line 235
    :goto_d6
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_f6

    .line 236
    invoke-static {p1}, Lwq/facemask/GestureTracker;->isCustomGesture(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_f4

    .line 237
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_f4

    .line 238
    const/high16 v7, 0x3f000000    # 0.5f

    cmpg-float v7, v1, v7

    if-ltz v7, :cond_f4

    .line 239
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f6

    .line 235
    :cond_f4
    const/4 v7, 0x1

    goto :goto_f7

    :cond_f6
    const/4 v7, 0x0

    .line 240
    :goto_f7
    if-eqz v7, :cond_109

    .line 241
    nop

    .line 243
    const v5, 0x3f3851ec    # 0.72f

    cmpg-float v7, v1, v5

    if-gez v7, :cond_104

    .line 244
    const v1, 0x3f3851ec    # 0.72f

    .line 246
    :cond_104
    invoke-static {p1, v1}, Lwq/facemask/TrackSignals;->publishGesture(Ljava/lang/String;F)V

    .line 247
    move-object v5, p1

    goto :goto_112

    :cond_109
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_112

    .line 252
    invoke-static {v5, v1}, Lwq/facemask/TrackSignals;->publishGesture(Ljava/lang/String;F)V

    .line 256
    :cond_112
    :goto_112
    invoke-static {v6, v4}, Lwq/facemask/TrackSignals;->publishGestureRaw(Ljava/lang/String;F)V

    .line 257
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "raw="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 258
    const-string v1, " hand="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eqz v2, :cond_133

    const/4 v3, 0x1

    :cond_133
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " best="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 257
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 259
    iget-object v1, p0, Lwq/facemask/GestureTracker;->lastDiag:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15f

    .line 260
    iput-object p1, p0, Lwq/facemask/GestureTracker;->lastDiag:Ljava/lang/String;

    .line 261
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_15f
    .catchall {:try_start_f .. :try_end_15f} :catchall_160

    .line 263
    :cond_15f
    return-object v5

    .line 264
    :catchall_160
    move-exception p1

    .line 265
    iput-boolean v0, p0, Lwq/facemask/GestureTracker;->failed:Z

    .line 266
    const-string v0, "facemask-gesture"

    const-string v1, "recognize"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gesture "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 269
    return-object p3

    .line 161
    :cond_18d
    :goto_18d
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 162
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 163
    return-object p3
.end method

.method public isFailed()Z
    .registers 2

    .line 62
    iget-boolean v0, p0, Lwq/facemask/GestureTracker;->failed:Z

    return v0
.end method
