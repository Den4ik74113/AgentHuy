.class final Lwq/facemask/PauseGestureProbe$Session;
.super Ljava/lang/Object;
.source "PauseGestureProbe.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/hardware/Camera$PreviewCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/PauseGestureProbe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation


# instance fields
.field private bitmap:Landroid/graphics/Bitmap;

.field private bufferA:[B

.field private bufferB:[B

.field private camera:Landroid/hardware/Camera;

.field private final context:Landroid/content/Context;

.field private deadlineSet:Z

.field private done:Ljava/util/concurrent/CountDownLatch;

.field private dummySurface:Landroid/graphics/SurfaceTexture;

.field private final facing:Ljava/lang/String;

.field private handler:Landroid/os/Handler;

.field private height:I

.field private loggedError:Z

.field private final modelPath:Ljava/lang/String;

.field private nextGestureAt:J

.field private nextOpenAt:J

.field private openDeadline:J

.field private orientation:Landroid/graphics/Matrix;

.field private orientedBitmap:Landroid/graphics/Bitmap;

.field private orientedCanvas:Landroid/graphics/Canvas;

.field private pixels:[I

.field private final requestedWidth:I

.field private rotation:I

.field private volatile running:Z

.field private side:I

.field private thread:Landroid/os/HandlerThread;

.field private tracker:Lwq/facemask/GestureTracker;

.field private width:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/PauseGestureProbe$Session;->running:Z

    .line 130
    iput-object p1, p0, Lwq/facemask/PauseGestureProbe$Session;->context:Landroid/content/Context;

    .line 131
    iput-object p2, p0, Lwq/facemask/PauseGestureProbe$Session;->modelPath:Ljava/lang/String;

    .line 132
    if-nez p3, :cond_e

    const-string p3, ""

    :cond_e
    iput-object p3, p0, Lwq/facemask/PauseGestureProbe$Session;->facing:Ljava/lang/String;

    .line 133
    nop

    .line 135
    if-eqz p4, :cond_29

    .line 136
    :try_start_13
    const-string p1, ","

    invoke-virtual {p4, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 137
    array-length p2, p1

    if-lez p2, :cond_29

    .line 138
    const/4 p2, 0x0

    aget-object p1, p1, p2

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_27
    .catchall {:try_start_13 .. :try_end_27} :catchall_28

    .line 141
    goto :goto_2b

    :catchall_28
    move-exception p1

    .line 143
    :cond_29
    const/16 p1, 0x140

    :goto_2b
    const/16 p2, 0xa0

    if-ge p1, p2, :cond_33

    .line 144
    nop

    .line 145
    const/16 p1, 0xa0

    goto :goto_39

    :cond_33
    const/16 p2, 0x280

    if-le p1, p2, :cond_39

    .line 146
    const/16 p1, 0x280

    .line 148
    :cond_39
    :goto_39
    iput p1, p0, Lwq/facemask/PauseGestureProbe$Session;->requestedWidth:I

    .line 149
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/PauseGestureProbe$Session;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    .line 105
    iget-object p0, p0, Lwq/facemask/PauseGestureProbe$Session;->done:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static synthetic access$1(Lwq/facemask/PauseGestureProbe$Session;)V
    .registers 1

    .line 480
    invoke-direct {p0}, Lwq/facemask/PauseGestureProbe$Session;->closeNow()V

    return-void
.end method

.method private chooseSize(Ljava/util/List;)Landroid/hardware/Camera$Size;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Size;",
            ">;)",
            "Landroid/hardware/Camera$Size;"
        }
    .end annotation

    .line 388
    const/4 v0, 0x0

    if-eqz p1, :cond_5a

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_5a

    .line 391
    :cond_a
    nop

    .line 392
    nop

    .line 393
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-wide v1, 0x7fffffffffffffffL

    :cond_15
    :goto_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1c

    .line 407
    return-object v0

    .line 393
    :cond_1c
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/Camera$Size;

    .line 394
    if-eqz v3, :cond_15

    iget v4, v3, Landroid/hardware/Camera$Size;->width:I

    if-lez v4, :cond_15

    iget v4, v3, Landroid/hardware/Camera$Size;->height:I

    if-gtz v4, :cond_2d

    .line 395
    goto :goto_15

    .line 399
    :cond_2d
    iget v4, v3, Landroid/hardware/Camera$Size;->width:I

    iget v5, p0, Lwq/facemask/PauseGestureProbe$Session;->requestedWidth:I

    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    int-to-long v4, v4

    .line 400
    iget v6, v3, Landroid/hardware/Camera$Size;->width:I

    int-to-long v6, v6

    const-wide/16 v8, 0x3

    mul-long v6, v6, v8

    iget v8, v3, Landroid/hardware/Camera$Size;->height:I

    int-to-long v8, v8

    const-wide/16 v10, 0x4

    mul-long v8, v8, v10

    sub-long/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    div-long/2addr v6, v10

    .line 401
    mul-long v4, v4, v10

    const-wide/16 v8, 0x8

    mul-long v6, v6, v8

    add-long/2addr v4, v6

    .line 402
    cmp-long v6, v4, v1

    if-gez v6, :cond_15

    .line 403
    nop

    .line 404
    move-object v0, v3

    move-wide v1, v4

    goto :goto_15

    .line 389
    :cond_5a
    :goto_5a
    return-object v0
.end method

.method private closeCamera()V
    .registers 4

    .line 517
    iget-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->camera:Landroid/hardware/Camera;

    .line 518
    const/4 v1, 0x0

    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->camera:Landroid/hardware/Camera;

    .line 519
    if-eqz v0, :cond_19

    .line 521
    :try_start_7
    invoke-virtual {v0}, Landroid/hardware/Camera;->stopPreview()V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    .line 522
    :goto_a
    goto :goto_d

    :catchall_b
    move-exception v2

    goto :goto_a

    .line 525
    :goto_d
    :try_start_d
    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->setPreviewCallbackWithBuffer(Landroid/hardware/Camera$PreviewCallback;)V
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_11

    .line 526
    :goto_10
    goto :goto_13

    :catchall_11
    move-exception v2

    goto :goto_10

    .line 529
    :goto_13
    :try_start_13
    invoke-virtual {v0}, Landroid/hardware/Camera;->release()V
    :try_end_16
    .catchall {:try_start_13 .. :try_end_16} :catchall_17

    .line 530
    :goto_16
    goto :goto_19

    :catchall_17
    move-exception v0

    goto :goto_16

    .line 533
    :cond_19
    :goto_19
    iget-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->dummySurface:Landroid/graphics/SurfaceTexture;

    .line 534
    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->dummySurface:Landroid/graphics/SurfaceTexture;

    .line 535
    if-eqz v0, :cond_25

    .line 537
    :try_start_1f
    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    .line 538
    :goto_22
    goto :goto_25

    :catchall_23
    move-exception v0

    goto :goto_22

    .line 541
    :cond_25
    :goto_25
    return-void
.end method

.method private declared-synchronized closeNow()V
    .registers 3

    monitor-enter p0

    .line 481
    :try_start_1
    invoke-direct {p0}, Lwq/facemask/PauseGestureProbe$Session;->closeCamera()V

    .line 482
    iget-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->tracker:Lwq/facemask/GestureTracker;
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_46

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    .line 484
    :try_start_9
    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->close()V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_d

    goto :goto_e

    .line 485
    :catchall_d
    move-exception v0

    :goto_e
    nop

    .line 487
    :try_start_f
    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->tracker:Lwq/facemask/GestureTracker;

    .line 489
    :cond_11
    iget-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1a

    .line 490
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 491
    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->bitmap:Landroid/graphics/Bitmap;

    .line 493
    :cond_1a
    iget-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->orientedBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_23

    .line 494
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 495
    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->orientedBitmap:Landroid/graphics/Bitmap;

    .line 497
    :cond_23
    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->orientedCanvas:Landroid/graphics/Canvas;

    .line 498
    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->orientation:Landroid/graphics/Matrix;

    .line 499
    const/4 v0, 0x0

    iput v0, p0, Lwq/facemask/PauseGestureProbe$Session;->rotation:I

    .line 500
    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->pixels:[I

    .line 501
    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->bufferA:[B

    .line 502
    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->bufferB:[B

    .line 503
    iget-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->thread:Landroid/os/HandlerThread;

    .line 504
    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->thread:Landroid/os/HandlerThread;

    .line 505
    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->handler:Landroid/os/Handler;
    :try_end_36
    .catchall {:try_start_f .. :try_end_36} :catchall_46

    .line 506
    if-eqz v0, :cond_3e

    .line 508
    :try_start_38
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_3c

    goto :goto_3d

    .line 509
    :catchall_3c
    move-exception v0

    :goto_3d
    nop

    .line 512
    :cond_3e
    :try_start_3e
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 513
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V
    :try_end_44
    .catchall {:try_start_3e .. :try_end_44} :catchall_46

    .line 514
    monitor-exit p0

    return-void

    .line 480
    :catchall_46
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private findCameraId()I
    .registers 7

    .line 322
    const/4 v0, -0x1

    :try_start_1
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_30

    .line 323
    nop

    .line 326
    if-gtz v1, :cond_9

    .line 327
    return v0

    .line 329
    :cond_9
    const-string v0, "front"

    iget-object v2, p0, Lwq/facemask/PauseGestureProbe$Session;->facing:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_17

    .line 330
    const/4 v0, 0x1

    const/4 v3, 0x1

    goto :goto_18

    .line 331
    :cond_17
    const/4 v3, 0x0

    .line 329
    :goto_18
    nop

    .line 332
    new-instance v4, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v4}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 333
    const/4 v0, 0x0

    :goto_1f
    if-lt v0, v1, :cond_22

    .line 343
    return v2

    .line 335
    :cond_22
    :try_start_22
    invoke-static {v0, v4}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_2b

    .line 336
    nop

    .line 339
    iget v5, v4, Landroid/hardware/Camera$CameraInfo;->facing:I

    if-ne v5, v3, :cond_2d

    .line 340
    return v0

    .line 336
    :catchall_2b
    move-exception v5

    .line 337
    nop

    .line 333
    :cond_2d
    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    .line 323
    :catchall_30
    move-exception v1

    .line 324
    return v0
.end method

.method private logError(Ljava/lang/String;)V
    .registers 4

    .line 544
    iget-boolean v0, p0, Lwq/facemask/PauseGestureProbe$Session;->loggedError:Z

    if-eqz v0, :cond_5

    .line 545
    return-void

    .line 547
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/PauseGestureProbe$Session;->loggedError:Z

    .line 548
    const-string v0, "facemask-pause-probe"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 549
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pause probe: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 550
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 551
    return-void
.end method

.method private nv21ToBitmap([B)V
    .registers 19

    .line 441
    move-object/from16 v0, p0

    iget v1, v0, Lwq/facemask/PauseGestureProbe$Session;->width:I

    iget v2, v0, Lwq/facemask/PauseGestureProbe$Session;->side:I

    sub-int v3, v1, v2

    div-int/lit8 v3, v3, 0x2

    .line 442
    iget v4, v0, Lwq/facemask/PauseGestureProbe$Session;->height:I

    sub-int v2, v4, v2

    div-int/lit8 v2, v2, 0x2

    .line 443
    mul-int v1, v1, v4

    .line 444
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_14
    iget v13, v0, Lwq/facemask/PauseGestureProbe$Session;->side:I

    if-lt v5, v13, :cond_25

    .line 477
    iget-object v6, v0, Lwq/facemask/PauseGestureProbe$Session;->bitmap:Landroid/graphics/Bitmap;

    iget-object v7, v0, Lwq/facemask/PauseGestureProbe$Session;->pixels:[I

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move v9, v13

    move v12, v13

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 478
    return-void

    .line 445
    :cond_25
    add-int v6, v2, v5

    .line 446
    iget v7, v0, Lwq/facemask/PauseGestureProbe$Session;->width:I

    mul-int v8, v6, v7

    add-int/2addr v8, v3

    .line 447
    shr-int/lit8 v6, v6, 0x1

    mul-int v6, v6, v7

    add-int/2addr v6, v1

    .line 448
    mul-int v13, v13, v5

    .line 449
    const/4 v7, 0x0

    :goto_34
    iget v9, v0, Lwq/facemask/PauseGestureProbe$Session;->side:I

    if-lt v7, v9, :cond_3b

    .line 444
    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    .line 450
    :cond_3b
    add-int v9, v8, v7

    aget-byte v9, p1, v9

    const/16 v10, 0xff

    and-int/2addr v9, v10

    .line 452
    add-int v11, v3, v7

    and-int/lit8 v11, v11, -0x2

    add-int/2addr v11, v6

    .line 453
    aget-byte v12, p1, v11

    and-int/2addr v12, v10

    .line 454
    add-int/lit8 v11, v11, 0x1

    aget-byte v11, p1, v11

    and-int/2addr v11, v10

    .line 455
    add-int/lit8 v12, v12, -0x80

    int-to-float v12, v12

    const v14, 0x3fb374bc    # 1.402f

    mul-float v14, v14, v12

    float-to-int v14, v14

    add-int/2addr v14, v9

    .line 456
    add-int/lit8 v11, v11, -0x80

    int-to-float v11, v11

    const v15, 0x3eb03298    # 0.344136f

    mul-float v15, v15, v11

    .line 457
    const v16, 0x3f36d19e

    mul-float v12, v12, v16

    add-float/2addr v15, v12

    float-to-int v12, v15

    .line 456
    sub-int v12, v9, v12

    .line 458
    const v15, 0x3fe2d0e5    # 1.772f

    mul-float v11, v11, v15

    float-to-int v11, v11

    add-int/2addr v9, v11

    .line 459
    if-gez v14, :cond_76

    .line 460
    nop

    .line 461
    const/4 v14, 0x0

    goto :goto_7a

    :cond_76
    if-le v14, v10, :cond_7a

    .line 462
    const/16 v14, 0xff

    .line 464
    :cond_7a
    :goto_7a
    if-gez v12, :cond_7f

    .line 465
    nop

    .line 466
    const/4 v12, 0x0

    goto :goto_83

    :cond_7f
    if-le v12, v10, :cond_83

    .line 467
    const/16 v12, 0xff

    .line 469
    :cond_83
    :goto_83
    if-gez v9, :cond_88

    .line 470
    nop

    .line 471
    const/4 v10, 0x0

    goto :goto_8c

    :cond_88
    if-le v9, v10, :cond_8b

    .line 472
    goto :goto_8c

    .line 471
    :cond_8b
    move v10, v9

    .line 474
    :goto_8c
    iget-object v9, v0, Lwq/facemask/PauseGestureProbe$Session;->pixels:[I

    add-int v11, v13, v7

    shl-int/lit8 v14, v14, 0x10

    const/high16 v15, -0x1000000

    or-int/2addr v14, v15

    shl-int/lit8 v12, v12, 0x8

    or-int/2addr v12, v14

    or-int/2addr v10, v12

    aput v10, v9, v11

    .line 449
    add-int/lit8 v7, v7, 0x1

    goto :goto_34
.end method

.method private openCamera()V
    .registers 9

    .line 235
    const-string v0, "continuous-video"

    iget-boolean v1, p0, Lwq/facemask/PauseGestureProbe$Session;->running:Z

    if-nez v1, :cond_7

    .line 236
    return-void

    .line 238
    :cond_7
    invoke-direct {p0}, Lwq/facemask/PauseGestureProbe$Session;->findCameraId()I

    move-result v1

    .line 239
    const/4 v2, 0x0

    if-gez v1, :cond_16

    .line 240
    const-string v0, "no camera"

    invoke-direct {p0, v0}, Lwq/facemask/PauseGestureProbe$Session;->logError(Ljava/lang/String;)V

    .line 241
    iput-boolean v2, p0, Lwq/facemask/PauseGestureProbe$Session;->running:Z

    .line 242
    return-void

    .line 244
    :cond_16
    iget-object v3, p0, Lwq/facemask/PauseGestureProbe$Session;->tracker:Lwq/facemask/GestureTracker;

    if-nez v3, :cond_3c

    .line 246
    :try_start_1a
    new-instance v3, Lwq/facemask/GestureTracker;

    iget-object v4, p0, Lwq/facemask/PauseGestureProbe$Session;->context:Landroid/content/Context;

    iget-object v5, p0, Lwq/facemask/PauseGestureProbe$Session;->modelPath:Ljava/lang/String;

    invoke-direct {v3, v4, v5}, Lwq/facemask/GestureTracker;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v3, p0, Lwq/facemask/PauseGestureProbe$Session;->tracker:Lwq/facemask/GestureTracker;
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_26

    .line 247
    goto :goto_3c

    :catchall_26
    move-exception v0

    .line 248
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "model "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lwq/facemask/PauseGestureProbe$Session;->logError(Ljava/lang/String;)V

    .line 249
    iput-boolean v2, p0, Lwq/facemask/PauseGestureProbe$Session;->running:Z

    .line 250
    return-void

    .line 253
    :cond_3c
    :goto_3c
    nop

    .line 255
    const/4 v3, 0x0

    :try_start_3e
    invoke-static {v1}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v4
    :try_end_42
    .catchall {:try_start_3e .. :try_end_42} :catchall_13b

    .line 256
    if-eqz v4, :cond_133

    .line 259
    :try_start_44
    invoke-virtual {v4}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v5

    .line 260
    invoke-virtual {v5}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewSizes()Ljava/util/List;

    move-result-object v6

    invoke-direct {p0, v6}, Lwq/facemask/PauseGestureProbe$Session;->chooseSize(Ljava/util/List;)Landroid/hardware/Camera$Size;

    move-result-object v6

    .line 261
    if-eqz v6, :cond_128

    .line 264
    iget v7, v6, Landroid/hardware/Camera$Size;->width:I

    iput v7, p0, Lwq/facemask/PauseGestureProbe$Session;->width:I

    .line 265
    iget v6, v6, Landroid/hardware/Camera$Size;->height:I

    iput v6, p0, Lwq/facemask/PauseGestureProbe$Session;->height:I

    .line 266
    iget v7, p0, Lwq/facemask/PauseGestureProbe$Session;->width:I

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, p0, Lwq/facemask/PauseGestureProbe$Session;->side:I

    .line 267
    iget v6, p0, Lwq/facemask/PauseGestureProbe$Session;->width:I

    iget v7, p0, Lwq/facemask/PauseGestureProbe$Session;->height:I

    invoke-virtual {v5, v6, v7}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V

    .line 268
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/hardware/Camera$Parameters;->setPreviewFormat(I)V
    :try_end_6e
    .catchall {:try_start_44 .. :try_end_6e} :catchall_130

    .line 270
    :try_start_6e
    invoke-virtual {v5}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v7

    .line 271
    if-eqz v7, :cond_80

    invoke-interface {v7, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_80

    .line 272
    invoke-virtual {v5, v0}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V
    :try_end_7d
    .catchall {:try_start_6e .. :try_end_7d} :catchall_7e

    goto :goto_7f

    .line 274
    :catchall_7e
    move-exception v0

    :goto_7f
    nop

    .line 276
    :cond_80
    :try_start_80
    invoke-virtual {v4, v5}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 277
    iget v0, p0, Lwq/facemask/PauseGestureProbe$Session;->width:I

    iget v5, p0, Lwq/facemask/PauseGestureProbe$Session;->height:I

    mul-int v0, v0, v5

    invoke-static {v6}, Landroid/graphics/ImageFormat;->getBitsPerPixel(I)I

    move-result v5

    mul-int v0, v0, v5

    div-int/lit8 v0, v0, 0x8

    .line 278
    new-array v5, v0, [B

    iput-object v5, p0, Lwq/facemask/PauseGestureProbe$Session;->bufferA:[B

    .line 279
    new-array v0, v0, [B

    iput-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->bufferB:[B

    .line 280
    invoke-virtual {v4, v5}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    .line 281
    iget-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->bufferB:[B

    invoke-virtual {v4, v0}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    .line 282
    new-instance v0, Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->dummySurface:Landroid/graphics/SurfaceTexture;

    .line 283
    invoke-virtual {v4, v0}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    .line 284
    iget v0, p0, Lwq/facemask/PauseGestureProbe$Session;->side:I

    mul-int v2, v0, v0

    new-array v2, v2, [I

    iput-object v2, p0, Lwq/facemask/PauseGestureProbe$Session;->pixels:[I

    .line 285
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->bitmap:Landroid/graphics/Bitmap;

    .line 286
    invoke-direct {p0, v1}, Lwq/facemask/PauseGestureProbe$Session;->sensorRotation(I)I

    move-result v0

    .line 287
    iput v0, p0, Lwq/facemask/PauseGestureProbe$Session;->rotation:I

    .line 288
    if-eqz v0, :cond_e9

    .line 289
    iget v1, p0, Lwq/facemask/PauseGestureProbe$Session;->side:I

    .line 290
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 289
    invoke-static {v1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->orientedBitmap:Landroid/graphics/Bitmap;

    .line 291
    new-instance v1, Landroid/graphics/Canvas;

    iget-object v2, p0, Lwq/facemask/PauseGestureProbe$Session;->orientedBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->orientedCanvas:Landroid/graphics/Canvas;

    .line 292
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->orientation:Landroid/graphics/Matrix;

    .line 293
    int-to-float v0, v0

    iget v2, p0, Lwq/facemask/PauseGestureProbe$Session;->side:I

    int-to-float v5, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    int-to-float v2, v2

    div-float/2addr v2, v6

    invoke-virtual {v1, v0, v5, v2}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 295
    :cond_e9
    invoke-virtual {v4, p0}, Landroid/hardware/Camera;->setPreviewCallbackWithBuffer(Landroid/hardware/Camera$PreviewCallback;)V

    .line 296
    iget-boolean v0, p0, Lwq/facemask/PauseGestureProbe$Session;->running:Z

    if-nez v0, :cond_f5

    .line 297
    invoke-virtual {v4}, Landroid/hardware/Camera;->release()V

    .line 298
    nop

    .line 299
    return-void

    .line 301
    :cond_f5
    invoke-virtual {v4}, Landroid/hardware/Camera;->startPreview()V

    .line 302
    iput-object v4, p0, Lwq/facemask/PauseGestureProbe$Session;->camera:Landroid/hardware/Camera;
    :try_end_fa
    .catchall {:try_start_80 .. :try_end_fa} :catchall_130

    .line 303
    nop

    .line 304
    :try_start_fb
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pause probe: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lwq/facemask/PauseGestureProbe$Session;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lwq/facemask/PauseGestureProbe$Session;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->facing:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_127
    .catchall {:try_start_fb .. :try_end_127} :catchall_13b

    .line 305
    goto :goto_159

    .line 262
    :cond_128
    :try_start_128
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no preview size"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 305
    :catchall_130
    move-exception v0

    move-object v3, v4

    goto :goto_13c

    .line 257
    :cond_133
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Camera.open returned null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_13b
    .catchall {:try_start_128 .. :try_end_13b} :catchall_130

    .line 305
    :catchall_13b
    move-exception v0

    .line 306
    :goto_13c
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "camera "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lwq/facemask/PauseGestureProbe$Session;->logError(Ljava/lang/String;)V

    .line 307
    if-eqz v3, :cond_156

    .line 309
    :try_start_150
    invoke-virtual {v3}, Landroid/hardware/Camera;->release()V
    :try_end_153
    .catchall {:try_start_150 .. :try_end_153} :catchall_154

    .line 310
    :goto_153
    goto :goto_156

    :catchall_154
    move-exception v0

    goto :goto_153

    .line 313
    :cond_156
    :goto_156
    invoke-direct {p0}, Lwq/facemask/PauseGestureProbe$Session;->closeCamera()V

    .line 317
    :goto_159
    return-void
.end method

.method private sensorRotation(I)I
    .registers 5

    .line 352
    nop

    .line 354
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->context:Landroid/content/Context;

    .line 355
    const-string v2, "window"

    .line 354
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 356
    if-nez v1, :cond_10

    const/4 v1, 0x0

    goto :goto_14

    :cond_10
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 357
    :goto_14
    if-eqz v1, :cond_2d

    .line 358
    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    move-result v1
    :try_end_1a
    .catchall {:try_start_2 .. :try_end_1a} :catchall_2c

    packed-switch v1, :pswitch_data_40

    .line 369
    nop

    .line 373
    const/4 v1, 0x0

    goto :goto_2e

    .line 366
    :pswitch_20
    nop

    .line 367
    const/16 v1, 0x10e

    goto :goto_2e

    .line 363
    :pswitch_24
    nop

    .line 364
    const/16 v1, 0xb4

    goto :goto_2e

    .line 360
    :pswitch_28
    nop

    .line 361
    const/16 v1, 0x5a

    goto :goto_2e

    .line 373
    :catchall_2c
    move-exception v1

    .line 376
    :cond_2d
    const/4 v1, 0x0

    :goto_2e
    :try_start_2e
    new-instance v2, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v2}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 377
    invoke-static {p1, v2}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 378
    iget p1, v2, Landroid/hardware/Camera$CameraInfo;->orientation:I

    sub-int/2addr p1, v1

    add-int/lit16 p1, p1, 0x168

    rem-int/lit16 p1, p1, 0x168
    :try_end_3d
    .catchall {:try_start_2e .. :try_end_3d} :catchall_3e

    .line 381
    return p1

    .line 382
    :catchall_3e
    move-exception p1

    .line 383
    return v0

    :pswitch_data_40
    .packed-switch 0x1
        :pswitch_28
        :pswitch_24
        :pswitch_20
    .end packed-switch
.end method


# virtual methods
.method begin()V
    .registers 3

    .line 152
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "facemask-pause-probe"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->thread:Landroid/os/HandlerThread;

    .line 153
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 154
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->handler:Landroid/os/Handler;

    .line 155
    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 156
    return-void
.end method

.method public onPreviewFrame([BLandroid/hardware/Camera;)V
    .registers 7

    .line 412
    iget-boolean v0, p0, Lwq/facemask/PauseGestureProbe$Session;->running:Z

    if-eqz v0, :cond_5a

    if-nez p1, :cond_7

    goto :goto_5a

    .line 416
    :cond_7
    :try_start_7
    invoke-virtual {p2, p1}, Landroid/hardware/Camera;->addCallbackBuffer([B)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    .line 417
    :goto_a
    goto :goto_d

    :catchall_b
    move-exception p2

    goto :goto_a

    .line 419
    :goto_d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 420
    iget-wide v2, p0, Lwq/facemask/PauseGestureProbe$Session;->nextGestureAt:J

    cmp-long p2, v0, v2

    if-gez p2, :cond_18

    .line 421
    return-void

    .line 423
    :cond_18
    const-wide/16 v2, 0x96

    add-long/2addr v2, v0

    iput-wide v2, p0, Lwq/facemask/PauseGestureProbe$Session;->nextGestureAt:J

    .line 425
    :try_start_1d
    iget-object p2, p0, Lwq/facemask/PauseGestureProbe$Session;->tracker:Lwq/facemask/GestureTracker;

    if-eqz p2, :cond_59

    iget-object p2, p0, Lwq/facemask/PauseGestureProbe$Session;->bitmap:Landroid/graphics/Bitmap;

    if-eqz p2, :cond_59

    iget-object p2, p0, Lwq/facemask/PauseGestureProbe$Session;->pixels:[I

    if-eqz p2, :cond_59

    .line 426
    invoke-direct {p0, p1}, Lwq/facemask/PauseGestureProbe$Session;->nv21ToBitmap([B)V

    .line 427
    iget-object p1, p0, Lwq/facemask/PauseGestureProbe$Session;->bitmap:Landroid/graphics/Bitmap;

    .line 428
    iget p2, p0, Lwq/facemask/PauseGestureProbe$Session;->rotation:I

    if-eqz p2, :cond_40

    iget-object p2, p0, Lwq/facemask/PauseGestureProbe$Session;->orientedBitmap:Landroid/graphics/Bitmap;

    if-eqz p2, :cond_40

    .line 429
    iget-object p2, p0, Lwq/facemask/PauseGestureProbe$Session;->orientedCanvas:Landroid/graphics/Canvas;

    iget-object v2, p0, Lwq/facemask/PauseGestureProbe$Session;->orientation:Landroid/graphics/Matrix;

    const/4 v3, 0x0

    invoke-virtual {p2, p1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 430
    iget-object p1, p0, Lwq/facemask/PauseGestureProbe$Session;->orientedBitmap:Landroid/graphics/Bitmap;

    .line 432
    :cond_40
    iget-object p2, p0, Lwq/facemask/PauseGestureProbe$Session;->tracker:Lwq/facemask/GestureTracker;

    invoke-virtual {p2, p1, v0, v1}, Lwq/facemask/GestureTracker;->detect(Landroid/graphics/Bitmap;J)Ljava/lang/String;
    :try_end_45
    .catchall {:try_start_1d .. :try_end_45} :catchall_46

    .line 434
    goto :goto_59

    :catchall_46
    move-exception p1

    .line 435
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "frame "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lwq/facemask/PauseGestureProbe$Session;->logError(Ljava/lang/String;)V

    .line 437
    :cond_59
    :goto_59
    return-void

    .line 413
    :cond_5a
    :goto_5a
    return-void
.end method

.method public run()V
    .registers 6

    .line 197
    iget-boolean v0, p0, Lwq/facemask/PauseGestureProbe$Session;->running:Z

    if-nez v0, :cond_8

    .line 198
    invoke-direct {p0}, Lwq/facemask/PauseGestureProbe$Session;->closeNow()V

    .line 199
    return-void

    .line 201
    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 202
    iget-boolean v2, p0, Lwq/facemask/PauseGestureProbe$Session;->deadlineSet:Z

    if-nez v2, :cond_18

    .line 203
    const/4 v2, 0x1

    iput-boolean v2, p0, Lwq/facemask/PauseGestureProbe$Session;->deadlineSet:Z

    .line 204
    const-wide/16 v2, 0xfa0

    add-long/2addr v2, v0

    iput-wide v2, p0, Lwq/facemask/PauseGestureProbe$Session;->openDeadline:J

    .line 206
    :cond_18
    iget-object v2, p0, Lwq/facemask/PauseGestureProbe$Session;->camera:Landroid/hardware/Camera;

    if-nez v2, :cond_41

    iget-wide v2, p0, Lwq/facemask/PauseGestureProbe$Session;->nextOpenAt:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_41

    .line 207
    const-wide/16 v2, 0xc8

    add-long/2addr v0, v2

    iput-wide v0, p0, Lwq/facemask/PauseGestureProbe$Session;->nextOpenAt:J

    .line 209
    :try_start_27
    invoke-direct {p0}, Lwq/facemask/PauseGestureProbe$Session;->openCamera()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2b

    .line 210
    goto :goto_41

    :catchall_2b
    move-exception v0

    .line 211
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "open "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lwq/facemask/PauseGestureProbe$Session;->logError(Ljava/lang/String;)V

    .line 212
    invoke-direct {p0}, Lwq/facemask/PauseGestureProbe$Session;->closeCamera()V

    .line 215
    :cond_41
    :goto_41
    iget-boolean v0, p0, Lwq/facemask/PauseGestureProbe$Session;->running:Z

    if-nez v0, :cond_49

    .line 216
    invoke-direct {p0}, Lwq/facemask/PauseGestureProbe$Session;->closeNow()V

    .line 217
    return-void

    .line 219
    :cond_49
    iget-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->camera:Landroid/hardware/Camera;

    if-nez v0, :cond_67

    .line 223
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lwq/facemask/PauseGestureProbe$Session;->openDeadline:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_61

    .line 224
    iget-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_67

    .line 225
    const-wide/16 v1, 0x96

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 227
    goto :goto_67

    .line 228
    :cond_61
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/PauseGestureProbe$Session;->running:Z

    .line 229
    invoke-direct {p0}, Lwq/facemask/PauseGestureProbe$Session;->closeNow()V

    .line 232
    :cond_67
    :goto_67
    return-void
.end method

.method stop(J)V
    .registers 7

    .line 159
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/PauseGestureProbe$Session;->running:Z

    .line 160
    iget-object v0, p0, Lwq/facemask/PauseGestureProbe$Session;->handler:Landroid/os/Handler;

    .line 161
    if-nez v0, :cond_b

    .line 162
    invoke-direct {p0}, Lwq/facemask/PauseGestureProbe$Session;->closeNow()V

    .line 163
    return-void

    .line 165
    :cond_b
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_1c

    .line 166
    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 167
    invoke-direct {p0}, Lwq/facemask/PauseGestureProbe$Session;->closeNow()V

    .line 168
    return-void

    .line 170
    :cond_1c
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 171
    iput-object v1, p0, Lwq/facemask/PauseGestureProbe$Session;->done:Ljava/util/concurrent/CountDownLatch;

    .line 172
    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 173
    new-instance v2, Lwq/facemask/PauseGestureProbe$Session$1;

    invoke-direct {v2, p0}, Lwq/facemask/PauseGestureProbe$Session$1;-><init>(Lwq/facemask/PauseGestureProbe$Session;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 186
    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-lez v0, :cond_43

    .line 188
    :try_start_35
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, p1, p2, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_3a
    .catch Ljava/lang/InterruptedException; {:try_start_35 .. :try_end_3a} :catch_3b

    .line 189
    goto :goto_43

    :catch_3b
    move-exception p1

    .line 190
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 193
    :cond_43
    :goto_43
    return-void
.end method
