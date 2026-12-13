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

.field private final fastOnly:Z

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

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    .line 62
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->heavyLock:Ljava/lang/Object;

    .line 76
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/MpFastBackend;->firstCall:Z

    .line 81
    const-wide/16 v1, -0x64

    iput-wide v1, p0, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    .line 83
    iput-wide v1, p0, Lwq/facemask/MpFastBackend;->lastSubmitCall:J

    .line 86
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lwq/facemask/MpFastBackend;->lastFastTs:J

    .line 109
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    .line 110
    iput-object p2, p0, Lwq/facemask/MpFastBackend;->context:Ljava/lang/Object;

    .line 111
    iput-object p3, p0, Lwq/facemask/MpFastBackend;->taskFile:Ljava/io/File;

    .line 112
    iput-boolean p5, p0, Lwq/facemask/MpFastBackend;->fastOnly:Z

    .line 113
    if-eqz p4, :cond_2f

    sget p1, Lwq/facemask/MpFastBackend;->liveLandmarkEvery:I

    if-lez p1, :cond_2f

    sget p1, Lwq/facemask/MpFastBackend;->liveLandmarkEvery:I

    goto :goto_30

    :cond_2f
    const/4 p1, 0x4

    .line 114
    :goto_30
    if-eqz p4, :cond_33

    goto :goto_34

    :cond_33
    const/4 p1, 0x6

    :goto_34
    iput p1, p0, Lwq/facemask/MpFastBackend;->landmarkEvery:I

    .line 115
    const/4 p1, 0x0

    if-eqz p5, :cond_3c

    .line 119
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    .line 120
    goto :goto_59

    .line 121
    :cond_3c
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lwq/facemask/MpFastBackend$HeavyWorker;

    invoke-direct {p3, p0, p1}, Lwq/facemask/MpFastBackend$HeavyWorker;-><init>(Lwq/facemask/MpFastBackend;Lwq/facemask/MpFastBackend$HeavyWorker;)V

    invoke-direct {p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p2, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    .line 122
    iget-object p1, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    const-string p2, "facemask-mp-landmarks"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 123
    iget-object p1, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 124
    iget-object p1, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 126
    :goto_59
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/MpFastBackend;)Ljava/lang/Object;
    .registers 1

    .line 61
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1(Lwq/facemask/MpFastBackend;)Z
    .registers 1

    .line 73
    iget-boolean p0, p0, Lwq/facemask/MpFastBackend;->jobReady:Z

    return p0
.end method

.method static synthetic access$10(Lwq/facemask/MpFastBackend;)Lwq/facemask/MpFastBackend$FastSample;
    .registers 1

    .line 72
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->jobSample:Lwq/facemask/MpFastBackend$FastSample;

    return-object p0
.end method

.method static synthetic access$11(Lwq/facemask/MpFastBackend;Ljava/nio/ByteBuffer;)V
    .registers 2

    .line 65
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method static synthetic access$12(Lwq/facemask/MpFastBackend;[I)V
    .registers 2

    .line 66
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->jobPixels:[I

    return-void
.end method

.method static synthetic access$13(Lwq/facemask/MpFastBackend;Lwq/facemask/MpFastBackend$FastSample;)V
    .registers 2

    .line 72
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->jobSample:Lwq/facemask/MpFastBackend$FastSample;

    return-void
.end method

.method static synthetic access$14(Lwq/facemask/MpFastBackend;Z)V
    .registers 2

    .line 73
    iput-boolean p1, p0, Lwq/facemask/MpFastBackend;->jobReady:Z

    return-void
.end method

.method static synthetic access$15(Lwq/facemask/MpFastBackend;Z)V
    .registers 2

    .line 74
    iput-boolean p1, p0, Lwq/facemask/MpFastBackend;->heavyBusy:Z

    return-void
.end method

.method static synthetic access$16(Lwq/facemask/MpFastBackend;)Ljava/lang/Object;
    .registers 1

    .line 62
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

    .line 78
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->anchor:Lwq/facemask/MpFastBackend$Anchor;

    return-void
.end method

.method static synthetic access$2(Lwq/facemask/MpFastBackend;)Z
    .registers 1

    .line 75
    iget-boolean p0, p0, Lwq/facemask/MpFastBackend;->closed:Z

    return p0
.end method

.method static synthetic access$3(Lwq/facemask/MpFastBackend;)Ljava/nio/ByteBuffer;
    .registers 1

    .line 65
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static synthetic access$4(Lwq/facemask/MpFastBackend;)[I
    .registers 1

    .line 66
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->jobPixels:[I

    return-object p0
.end method

.method static synthetic access$5(Lwq/facemask/MpFastBackend;)I
    .registers 1

    .line 67
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobSrcW:I

    return p0
.end method

.method static synthetic access$6(Lwq/facemask/MpFastBackend;)I
    .registers 1

    .line 68
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobSrcH:I

    return p0
.end method

.method static synthetic access$7(Lwq/facemask/MpFastBackend;)I
    .registers 1

    .line 69
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobOutW:I

    return p0
.end method

.method static synthetic access$8(Lwq/facemask/MpFastBackend;)I
    .registers 1

    .line 70
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobOutH:I

    return p0
.end method

.method static synthetic access$9(Lwq/facemask/MpFastBackend;)F
    .registers 1

    .line 71
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobTimestamp:F

    return p0
.end method

.method private anchored(Lwq/facemask/MpFastBackend$FastSample;Lwq/facemask/MpFastBackend$Anchor;)Lwq/facemask/FaceBackend$Result;
    .registers 8

    .line 267
    iget v0, p1, Lwq/facemask/MpFastBackend$FastSample;->dist:F

    iget v1, p2, Lwq/facemask/MpFastBackend$Anchor;->fastDist:F

    div-float/2addr v0, v1

    .line 268
    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_72

    const/high16 v1, 0x40000000    # 2.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_12

    goto :goto_72

    .line 271
    :cond_12
    new-instance v1, Lwq/facemask/FaceBackend$Result;

    invoke-direct {v1}, Lwq/facemask/FaceBackend$Result;-><init>()V

    .line 272
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyLx:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->lx:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastLx:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->lx:F

    .line 273
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyLy:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->ly:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastLy:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->ly:F

    .line 274
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyRx:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->rx:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastRx:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->rx:F

    .line 275
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyRy:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->ry:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastRy:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->ry:F

    .line 276
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyRoll:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->roll:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastRoll:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->roll:F

    .line 277
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyHw:F

    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_54

    const/high16 v0, 0x7fc00000    # Float.NaN

    goto :goto_57

    :cond_54
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyHw:F

    mul-float/2addr v0, v2

    :goto_57
    iput v0, v1, Lwq/facemask/FaceBackend$Result;->hw:F

    .line 278
    iget v0, p2, Lwq/facemask/MpFastBackend$Anchor;->yaw:F

    iput v0, v1, Lwq/facemask/FaceBackend$Result;->yaw:F

    .line 279
    iget p2, p2, Lwq/facemask/MpFastBackend$Anchor;->pitch:F

    iput p2, v1, Lwq/facemask/FaceBackend$Result;->pitch:F

    .line 280
    iget p2, p1, Lwq/facemask/MpFastBackend$FastSample;->bx:F

    iput p2, v1, Lwq/facemask/FaceBackend$Result;->bx:F

    .line 281
    iget p2, p1, Lwq/facemask/MpFastBackend$FastSample;->by:F

    iput p2, v1, Lwq/facemask/FaceBackend$Result;->by:F

    .line 282
    iget p2, p1, Lwq/facemask/MpFastBackend$FastSample;->bw:F

    iput p2, v1, Lwq/facemask/FaceBackend$Result;->bw:F

    .line 283
    iget p1, p1, Lwq/facemask/MpFastBackend$FastSample;->conf:F

    iput p1, v1, Lwq/facemask/FaceBackend$Result;->conf:F

    .line 284
    return-object v1

    .line 269
    :cond_72
    :goto_72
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

    .line 519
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

    .line 520
    iget-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-eq v2, v11, :cond_24

    .line 521
    :cond_1c
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v10, v11, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    .line 523
    :cond_24
    if-eqz v0, :cond_2f

    .line 524
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 525
    iget-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v0}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 526
    goto :goto_3f

    .line 527
    :cond_2f
    iget-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object/from16 v3, p1

    move/from16 v5, p3

    move/from16 v8, p3

    move/from16 v9, p4

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 530
    :goto_3f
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

    .line 531
    const/high16 v2, 0x447a0000    # 1000.0f

    mul-float v2, v2, p7

    float-to-long v2, v2

    .line 532
    iget-wide v7, v1, Lwq/facemask/MpFastBackend;->lastFastTs:J

    cmp-long v5, v2, v7

    if-gtz v5, :cond_65

    .line 533
    iget-wide v2, v1, Lwq/facemask/MpFastBackend;->lastFastTs:J

    const-wide/16 v7, 0x1

    add-long/2addr v2, v7

    .line 535
    :cond_65
    iput-wide v2, v1, Lwq/facemask/MpFastBackend;->lastFastTs:J

    .line 537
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

    .line 538
    iget-object v2, v1, Lwq/facemask/MpFastBackend;->detectionsM:Ljava/lang/reflect/Method;

    new-array v5, v6, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 539
    const/4 v2, 0x0

    if-eqz v0, :cond_247

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_8f

    goto/16 :goto_247

    .line 543
    :cond_8f
    nop

    .line 544
    nop

    .line 545
    nop

    .line 546
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/high16 v0, -0x40800000    # -1.0f

    move v7, v0

    move-object v8, v2

    move-object v9, v8

    :goto_9b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1b3

    .line 574
    if-nez v8, :cond_a4

    .line 575
    return-object v2

    .line 579
    :cond_a4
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

    mul-float/2addr v0, v5

    .line 580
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

    mul-float/2addr v13, v14

    .line 581
    iget-object v15, v1, Lwq/facemask/MpFastBackend;->kpXM:Ljava/lang/reflect/Method;

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    new-array v3, v6, [Ljava/lang/Object;

    invoke-virtual {v15, v12, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    mul-float/2addr v3, v5

    .line 582
    iget-object v12, v1, Lwq/facemask/MpFastBackend;->kpYM:Ljava/lang/reflect/Method;

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    new-array v15, v6, [Ljava/lang/Object;

    invoke-virtual {v12, v4, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    mul-float/2addr v4, v14

    .line 583
    cmpl-float v12, v0, v3

    if-lez v12, :cond_100

    .line 584
    nop

    .line 585
    nop

    .line 586
    nop

    .line 587
    nop

    .line 588
    nop

    .line 589
    goto :goto_10a

    .line 583
    :cond_100
    move/from16 v16, v3

    move v3, v0

    move/from16 v0, v16

    move/from16 v17, v13

    move v13, v4

    move/from16 v4, v17

    .line 591
    :goto_10a
    sub-float v12, v0, v3

    .line 592
    sub-float v15, v13, v4

    .line 593
    move/from16 p7, v7

    float-to-double v6, v12

    move/from16 p5, v3

    float-to-double v2, v15

    move/from16 p6, v13

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v12

    double-to-float v12, v12

    .line 594
    const/high16 v13, 0x40800000    # 4.0f

    cmpg-float v13, v12, v13

    if-gez v13, :cond_123

    .line 595
    const/4 v13, 0x0

    return-object v13

    .line 598
    :cond_123
    const/4 v13, 0x0

    new-instance v15, Lwq/facemask/MpFastBackend$FastSample;

    invoke-direct {v15, v13}, Lwq/facemask/MpFastBackend$FastSample;-><init>(Lwq/facemask/MpFastBackend$FastSample;)V

    .line 599
    move/from16 v13, p5

    iput v13, v15, Lwq/facemask/MpFastBackend$FastSample;->lx:F

    .line 600
    iput v4, v15, Lwq/facemask/MpFastBackend$FastSample;->ly:F

    .line 601
    iput v0, v15, Lwq/facemask/MpFastBackend$FastSample;->rx:F

    .line 602
    move/from16 p5, v4

    move/from16 v4, p6

    iput v4, v15, Lwq/facemask/MpFastBackend$FastSample;->ry:F

    .line 603
    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    double-to-float v2, v2

    iput v2, v15, Lwq/facemask/MpFastBackend$FastSample;->roll:F

    .line 604
    iput v12, v15, Lwq/facemask/MpFastBackend$FastSample;->dist:F

    .line 605
    const/4 v2, 0x0

    cmpg-float v3, p7, v2

    if-gez v3, :cond_148

    const/high16 v7, 0x3f800000    # 1.0f

    goto :goto_14a

    :cond_148
    move/from16 v7, p7

    :goto_14a
    iput v7, v15, Lwq/facemask/MpFastBackend$FastSample;->conf:F

    .line 609
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x3

    if-lt v3, v4, :cond_185

    .line 611
    :try_start_153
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

    mul-float/2addr v3, v5

    .line 612
    add-float/2addr v0, v13

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v0, v4

    .line 613
    sub-float/2addr v3, v0

    float-to-double v3, v3

    const v0, 0x3f266666    # 0.65f

    mul-float/2addr v0, v12

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v6, v0

    invoke-static {v3, v4, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    neg-double v3, v3

    double-to-float v0, v3

    iput v0, v15, Lwq/facemask/MpFastBackend$FastSample;->yaw:F
    :try_end_181
    .catchall {:try_start_153 .. :try_end_181} :catchall_182

    .line 614
    goto :goto_185

    :catchall_182
    move-exception v0

    .line 615
    iput v2, v15, Lwq/facemask/MpFastBackend$FastSample;->yaw:F

    .line 618
    :cond_185
    :goto_185
    if-eqz v9, :cond_1a6

    if-lez v10, :cond_1a6

    if-lez v11, :cond_1a6

    .line 619
    invoke-virtual {v9}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    mul-float/2addr v0, v5

    int-to-float v2, v10

    div-float/2addr v0, v2

    iput v0, v15, Lwq/facemask/MpFastBackend$FastSample;->bx:F

    .line 620
    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    mul-float/2addr v0, v14

    int-to-float v3, v11

    div-float/2addr v0, v3

    iput v0, v15, Lwq/facemask/MpFastBackend$FastSample;->by:F

    .line 621
    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v0

    mul-float/2addr v0, v5

    div-float/2addr v0, v2

    iput v0, v15, Lwq/facemask/MpFastBackend$FastSample;->bw:F

    .line 622
    goto :goto_1b2

    .line 623
    :cond_1a6
    iput v13, v15, Lwq/facemask/MpFastBackend$FastSample;->bx:F

    .line 624
    move/from16 v13, p5

    iput v13, v15, Lwq/facemask/MpFastBackend$FastSample;->by:F

    .line 625
    const v0, 0x40066666    # 2.1f

    mul-float/2addr v12, v0

    iput v12, v15, Lwq/facemask/MpFastBackend$FastSample;->bw:F

    .line 627
    :goto_1b2
    return-object v15

    .line 546
    :cond_1b3
    move/from16 v13, p5

    move/from16 v14, p6

    move/from16 p7, v7

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 547
    nop

    .line 549
    :try_start_1c0
    iget-object v0, v1, Lwq/facemask/MpFastBackend;->categoriesM:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    new-array v7, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 550
    if-eqz v0, :cond_1e9

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1e9

    .line 551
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
    :try_end_1e6
    .catchall {:try_start_1c0 .. :try_end_1e6} :catchall_1e8

    .line 553
    move v6, v0

    goto :goto_1e9

    :catchall_1e8
    move-exception v0

    .line 556
    :cond_1e9
    :goto_1e9
    iget-object v0, v1, Lwq/facemask/MpFastBackend;->keypointsM:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    new-array v7, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Optional;

    .line 557
    if-eqz v0, :cond_23f

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v3

    if-nez v3, :cond_1ff

    .line 558
    const/4 v3, 0x2

    const/4 v7, 0x0

    goto :goto_241

    .line 560
    :cond_1ff
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Ljava/util/List;

    .line 561
    if-eqz v15, :cond_23c

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x2

    if-ge v0, v3, :cond_211

    .line 562
    const/4 v7, 0x0

    goto :goto_241

    .line 564
    :cond_211
    cmpl-float v0, v6, p7

    if-lez v0, :cond_23a

    .line 565
    nop

    .line 566
    nop

    .line 568
    :try_start_217
    iget-object v0, v1, Lwq/facemask/MpFastBackend;->boundingBoxM:Ljava/lang/reflect/Method;
    :try_end_219
    .catchall {:try_start_217 .. :try_end_219} :catchall_22e

    const/4 v7, 0x0

    :try_start_21a
    new-array v8, v7, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/graphics/RectF;
    :try_end_223
    .catchall {:try_start_21a .. :try_end_223} :catchall_22c

    .line 569
    move-object v8, v15

    const/4 v2, 0x0

    move/from16 v16, v7

    move v7, v6

    move/from16 v6, v16

    goto/16 :goto_9b

    :catchall_22c
    move-exception v0

    goto :goto_230

    :catchall_22e
    move-exception v0

    const/4 v7, 0x0

    .line 570
    :goto_230
    move-object v8, v15

    const/4 v2, 0x0

    const/4 v9, 0x0

    move/from16 v16, v7

    move v7, v6

    move/from16 v6, v16

    goto/16 :goto_9b

    .line 564
    :cond_23a
    const/4 v7, 0x0

    goto :goto_241

    .line 561
    :cond_23c
    const/4 v3, 0x2

    const/4 v7, 0x0

    goto :goto_241

    .line 557
    :cond_23f
    const/4 v3, 0x2

    const/4 v7, 0x0

    .line 546
    :goto_241
    move v6, v7

    const/4 v2, 0x0

    move/from16 v7, p7

    goto/16 :goto_9b

    .line 540
    :cond_247
    :goto_247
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

    .line 443
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    if-nez v0, :cond_1ca

    iget-boolean v0, p0, Lwq/facemask/MpFastBackend;->fastTried:Z

    if-eqz v0, :cond_a

    goto/16 :goto_1ca

    .line 449
    :cond_a
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/MpFastBackend;->fastTried:Z

    .line 450
    const-class v1, Lwq/facemask/MpFastBackend;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 451
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setContextClassLoader(Ljava/lang/ClassLoader;)V

    .line 453
    iget-object v2, p0, Lwq/facemask/MpFastBackend;->taskFile:Ljava/io/File;

    invoke-static {v2}, Lwq/facemask/MpFastBackend;->readModel(Ljava/io/File;)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, p0, Lwq/facemask/MpFastBackend;->modelBuffer:Ljava/nio/ByteBuffer;

    .line 456
    nop

    .line 455
    const-string v2, "com.google.mediapipe.tasks.core.BaseOptions$Builder"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 458
    nop

    .line 457
    const-string v3, "com.google.mediapipe.tasks.core.BaseOptions"

    invoke-static {v3, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 459
    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    const-string v6, "builder"

    invoke-virtual {v3, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v7, v4, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-virtual {v5, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 460
    new-array v7, v0, [Ljava/lang/Class;

    const-class v9, Ljava/nio/ByteBuffer;

    aput-object v9, v7, v4

    const-string v9, "setModelAssetBuffer"

    invoke-virtual {v2, v9, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 461
    iget-object v9, p0, Lwq/facemask/MpFastBackend;->modelBuffer:Ljava/nio/ByteBuffer;

    new-array v10, v0, [Ljava/lang/Object;

    aput-object v9, v10, v4

    invoke-virtual {v7, v5, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 460
    nop

    .line 462
    new-array v7, v4, [Ljava/lang/Class;

    const-string v9, "build"

    invoke-virtual {v2, v9, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 465
    nop

    .line 466
    nop

    .line 464
    const-string v5, "com.google.mediapipe.tasks.vision.facedetector.FaceDetector$FaceDetectorOptions"

    invoke-static {v5, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 468
    nop

    .line 469
    nop

    .line 467
    const-string v7, "com.google.mediapipe.tasks.vision.facedetector.FaceDetector$FaceDetectorOptions$Builder"

    invoke-static {v7, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v7

    .line 471
    nop

    .line 470
    const-string v10, "com.google.mediapipe.tasks.vision.core.RunningMode"

    invoke-static {v10, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v10

    .line 472
    const-string v11, "VIDEO"

    invoke-virtual {v10, v11}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 473
    new-array v12, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v12, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v8, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 474
    new-array v12, v0, [Ljava/lang/Class;

    aput-object v3, v12, v4

    const-string v3, "setBaseOptions"

    invoke-virtual {v7, v3, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 475
    new-array v12, v0, [Ljava/lang/Object;

    aput-object v2, v12, v4

    invoke-virtual {v3, v6, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 474
    nop

    .line 476
    new-array v3, v0, [Ljava/lang/Class;

    aput-object v10, v3, v4

    const-string v6, "setRunningMode"

    invoke-virtual {v7, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 477
    new-array v6, v0, [Ljava/lang/Object;

    aput-object v11, v6, v4

    invoke-virtual {v3, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 476
    nop

    .line 478
    new-array v3, v0, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v6, v3, v4

    const-string v6, "setMinDetectionConfidence"

    invoke-virtual {v7, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 479
    const v6, 0x3ecccccd    # 0.4f

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    new-array v10, v0, [Ljava/lang/Object;

    aput-object v6, v10, v4

    invoke-virtual {v3, v2, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 478
    nop

    .line 480
    new-array v3, v0, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v6, v3, v4

    const-string v6, "setMinSuppressionThreshold"

    invoke-virtual {v7, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 481
    const v6, 0x3e99999a    # 0.3f

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    new-array v10, v0, [Ljava/lang/Object;

    aput-object v6, v10, v4

    invoke-virtual {v3, v2, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 480
    nop

    .line 482
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v7, v9, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 484
    const-string v3, "android.content.Context"

    invoke-static {v3, v4, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 486
    nop

    .line 485
    const-string v6, "com.google.mediapipe.tasks.vision.facedetector.FaceDetector"

    invoke-static {v6, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v6

    .line 487
    const/4 v7, 0x2

    new-array v10, v7, [Ljava/lang/Class;

    aput-object v3, v10, v4

    aput-object v5, v10, v0

    const-string v3, "createFromOptions"

    invoke-virtual {v6, v3, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 488
    iget-object v5, p0, Lwq/facemask/MpFastBackend;->context:Ljava/lang/Object;

    new-array v10, v7, [Ljava/lang/Object;

    aput-object v5, v10, v4

    aput-object v2, v10, v0

    invoke-virtual {v3, v8, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 487
    iput-object v2, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    .line 489
    nop

    .line 490
    const-string v2, "com.google.mediapipe.framework.image.MPImage"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 491
    new-array v3, v7, [Ljava/lang/Class;

    aput-object v2, v3, v4

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v3, v0

    .line 489
    const-string v2, "detectForVideo"

    invoke-virtual {v6, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lwq/facemask/MpFastBackend;->fastDetectVideo:Ljava/lang/reflect/Method;

    .line 492
    const-string v2, "close"

    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v6, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lwq/facemask/MpFastBackend;->fastClose:Ljava/lang/reflect/Method;

    .line 495
    nop

    .line 494
    const-string v2, "com.google.mediapipe.framework.image.BitmapImageBuilder"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 496
    new-array v3, v0, [Ljava/lang/Class;

    const-class v5, Landroid/graphics/Bitmap;

    aput-object v5, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    iput-object v3, p0, Lwq/facemask/MpFastBackend;->imageCtor:Ljava/lang/reflect/Constructor;

    .line 497
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v9, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lwq/facemask/MpFastBackend;->imageBuild:Ljava/lang/reflect/Method;

    .line 500
    nop

    .line 499
    const-string v2, "com.google.mediapipe.tasks.vision.facedetector.FaceDetectorResult"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 502
    nop

    .line 501
    const-string v3, "com.google.mediapipe.tasks.components.containers.Detection"

    invoke-static {v3, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 504
    nop

    .line 503
    const-string v5, "com.google.mediapipe.tasks.components.containers.NormalizedKeypoint"

    invoke-static {v5, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 506
    nop

    .line 505
    const-string v6, "com.google.mediapipe.tasks.components.containers.Category"

    invoke-static {v6, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 507
    const-string v1, "detections"

    new-array v6, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v1, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->detectionsM:Ljava/lang/reflect/Method;

    .line 508
    const-string v1, "keypoints"

    new-array v2, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->keypointsM:Ljava/lang/reflect/Method;

    .line 509
    const-string v1, "boundingBox"

    new-array v2, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->boundingBoxM:Ljava/lang/reflect/Method;

    .line 510
    const-string v1, "categories"

    new-array v2, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->categoriesM:Ljava/lang/reflect/Method;

    .line 511
    const-string v1, "score"

    new-array v2, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->scoreM:Ljava/lang/reflect/Method;

    .line 512
    const-string v0, "x"

    new-array v1, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->kpXM:Ljava/lang/reflect/Method;

    .line 513
    const-string v0, "y"

    new-array v1, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->kpYM:Ljava/lang/reflect/Method;

    .line 514
    const-string v0, "facemask-fast"

    const-string v1, "BlazeFace stage ready"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    return-void

    .line 444
    :cond_1ca
    :goto_1ca
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    if-eqz v0, :cond_1cf

    .line 447
    return-void

    .line 445
    :cond_1cf
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "fast detector is not available"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private heavyCall([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;
    .registers 19

    .line 340
    move-object v1, p0

    iget-object v2, v1, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    .line 341
    const/4 v9, 0x0

    if-nez v2, :cond_7

    .line 343
    return-object v9

    .line 345
    :cond_7
    iget-object v10, v1, Lwq/facemask/MpFastBackend;->heavyLock:Ljava/lang/Object;

    monitor-enter v10

    .line 347
    if-eqz p2, :cond_1e

    .line 348
    :try_start_c
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 349
    move-object v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-virtual/range {v2 .. v8}, Lwq/facemask/MpDetector;->detectBuffer(Ljava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v0
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_2b

    :try_start_1c
    monitor-exit v10
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_29

    return-object v0

    .line 351
    :cond_1e
    move-object v0, p1

    move v3, p3

    move v4, p4

    move/from16 v5, p7

    :try_start_23
    invoke-virtual {v2, p1, p3, p4, v5}, Lwq/facemask/MpDetector;->detect([IIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v0
    :try_end_27
    .catchall {:try_start_23 .. :try_end_27} :catchall_2b

    :try_start_27
    monitor-exit v10

    return-object v0

    .line 345
    :catchall_29
    move-exception v0

    goto :goto_35

    .line 352
    :catchall_2b
    move-exception v0

    .line 353
    const-string v2, "facemask-fast"

    const-string v3, "landmark detection failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 354
    monitor-exit v10

    return-object v9

    .line 345
    :goto_35
    monitor-exit v10
    :try_end_36
    .catchall {:try_start_27 .. :try_end_36} :catchall_29

    throw v0
.end method

.method private noteFastFailure(Ljava/lang/Throwable;)V
    .registers 6

    .line 431
    iget v0, p0, Lwq/facemask/MpFastBackend;->fastFailures:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lwq/facemask/MpFastBackend;->fastFailures:I

    .line 432
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->fastError:Ljava/lang/String;

    .line 433
    iget v0, p0, Lwq/facemask/MpFastBackend;->fastFailures:I

    const-string v2, "facemask-fast"

    const/4 v3, 0x3

    if-ge v0, v3, :cond_38

    .line 434
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BlazeFace frame failed ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lwq/facemask/MpFastBackend;->fastFailures:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 435
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 434
    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 436
    return-void

    .line 438
    :cond_38
    iput-boolean v1, p0, Lwq/facemask/MpFastBackend;->fastBroken:Z

    .line 439
    const-string v0, "BlazeFace unavailable, using landmarks only"

    invoke-static {v2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 440
    return-void
.end method

.method private process([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;
    .registers 27

    .line 141
    move-object/from16 v13, p0

    move/from16 v7, p5

    move/from16 v8, p6

    const/4 v1, 0x0

    if-lez p3, :cond_154

    if-lez p4, :cond_154

    if-lez v7, :cond_154

    if-gtz v8, :cond_11

    goto/16 :goto_154

    .line 147
    :cond_11
    iget-object v2, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 148
    :try_start_14
    iget-boolean v0, v13, Lwq/facemask/MpFastBackend;->closed:Z

    .line 149
    iget-boolean v3, v13, Lwq/facemask/MpFastBackend;->firstCall:Z

    .line 150
    const/4 v4, 0x0

    iput-boolean v4, v13, Lwq/facemask/MpFastBackend;->firstCall:Z

    .line 151
    iget-wide v5, v13, Lwq/facemask/MpFastBackend;->calls:J

    const-wide/16 v9, 0x1

    add-long v11, v5, v9

    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->calls:J

    .line 147
    monitor-exit v2
    :try_end_24
    .catchall {:try_start_14 .. :try_end_24} :catchall_151

    .line 153
    if-eqz v0, :cond_27

    .line 154
    return-object v1

    .line 157
    :cond_27
    nop

    .line 158
    iget-boolean v0, v13, Lwq/facemask/MpFastBackend;->fastBroken:Z

    if-nez v0, :cond_39

    .line 160
    :try_start_2c
    invoke-direct/range {p0 .. p0}, Lwq/facemask/MpFastBackend;->ensureFast()V

    .line 161
    invoke-direct/range {p0 .. p7}, Lwq/facemask/MpFastBackend;->detectFast([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/MpFastBackend$FastSample;

    move-result-object v0
    :try_end_33
    .catchall {:try_start_2c .. :try_end_33} :catchall_35

    .line 162
    move-object v2, v0

    goto :goto_3a

    :catchall_35
    move-exception v0

    .line 163
    invoke-direct {v13, v0}, Lwq/facemask/MpFastBackend;->noteFastFailure(Ljava/lang/Throwable;)V

    .line 167
    :cond_39
    move-object v2, v1

    :goto_3a
    iget-boolean v0, v13, Lwq/facemask/MpFastBackend;->fastOnly:Z

    const-wide/16 v5, 0x4

    if-eqz v0, :cond_75

    .line 171
    if-eqz v2, :cond_46

    invoke-virtual {v2}, Lwq/facemask/MpFastBackend$FastSample;->toResult()Lwq/facemask/FaceBackend$Result;

    move-result-object v1

    .line 172
    :cond_46
    if-nez v1, :cond_50

    iget-boolean v0, v13, Lwq/facemask/MpFastBackend;->fastBroken:Z

    if-eqz v0, :cond_50

    .line 173
    invoke-direct/range {p0 .. p7}, Lwq/facemask/MpFastBackend;->heavyCall([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v1

    .line 177
    :cond_50
    iget-object v14, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v14

    .line 178
    :try_start_53
    iget-object v0, v13, Lwq/facemask/MpFastBackend;->lastResult:Lwq/facemask/FaceBackend$Result;

    .line 179
    iget-wide v2, v13, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    sub-long v2, v11, v2

    .line 177
    monitor-exit v14
    :try_end_5a
    .catchall {:try_start_53 .. :try_end_5a} :catchall_72

    .line 181
    if-nez v1, :cond_63

    if-eqz v0, :cond_63

    cmp-long v2, v2, v5

    if-gtz v2, :cond_63

    .line 182
    move-object v1, v0

    .line 184
    :cond_63
    if-eqz v1, :cond_71

    .line 185
    iget-object v2, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 186
    :try_start_68
    iput-object v1, v13, Lwq/facemask/MpFastBackend;->lastResult:Lwq/facemask/FaceBackend$Result;

    .line 187
    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    .line 185
    monitor-exit v2

    goto :goto_71

    :catchall_6e
    move-exception v0

    monitor-exit v2
    :try_end_70
    .catchall {:try_start_68 .. :try_end_70} :catchall_6e

    throw v0

    .line 190
    :cond_71
    :goto_71
    return-object v1

    .line 177
    :catchall_72
    move-exception v0

    :try_start_73
    monitor-exit v14
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_72

    throw v0

    .line 195
    :cond_75
    iget-boolean v0, v13, Lwq/facemask/MpFastBackend;->fastBroken:Z

    if-eqz v0, :cond_91

    .line 196
    invoke-direct/range {p0 .. p7}, Lwq/facemask/MpFastBackend;->heavyCall([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v0

    .line 197
    iget-object v14, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v14

    .line 198
    if-eqz v0, :cond_8c

    :try_start_82
    invoke-virtual {v0}, Lwq/facemask/FaceBackend$Result;->hasEyes()Z

    move-result v1

    if-eqz v1, :cond_8c

    .line 199
    iput-object v0, v13, Lwq/facemask/MpFastBackend;->lastResult:Lwq/facemask/FaceBackend$Result;

    .line 200
    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    .line 197
    :cond_8c
    monitor-exit v14

    .line 203
    return-object v0

    .line 197
    :catchall_8e
    move-exception v0

    monitor-exit v14
    :try_end_90
    .catchall {:try_start_82 .. :try_end_90} :catchall_8e

    throw v0

    .line 206
    :cond_91
    nop

    .line 207
    if-eqz v3, :cond_ce

    .line 208
    invoke-direct/range {p0 .. p7}, Lwq/facemask/MpFastBackend;->heavyCall([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v0

    .line 209
    iget-object v14, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v14

    .line 210
    :try_start_9b
    iget-wide v4, v13, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    add-long/2addr v4, v9

    iput-wide v4, v13, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    .line 211
    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->lastSubmitCall:J

    .line 212
    if-eqz v0, :cond_c9

    invoke-virtual {v0}, Lwq/facemask/FaceBackend$Result;->hasEyes()Z

    move-result v4

    if-eqz v4, :cond_c9

    if-eqz v2, :cond_c9

    .line 213
    iget v4, v0, Lwq/facemask/FaceBackend$Result;->rx:F

    iget v5, v0, Lwq/facemask/FaceBackend$Result;->lx:F

    sub-float/2addr v4, v5

    float-to-double v4, v4

    .line 214
    iget v6, v0, Lwq/facemask/FaceBackend$Result;->ry:F

    iget v9, v0, Lwq/facemask/FaceBackend$Result;->ly:F

    sub-float/2addr v6, v9

    float-to-double v9, v6

    .line 213
    invoke-static {v4, v5, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    .line 214
    const-wide/high16 v9, 0x4010000000000000L    # 4.0

    cmpl-double v4, v4, v9

    if-ltz v4, :cond_c9

    .line 215
    new-instance v4, Lwq/facemask/MpFastBackend$Anchor;

    invoke-direct {v4, v0, v2, v7, v8}, Lwq/facemask/MpFastBackend$Anchor;-><init>(Lwq/facemask/FaceBackend$Result;Lwq/facemask/MpFastBackend$FastSample;II)V

    iput-object v4, v13, Lwq/facemask/MpFastBackend;->anchor:Lwq/facemask/MpFastBackend$Anchor;

    .line 209
    :cond_c9
    monitor-exit v14

    goto :goto_cf

    :catchall_cb
    move-exception v0

    monitor-exit v14
    :try_end_cd
    .catchall {:try_start_9b .. :try_end_cd} :catchall_cb

    throw v0

    .line 207
    :cond_ce
    move-object v0, v1

    .line 223
    :goto_cf
    iget-object v4, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v4

    .line 224
    :try_start_d2
    iget-object v5, v13, Lwq/facemask/MpFastBackend;->anchor:Lwq/facemask/MpFastBackend$Anchor;

    .line 225
    iget-object v6, v13, Lwq/facemask/MpFastBackend;->lastResult:Lwq/facemask/FaceBackend$Result;

    .line 226
    iget-wide v9, v13, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    sub-long v9, v11, v9

    .line 223
    monitor-exit v4
    :try_end_db
    .catchall {:try_start_d2 .. :try_end_db} :catchall_14e

    .line 229
    nop

    .line 230
    nop

    .line 231
    const/4 v4, 0x1

    if-eqz v2, :cond_f4

    if-eqz v5, :cond_f4

    iget v14, v5, Lwq/facemask/MpFastBackend$Anchor;->outW:I

    if-ne v14, v7, :cond_f4

    iget v14, v5, Lwq/facemask/MpFastBackend$Anchor;->outH:I

    if-ne v14, v8, :cond_f4

    .line 232
    invoke-direct {v13, v2, v5}, Lwq/facemask/MpFastBackend;->anchored(Lwq/facemask/MpFastBackend$FastSample;Lwq/facemask/MpFastBackend$Anchor;)Lwq/facemask/FaceBackend$Result;

    move-result-object v1

    .line 233
    if-nez v1, :cond_f2

    .line 236
    move v14, v4

    goto :goto_f5

    .line 233
    :cond_f2
    const/4 v14, 0x0

    goto :goto_f5

    .line 239
    :cond_f4
    const/4 v14, 0x0

    :goto_f5
    if-nez v1, :cond_fd

    if-eqz v2, :cond_fd

    .line 240
    invoke-virtual {v2}, Lwq/facemask/MpFastBackend$FastSample;->toResult()Lwq/facemask/FaceBackend$Result;

    move-result-object v1

    .line 242
    :cond_fd
    if-nez v1, :cond_108

    if-eqz v0, :cond_108

    invoke-virtual {v0}, Lwq/facemask/FaceBackend$Result;->hasEyes()Z

    move-result v18

    if-eqz v18, :cond_108

    .line 243
    move-object v1, v0

    .line 245
    :cond_108
    if-nez v1, :cond_116

    if-nez v2, :cond_116

    if-eqz v6, :cond_116

    const-wide/16 v16, 0x4

    cmp-long v9, v9, v16

    if-gtz v9, :cond_116

    .line 249
    move-object v10, v6

    goto :goto_117

    .line 252
    :cond_116
    move-object v10, v1

    :goto_117
    if-eqz v10, :cond_129

    if-nez v2, :cond_11d

    if-eqz v0, :cond_129

    .line 253
    :cond_11d
    iget-object v1, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 254
    :try_start_120
    iput-object v10, v13, Lwq/facemask/MpFastBackend;->lastResult:Lwq/facemask/FaceBackend$Result;

    .line 255
    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    .line 253
    monitor-exit v1

    goto :goto_129

    :catchall_126
    move-exception v0

    monitor-exit v1
    :try_end_128
    .catchall {:try_start_120 .. :try_end_128} :catchall_126

    throw v0

    .line 259
    :cond_129
    :goto_129
    if-nez v3, :cond_14c

    .line 260
    nop

    .line 261
    if-nez v14, :cond_134

    if-eqz v2, :cond_134

    if-eqz v5, :cond_134

    const/4 v15, 0x0

    goto :goto_135

    :cond_134
    move v15, v4

    .line 260
    :goto_135
    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move-object v0, v10

    move-wide v10, v11

    move v12, v15

    invoke-direct/range {v1 .. v12}, Lwq/facemask/MpFastBackend;->scheduleHeavy(Lwq/facemask/MpFastBackend$FastSample;[ILjava/nio/ByteBuffer;IIIIFJZ)V

    goto :goto_14d

    .line 259
    :cond_14c
    move-object v0, v10

    .line 263
    :goto_14d
    return-object v0

    .line 223
    :catchall_14e
    move-exception v0

    :try_start_14f
    monitor-exit v4
    :try_end_150
    .catchall {:try_start_14f .. :try_end_150} :catchall_14e

    throw v0

    .line 147
    :catchall_151
    move-exception v0

    :try_start_152
    monitor-exit v2
    :try_end_153
    .catchall {:try_start_152 .. :try_end_153} :catchall_151

    throw v0

    .line 142
    :cond_154
    :goto_154
    return-object v1
.end method

.method private static readModel(Ljava/io/File;)Ljava/nio/ByteBuffer;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 636
    if-eqz p0, :cond_61

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_61

    .line 639
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 641
    :try_start_d
    const-string p0, "face_detector.tflite"

    invoke-virtual {v0, p0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0

    .line 642
    if-eqz p0, :cond_54

    .line 645
    invoke-virtual {v0, p0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_5c

    .line 647
    :try_start_19
    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v2

    long-to-int p0, v2

    .line 648
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    if-lez p0, :cond_23

    goto :goto_25

    :cond_23
    const/16 p0, 0x2000

    :goto_25
    invoke-direct {v2, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 649
    const/16 p0, 0x4000

    new-array p0, p0, [B

    .line 651
    nop

    :goto_2d
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-gtz v3, :cond_4a

    .line 654
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 655
    array-length v2, p0

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 656
    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 657
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;
    :try_end_42
    .catchall {:try_start_19 .. :try_end_42} :catchall_4f

    .line 658
    nop

    .line 660
    :try_start_43
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_5c

    .line 663
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 658
    return-object v2

    .line 652
    :cond_4a
    const/4 v4, 0x0

    :try_start_4b
    invoke-virtual {v2, p0, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_4f

    goto :goto_2d

    .line 659
    :catchall_4f
    move-exception p0

    .line 660
    :try_start_50
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 661
    throw p0

    .line 643
    :cond_54
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "task has no face_detector.tflite"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_5c
    .catchall {:try_start_50 .. :try_end_5c} :catchall_5c

    .line 662
    :catchall_5c
    move-exception p0

    .line 663
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 664
    throw p0

    .line 637
    :cond_61
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "no face_landmarker.task"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private scheduleHeavy(Lwq/facemask/MpFastBackend$FastSample;[ILjava/nio/ByteBuffer;IIIIFJZ)V
    .registers 26

    .line 292
    move-object v1, p0

    move-object v0, p1

    move/from16 v2, p4

    move/from16 v3, p5

    move-wide/from16 v4, p9

    iget-object v6, v1, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v6

    .line 293
    :try_start_b
    iget-boolean v7, v1, Lwq/facemask/MpFastBackend;->closed:Z

    if-nez v7, :cond_a7

    iget-boolean v7, v1, Lwq/facemask/MpFastBackend;->heavyBusy:Z

    if-nez v7, :cond_a7

    iget-boolean v7, v1, Lwq/facemask/MpFastBackend;->jobReady:Z

    if-eqz v7, :cond_19

    goto/16 :goto_a7

    .line 296
    :cond_19
    iget-wide v7, v1, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    const-wide/16 v9, 0x10

    cmp-long v7, v7, v9

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-gez v7, :cond_25

    move v7, v9

    goto :goto_26

    :cond_25
    move v7, v8

    .line 297
    :goto_26
    if-nez v7, :cond_36

    iget v10, v1, Lwq/facemask/MpFastBackend;->landmarkEvery:I

    int-to-long v10, v10

    rem-long v10, v4, v10

    const-wide/16 v12, 0x0

    cmp-long v10, v10, v12

    if-eqz v10, :cond_36

    if-nez p11, :cond_36

    goto :goto_37

    :cond_36
    move v8, v9

    .line 298
    :goto_37
    if-nez v8, :cond_3b

    .line 299
    monitor-exit v6

    return-void

    .line 301
    :cond_3b
    if-nez v0, :cond_4b

    iget-wide v10, v1, Lwq/facemask/MpFastBackend;->lastSubmitCall:J

    sub-long v10, v4, v10

    const-wide/16 v12, 0x3

    cmp-long v8, v10, v12

    if-gez v8, :cond_4b

    if-nez v7, :cond_4b

    .line 302
    monitor-exit v6

    return-void

    .line 305
    :cond_4b
    nop

    .line 306
    const/4 v7, 0x0

    if-eqz p3, :cond_74

    .line 307
    mul-int v8, v2, v3

    mul-int/lit8 v8, v8, 0x4

    .line 308
    invoke-virtual/range {p3 .. p3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 309
    invoke-virtual/range {p3 .. p3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v10

    if-ge v10, v8, :cond_5e

    .line 310
    monitor-exit v6

    return-void

    .line 312
    :cond_5e
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 313
    invoke-virtual/range {p3 .. p3}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v11

    .line 314
    invoke-virtual {v11, v8}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 315
    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 316
    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 317
    iput-object v10, v1, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    .line 318
    iput-object v7, v1, Lwq/facemask/MpFastBackend;->jobPixels:[I

    .line 319
    goto :goto_81

    :cond_74
    if-eqz p2, :cond_a5

    .line 320
    invoke-virtual/range {p2 .. p2}, [I->clone()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    iput-object v8, v1, Lwq/facemask/MpFastBackend;->jobPixels:[I

    .line 321
    iput-object v7, v1, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    .line 322
    nop

    .line 325
    :goto_81
    iput v2, v1, Lwq/facemask/MpFastBackend;->jobSrcW:I

    .line 326
    iput v3, v1, Lwq/facemask/MpFastBackend;->jobSrcH:I

    .line 327
    move/from16 v2, p6

    iput v2, v1, Lwq/facemask/MpFastBackend;->jobOutW:I

    .line 328
    move/from16 v2, p7

    iput v2, v1, Lwq/facemask/MpFastBackend;->jobOutH:I

    .line 329
    move/from16 v2, p8

    iput v2, v1, Lwq/facemask/MpFastBackend;->jobTimestamp:F

    .line 330
    iput-object v0, v1, Lwq/facemask/MpFastBackend;->jobSample:Lwq/facemask/MpFastBackend$FastSample;

    .line 331
    iput-boolean v9, v1, Lwq/facemask/MpFastBackend;->jobReady:Z

    .line 332
    iget-wide v2, v1, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    const-wide/16 v7, 0x1

    add-long/2addr v2, v7

    iput-wide v2, v1, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    .line 333
    iput-wide v4, v1, Lwq/facemask/MpFastBackend;->lastSubmitCall:J

    .line 334
    iget-object v0, v1, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 292
    monitor-exit v6

    .line 336
    return-void

    .line 323
    :cond_a5
    monitor-exit v6

    return-void

    .line 294
    :cond_a7
    :goto_a7
    monitor-exit v6

    return-void

    .line 292
    :catchall_a9
    move-exception v0

    monitor-exit v6
    :try_end_ab
    .catchall {:try_start_b .. :try_end_ab} :catchall_a9

    throw v0
.end method

.method static setLiveLandmarkEvery(I)V
    .registers 1

    .line 632
    if-lez p0, :cond_3

    goto :goto_4

    :cond_3
    const/4 p0, 0x0

    :goto_4
    sput p0, Lwq/facemask/MpFastBackend;->liveLandmarkEvery:I

    .line 633
    return-void
.end method


# virtual methods
.method public close()V
    .registers 7

    .line 686
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 687
    const/4 v1, 0x1

    :try_start_4
    iput-boolean v1, p0, Lwq/facemask/MpFastBackend;->closed:Z

    .line 688
    const/4 v1, 0x0

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    .line 689
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->jobPixels:[I

    .line 690
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->jobSample:Lwq/facemask/MpFastBackend$FastSample;

    .line 691
    const/4 v2, 0x0

    iput-boolean v2, p0, Lwq/facemask/MpFastBackend;->jobReady:Z

    .line 692
    iget-object v3, p0, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notifyAll()V

    .line 686
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_4 .. :try_end_16} :catchall_61

    .line 694
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    if-eqz v0, :cond_2a

    .line 696
    :try_start_1a
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    const-wide/16 v3, 0x5dc

    invoke-virtual {v0, v3, v4}, Ljava/lang/Thread;->join(J)V
    :try_end_21
    .catch Ljava/lang/InterruptedException; {:try_start_1a .. :try_end_21} :catch_22

    .line 697
    goto :goto_2a

    :catch_22
    move-exception v0

    .line 698
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 701
    :cond_2a
    :goto_2a
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    if-eqz v0, :cond_44

    .line 702
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->heavyLock:Ljava/lang/Object;

    monitor-enter v0

    .line 704
    :try_start_31
    iget-object v3, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    invoke-virtual {v3}, Lwq/facemask/MpDetector;->close()V
    :try_end_36
    .catchall {:try_start_31 .. :try_end_36} :catchall_37

    .line 705
    goto :goto_3f

    :catchall_37
    move-exception v3

    .line 706
    :try_start_38
    const-string v4, "facemask-fast"

    const-string v5, "landmark close"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 702
    :goto_3f
    monitor-exit v0

    goto :goto_44

    :catchall_41
    move-exception v1

    monitor-exit v0
    :try_end_43
    .catchall {:try_start_38 .. :try_end_43} :catchall_41

    throw v1

    .line 710
    :cond_44
    :goto_44
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    if-eqz v0, :cond_5c

    .line 712
    :try_start_48
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->fastClose:Ljava/lang/reflect/Method;

    iget-object v3, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_51
    .catchall {:try_start_48 .. :try_end_51} :catchall_52

    .line 713
    goto :goto_5a

    :catchall_52
    move-exception v0

    .line 714
    const-string v2, "facemask-fast"

    const-string v3, "fast close"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 716
    :goto_5a
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    .line 718
    :cond_5c
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    .line 719
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->modelBuffer:Ljava/nio/ByteBuffer;

    .line 720
    return-void

    .line 686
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

    .line 130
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

    .line 136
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

    .line 674
    iget-boolean v0, p0, Lwq/facemask/MpFastBackend;->fastOnly:Z

    const-string v1, ")"

    if-eqz v0, :cond_23

    .line 675
    iget-boolean v0, p0, Lwq/facemask/MpFastBackend;->fastBroken:Z

    if-eqz v0, :cond_20

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "BlazeFace (fallback: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lwq/facemask/MpFastBackend;->fastError:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_22

    :cond_20
    const-string v0, "BlazeFace fast"

    :goto_22
    return-object v0

    .line 677
    :cond_23
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    invoke-virtual {v0}, Lwq/facemask/MpDetector;->name()Ljava/lang/String;

    move-result-object v0

    .line 678
    iget-boolean v2, p0, Lwq/facemask/MpFastBackend;->fastBroken:Z

    if-eqz v2, :cond_4b

    .line 679
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " (fast: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lwq/facemask/MpFastBackend;->fastError:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 681
    :cond_4b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " fast"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public supportsDirectBuffer()Z
    .registers 2

    .line 669
    const/4 v0, 0x1

    return v0
.end method
