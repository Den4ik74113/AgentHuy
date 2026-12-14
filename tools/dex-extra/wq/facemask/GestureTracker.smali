.class public final Lwq/facemask/GestureTracker;
.super Ljava/lang/Object;
.source "GestureTracker.java"


# static fields
.field private static final FALLBACK_SCORE:F = 0.72f

.field public static final GESTURE_INTERVAL_MS:J = 0x5aL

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

.field private final imageClose:Ljava/lang/reflect/Method;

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

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    const-string v0, ""

    iput-object v0, p0, Lwq/facemask/GestureTracker;->lastDiag:Ljava/lang/String;

    .line 56
    if-eqz p1, :cond_21c

    .line 59
    if-eqz p2, :cond_214

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_214

    .line 62
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 63
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_20c

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x186a0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_20c

    .line 66
    const-class v0, Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 69
    nop

    .line 68
    const-string v1, "com.google.mediapipe.tasks.core.BaseOptions"

    const/4 v2, 0x1

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 71
    nop

    .line 70
    const-string v3, "com.google.mediapipe.tasks.core.BaseOptions$Builder"

    invoke-static {v3, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 72
    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    const-string v6, "builder"

    invoke-virtual {v1, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v7, v4, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-virtual {v5, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 73
    new-array v7, v2, [Ljava/lang/Class;

    const-class v9, Ljava/lang/String;

    aput-object v9, v7, v4

    const-string v9, "setModelAssetPath"

    invoke-virtual {v3, v9, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 74
    new-array v9, v2, [Ljava/lang/Object;

    aput-object p2, v9, v4

    invoke-virtual {v7, v5, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    nop

    .line 75
    const-string p2, "com.google.mediapipe.tasks.core.Delegate"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 77
    const-string v7, "CPU"

    invoke-virtual {p2, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 78
    new-array v9, v2, [Ljava/lang/Class;

    aput-object p2, v9, v4

    const-string p2, "setDelegate"

    invoke-virtual {v3, p2, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 79
    new-array v9, v2, [Ljava/lang/Object;

    aput-object v7, v9, v4

    invoke-virtual {p2, v5, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    new-array p2, v4, [Ljava/lang/Class;

    const-string v7, "build"

    invoke-virtual {v3, v7, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {p2, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 83
    nop

    .line 84
    nop

    .line 82
    const-string v3, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer$GestureRecognizerOptions"

    invoke-static {v3, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 86
    nop

    .line 87
    nop

    .line 85
    const-string v5, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer$GestureRecognizerOptions$Builder"

    invoke-static {v5, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 88
    new-array v9, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v6, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v9, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v8, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 89
    new-array v9, v2, [Ljava/lang/Class;

    aput-object v1, v9, v4

    const-string v1, "setBaseOptions"

    invoke-virtual {v5, v1, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 90
    new-array v9, v2, [Ljava/lang/Object;

    aput-object p2, v9, v4

    invoke-virtual {v1, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    nop

    .line 91
    const-string p2, "com.google.mediapipe.tasks.vision.core.RunningMode"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 93
    const-string v1, "IMAGE"

    invoke-virtual {p2, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 94
    new-array v9, v2, [Ljava/lang/Class;

    aput-object p2, v9, v4

    const-string p2, "setRunningMode"

    invoke-virtual {v5, p2, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 95
    new-array v9, v2, [Ljava/lang/Object;

    aput-object v1, v9, v4

    invoke-virtual {p2, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Integer;

    aput-object v1, p2, v4

    const-string v1, "setNumHands"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 97
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v1, v4

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Float;

    aput-object v1, p2, v4

    const-string v1, "setMinHandDetectionConfidence"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 99
    new-array v1, v2, [Ljava/lang/Object;

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    aput-object v10, v1, v4

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Float;

    aput-object v1, p2, v4

    const-string v1, "setMinHandPresenceConfidence"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 101
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    aput-object v10, v1, v4

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Float;

    aput-object v1, p2, v4

    const-string v1, "setMinTrackingConfidence"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 103
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v1, v4

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    new-array p2, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v7, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array v1, v4, [Ljava/lang/Object;

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 107
    nop

    .line 108
    nop

    .line 106
    const-string v1, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer"

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 109
    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    .line 110
    const-class v9, Landroid/content/Context;

    aput-object v9, v6, v4

    aput-object v3, v6, v2

    .line 109
    const-string v3, "createFromOptions"

    invoke-virtual {v1, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 110
    new-array v5, v5, [Ljava/lang/Object;

    aput-object p1, v5, v4

    aput-object p2, v5, v2

    invoke-virtual {v3, v8, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 109
    iput-object p1, p0, Lwq/facemask/GestureTracker;->recognizer:Ljava/lang/Object;

    .line 111
    if-eqz p1, :cond_204

    .line 116
    nop

    .line 115
    const-string p1, "com.google.mediapipe.framework.image.MPImage"

    invoke-static {p1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 118
    nop

    .line 117
    const-string p2, "com.google.mediapipe.framework.image.BitmapImageBuilder"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 119
    new-array v3, v2, [Ljava/lang/Class;

    const-class v5, Landroid/graphics/Bitmap;

    aput-object v5, v3, v4

    invoke-virtual {p2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    iput-object v3, p0, Lwq/facemask/GestureTracker;->imageBuilderCtor:Ljava/lang/reflect/Constructor;

    .line 120
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {p2, v7, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lwq/facemask/GestureTracker;->imageBuild:Ljava/lang/reflect/Method;

    .line 121
    new-array p2, v4, [Ljava/lang/Class;

    const-string v3, "close"

    invoke-virtual {p1, v3, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lwq/facemask/GestureTracker;->imageClose:Ljava/lang/reflect/Method;

    .line 122
    new-array p2, v2, [Ljava/lang/Class;

    aput-object p1, p2, v4

    const-string p1, "recognize"

    invoke-virtual {v1, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->recognize:Ljava/lang/reflect/Method;

    .line 125
    nop

    .line 126
    nop

    .line 124
    const-string p1, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizerResult"

    invoke-static {p1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 128
    nop

    .line 127
    const-string p2, "com.google.mediapipe.tasks.components.containers.Category"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 129
    const-string v5, "gestures"

    new-array v6, v4, [Ljava/lang/Class;

    invoke-virtual {p1, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    iput-object v5, p0, Lwq/facemask/GestureTracker;->gesturesMethod:Ljava/lang/reflect/Method;

    .line 130
    const-string v5, "categoryName"

    new-array v6, v4, [Ljava/lang/Class;

    invoke-virtual {p2, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    iput-object v5, p0, Lwq/facemask/GestureTracker;->categoryName:Ljava/lang/reflect/Method;

    .line 131
    const-string v5, "score"

    new-array v6, v4, [Ljava/lang/Class;

    invoke-virtual {p2, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lwq/facemask/GestureTracker;->categoryScore:Ljava/lang/reflect/Method;

    .line 134
    const-string p2, "landmarks"

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {p1, p2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->landmarksMethod:Ljava/lang/reflect/Method;

    .line 136
    nop

    .line 137
    nop

    .line 135
    const-string p1, "com.google.mediapipe.tasks.components.containers.NormalizedLandmark"

    invoke-static {p1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 138
    const-string p2, "x"

    new-array v0, v4, [Ljava/lang/Class;

    invoke-virtual {p1, p2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lwq/facemask/GestureTracker;->landmarkX:Ljava/lang/reflect/Method;

    .line 139
    const-string p2, "y"

    new-array v0, v4, [Ljava/lang/Class;

    invoke-virtual {p1, p2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->landmarkY:Ljava/lang/reflect/Method;

    .line 140
    new-array p1, v4, [Ljava/lang/Class;

    invoke-virtual {v1, v3, p1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->closeMethod:Ljava/lang/reflect/Method;

    .line 141
    invoke-static {v2}, Lwq/facemask/TrackSignals;->setGestureReady(Z)V

    .line 142
    return-void

    .line 112
    :cond_204
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "GestureRecognizer.createFromOptions \u0420\u0406\u0420\u00b5\u0421\u0402\u0420\u0405\u0421\u0453\u0420\u00bb null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 64
    :cond_20c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u0420\u0405\u0420\u00b5\u0421\u201a \u0420\u0458\u0420\u0455\u0420\u0491\u0420\u00b5\u0420\u00bb\u0420\u0451 gesture_recognizer.task"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 60
    :cond_214
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u0420\u0405\u0420\u00b5 \u0420\u00b7\u0420\u00b0\u0420\u0491\u0420\u00b0\u0420\u0405\u0420\u00b0 \u0420\u0458\u0420\u0455\u0420\u0491\u0420\u00b5\u0420\u00bb\u0421\u040a gesture_recognizer.task"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 57
    :cond_21c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "context is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static classifyHand([F)Ljava/lang/String;
    .registers 12

    .line 296
    const/4 v0, 0x6

    const/16 v1, 0x8

    invoke-static {p0, v1, v0}, Lwq/facemask/GestureTracker;->extended([FII)Z

    move-result v0

    .line 297
    const/16 v2, 0xa

    const/16 v3, 0xc

    invoke-static {p0, v3, v2}, Lwq/facemask/GestureTracker;->extended([FII)Z

    move-result v2

    .line 298
    const/16 v4, 0x10

    const/16 v5, 0xe

    invoke-static {p0, v4, v5}, Lwq/facemask/GestureTracker;->extended([FII)Z

    move-result v4

    .line 299
    const/16 v5, 0x14

    const/16 v6, 0x12

    invoke-static {p0, v5, v6}, Lwq/facemask/GestureTracker;->extended([FII)Z

    move-result v5

    .line 300
    invoke-static {p0}, Lwq/facemask/GestureTracker;->thumbExtended([F)Z

    move-result v7

    .line 301
    const/4 v8, 0x1

    const/4 v9, 0x0

    if-nez v0, :cond_2f

    if-nez v2, :cond_2f

    if-nez v4, :cond_2f

    if-nez v5, :cond_2f

    const/4 v10, 0x1

    goto :goto_30

    :cond_2f
    const/4 v10, 0x0

    .line 302
    :goto_30
    if-eqz v10, :cond_88

    .line 305
    aget v0, p0, v6

    aget v2, p0, v9

    sub-float/2addr v0, v2

    .line 306
    const/16 v3, 0x13

    aget v3, p0, v3

    aget v4, p0, v8

    sub-float/2addr v3, v4

    .line 307
    aget v1, p0, v1

    sub-float/2addr v1, v2

    .line 308
    const/16 v2, 0x9

    aget p0, p0, v2

    sub-float/2addr p0, v4

    .line 309
    mul-float v2, v0, v0

    mul-float v4, v3, v3

    add-float/2addr v2, v4

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v2, v4

    .line 310
    mul-float v4, v1, v1

    mul-float v5, p0, p0

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 311
    if-eqz v7, :cond_85

    const v5, 0x38d1b717    # 1.0E-4f

    cmpl-float v6, v2, v5

    if-lez v6, :cond_85

    cmpl-float v5, v4, v5

    if-lez v5, :cond_85

    .line 312
    mul-float v0, v0, v1

    mul-float v3, v3, p0

    add-float/2addr v0, v3

    mul-float v2, v2, v4

    div-float/2addr v0, v2

    .line 313
    const p0, 0x3f0ccccd    # 0.55f

    cmpl-float p0, v0, p0

    if-lez p0, :cond_7b

    .line 314
    const-string p0, "Thumb_Up"

    return-object p0

    .line 316
    :cond_7b
    const p0, -0x40f33333    # -0.55f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_85

    .line 317
    const-string p0, "Thumb_Down"

    return-object p0

    .line 320
    :cond_85
    const-string p0, "Closed_Fist"

    return-object p0

    .line 322
    :cond_88
    if-eqz v0, :cond_93

    if-eqz v2, :cond_93

    if-eqz v4, :cond_93

    if-eqz v5, :cond_93

    .line 323
    const-string p0, "Open_Palm"

    return-object p0

    .line 325
    :cond_93
    if-eqz v7, :cond_a0

    if-eqz v0, :cond_a0

    if-eqz v5, :cond_a0

    if-nez v2, :cond_a0

    if-nez v4, :cond_a0

    .line 326
    const-string p0, "ILoveYou"

    return-object p0

    .line 328
    :cond_a0
    const-string v6, ""

    if-eqz v0, :cond_c1

    if-eqz v2, :cond_c1

    if-nez v4, :cond_c1

    if-nez v5, :cond_c1

    .line 329
    invoke-static {p0, v1, v3}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result v0

    .line 330
    const/4 v1, 0x5

    const/16 v2, 0x11

    invoke-static {p0, v1, v2}, Lwq/facemask/GestureTracker;->distance([FII)F

    move-result p0

    .line 331
    const v1, 0x3eb33333    # 0.35f

    mul-float p0, p0, v1

    cmpl-float p0, v0, p0

    if-lez p0, :cond_c0

    const-string v6, "Victory"

    :cond_c0
    return-object v6

    .line 333
    :cond_c1
    if-eqz v0, :cond_cc

    if-nez v2, :cond_cc

    if-nez v4, :cond_cc

    if-nez v5, :cond_cc

    .line 334
    const-string p0, "Pointing_Up"

    return-object p0

    .line 336
    :cond_cc
    return-object v6
.end method

.method private static distance([FII)F
    .registers 5

    .line 348
    mul-int/lit8 p1, p1, 0x2

    aget v0, p0, p1

    mul-int/lit8 p2, p2, 0x2

    aget v1, p0, p2

    sub-float/2addr v0, v1

    .line 349
    add-int/lit8 p1, p1, 0x1

    aget p1, p0, p1

    add-int/lit8 p2, p2, 0x1

    aget p0, p0, p2

    sub-float/2addr p1, p0

    .line 350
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

    .line 340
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

.method private readHand(Ljava/lang/Object;)[F
    .registers 11

    .line 255
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lwq/facemask/GestureTracker;->landmarksMethod:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 256
    instance-of v1, p1, Ljava/util/List;

    if-nez v1, :cond_f

    .line 257
    return-object v0

    .line 259
    :cond_f
    check-cast p1, Ljava/util/List;

    .line 260
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6f

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/util/List;

    if-nez v1, :cond_20

    goto :goto_6f

    .line 263
    :cond_20
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 264
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v3, 0x15

    if-ge v1, v3, :cond_2f

    .line 265
    return-object v0

    .line 267
    :cond_2f
    const/16 v1, 0x2a

    new-array v1, v1, [F

    .line 268
    const/4 v4, 0x0

    :goto_34
    if-lt v4, v3, :cond_37

    .line 281
    return-object v1

    .line 269
    :cond_37
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 270
    if-nez v5, :cond_3e

    .line 271
    return-object v0

    .line 273
    :cond_3e
    iget-object v6, p0, Lwq/facemask/GestureTracker;->landmarkX:Ljava/lang/reflect/Method;

    new-array v7, v2, [Ljava/lang/Object;

    invoke-virtual {v6, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 274
    iget-object v7, p0, Lwq/facemask/GestureTracker;->landmarkY:Ljava/lang/reflect/Method;

    new-array v8, v2, [Ljava/lang/Object;

    invoke-virtual {v7, v5, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 275
    instance-of v7, v6, Ljava/lang/Number;

    if-eqz v7, :cond_6e

    instance-of v7, v5, Ljava/lang/Number;

    if-nez v7, :cond_57

    goto :goto_6e

    .line 278
    :cond_57
    mul-int/lit8 v7, v4, 0x2

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    aput v6, v1, v7

    .line 279
    add-int/lit8 v7, v7, 0x1

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    aput v5, v1, v7
    :try_end_6b
    .catchall {:try_start_1 .. :try_end_6b} :catchall_70

    .line 268
    add-int/lit8 v4, v4, 0x1

    goto :goto_34

    .line 276
    :cond_6e
    :goto_6e
    return-object v0

    .line 261
    :cond_6f
    :goto_6f
    return-object v0

    .line 282
    :catchall_70
    move-exception p1

    .line 283
    const-string v1, "facemask-gesture"

    const-string v2, "landmarks"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 284
    return-object v0
.end method

.method private static thumbExtended([F)Z
    .registers 4

    .line 344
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

    .line 356
    :try_start_0
    iget-object v0, p0, Lwq/facemask/GestureTracker;->closeMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lwq/facemask/GestureTracker;->recognizer:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 357
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 359
    return-void
.end method

.method public detect(Landroid/graphics/Bitmap;J)Ljava/lang/String;
    .registers 20

    .line 151
    move-object/from16 v1, p0

    const-string v2, "gesture: "

    const-string v3, ""

    if-eqz p1, :cond_1b1

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_10

    goto/16 :goto_1b1

    .line 156
    :cond_10
    nop

    .line 158
    const/4 v4, 0x0

    const/4 v5, 0x0

    :try_start_13
    iget-object v0, v1, Lwq/facemask/GestureTracker;->imageBuilderCtor:Ljava/lang/reflect/Constructor;

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    aput-object p1, v7, v5

    invoke-virtual {v0, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7
    :try_end_1e
    .catchall {:try_start_13 .. :try_end_1e} :catchall_16b

    .line 159
    :try_start_1e
    iget-object v0, v1, Lwq/facemask/GestureTracker;->imageBuild:Ljava/lang/reflect/Method;

    new-array v8, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 160
    iget-object v0, v1, Lwq/facemask/GestureTracker;->recognize:Ljava/lang/reflect/Method;

    iget-object v8, v1, Lwq/facemask/GestureTracker;->recognizer:Ljava/lang/Object;

    new-array v9, v6, [Ljava/lang/Object;

    aput-object v7, v9, v5

    invoke-virtual {v0, v8, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 161
    nop

    .line 162
    nop

    .line 163
    nop

    .line 164
    nop

    .line 165
    nop

    .line 166
    const/4 v8, 0x0

    if-eqz v0, :cond_be

    .line 167
    invoke-direct {v1, v0}, Lwq/facemask/GestureTracker;->readHand(Ljava/lang/Object;)[F

    move-result-object v4

    .line 168
    iget-object v9, v1, Lwq/facemask/GestureTracker;->gesturesMethod:Ljava/lang/reflect/Method;

    new-array v10, v5, [Ljava/lang/Object;

    invoke-virtual {v9, v0, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 169
    instance-of v9, v0, Ljava/util/List;

    if-eqz v9, :cond_ba

    .line 170
    check-cast v0, Ljava/util/List;

    .line 171
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_ba

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    instance-of v9, v9, Ljava/util/List;

    if-eqz v9, :cond_ba

    .line 172
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 173
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v10, v3

    move-object v11, v10

    const/4 v9, 0x0

    :cond_67
    :goto_67
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-nez v12, :cond_6e

    goto :goto_c1

    :cond_6e
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 174
    if-nez v12, :cond_75

    .line 175
    goto :goto_67

    .line 177
    :cond_75
    iget-object v13, v1, Lwq/facemask/GestureTracker;->categoryName:Ljava/lang/reflect/Method;

    new-array v14, v5, [Ljava/lang/Object;

    invoke-virtual {v13, v12, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 178
    iget-object v14, v1, Lwq/facemask/GestureTracker;->categoryScore:Ljava/lang/reflect/Method;

    new-array v15, v5, [Ljava/lang/Object;

    invoke-virtual {v14, v12, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 179
    instance-of v14, v13, Ljava/lang/String;

    if-eqz v14, :cond_67

    instance-of v14, v12, Ljava/lang/Number;

    if-nez v14, :cond_8e

    .line 180
    goto :goto_67

    .line 182
    :cond_8e
    check-cast v13, Ljava/lang/String;

    .line 183
    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->floatValue()F

    move-result v12

    .line 187
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_a3

    cmpl-float v14, v12, v9

    if-lez v14, :cond_a3

    .line 188
    nop

    .line 189
    move v9, v12

    move-object v11, v13

    .line 191
    :cond_a3
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-eqz v14, :cond_67

    const-string v14, "None"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_b2

    .line 192
    goto :goto_67

    .line 194
    :cond_b2
    cmpl-float v14, v12, v8

    if-lez v14, :cond_67

    .line 195
    nop

    .line 196
    move v8, v12

    move-object v10, v13

    goto :goto_67

    .line 202
    :cond_ba
    move-object v10, v3

    move-object v11, v10

    const/4 v9, 0x0

    goto :goto_c1

    .line 166
    :cond_be
    move-object v10, v3

    move-object v11, v10

    const/4 v9, 0x0

    .line 202
    :goto_c1
    if-eqz v4, :cond_c7

    .line 203
    invoke-static {v4}, Lwq/facemask/TrackSignals;->publishHand([F)V

    .line 204
    goto :goto_ca

    .line 205
    :cond_c7
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 207
    :goto_ca
    if-nez v4, :cond_ce

    move-object v0, v3

    goto :goto_d2

    :cond_ce
    invoke-static {v4}, Lwq/facemask/GestureTracker;->classifyHand([F)Ljava/lang/String;

    move-result-object v0

    .line 211
    :goto_d2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_ec

    .line 212
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    if-eqz v12, :cond_ea

    .line 213
    const/high16 v12, 0x3f000000    # 0.5f

    cmpg-float v12, v8, v12

    if-ltz v12, :cond_ea

    .line 214
    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_ec

    .line 211
    :cond_ea
    const/4 v12, 0x1

    goto :goto_ed

    :cond_ec
    const/4 v12, 0x0

    .line 215
    :goto_ed
    if-eqz v12, :cond_ff

    .line 216
    nop

    .line 218
    const v10, 0x3f3851ec    # 0.72f

    cmpg-float v12, v8, v10

    if-gez v12, :cond_fa

    .line 219
    const v8, 0x3f3851ec    # 0.72f

    .line 221
    :cond_fa
    invoke-static {v0, v8}, Lwq/facemask/TrackSignals;->publishGesture(Ljava/lang/String;F)V

    .line 222
    move-object v10, v0

    goto :goto_10c

    :cond_ff
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_109

    .line 223
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 224
    goto :goto_10c

    .line 225
    :cond_109
    invoke-static {v10, v8}, Lwq/facemask/TrackSignals;->publishGesture(Ljava/lang/String;F)V

    .line 229
    :goto_10c
    invoke-static {v11, v9}, Lwq/facemask/TrackSignals;->publishGestureRaw(Ljava/lang/String;F)V

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, "raw="

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 231
    const-string v8, " hand="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v4, :cond_12d

    goto :goto_12e

    :cond_12d
    const/4 v6, 0x0

    :goto_12e
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " best="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 230
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 232
    iget-object v4, v1, Lwq/facemask/GestureTracker;->lastDiag:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_15a

    .line 233
    iput-object v0, v1, Lwq/facemask/GestureTracker;->lastDiag:Ljava/lang/String;

    .line 234
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_15a
    .catchall {:try_start_1e .. :try_end_15a} :catchall_168

    .line 236
    :cond_15a
    nop

    .line 243
    if-eqz v7, :cond_167

    .line 245
    :try_start_15d
    iget-object v0, v1, Lwq/facemask/GestureTracker;->imageClose:Ljava/lang/reflect/Method;

    new-array v2, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v7, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_164
    .catchall {:try_start_15d .. :try_end_164} :catchall_165

    goto :goto_166

    .line 246
    :catchall_165
    move-exception v0

    :goto_166
    nop

    .line 236
    :cond_167
    return-object v10

    .line 237
    :catchall_168
    move-exception v0

    move-object v4, v7

    goto :goto_16c

    :catchall_16b
    move-exception v0

    .line 238
    :goto_16c
    :try_start_16c
    const-string v6, "facemask-gesture"

    const-string v7, "recognize"

    invoke-static {v6, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 239
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "gesture "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 240
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_195
    .catchall {:try_start_16c .. :try_end_195} :catchall_1a2

    .line 243
    if-eqz v4, :cond_1a1

    .line 245
    :try_start_197
    iget-object v0, v1, Lwq/facemask/GestureTracker;->imageClose:Ljava/lang/reflect/Method;

    new-array v2, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19e
    .catchall {:try_start_197 .. :try_end_19e} :catchall_19f

    goto :goto_1a0

    .line 246
    :catchall_19f
    move-exception v0

    :goto_1a0
    nop

    .line 241
    :cond_1a1
    return-object v3

    .line 242
    :catchall_1a2
    move-exception v0

    move-object v2, v0

    .line 243
    if-eqz v4, :cond_1b0

    .line 245
    :try_start_1a6
    iget-object v0, v1, Lwq/facemask/GestureTracker;->imageClose:Ljava/lang/reflect/Method;

    new-array v3, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1ad
    .catchall {:try_start_1a6 .. :try_end_1ad} :catchall_1ae

    goto :goto_1af

    .line 246
    :catchall_1ae
    move-exception v0

    :goto_1af
    nop

    .line 249
    :cond_1b0
    throw v2

    .line 152
    :cond_1b1
    :goto_1b1
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 153
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 154
    return-object v3
.end method
