.class public final Lwq/facemask/GestureTracker;
.super Ljava/lang/Object;
.source "GestureTracker.java"


# static fields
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

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    if-eqz p1, :cond_1f2

    .line 47
    if-eqz p2, :cond_1ea

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_1ea

    .line 50
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 51
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1e2

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x186a0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1e2

    .line 54
    const-class v0, Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 57
    nop

    .line 56
    const-string v1, "com.google.mediapipe.tasks.core.BaseOptions"

    const/4 v2, 0x1

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 59
    nop

    .line 58
    const-string v3, "com.google.mediapipe.tasks.core.BaseOptions$Builder"

    invoke-static {v3, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 60
    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    const-string v6, "builder"

    invoke-virtual {v1, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v7, v4, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-virtual {v5, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 61
    new-array v7, v2, [Ljava/lang/Class;

    const-class v9, Ljava/lang/String;

    aput-object v9, v7, v4

    const-string v9, "setModelAssetPath"

    invoke-virtual {v3, v9, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 62
    new-array v9, v2, [Ljava/lang/Object;

    aput-object p2, v9, v4

    invoke-virtual {v7, v5, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    nop

    .line 63
    const-string p2, "com.google.mediapipe.tasks.core.Delegate"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 65
    const-string v7, "CPU"

    invoke-virtual {p2, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 66
    new-array v9, v2, [Ljava/lang/Class;

    aput-object p2, v9, v4

    const-string p2, "setDelegate"

    invoke-virtual {v3, p2, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 67
    new-array v9, v2, [Ljava/lang/Object;

    aput-object v7, v9, v4

    invoke-virtual {p2, v5, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    new-array p2, v4, [Ljava/lang/Class;

    const-string v7, "build"

    invoke-virtual {v3, v7, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {p2, v5, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 71
    nop

    .line 72
    nop

    .line 70
    const-string v3, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer$GestureRecognizerOptions"

    invoke-static {v3, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 74
    nop

    .line 75
    nop

    .line 73
    const-string v5, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer$GestureRecognizerOptions$Builder"

    invoke-static {v5, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 76
    new-array v9, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v6, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v9, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v8, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 77
    new-array v9, v2, [Ljava/lang/Class;

    aput-object v1, v9, v4

    const-string v1, "setBaseOptions"

    invoke-virtual {v5, v1, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 78
    new-array v9, v2, [Ljava/lang/Object;

    aput-object p2, v9, v4

    invoke-virtual {v1, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    nop

    .line 79
    const-string p2, "com.google.mediapipe.tasks.vision.core.RunningMode"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 81
    const-string v1, "IMAGE"

    invoke-virtual {p2, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 82
    new-array v9, v2, [Ljava/lang/Class;

    aput-object p2, v9, v4

    const-string p2, "setRunningMode"

    invoke-virtual {v5, p2, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 83
    new-array v9, v2, [Ljava/lang/Object;

    aput-object v1, v9, v4

    invoke-virtual {p2, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Integer;

    aput-object v1, p2, v4

    const-string v1, "setNumHands"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 85
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v1, v4

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Float;

    aput-object v1, p2, v4

    const-string v1, "setMinHandDetectionConfidence"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 87
    new-array v1, v2, [Ljava/lang/Object;

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    aput-object v10, v1, v4

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Float;

    aput-object v1, p2, v4

    const-string v1, "setMinHandPresenceConfidence"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 89
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    aput-object v10, v1, v4

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    new-array p2, v2, [Ljava/lang/Class;

    const-class v1, Ljava/lang/Float;

    aput-object v1, p2, v4

    const-string v1, "setMinTrackingConfidence"

    invoke-virtual {v5, v1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 91
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v1, v4

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    new-array p2, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v7, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array v1, v4, [Ljava/lang/Object;

    invoke-virtual {p2, v6, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 95
    nop

    .line 96
    nop

    .line 94
    const-string v1, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizer"

    invoke-static {v1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 97
    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    .line 98
    const-class v9, Landroid/content/Context;

    aput-object v9, v6, v4

    aput-object v3, v6, v2

    .line 97
    const-string v3, "createFromOptions"

    invoke-virtual {v1, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 98
    new-array v5, v5, [Ljava/lang/Object;

    aput-object p1, v5, v4

    aput-object p2, v5, v2

    invoke-virtual {v3, v8, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 97
    iput-object p1, p0, Lwq/facemask/GestureTracker;->recognizer:Ljava/lang/Object;

    .line 99
    if-eqz p1, :cond_1da

    .line 104
    nop

    .line 103
    const-string p1, "com.google.mediapipe.framework.image.MPImage"

    invoke-static {p1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 106
    nop

    .line 105
    const-string p2, "com.google.mediapipe.framework.image.BitmapImageBuilder"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 107
    new-array v3, v2, [Ljava/lang/Class;

    const-class v5, Landroid/graphics/Bitmap;

    aput-object v5, v3, v4

    invoke-virtual {p2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    iput-object v3, p0, Lwq/facemask/GestureTracker;->imageBuilderCtor:Ljava/lang/reflect/Constructor;

    .line 108
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {p2, v7, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lwq/facemask/GestureTracker;->imageBuild:Ljava/lang/reflect/Method;

    .line 109
    new-array p2, v4, [Ljava/lang/Class;

    const-string v3, "close"

    invoke-virtual {p1, v3, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iput-object p2, p0, Lwq/facemask/GestureTracker;->imageClose:Ljava/lang/reflect/Method;

    .line 110
    new-array p2, v2, [Ljava/lang/Class;

    aput-object p1, p2, v4

    const-string p1, "recognize"

    invoke-virtual {v1, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->recognize:Ljava/lang/reflect/Method;

    .line 113
    nop

    .line 114
    nop

    .line 112
    const-string p1, "com.google.mediapipe.tasks.vision.gesturerecognizer.GestureRecognizerResult"

    invoke-static {p1, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 116
    nop

    .line 115
    const-string p2, "com.google.mediapipe.tasks.components.containers.Category"

    invoke-static {p2, v2, v0}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p2

    .line 117
    const-string v0, "gestures"

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->gesturesMethod:Ljava/lang/reflect/Method;

    .line 118
    const-string p1, "categoryName"

    new-array v0, v4, [Ljava/lang/Class;

    invoke-virtual {p2, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->categoryName:Ljava/lang/reflect/Method;

    .line 119
    const-string p1, "score"

    new-array v0, v4, [Ljava/lang/Class;

    invoke-virtual {p2, p1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->categoryScore:Ljava/lang/reflect/Method;

    .line 120
    new-array p1, v4, [Ljava/lang/Class;

    invoke-virtual {v1, v3, p1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lwq/facemask/GestureTracker;->closeMethod:Ljava/lang/reflect/Method;

    .line 121
    invoke-static {v2}, Lwq/facemask/TrackSignals;->setGestureReady(Z)V

    .line 122
    return-void

    .line 100
    :cond_1da
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "GestureRecognizer.createFromOptions \u0420\u0406\u0420\u00b5\u0421\u0402\u0420\u0405\u0421\u0453\u0420\u00bb null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 52
    :cond_1e2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u0420\u0405\u0420\u00b5\u0421\u201a \u0420\u0458\u0420\u0455\u0420\u0491\u0420\u00b5\u0420\u00bb\u0420\u0451 gesture_recognizer.task"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 48
    :cond_1ea
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "\u0420\u0405\u0420\u00b5 \u0420\u00b7\u0420\u00b0\u0420\u0491\u0420\u00b0\u0420\u0405\u0420\u00b0 \u0420\u0458\u0420\u0455\u0420\u0491\u0420\u00b5\u0420\u00bb\u0421\u040a gesture_recognizer.task"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 45
    :cond_1f2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "context is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public close()V
    .registers 4

    .line 194
    :try_start_0
    iget-object v0, p0, Lwq/facemask/GestureTracker;->closeMethod:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lwq/facemask/GestureTracker;->recognizer:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 195
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 197
    return-void
.end method

.method public detect(Landroid/graphics/Bitmap;J)Ljava/lang/String;
    .registers 11

    .line 131
    const-string p2, ""

    if-eqz p1, :cond_103

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p3

    if-eqz p3, :cond_c

    goto/16 :goto_103

    .line 135
    :cond_c
    nop

    .line 137
    const/4 p3, 0x0

    const/4 v0, 0x0

    :try_start_f
    iget-object v1, p0, Lwq/facemask/GestureTracker;->imageBuilderCtor:Ljava/lang/reflect/Constructor;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    aput-object p1, v3, p3

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 138
    iget-object p1, p0, Lwq/facemask/GestureTracker;->imageBuild:Ljava/lang/reflect/Method;

    new-array v1, p3, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 139
    iget-object p1, p0, Lwq/facemask/GestureTracker;->recognize:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lwq/facemask/GestureTracker;->recognizer:Ljava/lang/Object;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, p3

    invoke-virtual {p1, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 140
    nop

    .line 141
    nop

    .line 142
    const/4 v1, 0x0

    if-eqz p1, :cond_a0

    .line 143
    iget-object v2, p0, Lwq/facemask/GestureTracker;->gesturesMethod:Ljava/lang/reflect/Method;

    new-array v3, p3, [Ljava/lang/Object;

    invoke-virtual {v2, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 144
    instance-of v2, p1, Ljava/util/List;

    if-eqz v2, :cond_a0

    .line 145
    check-cast p1, Ljava/util/List;

    .line 146
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/util/List;

    if-eqz v2, :cond_a0

    .line 147
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 148
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v2, p2

    :cond_5a
    :goto_5a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_61

    goto :goto_a1

    :cond_61
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 149
    if-nez v3, :cond_68

    .line 150
    goto :goto_5a

    .line 152
    :cond_68
    iget-object v4, p0, Lwq/facemask/GestureTracker;->categoryName:Ljava/lang/reflect/Method;

    new-array v5, p3, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 153
    iget-object v5, p0, Lwq/facemask/GestureTracker;->categoryScore:Ljava/lang/reflect/Method;

    new-array v6, p3, [Ljava/lang/Object;

    invoke-virtual {v5, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 154
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_5a

    instance-of v5, v3, Ljava/lang/Number;

    if-nez v5, :cond_81

    .line 155
    goto :goto_5a

    .line 157
    :cond_81
    check-cast v4, Ljava/lang/String;

    .line 158
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    .line 159
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_5a

    const-string v5, "None"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_98

    .line 160
    goto :goto_5a

    .line 162
    :cond_98
    cmpl-float v5, v3, v1

    if-lez v5, :cond_5a

    .line 163
    nop

    .line 164
    move v1, v3

    move-object v2, v4

    goto :goto_5a

    .line 170
    :cond_a0
    move-object v2, p2

    :goto_a1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_ab

    .line 171
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 172
    goto :goto_ae

    .line 173
    :cond_ab
    invoke-static {v2, v1}, Lwq/facemask/TrackSignals;->publishGesture(Ljava/lang/String;F)V
    :try_end_ae
    .catchall {:try_start_f .. :try_end_ae} :catchall_bc

    .line 175
    :goto_ae
    nop

    .line 182
    if-eqz v0, :cond_bb

    .line 184
    :try_start_b1
    iget-object p1, p0, Lwq/facemask/GestureTracker;->imageClose:Ljava/lang/reflect/Method;

    new-array p2, p3, [Ljava/lang/Object;

    invoke-virtual {p1, v0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b8
    .catchall {:try_start_b1 .. :try_end_b8} :catchall_b9

    goto :goto_ba

    .line 185
    :catchall_b9
    move-exception p1

    :goto_ba
    nop

    .line 175
    :cond_bb
    return-object v2

    .line 176
    :catchall_bc
    move-exception p1

    .line 177
    :try_start_bd
    const-string v1, "facemask-gesture"

    const-string v2, "recognize"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 178
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "gesture "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "gesture: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_e8
    .catchall {:try_start_bd .. :try_end_e8} :catchall_f5

    .line 182
    if-eqz v0, :cond_f4

    .line 184
    :try_start_ea
    iget-object p1, p0, Lwq/facemask/GestureTracker;->imageClose:Ljava/lang/reflect/Method;

    new-array p3, p3, [Ljava/lang/Object;

    invoke-virtual {p1, v0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f1
    .catchall {:try_start_ea .. :try_end_f1} :catchall_f2

    goto :goto_f3

    .line 185
    :catchall_f2
    move-exception p1

    :goto_f3
    nop

    .line 180
    :cond_f4
    return-object p2

    .line 181
    :catchall_f5
    move-exception p1

    .line 182
    if-eqz v0, :cond_102

    .line 184
    :try_start_f8
    iget-object p2, p0, Lwq/facemask/GestureTracker;->imageClose:Ljava/lang/reflect/Method;

    new-array p3, p3, [Ljava/lang/Object;

    invoke-virtual {p2, v0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ff
    .catchall {:try_start_f8 .. :try_end_ff} :catchall_100

    goto :goto_101

    .line 185
    :catchall_100
    move-exception p2

    :goto_101
    nop

    .line 188
    :cond_102
    throw p1

    .line 132
    :cond_103
    :goto_103
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 133
    return-object p2
.end method
