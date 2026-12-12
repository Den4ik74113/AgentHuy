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
.method constructor <init>(Lwq/facemask/MpDetector;Ljava/lang/Object;Ljava/io/File;Z)V
    .registers 8

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    .line 56
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->heavyLock:Ljava/lang/Object;

    .line 70
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/MpFastBackend;->firstCall:Z

    .line 75
    const-wide/16 v1, -0x64

    iput-wide v1, p0, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    .line 77
    iput-wide v1, p0, Lwq/facemask/MpFastBackend;->lastSubmitCall:J

    .line 80
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lwq/facemask/MpFastBackend;->lastFastTs:J

    .line 102
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    .line 103
    iput-object p2, p0, Lwq/facemask/MpFastBackend;->context:Ljava/lang/Object;

    .line 104
    iput-object p3, p0, Lwq/facemask/MpFastBackend;->taskFile:Ljava/io/File;

    .line 105
    if-eqz p4, :cond_28

    const/4 p1, 0x4

    goto :goto_29

    :cond_28
    const/4 p1, 0x6

    :goto_29
    iput p1, p0, Lwq/facemask/MpFastBackend;->landmarkEvery:I

    .line 106
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lwq/facemask/MpFastBackend$HeavyWorker;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lwq/facemask/MpFastBackend$HeavyWorker;-><init>(Lwq/facemask/MpFastBackend;Lwq/facemask/MpFastBackend$HeavyWorker;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    .line 107
    const-string p2, "facemask-mp-landmarks"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 108
    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 109
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 110
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/MpFastBackend;)Ljava/lang/Object;
    .registers 1

    .line 55
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1(Lwq/facemask/MpFastBackend;)Z
    .registers 1

    .line 67
    iget-boolean p0, p0, Lwq/facemask/MpFastBackend;->jobReady:Z

    return p0
.end method

.method static synthetic access$10(Lwq/facemask/MpFastBackend;)Lwq/facemask/MpFastBackend$FastSample;
    .registers 1

    .line 66
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->jobSample:Lwq/facemask/MpFastBackend$FastSample;

    return-object p0
.end method

.method static synthetic access$11(Lwq/facemask/MpFastBackend;Ljava/nio/ByteBuffer;)V
    .registers 2

    .line 59
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method static synthetic access$12(Lwq/facemask/MpFastBackend;[I)V
    .registers 2

    .line 60
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->jobPixels:[I

    return-void
.end method

.method static synthetic access$13(Lwq/facemask/MpFastBackend;Lwq/facemask/MpFastBackend$FastSample;)V
    .registers 2

    .line 66
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->jobSample:Lwq/facemask/MpFastBackend$FastSample;

    return-void
.end method

.method static synthetic access$14(Lwq/facemask/MpFastBackend;Z)V
    .registers 2

    .line 67
    iput-boolean p1, p0, Lwq/facemask/MpFastBackend;->jobReady:Z

    return-void
.end method

.method static synthetic access$15(Lwq/facemask/MpFastBackend;Z)V
    .registers 2

    .line 68
    iput-boolean p1, p0, Lwq/facemask/MpFastBackend;->heavyBusy:Z

    return-void
.end method

.method static synthetic access$16(Lwq/facemask/MpFastBackend;)Ljava/lang/Object;
    .registers 1

    .line 56
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->heavyLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$17(Lwq/facemask/MpFastBackend;)Lwq/facemask/MpDetector;
    .registers 1

    .line 50
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    return-object p0
.end method

.method static synthetic access$18(Lwq/facemask/MpFastBackend;Lwq/facemask/MpFastBackend$Anchor;)V
    .registers 2

    .line 72
    iput-object p1, p0, Lwq/facemask/MpFastBackend;->anchor:Lwq/facemask/MpFastBackend$Anchor;

    return-void
.end method

.method static synthetic access$2(Lwq/facemask/MpFastBackend;)Z
    .registers 1

    .line 69
    iget-boolean p0, p0, Lwq/facemask/MpFastBackend;->closed:Z

    return p0
.end method

.method static synthetic access$3(Lwq/facemask/MpFastBackend;)Ljava/nio/ByteBuffer;
    .registers 1

    .line 59
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static synthetic access$4(Lwq/facemask/MpFastBackend;)[I
    .registers 1

    .line 60
    iget-object p0, p0, Lwq/facemask/MpFastBackend;->jobPixels:[I

    return-object p0
.end method

.method static synthetic access$5(Lwq/facemask/MpFastBackend;)I
    .registers 1

    .line 61
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobSrcW:I

    return p0
.end method

.method static synthetic access$6(Lwq/facemask/MpFastBackend;)I
    .registers 1

    .line 62
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobSrcH:I

    return p0
.end method

.method static synthetic access$7(Lwq/facemask/MpFastBackend;)I
    .registers 1

    .line 63
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobOutW:I

    return p0
.end method

.method static synthetic access$8(Lwq/facemask/MpFastBackend;)I
    .registers 1

    .line 64
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobOutH:I

    return p0
.end method

.method static synthetic access$9(Lwq/facemask/MpFastBackend;)F
    .registers 1

    .line 65
    iget p0, p0, Lwq/facemask/MpFastBackend;->jobTimestamp:F

    return p0
.end method

.method private anchored(Lwq/facemask/MpFastBackend$FastSample;Lwq/facemask/MpFastBackend$Anchor;)Lwq/facemask/FaceBackend$Result;
    .registers 8

    .line 225
    iget v0, p1, Lwq/facemask/MpFastBackend$FastSample;->dist:F

    iget v1, p2, Lwq/facemask/MpFastBackend$Anchor;->fastDist:F

    div-float/2addr v0, v1

    .line 226
    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_73

    const/high16 v1, 0x40000000    # 2.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_12

    goto :goto_73

    .line 229
    :cond_12
    new-instance v1, Lwq/facemask/FaceBackend$Result;

    invoke-direct {v1}, Lwq/facemask/FaceBackend$Result;-><init>()V

    .line 230
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyLx:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->lx:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastLx:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->lx:F

    .line 231
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyLy:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->ly:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastLy:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->ly:F

    .line 232
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyRx:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->rx:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastRx:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->rx:F

    .line 233
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyRy:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->ry:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastRy:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->ry:F

    .line 234
    iget v2, p2, Lwq/facemask/MpFastBackend$Anchor;->heavyRoll:F

    iget v3, p1, Lwq/facemask/MpFastBackend$FastSample;->roll:F

    iget v4, p2, Lwq/facemask/MpFastBackend$Anchor;->fastRoll:F

    sub-float/2addr v3, v4

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FaceBackend$Result;->roll:F

    .line 235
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

    .line 236
    iget v0, p2, Lwq/facemask/MpFastBackend$Anchor;->yaw:F

    iput v0, v1, Lwq/facemask/FaceBackend$Result;->yaw:F

    .line 237
    iget p2, p2, Lwq/facemask/MpFastBackend$Anchor;->pitch:F

    iput p2, v1, Lwq/facemask/FaceBackend$Result;->pitch:F

    .line 238
    iget p2, p1, Lwq/facemask/MpFastBackend$FastSample;->bx:F

    iput p2, v1, Lwq/facemask/FaceBackend$Result;->bx:F

    .line 239
    iget p2, p1, Lwq/facemask/MpFastBackend$FastSample;->by:F

    iput p2, v1, Lwq/facemask/FaceBackend$Result;->by:F

    .line 240
    iget p2, p1, Lwq/facemask/MpFastBackend$FastSample;->bw:F

    iput p2, v1, Lwq/facemask/FaceBackend$Result;->bw:F

    .line 241
    iget p1, p1, Lwq/facemask/MpFastBackend$FastSample;->conf:F

    iput p1, v1, Lwq/facemask/FaceBackend$Result;->conf:F

    .line 242
    return-object v1

    .line 227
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

    .line 472
    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move/from16 v10, p3

    move/from16 v11, p4

    iget-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1a

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ne v2, v10, :cond_1a

    .line 473
    iget-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-eq v2, v11, :cond_22

    .line 474
    :cond_1a
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v10, v11, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    .line 476
    :cond_22
    if-eqz v0, :cond_30

    .line 477
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    .line 478
    iget-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v0}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 479
    goto :goto_40

    .line 480
    :cond_30
    iget-object v2, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v3, p1

    move/from16 v5, p3

    move/from16 v8, p3

    move/from16 v9, p4

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 483
    :goto_40
    iget-object v0, v1, Lwq/facemask/MpFastBackend;->imageBuild:Ljava/lang/reflect/Method;

    iget-object v2, v1, Lwq/facemask/MpFastBackend;->imageCtor:Ljava/lang/reflect/Constructor;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v5, v1, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v2, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 484
    const/high16 v2, 0x447a0000    # 1000.0f

    mul-float v2, v2, p7

    float-to-long v4, v2

    .line 485
    iget-wide v7, v1, Lwq/facemask/MpFastBackend;->lastFastTs:J

    cmp-long v2, v4, v7

    if-gtz v2, :cond_64

    .line 486
    const-wide/16 v4, 0x1

    add-long/2addr v4, v7

    .line 488
    :cond_64
    iput-wide v4, v1, Lwq/facemask/MpFastBackend;->lastFastTs:J

    .line 490
    iget-object v2, v1, Lwq/facemask/MpFastBackend;->fastDetectVideo:Ljava/lang/reflect/Method;

    iget-object v7, v1, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    const/4 v8, 0x2

    new-array v9, v8, [Ljava/lang/Object;

    aput-object v0, v9, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v9, v3

    invoke-virtual {v2, v7, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 491
    iget-object v2, v1, Lwq/facemask/MpFastBackend;->detectionsM:Ljava/lang/reflect/Method;

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 492
    const/4 v2, 0x0

    if-eqz v0, :cond_1f0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_8f

    move-object v2, v1

    goto/16 :goto_1f1

    .line 496
    :cond_8f
    nop

    .line 497
    nop

    .line 498
    nop

    .line 499
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/high16 v0, -0x40800000    # -1.0f

    move-object v7, v2

    move-object v9, v7

    const/high16 v5, -0x40800000    # -1.0f

    :goto_9c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_176

    .line 527
    if-nez v7, :cond_a5

    .line 528
    return-object v2

    .line 532
    :cond_a5
    iget-object v0, v1, Lwq/facemask/MpFastBackend;->kpXM:Ljava/lang/reflect/Method;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    new-array v8, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v4, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    move/from16 v13, p5

    int-to-float v4, v13

    mul-float v0, v0, v4

    .line 533
    iget-object v8, v1, Lwq/facemask/MpFastBackend;->kpYM:Ljava/lang/reflect/Method;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    new-array v14, v6, [Ljava/lang/Object;

    invoke-virtual {v8, v13, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    move/from16 v14, p6

    int-to-float v13, v14

    mul-float v8, v8, v13

    .line 534
    iget-object v14, v1, Lwq/facemask/MpFastBackend;->kpXM:Ljava/lang/reflect/Method;

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    new-array v12, v6, [Ljava/lang/Object;

    invoke-virtual {v14, v15, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->floatValue()F

    move-result v12

    mul-float v12, v12, v4

    .line 535
    iget-object v14, v1, Lwq/facemask/MpFastBackend;->kpYM:Ljava/lang/reflect/Method;

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v14, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    mul-float v3, v3, v13

    .line 536
    cmpl-float v6, v0, v12

    if-lez v6, :cond_105

    .line 537
    nop

    .line 538
    nop

    .line 539
    nop

    .line 540
    nop

    .line 541
    nop

    .line 542
    goto :goto_10f

    .line 536
    :cond_105
    move/from16 v16, v12

    move v12, v0

    move/from16 v0, v16

    move/from16 v17, v8

    move v8, v3

    move/from16 v3, v17

    .line 544
    :goto_10f
    sub-float v6, v0, v12

    .line 545
    sub-float v7, v8, v3

    .line 546
    float-to-double v14, v6

    float-to-double v6, v7

    move/from16 p5, v3

    invoke-static {v14, v15, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v2, v2

    .line 547
    const/high16 v3, 0x40800000    # 4.0f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_124

    .line 548
    const/4 v3, 0x0

    return-object v3

    .line 551
    :cond_124
    const/4 v3, 0x0

    new-instance v1, Lwq/facemask/MpFastBackend$FastSample;

    invoke-direct {v1, v3}, Lwq/facemask/MpFastBackend$FastSample;-><init>(Lwq/facemask/MpFastBackend$FastSample;)V

    .line 552
    iput v12, v1, Lwq/facemask/MpFastBackend$FastSample;->lx:F

    .line 553
    move/from16 v3, p5

    iput v3, v1, Lwq/facemask/MpFastBackend$FastSample;->ly:F

    .line 554
    iput v0, v1, Lwq/facemask/MpFastBackend$FastSample;->rx:F

    .line 555
    iput v8, v1, Lwq/facemask/MpFastBackend$FastSample;->ry:F

    .line 556
    invoke-static {v6, v7, v14, v15}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v6

    double-to-float v0, v6

    iput v0, v1, Lwq/facemask/MpFastBackend$FastSample;->roll:F

    .line 557
    iput v2, v1, Lwq/facemask/MpFastBackend$FastSample;->dist:F

    .line 558
    const/4 v0, 0x0

    cmpg-float v0, v5, v0

    if-gez v0, :cond_144

    const/high16 v5, 0x3f800000    # 1.0f

    :cond_144
    iput v5, v1, Lwq/facemask/MpFastBackend$FastSample;->conf:F

    .line 559
    if-eqz v9, :cond_16a

    if-lez v10, :cond_16a

    if-lez v11, :cond_16a

    .line 560
    invoke-virtual {v9}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    mul-float v0, v0, v4

    int-to-float v2, v10

    div-float/2addr v0, v2

    iput v0, v1, Lwq/facemask/MpFastBackend$FastSample;->bx:F

    .line 561
    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    mul-float v0, v0, v13

    int-to-float v3, v11

    div-float/2addr v0, v3

    iput v0, v1, Lwq/facemask/MpFastBackend$FastSample;->by:F

    .line 562
    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v0

    mul-float v0, v0, v4

    div-float/2addr v0, v2

    iput v0, v1, Lwq/facemask/MpFastBackend$FastSample;->bw:F

    .line 563
    goto :goto_175

    .line 564
    :cond_16a
    iput v12, v1, Lwq/facemask/MpFastBackend$FastSample;->bx:F

    .line 565
    iput v3, v1, Lwq/facemask/MpFastBackend$FastSample;->by:F

    .line 566
    const v0, 0x40066666    # 2.1f

    mul-float v2, v2, v0

    iput v2, v1, Lwq/facemask/MpFastBackend$FastSample;->bw:F

    .line 568
    :goto_175
    return-object v1

    .line 499
    :cond_176
    move/from16 v13, p5

    move/from16 v14, p6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 500
    nop

    .line 502
    move-object/from16 v2, p0

    :try_start_181
    iget-object v0, v2, Lwq/facemask/MpFastBackend;->categoriesM:Ljava/lang/reflect/Method;

    new-array v12, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 503
    if-eqz v0, :cond_1a8

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_1a8

    .line 504
    iget-object v12, v2, Lwq/facemask/MpFastBackend;->scoreM:Ljava/lang/reflect/Method;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    new-array v15, v6, [Ljava/lang/Object;

    invoke-virtual {v12, v0, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0
    :try_end_1a5
    .catchall {:try_start_181 .. :try_end_1a5} :catchall_1a7

    .line 506
    move v12, v0

    goto :goto_1aa

    :catchall_1a7
    move-exception v0

    .line 509
    :cond_1a8
    const/high16 v12, 0x3f800000    # 1.0f

    :goto_1aa
    iget-object v0, v2, Lwq/facemask/MpFastBackend;->keypointsM:Ljava/lang/reflect/Method;

    new-array v15, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Optional;

    .line 510
    if-eqz v0, :cond_1ec

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v15

    if-nez v15, :cond_1bd

    .line 511
    goto :goto_1ec

    .line 513
    :cond_1bd
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Ljava/util/List;

    .line 514
    if-eqz v15, :cond_1ec

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v0

    if-ge v0, v8, :cond_1cd

    .line 515
    goto :goto_1ec

    .line 517
    :cond_1cd
    cmpl-float v0, v12, v5

    if-lez v0, :cond_1ec

    .line 518
    nop

    .line 519
    nop

    .line 521
    :try_start_1d3
    iget-object v0, v2, Lwq/facemask/MpFastBackend;->boundingBoxM:Ljava/lang/reflect/Method;

    new-array v5, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/graphics/RectF;
    :try_end_1de
    .catchall {:try_start_1d3 .. :try_end_1de} :catchall_1e4

    .line 522
    move-object v1, v2

    move v5, v12

    move-object v7, v15

    const/4 v2, 0x0

    goto/16 :goto_9c

    :catchall_1e4
    move-exception v0

    .line 523
    move-object v1, v2

    move v5, v12

    move-object v7, v15

    const/4 v2, 0x0

    const/4 v9, 0x0

    goto/16 :goto_9c

    .line 499
    :cond_1ec
    :goto_1ec
    move-object v1, v2

    const/4 v2, 0x0

    goto/16 :goto_9c

    .line 492
    :cond_1f0
    move-object v2, v1

    .line 493
    :goto_1f1
    const/4 v1, 0x0

    return-object v1
.end method

.method private ensureFast()V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 396
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    if-nez v0, :cond_1c9

    iget-boolean v1, p0, Lwq/facemask/MpFastBackend;->fastTried:Z

    if-eqz v1, :cond_a

    goto/16 :goto_1c9

    .line 402
    :cond_a
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/MpFastBackend;->fastTried:Z

    .line 403
    const-class v1, Lwq/facemask/MpFastBackend;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 404
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setContextClassLoader(Ljava/lang/ClassLoader;)V

    .line 406
    iget-object v2, p0, Lwq/facemask/MpFastBackend;->taskFile:Ljava/io/File;

    invoke-static {v2}, Lwq/facemask/MpFastBackend;->readModel(Ljava/io/File;)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, p0, Lwq/facemask/MpFastBackend;->modelBuffer:Ljava/nio/ByteBuffer;

    .line 409
    nop

    .line 408
    const-string v2, "com.google.mediapipe.tasks.core.BaseOptions$Builder"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 411
    nop

    .line 410
    const-string v3, "com.google.mediapipe.tasks.core.BaseOptions"

    invoke-static {v3, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 412
    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    const-string v6, "builder"

    invoke-virtual {v3, v6, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v7, v4, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-virtual {v5, v8, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 413
    new-array v7, v0, [Ljava/lang/Class;

    const-class v9, Ljava/nio/ByteBuffer;

    aput-object v9, v7, v4

    const-string v9, "setModelAssetBuffer"

    invoke-virtual {v2, v9, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 414
    new-array v9, v0, [Ljava/lang/Object;

    iget-object v10, p0, Lwq/facemask/MpFastBackend;->modelBuffer:Ljava/nio/ByteBuffer;

    aput-object v10, v9, v4

    invoke-virtual {v7, v5, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 413
    nop

    .line 415
    new-array v7, v4, [Ljava/lang/Class;

    const-string v9, "build"

    invoke-virtual {v2, v9, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v5, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 418
    nop

    .line 419
    nop

    .line 417
    const-string v5, "com.google.mediapipe.tasks.vision.facedetector.FaceDetector$FaceDetectorOptions"

    invoke-static {v5, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 421
    nop

    .line 422
    nop

    .line 420
    const-string v7, "com.google.mediapipe.tasks.vision.facedetector.FaceDetector$FaceDetectorOptions$Builder"

    invoke-static {v7, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v7

    .line 424
    nop

    .line 423
    const-string v10, "com.google.mediapipe.tasks.vision.core.RunningMode"

    invoke-static {v10, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v10

    .line 425
    const-string v11, "VIDEO"

    invoke-virtual {v10, v11}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 426
    new-array v12, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v6, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v12, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v8, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 427
    new-array v12, v0, [Ljava/lang/Class;

    aput-object v3, v12, v4

    const-string v3, "setBaseOptions"

    invoke-virtual {v7, v3, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 428
    new-array v12, v0, [Ljava/lang/Object;

    aput-object v2, v12, v4

    invoke-virtual {v3, v6, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 427
    nop

    .line 429
    new-array v3, v0, [Ljava/lang/Class;

    aput-object v10, v3, v4

    const-string v6, "setRunningMode"

    invoke-virtual {v7, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 430
    new-array v6, v0, [Ljava/lang/Object;

    aput-object v11, v6, v4

    invoke-virtual {v3, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 429
    nop

    .line 431
    new-array v3, v0, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v6, v3, v4

    const-string v6, "setMinDetectionConfidence"

    invoke-virtual {v7, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 432
    new-array v6, v0, [Ljava/lang/Object;

    const v10, 0x3ecccccd    # 0.4f

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    aput-object v10, v6, v4

    invoke-virtual {v3, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 431
    nop

    .line 433
    new-array v3, v0, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v6, v3, v4

    const-string v6, "setMinSuppressionThreshold"

    invoke-virtual {v7, v6, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 434
    new-array v6, v0, [Ljava/lang/Object;

    const v10, 0x3e99999a    # 0.3f

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    aput-object v10, v6, v4

    invoke-virtual {v3, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 433
    nop

    .line 435
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v7, v9, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 437
    const-string v3, "android.content.Context"

    invoke-static {v3, v4, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 439
    nop

    .line 438
    const-string v6, "com.google.mediapipe.tasks.vision.facedetector.FaceDetector"

    invoke-static {v6, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v6

    .line 440
    const/4 v7, 0x2

    new-array v10, v7, [Ljava/lang/Class;

    aput-object v3, v10, v4

    aput-object v5, v10, v0

    const-string v3, "createFromOptions"

    invoke-virtual {v6, v3, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 441
    new-array v5, v7, [Ljava/lang/Object;

    iget-object v10, p0, Lwq/facemask/MpFastBackend;->context:Ljava/lang/Object;

    aput-object v10, v5, v4

    aput-object v2, v5, v0

    invoke-virtual {v3, v8, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 440
    iput-object v2, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    .line 442
    new-array v2, v7, [Ljava/lang/Class;

    .line 443
    const-string v3, "com.google.mediapipe.framework.image.MPImage"

    invoke-static {v3, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    aput-object v3, v2, v4

    .line 444
    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v0

    .line 442
    const-string v3, "detectForVideo"

    invoke-virtual {v6, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lwq/facemask/MpFastBackend;->fastDetectVideo:Ljava/lang/reflect/Method;

    .line 445
    const-string v2, "close"

    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v6, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lwq/facemask/MpFastBackend;->fastClose:Ljava/lang/reflect/Method;

    .line 448
    nop

    .line 447
    const-string v2, "com.google.mediapipe.framework.image.BitmapImageBuilder"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 449
    new-array v3, v0, [Ljava/lang/Class;

    const-class v5, Landroid/graphics/Bitmap;

    aput-object v5, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    iput-object v3, p0, Lwq/facemask/MpFastBackend;->imageCtor:Ljava/lang/reflect/Constructor;

    .line 450
    new-array v3, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v9, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lwq/facemask/MpFastBackend;->imageBuild:Ljava/lang/reflect/Method;

    .line 453
    nop

    .line 452
    const-string v2, "com.google.mediapipe.tasks.vision.facedetector.FaceDetectorResult"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 455
    nop

    .line 454
    const-string v3, "com.google.mediapipe.tasks.components.containers.Detection"

    invoke-static {v3, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 457
    nop

    .line 456
    const-string v5, "com.google.mediapipe.tasks.components.containers.NormalizedKeypoint"

    invoke-static {v5, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v5

    .line 459
    nop

    .line 458
    const-string v6, "com.google.mediapipe.tasks.components.containers.Category"

    invoke-static {v6, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 460
    const-string v1, "detections"

    new-array v6, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v1, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->detectionsM:Ljava/lang/reflect/Method;

    .line 461
    const-string v1, "keypoints"

    new-array v2, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->keypointsM:Ljava/lang/reflect/Method;

    .line 462
    const-string v1, "boundingBox"

    new-array v2, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->boundingBoxM:Ljava/lang/reflect/Method;

    .line 463
    const-string v1, "categories"

    new-array v2, v4, [Ljava/lang/Class;

    invoke-virtual {v3, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->categoriesM:Ljava/lang/reflect/Method;

    .line 464
    const-string v1, "score"

    new-array v2, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->scoreM:Ljava/lang/reflect/Method;

    .line 465
    const-string v0, "x"

    new-array v1, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->kpXM:Ljava/lang/reflect/Method;

    .line 466
    const-string v0, "y"

    new-array v1, v4, [Ljava/lang/Class;

    invoke-virtual {v5, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->kpYM:Ljava/lang/reflect/Method;

    .line 467
    const-string v0, "facemask-fast"

    const-string v1, "BlazeFace stage ready"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    return-void

    .line 397
    :cond_1c9
    :goto_1c9
    if-eqz v0, :cond_1cc

    .line 400
    return-void

    .line 398
    :cond_1cc
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "fast detector is not available"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private heavyCall([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;
    .registers 16

    .line 298
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->heavyLock:Ljava/lang/Object;

    monitor-enter v0

    .line 300
    if-eqz p2, :cond_19

    .line 301
    :try_start_5
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 302
    iget-object v1, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-virtual/range {v1 .. v7}, Lwq/facemask/MpDetector;->detectBuffer(Ljava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object p1
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_21

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_2c

    return-object p1

    .line 304
    :cond_19
    :try_start_19
    iget-object p2, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    invoke-virtual {p2, p1, p3, p4, p7}, Lwq/facemask/MpDetector;->detect([IIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object p1
    :try_end_1f
    .catchall {:try_start_19 .. :try_end_1f} :catchall_21

    :try_start_1f
    monitor-exit v0

    return-object p1

    .line 305
    :catchall_21
    move-exception p1

    .line 306
    const-string p2, "facemask-fast"

    const-string p3, "landmark detection failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 307
    monitor-exit v0

    const/4 p1, 0x0

    return-object p1

    .line 298
    :catchall_2c
    move-exception p1

    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1f .. :try_end_2e} :catchall_2c

    throw p1
.end method

.method private noteFastFailure(Ljava/lang/Throwable;)V
    .registers 6

    .line 384
    iget v0, p0, Lwq/facemask/MpFastBackend;->fastFailures:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lwq/facemask/MpFastBackend;->fastFailures:I

    .line 385
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lwq/facemask/MpFastBackend;->fastError:Ljava/lang/String;

    .line 386
    iget v0, p0, Lwq/facemask/MpFastBackend;->fastFailures:I

    const-string v2, "facemask-fast"

    const/4 v3, 0x3

    if-ge v0, v3, :cond_38

    .line 387
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BlazeFace frame failed ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lwq/facemask/MpFastBackend;->fastFailures:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 388
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 387
    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 389
    return-void

    .line 391
    :cond_38
    iput-boolean v1, p0, Lwq/facemask/MpFastBackend;->fastBroken:Z

    .line 392
    const-string v0, "BlazeFace unavailable, using landmarks only"

    invoke-static {v2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 393
    return-void
.end method

.method private process([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;
    .registers 27

    .line 125
    move-object/from16 v13, p0

    move/from16 v7, p5

    move/from16 v8, p6

    const/4 v1, 0x0

    if-lez p3, :cond_116

    if-lez p4, :cond_116

    if-lez v7, :cond_116

    if-gtz v8, :cond_11

    goto/16 :goto_116

    .line 131
    :cond_11
    iget-object v2, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 132
    :try_start_14
    iget-boolean v0, v13, Lwq/facemask/MpFastBackend;->closed:Z

    .line 133
    iget-boolean v3, v13, Lwq/facemask/MpFastBackend;->firstCall:Z

    .line 134
    const/4 v4, 0x0

    iput-boolean v4, v13, Lwq/facemask/MpFastBackend;->firstCall:Z

    .line 135
    iget-wide v5, v13, Lwq/facemask/MpFastBackend;->calls:J

    const-wide/16 v9, 0x1

    add-long v11, v5, v9

    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->calls:J

    .line 131
    monitor-exit v2
    :try_end_24
    .catchall {:try_start_14 .. :try_end_24} :catchall_113

    .line 137
    if-eqz v0, :cond_27

    .line 138
    return-object v1

    .line 141
    :cond_27
    nop

    .line 142
    iget-boolean v0, v13, Lwq/facemask/MpFastBackend;->fastBroken:Z

    if-nez v0, :cond_39

    .line 144
    :try_start_2c
    invoke-direct/range {p0 .. p0}, Lwq/facemask/MpFastBackend;->ensureFast()V

    .line 145
    invoke-direct/range {p0 .. p7}, Lwq/facemask/MpFastBackend;->detectFast([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/MpFastBackend$FastSample;

    move-result-object v0
    :try_end_33
    .catchall {:try_start_2c .. :try_end_33} :catchall_35

    .line 146
    move-object v2, v0

    goto :goto_3a

    :catchall_35
    move-exception v0

    .line 147
    invoke-direct {v13, v0}, Lwq/facemask/MpFastBackend;->noteFastFailure(Ljava/lang/Throwable;)V

    .line 153
    :cond_39
    move-object v2, v1

    :goto_3a
    iget-boolean v0, v13, Lwq/facemask/MpFastBackend;->fastBroken:Z

    if-eqz v0, :cond_56

    .line 154
    invoke-direct/range {p0 .. p7}, Lwq/facemask/MpFastBackend;->heavyCall([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v0

    .line 155
    iget-object v5, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v5

    .line 156
    if-eqz v0, :cond_51

    :try_start_47
    invoke-virtual {v0}, Lwq/facemask/FaceBackend$Result;->hasEyes()Z

    move-result v1

    if-eqz v1, :cond_51

    .line 157
    iput-object v0, v13, Lwq/facemask/MpFastBackend;->lastResult:Lwq/facemask/FaceBackend$Result;

    .line 158
    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    .line 155
    :cond_51
    monitor-exit v5

    .line 161
    return-object v0

    .line 155
    :catchall_53
    move-exception v0

    monitor-exit v5
    :try_end_55
    .catchall {:try_start_47 .. :try_end_55} :catchall_53

    throw v0

    .line 164
    :cond_56
    nop

    .line 165
    if-eqz v3, :cond_93

    .line 166
    invoke-direct/range {p0 .. p7}, Lwq/facemask/MpFastBackend;->heavyCall([ILjava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v0

    .line 167
    iget-object v5, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v5

    .line 168
    :try_start_60
    iget-wide v14, v13, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    add-long/2addr v14, v9

    iput-wide v14, v13, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    .line 169
    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->lastSubmitCall:J

    .line 170
    if-eqz v0, :cond_8e

    invoke-virtual {v0}, Lwq/facemask/FaceBackend$Result;->hasEyes()Z

    move-result v6

    if-eqz v6, :cond_8e

    if-eqz v2, :cond_8e

    .line 171
    iget v6, v0, Lwq/facemask/FaceBackend$Result;->rx:F

    iget v9, v0, Lwq/facemask/FaceBackend$Result;->lx:F

    sub-float/2addr v6, v9

    float-to-double v9, v6

    .line 172
    iget v6, v0, Lwq/facemask/FaceBackend$Result;->ry:F

    iget v14, v0, Lwq/facemask/FaceBackend$Result;->ly:F

    sub-float/2addr v6, v14

    float-to-double v14, v6

    .line 171
    invoke-static {v9, v10, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v9

    .line 172
    const-wide/high16 v14, 0x4010000000000000L    # 4.0

    cmpl-double v6, v9, v14

    if-ltz v6, :cond_8e

    .line 173
    new-instance v6, Lwq/facemask/MpFastBackend$Anchor;

    invoke-direct {v6, v0, v2, v7, v8}, Lwq/facemask/MpFastBackend$Anchor;-><init>(Lwq/facemask/FaceBackend$Result;Lwq/facemask/MpFastBackend$FastSample;II)V

    iput-object v6, v13, Lwq/facemask/MpFastBackend;->anchor:Lwq/facemask/MpFastBackend$Anchor;

    .line 167
    :cond_8e
    monitor-exit v5

    goto :goto_94

    :catchall_90
    move-exception v0

    monitor-exit v5
    :try_end_92
    .catchall {:try_start_60 .. :try_end_92} :catchall_90

    throw v0

    .line 165
    :cond_93
    move-object v0, v1

    .line 181
    :goto_94
    iget-object v5, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v5

    .line 182
    :try_start_97
    iget-object v6, v13, Lwq/facemask/MpFastBackend;->anchor:Lwq/facemask/MpFastBackend$Anchor;

    .line 183
    iget-object v9, v13, Lwq/facemask/MpFastBackend;->lastResult:Lwq/facemask/FaceBackend$Result;

    .line 184
    iget-wide v14, v13, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    sub-long v14, v11, v14

    .line 181
    monitor-exit v5
    :try_end_a0
    .catchall {:try_start_97 .. :try_end_a0} :catchall_110

    .line 187
    nop

    .line 188
    nop

    .line 189
    const/4 v5, 0x1

    if-eqz v2, :cond_b9

    if-eqz v6, :cond_b9

    iget v10, v6, Lwq/facemask/MpFastBackend$Anchor;->outW:I

    if-ne v10, v7, :cond_b9

    iget v10, v6, Lwq/facemask/MpFastBackend$Anchor;->outH:I

    if-ne v10, v8, :cond_b9

    .line 190
    invoke-direct {v13, v2, v6}, Lwq/facemask/MpFastBackend;->anchored(Lwq/facemask/MpFastBackend$FastSample;Lwq/facemask/MpFastBackend$Anchor;)Lwq/facemask/FaceBackend$Result;

    move-result-object v1

    .line 191
    if-nez v1, :cond_b7

    .line 194
    const/4 v10, 0x1

    goto :goto_ba

    .line 191
    :cond_b7
    const/4 v10, 0x0

    goto :goto_ba

    .line 197
    :cond_b9
    const/4 v10, 0x0

    :goto_ba
    if-nez v1, :cond_c2

    if-eqz v2, :cond_c2

    .line 198
    invoke-virtual {v2}, Lwq/facemask/MpFastBackend$FastSample;->toResult()Lwq/facemask/FaceBackend$Result;

    move-result-object v1

    .line 200
    :cond_c2
    if-nez v1, :cond_cd

    if-eqz v0, :cond_cd

    invoke-virtual {v0}, Lwq/facemask/FaceBackend$Result;->hasEyes()Z

    move-result v16

    if-eqz v16, :cond_cd

    .line 201
    move-object v1, v0

    .line 203
    :cond_cd
    if-nez v1, :cond_db

    if-nez v2, :cond_db

    if-eqz v9, :cond_db

    const-wide/16 v16, 0x4

    cmp-long v18, v14, v16

    if-gtz v18, :cond_db

    .line 207
    move-object v14, v9

    goto :goto_dc

    .line 210
    :cond_db
    move-object v14, v1

    :goto_dc
    if-eqz v14, :cond_ee

    if-nez v2, :cond_e2

    if-eqz v0, :cond_ee

    .line 211
    :cond_e2
    iget-object v1, v13, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 212
    :try_start_e5
    iput-object v14, v13, Lwq/facemask/MpFastBackend;->lastResult:Lwq/facemask/FaceBackend$Result;

    .line 213
    iput-wide v11, v13, Lwq/facemask/MpFastBackend;->lastGoodCall:J

    .line 211
    monitor-exit v1

    goto :goto_ee

    :catchall_eb
    move-exception v0

    monitor-exit v1
    :try_end_ed
    .catchall {:try_start_e5 .. :try_end_ed} :catchall_eb

    throw v0

    .line 217
    :cond_ee
    :goto_ee
    if-nez v3, :cond_10f

    .line 218
    nop

    .line 219
    if-nez v10, :cond_f9

    if-eqz v2, :cond_f9

    if-eqz v6, :cond_f9

    const/4 v0, 0x0

    goto :goto_fa

    :cond_f9
    const/4 v0, 0x1

    .line 218
    :goto_fa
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

    .line 221
    :cond_10f
    return-object v14

    .line 181
    :catchall_110
    move-exception v0

    :try_start_111
    monitor-exit v5
    :try_end_112
    .catchall {:try_start_111 .. :try_end_112} :catchall_110

    throw v0

    .line 131
    :catchall_113
    move-exception v0

    :try_start_114
    monitor-exit v2
    :try_end_115
    .catchall {:try_start_114 .. :try_end_115} :catchall_113

    throw v0

    .line 126
    :cond_116
    :goto_116
    return-object v1
.end method

.method private static readModel(Ljava/io/File;)Ljava/nio/ByteBuffer;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 572
    if-eqz p0, :cond_64

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_64

    .line 575
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 577
    :try_start_d
    const-string p0, "face_detector.tflite"

    invoke-virtual {v0, p0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0

    .line 578
    if-eqz p0, :cond_57

    .line 581
    invoke-virtual {v0, p0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_5f

    .line 583
    :try_start_19
    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v2

    long-to-int p0, v2

    .line 584
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    if-lez p0, :cond_23

    goto :goto_25

    :cond_23
    const/16 p0, 0x2000

    :goto_25
    invoke-direct {v2, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 585
    const/16 p0, 0x4000

    new-array p0, p0, [B

    .line 587
    nop

    :goto_2d
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-gtz v3, :cond_4d

    .line 590
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 591
    array-length v2, p0

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 592
    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 593
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;
    :try_end_45
    .catchall {:try_start_19 .. :try_end_45} :catchall_52

    .line 594
    nop

    .line 596
    :try_start_46
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_5f

    .line 599
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 594
    return-object v2

    .line 588
    :cond_4d
    const/4 v4, 0x0

    :try_start_4e
    invoke-virtual {v2, p0, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_52

    goto :goto_2d

    .line 595
    :catchall_52
    move-exception p0

    .line 596
    :try_start_53
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 597
    throw p0

    .line 579
    :cond_57
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "task has no face_detector.tflite"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_5f
    .catchall {:try_start_53 .. :try_end_5f} :catchall_5f

    .line 598
    :catchall_5f
    move-exception p0

    .line 599
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 600
    throw p0

    .line 573
    :cond_64
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "no face_landmarker.task"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private scheduleHeavy(Lwq/facemask/MpFastBackend$FastSample;[ILjava/nio/ByteBuffer;IIIIFJZ)V
    .registers 27

    .line 250
    move-object v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p4

    move/from16 v3, p5

    move-wide/from16 v4, p9

    iget-object v6, v1, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v6

    .line 251
    :try_start_c
    iget-boolean v7, v1, Lwq/facemask/MpFastBackend;->closed:Z

    if-nez v7, :cond_b1

    iget-boolean v7, v1, Lwq/facemask/MpFastBackend;->heavyBusy:Z

    if-nez v7, :cond_b1

    iget-boolean v7, v1, Lwq/facemask/MpFastBackend;->jobReady:Z

    if-eqz v7, :cond_1a

    goto/16 :goto_b1

    .line 254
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

    .line 255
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

    .line 256
    :goto_38
    if-nez v11, :cond_3c

    .line 257
    monitor-exit v6

    return-void

    .line 259
    :cond_3c
    if-nez v0, :cond_4c

    iget-wide v8, v1, Lwq/facemask/MpFastBackend;->lastSubmitCall:J

    sub-long v8, v4, v8

    const-wide/16 v10, 0x3

    cmp-long v13, v8, v10

    if-gez v13, :cond_4c

    if-nez v7, :cond_4c

    .line 260
    monitor-exit v6

    return-void

    .line 263
    :cond_4c
    nop

    .line 264
    const/4 v7, 0x0

    if-eqz p3, :cond_7e

    .line 265
    mul-int v8, v2, v3

    mul-int/lit8 v8, v8, 0x4

    .line 266
    invoke-virtual/range {p3 .. p3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v9

    check-cast v9, Ljava/nio/ByteBuffer;

    .line 267
    invoke-virtual/range {p3 .. p3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v9

    if-ge v9, v8, :cond_62

    .line 268
    monitor-exit v6

    return-void

    .line 270
    :cond_62
    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 271
    invoke-virtual/range {p3 .. p3}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 272
    invoke-virtual {v10, v8}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    move-result-object v8

    check-cast v8, Ljava/nio/ByteBuffer;

    .line 273
    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 274
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v8

    check-cast v8, Ljava/nio/ByteBuffer;

    .line 275
    iput-object v9, v1, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    .line 276
    iput-object v7, v1, Lwq/facemask/MpFastBackend;->jobPixels:[I

    .line 277
    goto :goto_8b

    :cond_7e
    if-eqz p2, :cond_af

    .line 278
    invoke-virtual/range {p2 .. p2}, [I->clone()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    iput-object v8, v1, Lwq/facemask/MpFastBackend;->jobPixels:[I

    .line 279
    iput-object v7, v1, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    .line 280
    nop

    .line 283
    :goto_8b
    iput v2, v1, Lwq/facemask/MpFastBackend;->jobSrcW:I

    .line 284
    iput v3, v1, Lwq/facemask/MpFastBackend;->jobSrcH:I

    .line 285
    move/from16 v2, p6

    iput v2, v1, Lwq/facemask/MpFastBackend;->jobOutW:I

    .line 286
    move/from16 v2, p7

    iput v2, v1, Lwq/facemask/MpFastBackend;->jobOutH:I

    .line 287
    move/from16 v2, p8

    iput v2, v1, Lwq/facemask/MpFastBackend;->jobTimestamp:F

    .line 288
    iput-object v0, v1, Lwq/facemask/MpFastBackend;->jobSample:Lwq/facemask/MpFastBackend$FastSample;

    .line 289
    iput-boolean v12, v1, Lwq/facemask/MpFastBackend;->jobReady:Z

    .line 290
    iget-wide v2, v1, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    const-wide/16 v7, 0x1

    add-long/2addr v2, v7

    iput-wide v2, v1, Lwq/facemask/MpFastBackend;->heavySubmitted:J

    .line 291
    iput-wide v4, v1, Lwq/facemask/MpFastBackend;->lastSubmitCall:J

    .line 292
    iget-object v0, v1, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 250
    monitor-exit v6

    .line 294
    return-void

    .line 281
    :cond_af
    monitor-exit v6

    return-void

    .line 252
    :cond_b1
    :goto_b1
    monitor-exit v6

    return-void

    .line 250
    :catchall_b3
    move-exception v0

    monitor-exit v6
    :try_end_b5
    .catchall {:try_start_c .. :try_end_b5} :catchall_b3

    throw v0
.end method


# virtual methods
.method public close()V
    .registers 7

    .line 619
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 620
    const/4 v1, 0x1

    :try_start_4
    iput-boolean v1, p0, Lwq/facemask/MpFastBackend;->closed:Z

    .line 621
    const/4 v1, 0x0

    iput-object v1, p0, Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;

    .line 622
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->jobPixels:[I

    .line 623
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->jobSample:Lwq/facemask/MpFastBackend$FastSample;

    .line 624
    const/4 v2, 0x0

    iput-boolean v2, p0, Lwq/facemask/MpFastBackend;->jobReady:Z

    .line 625
    iget-object v3, p0, Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notifyAll()V

    .line 619
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_4 .. :try_end_16} :catchall_56

    .line 628
    :try_start_16
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->heavyThread:Ljava/lang/Thread;

    const-wide/16 v3, 0x5dc

    invoke-virtual {v0, v3, v4}, Ljava/lang/Thread;->join(J)V
    :try_end_1d
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_1d} :catch_1e

    .line 629
    goto :goto_26

    :catch_1e
    move-exception v0

    .line 630
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 632
    :goto_26
    iget-object v3, p0, Lwq/facemask/MpFastBackend;->heavyLock:Ljava/lang/Object;

    monitor-enter v3

    .line 634
    :try_start_29
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    invoke-virtual {v0}, Lwq/facemask/MpDetector;->close()V
    :try_end_2e
    .catchall {:try_start_29 .. :try_end_2e} :catchall_2f

    .line 635
    goto :goto_37

    :catchall_2f
    move-exception v0

    .line 636
    :try_start_30
    const-string v4, "facemask-fast"

    const-string v5, "landmark close"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 632
    :goto_37
    monitor-exit v3
    :try_end_38
    .catchall {:try_start_30 .. :try_end_38} :catchall_53

    .line 639
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    if-eqz v0, :cond_4e

    .line 641
    :try_start_3c
    iget-object v3, p0, Lwq/facemask/MpFastBackend;->fastClose:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_43
    .catchall {:try_start_3c .. :try_end_43} :catchall_44

    .line 642
    goto :goto_4c

    :catchall_44
    move-exception v0

    .line 643
    const-string v2, "facemask-fast"

    const-string v3, "fast close"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 645
    :goto_4c
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->fast:Ljava/lang/Object;

    .line 647
    :cond_4e
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->fastBitmap:Landroid/graphics/Bitmap;

    .line 648
    iput-object v1, p0, Lwq/facemask/MpFastBackend;->modelBuffer:Ljava/nio/ByteBuffer;

    .line 649
    return-void

    .line 632
    :catchall_53
    move-exception v0

    :try_start_54
    monitor-exit v3
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_53

    throw v0

    .line 619
    :catchall_56
    move-exception v1

    :try_start_57
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_56

    throw v1
.end method

.method public detect([IIIF)Lwq/facemask/FaceBackend$Result;
    .registers 13

    .line 114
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

    .line 120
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
    .registers 3

    .line 610
    iget-object v0, p0, Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;

    invoke-virtual {v0}, Lwq/facemask/MpDetector;->name()Ljava/lang/String;

    move-result-object v0

    .line 611
    iget-boolean v1, p0, Lwq/facemask/MpFastBackend;->fastBroken:Z

    if-eqz v1, :cond_2a

    .line 612
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " (fast: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    .line 614
    :cond_2a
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

    .line 605
    const/4 v0, 0x1

    return v0
.end method
