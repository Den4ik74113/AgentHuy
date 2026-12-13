.class final Lwq/facemask/MpFastBackend;
.super Ljava/lang/Object;
.source "MpFastBackend.java"

# interfaces
.implements Lwq/facemask/FaceBackend;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwq/facemask/MpFastBackend$Anchor;,
        Lwq/facemask/MpFastBackend$FastSample;,
        Lwq/facemask/MpFastBackend$HeavyWorker;
    }
.end annotation


# static fields
.field private static final FAIL_BRIDGE:I = 0x4

.field private static final FAST_FAIL_LIMIT:I = 0x3

.field private static final LIVE_LANDMARK_EVERY:I = 0x4

.field private static final TAG:Ljava/lang/String; = "facemask-fast"

.field private static final VIDEO_LANDMARK_EVERY:I = 0x6

.field private static final WARMUP_HEAVY:I = 0x10

.field private static volatile liveLandmarkEvery:I


# instance fields
.field private anchor:Lwq/facemask/MpFastBackend$Anchor;

.field private boundingBoxM:Ljava/lang/reflect/Method;

.field private calls:J

.field private categoriesM:Ljava/lang/reflect/Method;

.field private closed:Z

.field private final context:Ljava/lang/Object;

.field private detectionsM:Ljava/lang/reflect/Method;

.field private fast:Ljava/lang/Object;

.field private fastBitmap:Landroid/graphics/Bitmap;

.field private fastBroken:Z

.field private fastClose:Ljava/lang/reflect/Method;

.field private fastDetectVideo:Ljava/lang/reflect/Method;

.field private fastError:Ljava/lang/String;

.field private fastFailures:I

.field private final fastStage:Z

.field private fastTried:Z

.field private firstCall:Z

.field private heavyBusy:Z

.field private final heavyLock:Ljava/lang/Object;

.field private heavySubmitted:J

.field private final heavyThread:Ljava/lang/Thread;

.field private imageBuild:Ljava/lang/reflect/Method;

.field private imageCtor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private jobBuffer:Ljava/nio/ByteBuffer;

.field private jobOutH:I

.field private jobOutW:I

.field private jobPixels:[I

.field private jobReady:Z

.field private jobSample:Lwq/facemask/MpFastBackend$FastSample;

.field private jobSrcH:I

.field private jobSrcW:I

.field private jobTimestamp:F

.field private keypointsM:Ljava/lang/reflect/Method;

.field private kpXM:Ljava/lang/reflect/Method;

.field private kpYM:Ljava/lang/reflect/Method;

.field private final landmarkEvery:I

.field private final landmarks:Lwq/facemask/MpDetector;

.field private lastFastTs:J

.field private lastGoodCall:J

.field private lastResult:Lwq/facemask/FaceBackend$Result;

.field private lastSubmitCall:J

.field private final lock:Ljava/lang/Object;

.field private modelBuffer:Ljava/nio/ByteBuffer;

.field private scoreM:Ljava/lang/reflect/Method;

.field private final taskFile:Ljava/io/File;


# direct methods
.method constructor <init>(Lwq/facemask/MpDetector;Ljava/lang/Object;Ljava/io/File;ZZ)V
    .registers 9

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    .line 68
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->heavyLock:Ljava/lang/Object;

    .line 82
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/MpFastBackend;->firstCall:Z

    .line 87
    const-wide/16 v1, -0x64

    iput-wide v1, p0, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    .line 89
    iput-wide v1, p0, Lwq/facemask/MpFastBackend;->lastSubmitCall:J

    .line 92
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lwq/facemask/MpFastBackend;->lastFastTs:J

    .line 115
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    .line 116
    iput-object p2, p0, Lwq/facemask/MpFastBackend;->context:Ljava/lang/Object;

    .line 117
    iput-object p3, p0, Lwq/facemask/MpFastBackend;->taskFile:Ljava/io/File;

    .line 118
    iput-boolean p5, p0, Lwq/facemask/MpFastBackend;->fastStage:Z

    .line 119
    if-eqz p4, :cond_2f

    sget p1, Lwq/facemask/MpFastBackend;->liveLandmarkEvery:I

    if-lez p1, :cond_2f

    sget p1, Lwq/facemask/MpFastBackend;->liveLandmarkEvery:I

    goto :goto_30

    :cond_2f
    const/4 p1, 0x4

    .line 120
    :goto_30
    if-eqz p4, :cond_33

    goto :goto_34

    :cond_33
    const/4 p1, 0x6

    :goto_34
    iput p1, p0, Lwq/facemask/MpFastBackend;->landmarkEvery:I

    .line 121
    const/4 p1, 0x0

    if-eqz p5, :cond_57

    .line 122
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lwq/facemask/MpFastBackend$HeavyWorker;

    invoke-direct {p3, p0, p1}, Lwq/facemask/MpFastBackend$HeavyWorker;-><init>(Lwq/facemask/MpFastBackend;Lwq/facemask/MpFastBackend$HeavyWorker;)V

    invoke-direct {p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p2, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    .line 123
    iget-object p1, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    const-string p2, "facemask-mp-landmarks"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 124
    iget-object p1, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 125
    iget-object p1, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 126
    goto :goto_59

    .line 127
    :cond_57
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    .line 129
    :goto_59
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/MpFastBackend;)Ljava/lang/Object;
    .registers 1

    .line 67
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1(Lwq/facemask/MpFastBackend;)Z
    .registers 1

    .line 79
    iget-boolean p0, p0, Lwq/facemask/MpFastBackend;->jobReady:Z

    return p0
.end method

.method static synthetic access$10(Lwq/facemask/MpFastBackend;)Lwq/facemask/MpFastBackend$FastSample;
    .registers 1

    .line 78
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->jobSample:Lwq/facemask/MpFastBackend$FastSample;

    return-object p0
.end method

.method static synthetic access$11(Lwq/facemask/MpFastBackend;Ljava/nio/ByteBuffer;)V
    .registers 2

    .line 71
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method static synthetic access$12(Lwq/facemask/MpFastBackend;[I)V
    .registers 2

    .line 72
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->jobPixels:[I

    return-void
.end method

.method static synthetic access$13(Lwq/facemask/MpFastBackend;Lwq/facemask/MpFastBackend$FastSample;)V
    .registers 2

    .line 78
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->jobSample:Lwq/facemask/MpFastBackend$FastSample;

    return-void
.end method

.method static synthetic access$14(Lwq/facemask/MpFastBackend;Z)V
    .registers 2

    .line 79
    iput-boolean p1, p0, Lwq/facemask/MpFastBackend;->jobReady:Z

    return-void
.end method

.method static synthetic access$15(Lwq/facemask/MpFastBackend;Z)V
    .registers 2

    .line 80
    iput-boolean p1, p0, Lwq/facemask/MpFastBackend;->heavyBusy:Z

    return-void
.end method

.method static synthetic access$16(Lwq/facemask/MpFastBackend;)Ljava/lang/Object;
    .registers 1

    .line 68
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->heavyLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$17(Lwq/facemask/MpFastBackend;)Lwq/facemask/MpDetector;
    .registers 1

    .line 55
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    return-object p0
.end method

.method static synthetic access$18(Lwq/facemask/MpFastBackend;Lwq/facemask/MpFastBackend$Anchor;)V
    .registers 2

    .line 84
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->anchor:Lwq/facemask/MpFastBackend$Anchor;

    return-void
.end method

.method static synthetic access$2(Lwq/facemask/MpFastBackend;)Z
    .registers 1

    .line 81
    iget-boolean p0, p0, Lwq/facemask/MpFastBackend;->closed:Z

    return p0
.end method

.method static synthetic access$3(Lwq/facemask/MpFastBackend;)Ljava/nio/ByteBuffer;
    .registers 1

    .line 71
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static synthetic access$4(Lwq/facemask/MpFastBackend;)[I
    .registers 1

    .line 72
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->jobPixels:[I

    return-object p0
.end method

.method static synthetic access$5(Lwq/facemask/MpFastBackend;)I
    .registers 1

    .line 73
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobSrcW:I

    return p0
.end method

.method static synthetic access$6(Lwq/facemask/MpFastBackend;)I
    .registers 1

    .line 74
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobSrcH:I

    return p0
.end method

.method static synthetic access$7(Lwq/facemask/MpFastBackend;)I
    .registers 1

    .line 75
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobOutW:I

    return p0
.end method

.method static synthetic access$8(Lwq/facemask/MpFastBackend;)I
    .registers 1

    .line 76
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobOutH:I

    return p0
.end method

.method static synthetic access$9(Lwq/facemask/MpFastBackend;)F
    .registers 1

    .line 77
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobTimestamp:F

    return p0
.end method

.method private anchored(Lwq/facemask/MpFastBackend$FastSample;Lwq/facemask/MpFastBackend$Anchor;)Lwq/facemask/FaceBackend$Result;
    .registers 8

    .line 257
    iget v0, p1, Lwq/facemask/MpFastBackend$FastSample;->dist:F

    iget v1, p2, Lwq/facemask/MpFastBackend$Anchor;->fastDist:F

    div-float/2addr v0, v1

    .line 258
    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_73

    const/high16 v1, 0x40000000    # 2.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_12

    goto :goto_73

    .line 261
    :cond_12
    new-instance v1, Lwq/facemask/FaceBackend$Result;

    invoke-direct {v1}, Lwq/facemask/FaceBackend$Result;-><init>()V

    .line 262
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyLx:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->lx:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastLx:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->lx:F

    .line 263
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyLy:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->ly:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastLy:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->ly:F

    .line 264
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyRx:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->rx:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastRx:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->rx:F

    .line 265
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyRy:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->ry:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastRy:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->ry:F

    .line 266
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyRoll:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->roll:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastRoll:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->roll:F

    .line 267
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyHw:F

    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_54

    const/high16 v0, 0x7fc00000    # Float.NaN

    goto :goto_58

    :cond_54
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyHw:F

    mul-float v0, v0, v2

    :goto_58
    iput v0, v1, Lwq/facemask/FaceBackend$Result;->hw:F

    .line 268
    iget v0, p2, Lwq/facemask/MpFastBackend$Anchor;->yaw:F

    iput v0, v1, Lwq/facemask/FaceBackend$Result;->yaw:F

    .line 269
    iget p2, p2, Lwq/facemask/MpFastBackend$Anchor;->pitch:F

    iput p2, v1, Lwq/facemask/FaceBackend$Result;->pitch:F

    .line 270
    iget p2, p1, Lwq/facemask/MpFastBackend$FastSample;->bx:F

    iput p2, v1, Lwq/facemask/FaceBackend$Result;->bx:F

    .line 271
    iget p2, p1, Lwq/facemask/MpFastBackend$FastSample;->by:F

    iput p2, v1, Lwq/facemask/FaceBackend$Result;->by:F

    .line 272
    iget p2, p1, Lwq/facemask/MpFastBackend$FastSample;->bw:F

    iput p2, v1, Lwq/facemask/FaceBackend$Result;->bw:F

    .line 273
    iget p1, p1, Lwq/facemask/MpFastBackend$FastSample;->conf:F

    iput p1, v1, Lwq/facemask/FaceBackend$Result;->conf:F

    .line 274
    return-object v1

    .line 259
    :cond_73
    :goto_73
    const/4 p1, 0x0

    return-object p1
.end method

.method private detectFast([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/MpFastBackend$FastSample;
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 511
    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move/from16 v10, p3

    move/from16 v11, p4

    iget-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1c

    iget-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ne v2, v10, :cond_1c

    .line 512
    iget-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-eq v2, v11, :cond_24

    .line 513
    :cond_1c
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v10, v11, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    .line 515
    :cond_24
    if-eqz v0, :cond_32

    .line 516
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    .line 517
    iget-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v0}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 518
    goto :goto_42

    .line 519
    :cond_32
    iget-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object/from16 v3, p1

    move/from16 v5, p3

    move/from16 v8, p3

    move/from16 v9, p4

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 522
    :goto_42
    iget-object v0, v1, Lwq/facemask/MpFastBackend;->imageBuild:Ljava/lang/reflect/Method;

    iget-object v2, v1, Lwq/facemask/MpFastBackend;->imageCtor:Ljava/lang/reflect/Constructor;

    iget-object v3, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    invoke-virtual {v2, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 523
    const/high16 v2, 0x447a0000    # 1000.0f

    mul-float v2, v2, p7

    float-to-long v2, v2

    .line 524
    iget-wide v7, v1, Lwq/facemask/MpFastBackend;->lastFastTs:J

    cmp-long v5, v2, v7

    if-gtz v5, :cond_68

    .line 525
    iget-wide v2, v1, Lwq/facemask/MpFastBackend;->lastFastTs:J

    const-wide/16 v7, 0x1

    add-long/2addr v2, v7

    .line 527
    :cond_68
    iput-wide v2, v1, Lwq/facemask/MpFastBackend;->lastFastTs:J

    .line 529
    iget-object v5, v1, Lwq/facemask/MpFastBackend;->fastDetectVideo:Ljava/lang/reflect/Method;

    iget-object v7, v1, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x2

    new-array v8, v3, [Ljava/lang/Object;

    aput-object v0, v8, v6

    aput-object v2, v8, v4

    invoke-virtual {v5, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 530
    iget-object v2, v1, Lwq/facemask/MpFastBackend;->detectionsM:Ljava/lang/reflect/Method;

    new-array v5, v6, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 531
    const/4 v2, 0x0

    if-eqz v0, :cond_250

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_92

    goto/16 :goto_250

    .line 535
    :cond_92
    nop

    .line 536
    nop

    .line 537
    nop

    .line 538
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/high16 v0, -0x40800000    # -1.0f

    move-object v8, v2

    move-object v9, v8

    const/high16 v7, -0x40800000    # -1.0f

    :goto_9f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1c2

    .line 566
    if-nez v8, :cond_a8

    .line 567
    return-object v2

    .line 571
    :cond_a8
    iget-object v0, v1, Lwq/facemask/MpFastBackend;->kpXM:Ljava/lang/reflect/Method;

    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    new-array v13, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v5, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    move/from16 v13, p5

    int-to-float v5, v13

    mul-float v0, v0, v5

    .line 572
    iget-object v13, v1, Lwq/facemask/MpFastBackend;->kpYM:Ljava/lang/reflect/Method;

    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    new-array v15, v6, [Ljava/lang/Object;

    invoke-virtual {v13, v14, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->floatValue()F

    move-result v13

    move/from16 v14, p6

    int-to-float v14, v14

    mul-float v13, v13, v14

    .line 573
    iget-object v15, v1, Lwq/facemask/MpFastBackend;->kpXM:Ljava/lang/reflect/Method;

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    new-array v3, v6, [Ljava/lang/Object;

    invoke-virtual {v15, v12, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    mul-float v3, v3, v5

    .line 574
    iget-object v12, v1, Lwq/facemask/MpFastBackend;->kpYM:Ljava/lang/reflect/Method;

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    new-array v15, v6, [Ljava/lang/Object;

    invoke-virtual {v12, v4, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    mul-float v4, v4, v14

    .line 575
    cmpl-float v12, v0, v3

    if-lez v12, :cond_108

    .line 576
    nop

    .line 577
    nop

    .line 578
    nop

    .line 579
    nop

    .line 580
    nop

    .line 581
    goto :goto_112

    .line 575
    :cond_108
    move/from16 v16, v3

    move v3, v0

    move/from16 v0, v16

    move/from16 v17, v13

    move v13, v4

    move/from16 v4, v17

    .line 583
    :goto_112
    sub-float v12, v0, v3

    .line 584
    sub-float v15, v13, v4

    .line 585
    move/from16 p7, v7

    float-to-double v6, v12

    move/from16 p5, v3

    float-to-double v2, v15

    move/from16 p6, v13

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    double-to-float v12, v12

    .line 586
    const/high16 v13, 0x40800000    # 4.0f

    cmpg-float v13, v12, v13

    if-gez v13, :cond_12b

    .line 587
    const/4 v13, 0x0

    return-object v13

    .line 590
    :cond_12b
    const/4 v13, 0x0

    new-instance v15, Lwq/facemask/MpFastBackend$FastSample;

    invoke-direct {v15, v13}, Lwq/facemask/MpFastBackend$FastSample;-><init>(Lwq/facemask/MpFastBackend$FastSample;)V

    .line 591
    move/from16 v13, p5

    iput v13, v15, Lwq/facemask/MpFastBackend$FastSample;->lx:F

    .line 592
    iput v4, v15, Lwq/facemask/MpFastBackend$FastSample;->ly:F

    .line 593
    iput v0, v15, Lwq/facemask/MpFastBackend$FastSample;->rx:F

    .line 594
    move/from16 p5, v4

    move/from16 v4, p6

    iput v4, v15, Lwq/facemask/MpFastBackend$FastSample;->ry:F

    .line 595
    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    double-to-float v2, v2

    iput v2, v15, Lwq/facemask/MpFastBackend$FastSample;->roll:F

    .line 596
    iput v12, v15, Lwq/facemask/MpFastBackend$FastSample;->dist:F

    .line 597
    const/4 v2, 0x0

    cmpg-float v3, p7, v2

    if-gez v3, :cond_150

    const/high16 v7, 0x3f800000    # 1.0f

    goto :goto_152

    :cond_150
    move/from16 v7, p7

    :goto_152
    iput v7, v15, Lwq/facemask/MpFastBackend$FastSample;->conf:F

    .line 601
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x3

    if-lt v3, v4, :cond_190

    .line 603
    :try_start_15b
    iget-object v3, v1, Lwq/facemask/MpFastBackend;->kpXM:Ljava/lang/reflect/Method;

    const/4 v4, 0x2

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    mul-float v3, v3, v5

    .line 604
    add-float/2addr v0, v13

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v0, v0, v4

    .line 605
    sub-float/2addr v3, v0

    float-to-double v3, v3

    const v0, 0x3f266666    # 0.65f

    mul-float v0, v0, v12

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v6, v0

    invoke-static {v3, v4, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    neg-double v3, v3

    double-to-float v0, v3

    iput v0, v15, Lwq/facemask/MpFastBackend$FastSample;->yaw:F
    :try_end_18c
    .catchall {:try_start_15b .. :try_end_18c} :catchall_18d

    .line 606
    goto :goto_190

    :catchall_18d
    move-exception v0

    .line 607
    iput v2, v15, Lwq/facemask/MpFastBackend$FastSample;->yaw:F

    .line 610
    :cond_190
    :goto_190
    if-eqz v9, :cond_1b4

    if-lez v10, :cond_1b4

    if-lez v11, :cond_1b4

    .line 611
    invoke-virtual {v9}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    mul-float v0, v0, v5

    int-to-float v2, v10

    div-float/2addr v0, v2

    iput v0, v15, Lwq/facemask/MpFastBackend$FastSample;->bx:F

    .line 612
    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    mul-float v0, v0, v14

    int-to-float v3, v11

    div-float/2addr v0, v3

    iput v0, v15, Lwq/facemask/MpFastBackend$FastSample;->by:F

    .line 613
    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v0

    mul-float v0, v0, v5

    div-float/2addr v0, v2

    iput v0, v15, Lwq/facemask/MpFastBackend$FastSample;->bw:F

    .line 614
    goto :goto_1c1

    .line 615
    :cond_1b4
    iput v13, v15, Lwq/facemask/MpFastBackend$FastSample;->bx:F

    .line 616
    move/from16 v13, p5

    iput v13, v15, Lwq/facemask/MpFastBackend$FastSample;->by:F

    .line 617
    const v0, 0x40066666    # 2.1f

    mul-float v12, v12, v0

    iput v12, v15, Lwq/facemask/MpFastBackend$FastSample;->bw:F

    .line 619
    :goto_1c1
    return-object v15

    .line 538
    :cond_1c2
    move/from16 v13, p5

    move/from16 v14, p6

    move/from16 p7, v7

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 539
    nop

    .line 541
    :try_start_1cf
    iget-object v0, v1, Lwq/facemask/MpFastBackend;->categoriesM:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    new-array v7, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 542
    if-eqz v0, :cond_1f8

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1f8

    .line 543
    iget-object v3, v1, Lwq/facemask/MpFastBackend;->scoreM:Ljava/lang/reflect/Method;

    const/4 v7, 0x0

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    new-array v15, v7, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0
    :try_end_1f5
    .catchall {:try_start_1cf .. :try_end_1f5} :catchall_1f7

    .line 545
    move v6, v0

    goto :goto_1f8

    :catchall_1f7
    move-exception v0

    .line 548
    :cond_1f8
    :goto_1f8
    iget-object v0, v1, Lwq/facemask/MpFastBackend;->keypointsM:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    new-array v7, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Optional;

    .line 549
    if-eqz v0, :cond_248

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v3

    if-nez v3, :cond_20e

    .line 550
    const/4 v3, 0x2

    const/4 v7, 0x0

    goto :goto_24a

    .line 552
    :cond_20e
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Ljava/util/List;

    .line 553
    if-eqz v15, :cond_245

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x2

    if-ge v0, v3, :cond_220

    .line 554
    const/4 v7, 0x0

    goto :goto_24a

    .line 556
    :cond_220
    cmpl-float v0, v6, p7

    if-lez v0, :cond_243

    .line 557
    nop

    .line 558
    nop

    .line 560
    :try_start_226
    iget-object v0, v1, Lwq/facemask/MpFastBackend;->boundingBoxM:Ljava/lang/reflect/Method;
    :try_end_228
    .catchall {:try_start_226 .. :try_end_228} :catchall_23a

    const/4 v7, 0x0

    :try_start_229
    new-array v8, v7, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/graphics/RectF;
    :try_end_232
    .catchall {:try_start_229 .. :try_end_232} :catchall_238

    .line 561
    move v7, v6

    move-object v8, v15

    const/4 v2, 0x0

    const/4 v6, 0x0

    goto/16 :goto_9f

    :catchall_238
    move-exception v0

    goto :goto_23c

    :catchall_23a
    move-exception v0

    const/4 v7, 0x0

    .line 562
    :goto_23c
    move v7, v6

    move-object v8, v15

    const/4 v2, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    goto/16 :goto_9f

    .line 556
    :cond_243
    const/4 v7, 0x0

    goto :goto_24a

    .line 553
    :cond_245
    const/4 v3, 0x2

    const/4 v7, 0x0

    goto :goto_24a

    .line 549
    :cond_248
    const/4 v3, 0x2

    const/4 v7, 0x0

    .line 538
    :goto_24a
    move/from16 v7, p7

    const/4 v2, 0x0

    const/4 v6, 0x0

    goto/16 :goto_9f

    .line 532
    :cond_250
    :goto_250
    const/4 v2, 0x0

    return-object v2
.end method

.method private ensureFast()V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 434
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    if-nez v0, :cond_1cf

    iget-boolean v0, p0, Lwq/facemask/MpFastBackend;->fastTried:Z

    if-eqz v0, :cond_a

    goto/16 :goto_1cf

    .line 440
    :cond_a
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/MpFastBackend;->fastTried:Z

    .line 441
    const-class v1, Lwq/facemask/MpFastBackend;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 442
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setContextClassLoader(Ljava/lang/ClassLoader;)V

    .line 444
    iget-object v2, p0, Lwq/facemask/MpFastBackend;->taskFile:Ljava/io/File;

    invoke-static {v2}, Lwq/facemask/MpFastBackend;->readModel(Ljava/io/File;)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, p0, Lwq/facemask/MpFastBackend;->modelBuffer:Ljava/nio/ByteBuffer;

    .line 447
    nop

    .line 446
    const-string v2, "com.google.mediapipe.tasks.core.BaseOptions$Builder"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 449
    nop

    .line 448
    const-string v3, "com.google.mediapipe.tasks.core.BaseOptions"

    invoke-static {v3, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 450
    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    const-string v6, "builder"

    invoke-virtual {v3, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v7, v4, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-virtual {v5, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 451
    new-array v7, v0, [Ljava/lang/Class;

    const-class v9, Ljava/nio/ByteBuffer;

    aput-object v9, v7, v4

    const-string v9, "setModelAssetBuffer"

    invoke-virtual {v2, v9, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 452
    iget-object v9, p0, Lwq/facemask/MpFastBackend;->modelBuffer:Ljava/nio/ByteBuffer;

    new-array v10, v0, [Ljava/lang/Object;

    aput-object v9, v10, v4

    invoke-virtual {v7, v5, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 451
    nop

    .line 453
    new-array v7, v4, [Ljava/lang/Class;

    const-string v9, "build"

    invoke-virtual {v2, v9, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 456
    nop

    .line 457
    nop

    .line 455
    const-string v5, "com.google.mediapipe.tasks.vision.facedetector.FaceDetector$FaceDetectorOptions"

    invoke-static {v5, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 459
    nop

    .line 460
    nop

    .line 458
    const-string v7, "com.google.mediapipe.tasks.vision.facedetector.FaceDetector$FaceDetectorOptions$Builder"

    invoke-static {v7, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v7

    .line 462
    nop

    .line 461
    const-string v10, "com.google.mediapipe.tasks.vision.core.RunningMode"

    invoke-static {v10, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v10

    .line 463
    const-string v11, "VIDEO"

    invoke-virtual {v10, v11}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 464
    new-array v12, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v12, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v8, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 465
    new-array v12, v0, [Ljava/lang/Class;

    aput-object v3, v12, v4

    const-string v3, "setBaseOptions"

    invoke-virtual {v7, v3, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 466
    new-array v12, v0, [Ljava/lang/Object;

    aput-object v2, v12, v4

    invoke-virtual {v3, v6, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 465
    nop

    .line 467
    new-array v3, v0, [Ljava/lang/Class;

    aput-object v10, v3, v4

    const-string v6, "setRunningMode"

    invoke-virtual {v7, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 468
    new-array v6, v0, [Ljava/lang/Object;

    aput-object v11, v6, v4

    invoke-virtual {v3, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 467
    nop

    .line 469
    new-array v3, v0, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v6, v3, v4

    const-string v6, "setMinDetectionConfidence"

    invoke-virtual {v7, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 470
    const v6, 0x3ecccccd    # 0.4f

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    new-array v10, v0, [Ljava/lang/Object;

    aput-object v6, v10, v4

    invoke-virtual {v3, v2, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 469
    nop

    .line 471
    new-array v3, v0, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v6, v3, v4

    const-string v6, "setMinSuppressionThreshold"

    invoke-virtual {v7, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 472
    const v6, 0x3e99999a    # 0.3f

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    new-array v10, v0, [Ljava/lang/Object;

    aput-object v6, v10, v4

    invoke-virtual {v3, v2, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 471
    nop

    .line 473
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v7, v9, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 475
    const-string v3, "android.content.Context"

    invoke-static {v3, v4, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 477
    nop

    .line 476
    const-string v6, "com.google.mediapipe.tasks.vision.facedetector.FaceDetector"

    invoke-static {v6, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v6

    .line 478
    const/4 v7, 0x2

    new-array v10, v7, [Ljava/lang/Class;

    aput-object v3, v10, v4

    aput-object v5, v10, v0

    const-string v3, "createFromOptions"

    invoke-virtual {v6, v3, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 479
    iget-object v5, p0, Lwq/facemask/MpFastBackend;->context:Ljava/lang/Object;

    new-array v10, v7, [Ljava/lang/Object;

    aput-object v5, v10, v4

    aput-object v2, v10, v0

    invoke-virtual {v3, v8, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 478
    iput-object v2, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    .line 480
    nop

    .line 481
    const-string v2, "com.google.mediapipe.framework.image.MPImage"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 482
    new-array v3, v7, [Ljava/lang/Class;

    aput-object v2, v3, v4

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v3, v0

    .line 480
    const-string v2, "detectForVideo"

    invoke-virtual {v6, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lwq/facemask/MpFastBackend;->fastDetectVideo:Ljava/lang/reflect/Method;

    .line 483
    const-string v2, "close"

    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v6, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lwq/facemask/MpFastBackend;->fastClose:Ljava/lang/reflect/Method;

    .line 486
    nop

    .line 485
    const-string v2, "com.google.mediapipe.framework.image.BitmapImageBuilder"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 487
    new-array v3, v0, [Ljava/lang/Class;

    const-class v5, Landroid/graphics/Bitmap;

    aput-object v5, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    iput-object v3, p0, Lwq/facemask/MpFastBackend;->imageCtor:Ljava/lang/reflect/Constructor;

    .line 488
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v9, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lwq/facemask/MpFastBackend;->imageBuild:Ljava/lang/reflect/Method;

    .line 491
    nop

    .line 490
    const-string v2, "com.google.mediapipe.tasks.vision.facedetector.FaceDetectorResult"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 493
    nop

    .line 492
    const-string v3, "com.google.mediapipe.tasks.components.containers.Detection"

    invoke-static {v3, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 495
    nop

    .line 494
    const-string v5, "com.google.mediapipe.tasks.components.containers.NormalizedKeypoint"

    invoke-static {v5, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 497
    nop

    .line 496
    const-string v6, "com.google.mediapipe.tasks.components.containers.Category"

    invoke-static {v6, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 498
    const-string v1, "detections"

    new-array v6, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v1, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->detectionsM:Ljava/lang/reflect/Method;

    .line 499
    const-string v1, "keypoints"

    new-array v2, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->keypointsM:Ljava/lang/reflect/Method;

    .line 500
    const-string v1, "boundingBox"

    new-array v2, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->boundingBoxM:Ljava/lang/reflect/Method;

    .line 501
    const-string v1, "categories"

    new-array v2, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->categoriesM:Ljava/lang/reflect/Method;

    .line 502
    const-string v1, "score"

    new-array v2, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->scoreM:Ljava/lang/reflect/Method;

    .line 503
    const-string v0, "x"

    new-array v1, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->kpXM:Ljava/lang/reflect/Method;

    .line 504
    const-string v0, "y"

    new-array v1, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->kpYM:Ljava/lang/reflect/Method;

    .line 505
    const-string v0, "fast detector ready: FaceDetector"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 506
    const-string v0, "facemask-fast"

    const-string v1, "FaceDetector stage ready"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    return-void

    .line 435
    :cond_1cf
    :goto_1cf
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    if-eqz v0, :cond_1d4

    .line 438
    return-void

    .line 436
    :cond_1d4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "fast detector is not available"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private heavyCall([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;
    .registers 19

    .line 330
    move-object v1, p0

    iget-object v2, v1, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    .line 331
    const/4 v9, 0x0

    if-nez v2, :cond_c

    .line 332
    const-string v0, "fast: no landmark fallback detector"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 333
    return-object v9

    .line 335
    :cond_c
    iget-object v10, v1, Lwq/facemask/MpFastBackend;->heavyLock:Ljava/lang/Object;

    monitor-enter v10

    .line 337
    if-eqz p2, :cond_26

    .line 338
    :try_start_11
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 339
    move-object v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-virtual/range {v2 .. v8}, Lwq/facemask/MpDetector;->detectBuffer(Ljava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v0
    :try_end_24
    .catchall {:try_start_11 .. :try_end_24} :catchall_33

    :try_start_24
    monitor-exit v10
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_31

    return-object v0

    .line 341
    :cond_26
    move-object v0, p1

    move v3, p3

    move v4, p4

    move/from16 v5, p7

    :try_start_2b
    invoke-virtual {v2, p1, p3, p4, v5}, Lwq/facemask/MpDetector;->detect([IIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v0
    :try_end_2f
    .catchall {:try_start_2b .. :try_end_2f} :catchall_33

    :try_start_2f
    monitor-exit v10

    return-object v0

    .line 335
    :catchall_31
    move-exception v0

    goto :goto_3d

    .line 342
    :catchall_33
    move-exception v0

    .line 343
    const-string v2, "facemask-fast"

    const-string v3, "landmark detection failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 344
    monitor-exit v10

    return-object v9

    .line 335
    :goto_3d
    monitor-exit v10
    :try_end_3e
    .catchall {:try_start_2f .. :try_end_3e} :catchall_31

    throw v0
.end method

.method private noteFastFailure(Ljava/lang/Throwable;)V
    .registers 6

    .line 421
    iget v0, p0, Lwq/facemask/MpFastBackend;->fastFailures:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lwq/facemask/MpFastBackend;->fastFailures:I

    .line 422
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->fastError:Ljava/lang/String;

    .line 423
    iget v0, p0, Lwq/facemask/MpFastBackend;->fastFailures:I

    const-string v2, "facemask-fast"

    const/4 v3, 0x3

    if-ge v0, v3, :cond_38

    .line 424
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FaceDetector frame failed ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lwq/facemask/MpFastBackend;->fastFailures:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 425
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 424
    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 426
    return-void

    .line 428
    :cond_38
    iput-boolean v1, p0, Lwq/facemask/MpFastBackend;->fastBroken:Z

    .line 429
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fast detector disabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lwq/facemask/MpFastBackend;->fastError:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 430
    const-string v0, "FaceDetector unavailable, using landmarks only"

    invoke-static {v2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 431
    return-void
.end method

.method private process([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;
    .registers 27

    .line 144
    move-object/from16 v13, p0

    move/from16 v7, p5

    move/from16 v8, p6

    const/4 v1, 0x0

    if-lez p3, :cond_132

    if-lez p4, :cond_132

    if-lez v7, :cond_132

    if-gtz v8, :cond_11

    goto/16 :goto_132

    .line 150
    :cond_11
    iget-object v2, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 151
    :try_start_14
    iget-boolean v0, v13, Lwq/facemask/MpFastBackend;->closed:Z

    .line 152
    iget-boolean v3, v13, Lwq/facemask/MpFastBackend;->firstCall:Z

    .line 153
    const/4 v4, 0x0

    iput-boolean v4, v13, Lwq/facemask/MpFastBackend;->firstCall:Z

    .line 154
    iget-wide v5, v13, Lwq/facemask/MpFastBackend;->calls:J

    const-wide/16 v9, 0x1

    add-long v11, v5, v9

    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->calls:J

    .line 150
    monitor-exit v2
    :try_end_24
    .catchall {:try_start_14 .. :try_end_24} :catchall_12f

    .line 156
    if-eqz v0, :cond_27

    .line 157
    return-object v1

    .line 160
    :cond_27
    iget-boolean v0, v13, Lwq/facemask/MpFastBackend;->fastStage:Z

    if-nez v0, :cond_43

    .line 163
    invoke-direct/range {p0 .. p7}, Lwq/facemask/MpFastBackend;->heavyCall([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v0

    .line 164
    iget-object v2, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 165
    if-eqz v0, :cond_3e

    :try_start_34
    invoke-virtual {v0}, Lwq/facemask/FaceBackend$Result;->hasEyes()Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 166
    iput-object v0, v13, Lwq/facemask/MpFastBackend;->lastResult:Lwq/facemask/FaceBackend$Result;

    .line 167
    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    .line 164
    :cond_3e
    monitor-exit v2

    .line 170
    return-object v0

    .line 164
    :catchall_40
    move-exception v0

    monitor-exit v2
    :try_end_42
    .catchall {:try_start_34 .. :try_end_42} :catchall_40

    throw v0

    .line 173
    :cond_43
    nop

    .line 174
    iget-boolean v0, v13, Lwq/facemask/MpFastBackend;->fastBroken:Z

    if-nez v0, :cond_55

    .line 176
    :try_start_48
    invoke-direct/range {p0 .. p0}, Lwq/facemask/MpFastBackend;->ensureFast()V

    .line 177
    invoke-direct/range {p0 .. p7}, Lwq/facemask/MpFastBackend;->detectFast([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/MpFastBackend$FastSample;

    move-result-object v0
    :try_end_4f
    .catchall {:try_start_48 .. :try_end_4f} :catchall_51

    .line 178
    move-object v2, v0

    goto :goto_56

    :catchall_51
    move-exception v0

    .line 179
    invoke-direct {v13, v0}, Lwq/facemask/MpFastBackend;->noteFastFailure(Ljava/lang/Throwable;)V

    .line 185
    :cond_55
    move-object v2, v1

    :goto_56
    iget-boolean v0, v13, Lwq/facemask/MpFastBackend;->fastBroken:Z

    if-eqz v0, :cond_72

    .line 186
    invoke-direct/range {p0 .. p7}, Lwq/facemask/MpFastBackend;->heavyCall([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v0

    .line 187
    iget-object v5, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v5

    .line 188
    if-eqz v0, :cond_6d

    :try_start_63
    invoke-virtual {v0}, Lwq/facemask/FaceBackend$Result;->hasEyes()Z

    move-result v1

    if-eqz v1, :cond_6d

    .line 189
    iput-object v0, v13, Lwq/facemask/MpFastBackend;->lastResult:Lwq/facemask/FaceBackend$Result;

    .line 190
    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    .line 187
    :cond_6d
    monitor-exit v5

    .line 193
    return-object v0

    .line 187
    :catchall_6f
    move-exception v0

    monitor-exit v5
    :try_end_71
    .catchall {:try_start_63 .. :try_end_71} :catchall_6f

    throw v0

    .line 196
    :cond_72
    nop

    .line 197
    if-eqz v3, :cond_af

    .line 198
    invoke-direct/range {p0 .. p7}, Lwq/facemask/MpFastBackend;->heavyCall([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v0

    .line 199
    iget-object v5, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v5

    .line 200
    :try_start_7c
    iget-wide v14, v13, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    add-long/2addr v14, v9

    iput-wide v14, v13, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    .line 201
    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->lastSubmitCall:J

    .line 202
    if-eqz v0, :cond_aa

    invoke-virtual {v0}, Lwq/facemask/FaceBackend$Result;->hasEyes()Z

    move-result v6

    if-eqz v6, :cond_aa

    if-eqz v2, :cond_aa

    .line 203
    iget v6, v0, Lwq/facemask/FaceBackend$Result;->rx:F

    iget v9, v0, Lwq/facemask/FaceBackend$Result;->lx:F

    sub-float/2addr v6, v9

    float-to-double v9, v6

    .line 204
    iget v6, v0, Lwq/facemask/FaceBackend$Result;->ry:F

    iget v14, v0, Lwq/facemask/FaceBackend$Result;->ly:F

    sub-float/2addr v6, v14

    float-to-double v14, v6

    .line 203
    invoke-static {v9, v10, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v9

    .line 204
    const-wide/high16 v14, 0x4010000000000000L    # 4.0

    cmpl-double v6, v9, v14

    if-ltz v6, :cond_aa

    .line 205
    new-instance v6, Lwq/facemask/MpFastBackend$Anchor;

    invoke-direct {v6, v0, v2, v7, v8}, Lwq/facemask/MpFastBackend$Anchor;-><init>(Lwq/facemask/FaceBackend$Result;Lwq/facemask/MpFastBackend$FastSample;II)V

    iput-object v6, v13, Lwq/facemask/MpFastBackend;->anchor:Lwq/facemask/MpFastBackend$Anchor;

    .line 199
    :cond_aa
    monitor-exit v5

    goto :goto_b0

    :catchall_ac
    move-exception v0

    monitor-exit v5
    :try_end_ae
    .catchall {:try_start_7c .. :try_end_ae} :catchall_ac

    throw v0

    .line 197
    :cond_af
    move-object v0, v1

    .line 213
    :goto_b0
    iget-object v5, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v5

    .line 214
    :try_start_b3
    iget-object v6, v13, Lwq/facemask/MpFastBackend;->anchor:Lwq/facemask/MpFastBackend$Anchor;

    .line 215
    iget-object v9, v13, Lwq/facemask/MpFastBackend;->lastResult:Lwq/facemask/FaceBackend$Result;

    .line 216
    iget-wide v14, v13, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    sub-long v14, v11, v14

    .line 213
    monitor-exit v5
    :try_end_bc
    .catchall {:try_start_b3 .. :try_end_bc} :catchall_12c

    .line 219
    nop

    .line 220
    nop

    .line 221
    const/4 v5, 0x1

    if-eqz v2, :cond_d5

    if-eqz v6, :cond_d5

    iget v10, v6, Lwq/facemask/MpFastBackend$Anchor;->outW:I

    if-ne v10, v7, :cond_d5

    iget v10, v6, Lwq/facemask/MpFastBackend$Anchor;->outH:I

    if-ne v10, v8, :cond_d5

    .line 222
    invoke-direct {v13, v2, v6}, Lwq/facemask/MpFastBackend;->anchored(Lwq/facemask/MpFastBackend$FastSample;Lwq/facemask/MpFastBackend$Anchor;)Lwq/facemask/FaceBackend$Result;

    move-result-object v1

    .line 223
    if-nez v1, :cond_d3

    .line 226
    const/4 v10, 0x1

    goto :goto_d6

    .line 223
    :cond_d3
    const/4 v10, 0x0

    goto :goto_d6

    .line 229
    :cond_d5
    const/4 v10, 0x0

    :goto_d6
    if-nez v1, :cond_de

    if-eqz v2, :cond_de

    .line 230
    invoke-virtual {v2}, Lwq/facemask/MpFastBackend$FastSample;->toResult()Lwq/facemask/FaceBackend$Result;

    move-result-object v1

    .line 232
    :cond_de
    if-nez v1, :cond_e9

    if-eqz v0, :cond_e9

    invoke-virtual {v0}, Lwq/facemask/FaceBackend$Result;->hasEyes()Z

    move-result v16

    if-eqz v16, :cond_e9

    .line 233
    move-object v1, v0

    .line 235
    :cond_e9
    if-nez v1, :cond_f7

    if-nez v2, :cond_f7

    if-eqz v9, :cond_f7

    const-wide/16 v16, 0x4

    cmp-long v18, v14, v16

    if-gtz v18, :cond_f7

    .line 239
    move-object v14, v9

    goto :goto_f8

    .line 242
    :cond_f7
    move-object v14, v1

    :goto_f8
    if-eqz v14, :cond_10a

    if-nez v2, :cond_fe

    if-eqz v0, :cond_10a

    .line 243
    :cond_fe
    iget-object v1, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 244
    :try_start_101
    iput-object v14, v13, Lwq/facemask/MpFastBackend;->lastResult:Lwq/facemask/FaceBackend$Result;

    .line 245
    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    .line 243
    monitor-exit v1

    goto :goto_10a

    :catchall_107
    move-exception v0

    monitor-exit v1
    :try_end_109
    .catchall {:try_start_101 .. :try_end_109} :catchall_107

    throw v0

    .line 249
    :cond_10a
    :goto_10a
    if-nez v3, :cond_12b

    .line 250
    nop

    .line 251
    if-nez v10, :cond_115

    if-eqz v2, :cond_115

    if-eqz v6, :cond_115

    const/4 v0, 0x0

    goto :goto_116

    :cond_115
    const/4 v0, 0x1

    .line 250
    :goto_116
    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move-wide v10, v11

    move v12, v0

    invoke-direct/range {v1 .. v12}, Lwq/facemask/MpFastBackend;->scheduleHeavy(Lwq/facemask/MpFastBackend$FastSample;[ILjava/nio/ByteBuffer;IIIIFJZ)V

    .line 253
    :cond_12b
    return-object v14

    .line 213
    :catchall_12c
    move-exception v0

    :try_start_12d
    monitor-exit v5
    :try_end_12e
    .catchall {:try_start_12d .. :try_end_12e} :catchall_12c

    throw v0

    .line 150
    :catchall_12f
    move-exception v0

    :try_start_130
    monitor-exit v2
    :try_end_131
    .catchall {:try_start_130 .. :try_end_131} :catchall_12f

    throw v0

    .line 145
    :cond_132
    :goto_132
    return-object v1
.end method

.method private static readModel(Ljava/io/File;)Ljava/nio/ByteBuffer;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 628
    if-eqz p0, :cond_64

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_64

    .line 631
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 633
    :try_start_d
    const-string p0, "face_detector.tflite"

    invoke-virtual {v0, p0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0

    .line 634
    if-eqz p0, :cond_57

    .line 637
    invoke-virtual {v0, p0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_5f

    .line 639
    :try_start_19
    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v2

    long-to-int p0, v2

    .line 640
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    if-lez p0, :cond_23

    goto :goto_25

    :cond_23
    const/16 p0, 0x2000

    :goto_25
    invoke-direct {v2, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 641
    const/16 p0, 0x4000

    new-array p0, p0, [B

    .line 643
    nop

    :goto_2d
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-gtz v3, :cond_4d

    .line 646
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 647
    array-length v2, p0

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 648
    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 649
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;
    :try_end_45
    .catchall {:try_start_19 .. :try_end_45} :catchall_52

    .line 650
    nop

    .line 652
    :try_start_46
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_5f

    .line 655
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 650
    return-object v2

    .line 644
    :cond_4d
    const/4 v4, 0x0

    :try_start_4e
    invoke-virtual {v2, p0, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_52

    goto :goto_2d

    .line 651
    :catchall_52
    move-exception p0

    .line 652
    :try_start_53
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 653
    throw p0

    .line 635
    :cond_57
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "task has no face_detector.tflite"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_5f
    .catchall {:try_start_53 .. :try_end_5f} :catchall_5f

    .line 654
    :catchall_5f
    move-exception p0

    .line 655
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 656
    throw p0

    .line 629
    :cond_64
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "no face_landmarker.task"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private scheduleHeavy(Lwq/facemask/MpFastBackend$FastSample;[ILjava/nio/ByteBuffer;IIIIFJZ)V
    .registers 27

    .line 282
    move-object v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p4

    move/from16 v3, p5

    move-wide/from16 v4, p9

    iget-object v6, v1, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v6

    .line 283
    :try_start_c
    iget-boolean v7, v1, Lwq/facemask/MpFastBackend;->closed:Z

    if-nez v7, :cond_b1

    iget-boolean v7, v1, Lwq/facemask/MpFastBackend;->heavyBusy:Z

    if-nez v7, :cond_b1

    iget-boolean v7, v1, Lwq/facemask/MpFastBackend;->jobReady:Z

    if-eqz v7, :cond_1a

    goto/16 :goto_b1

    .line 286
    :cond_1a
    iget-wide v7, v1, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    const-wide/16 v9, 0x10

    const/4 v11, 0x0

    const/4 v12, 0x1

    cmp-long v13, v7, v9

    if-gez v13, :cond_26

    const/4 v7, 0x1

    goto :goto_27

    :cond_26
    const/4 v7, 0x0

    .line 287
    :goto_27
    if-nez v7, :cond_37

    iget v8, v1, Lwq/facemask/MpFastBackend;->landmarkEvery:I

    int-to-long v8, v8

    rem-long v8, v4, v8

    const-wide/16 v13, 0x0

    cmp-long v10, v8, v13

    if-eqz v10, :cond_37

    if-nez p11, :cond_37

    goto :goto_38

    :cond_37
    const/4 v11, 0x1

    .line 288
    :goto_38
    if-nez v11, :cond_3c

    .line 289
    monitor-exit v6

    return-void

    .line 291
    :cond_3c
    if-nez v0, :cond_4c

    iget-wide v8, v1, Lwq/facemask/MpFastBackend;->lastSubmitCall:J

    sub-long v8, v4, v8

    const-wide/16 v10, 0x3

    cmp-long v13, v8, v10

    if-gez v13, :cond_4c

    if-nez v7, :cond_4c

    .line 292
    monitor-exit v6

    return-void

    .line 295
    :cond_4c
    nop

    .line 296
    const/4 v7, 0x0

    if-eqz p3, :cond_7e

    .line 297
    mul-int v8, v2, v3

    mul-int/lit8 v8, v8, 0x4

    .line 298
    invoke-virtual/range {p3 .. p3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v9

    check-cast v9, Ljava/nio/ByteBuffer;

    .line 299
    invoke-virtual/range {p3 .. p3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v9

    if-ge v9, v8, :cond_62

    .line 300
    monitor-exit v6

    return-void

    .line 302
    :cond_62
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 303
    invoke-virtual/range {p3 .. p3}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 304
    invoke-virtual {v10, v8}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    move-result-object v8

    check-cast v8, Ljava/nio/ByteBuffer;

    .line 305
    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 306
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v8

    check-cast v8, Ljava/nio/ByteBuffer;

    .line 307
    iput-object v9, v1, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    .line 308
    iput-object v7, v1, Lwq/facemask/MpFastBackend;->jobPixels:[I

    .line 309
    goto :goto_8b

    :cond_7e
    if-eqz p2, :cond_af

    .line 310
    invoke-virtual/range {p2 .. p2}, [I->clone()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    iput-object v8, v1, Lwq/facemask/MpFastBackend;->jobPixels:[I

    .line 311
    iput-object v7, v1, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    .line 312
    nop

    .line 315
    :goto_8b
    iput v2, v1, Lwq/facemask/MpFastBackend;->jobSrcW:I

    .line 316
    iput v3, v1, Lwq/facemask/MpFastBackend;->jobSrcH:I

    .line 317
    move/from16 v2, p6

    iput v2, v1, Lwq/facemask/MpFastBackend;->jobOutW:I

    .line 318
    move/from16 v2, p7

    iput v2, v1, Lwq/facemask/MpFastBackend;->jobOutH:I

    .line 319
    move/from16 v2, p8

    iput v2, v1, Lwq/facemask/MpFastBackend;->jobTimestamp:F

    .line 320
    iput-object v0, v1, Lwq/facemask/MpFastBackend;->jobSample:Lwq/facemask/MpFastBackend$FastSample;

    .line 321
    iput-boolean v12, v1, Lwq/facemask/MpFastBackend;->jobReady:Z

    .line 322
    iget-wide v2, v1, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    const-wide/16 v7, 0x1

    add-long/2addr v2, v7

    iput-wide v2, v1, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    .line 323
    iput-wide v4, v1, Lwq/facemask/MpFastBackend;->lastSubmitCall:J

    .line 324
    iget-object v0, v1, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 282
    monitor-exit v6

    .line 326
    return-void

    .line 313
    :cond_af
    monitor-exit v6

    return-void

    .line 284
    :cond_b1
    :goto_b1
    monitor-exit v6

    return-void

    .line 282
    :catchall_b3
    move-exception v0

    monitor-exit v6
    :try_end_b5
    .catchall {:try_start_c .. :try_end_b5} :catchall_b3

    throw v0
.end method

.method static setLiveLandmarkEvery(I)V
    .registers 1

    .line 624
    if-lez p0, :cond_3

    goto :goto_4

    :cond_3
    const/4 p0, 0x0

    :goto_4
    sput p0, Lwq/facemask/MpFastBackend;->liveLandmarkEvery:I

    .line 625
    return-void
.end method


# virtual methods
.method public close()V
    .registers 7

    .line 678
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 679
    const/4 v1, 0x1

    :try_start_4
    iput-boolean v1, p0, Lwq/facemask/MpFastBackend;->closed:Z

    .line 680
    const/4 v1, 0x0

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    .line 681
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->jobPixels:[I

    .line 682
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->jobSample:Lwq/facemask/MpFastBackend$FastSample;

    .line 683
    const/4 v2, 0x0

    iput-boolean v2, p0, Lwq/facemask/MpFastBackend;->jobReady:Z

    .line 684
    iget-object v3, p0, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notifyAll()V

    .line 678
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_4 .. :try_end_16} :catchall_61

    .line 686
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    if-eqz v0, :cond_2a

    .line 688
    :try_start_1a
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    const-wide/16 v3, 0x5dc

    invoke-virtual {v0, v3, v4}, Ljava/lang/Thread;->join(J)V
    :try_end_21
    .catch Ljava/lang/InterruptedException; {:try_start_1a .. :try_end_21} :catch_22

    .line 689
    goto :goto_2a

    :catch_22
    move-exception v0

    .line 690
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 693
    :cond_2a
    :goto_2a
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    if-eqz v0, :cond_44

    .line 694
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->heavyLock:Ljava/lang/Object;

    monitor-enter v0

    .line 696
    :try_start_31
    iget-object v3, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    invoke-virtual {v3}, Lwq/facemask/MpDetector;->close()V
    :try_end_36
    .catchall {:try_start_31 .. :try_end_36} :catchall_37

    .line 697
    goto :goto_3f

    :catchall_37
    move-exception v3

    .line 698
    :try_start_38
    const-string v4, "facemask-fast"

    const-string v5, "landmark close"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 694
    :goto_3f
    monitor-exit v0

    goto :goto_44

    :catchall_41
    move-exception v1

    monitor-exit v0
    :try_end_43
    .catchall {:try_start_38 .. :try_end_43} :catchall_41

    throw v1

    .line 702
    :cond_44
    :goto_44
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    if-eqz v0, :cond_5c

    .line 704
    :try_start_48
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->fastClose:Ljava/lang/reflect/Method;

    iget-object v3, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_51
    .catchall {:try_start_48 .. :try_end_51} :catchall_52

    .line 705
    goto :goto_5a

    :catchall_52
    move-exception v0

    .line 706
    const-string v2, "facemask-fast"

    const-string v3, "fast close"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 708
    :goto_5a
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    .line 710
    :cond_5c
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    .line 711
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->modelBuffer:Ljava/nio/ByteBuffer;

    .line 712
    return-void

    .line 678
    :catchall_61
    move-exception v1

    :try_start_62
    monitor-exit v0
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_61

    throw v1
.end method

.method public detect([IIIF)Lwq/facemask/FaceBackend$Result;
    .registers 13

    .line 133
    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    move v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v0 .. v7}, Lwq/facemask/MpFastBackend;->process([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object p1

    return-object p1
.end method

.method public detectBuffer(Ljava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;
    .registers 15

    .line 139
    const/4 v1, 0x0

    move-object v0, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lwq/facemask/MpFastBackend;->process([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object p1

    return-object p1
.end method

.method public name()Ljava/lang/String;
    .registers 4

    .line 666
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    invoke-virtual {v0}, Lwq/facemask/MpDetector;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    :cond_b
    const-string v0, "MediaPipe"

    .line 667
    :goto_d
    iget-boolean v1, p0, Lwq/facemask/MpFastBackend;->fastStage:Z

    if-nez v1, :cond_12

    .line 668
    return-object v0

    .line 670
    :cond_12
    iget-boolean v1, p0, Lwq/facemask/MpFastBackend;->fastBroken:Z

    const-string v2, "FaceDetector + "

    if-eqz v1, :cond_38

    .line 671
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (fast: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lwq/facemask/MpFastBackend;->fastError:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 673
    :cond_38
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public supportsDirectBuffer()Z
    .registers 2

    .line 661
    const/4 v0, 0x1

    return v0
.end method
