.class final Lwq/facemask/EncoderMaskOverlay$Worker;
.super Ljava/lang/Thread;
.source "EncoderMaskOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/EncoderMaskOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Worker"
.end annotation


# instance fields
.field private final config:Ljava/lang/String;

.field private final gen:I

.field private volatile running:Z

.field private final size:I


# direct methods
.method constructor <init>(Ljava/lang/String;II)V
    .registers 5

    .line 422
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 420
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 423
    iput-object p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    .line 424
    iput p2, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 425
    iput p3, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    .line 426
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V
    .registers 2

    .line 420
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    return-void
.end method


# virtual methods
.method public run()V
    .registers 40

    .line 430
    move-object/from16 v1, p0

    .line 432
    const/4 v2, 0x0

    :try_start_3
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 433
    iget-object v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 436
    const-string v3, "builtin"

    iput-object v3, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 437
    new-instance v3, Lwq/facemask/MaskEngine;

    invoke-direct {v3, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_279

    .line 438
    :try_start_15
    iget-object v0, v3, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v0, :cond_2a

    iget-object v0, v3, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_22

    goto :goto_2a

    .line 439
    :cond_22
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v2, v3, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 441
    :cond_2a
    :goto_2a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "overlay: render engine ready ("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 443
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    mul-int v0, v0, v0

    .line 444
    new-array v2, v0, [I

    .line 445
    new-array v15, v0, [I

    .line 446
    const/4 v14, 0x3

    new-array v13, v14, [Ljava/nio/ByteBuffer;

    .line 447
    const/4 v12, 0x0

    const/4 v4, 0x0

    :goto_5d
    if-lt v4, v14, :cond_255

    .line 450
    nop

    .line 451
    nop

    .line 452
    const/4 v4, 0x7

    new-array v11, v4, [F

    .line 453
    nop

    .line 454
    nop

    .line 455
    nop

    .line 457
    const/4 v10, -0x1

    const-wide/16 v4, 0x0

    move-wide/from16 v16, v4

    move-wide/from16 v18, v16

    move-wide/from16 v20, v18

    const/4 v4, -0x1

    const/16 v22, 0x0

    :goto_73
    iget-boolean v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    if-nez v5, :cond_78

    .line 544
    goto :goto_93

    .line 458
    :cond_78
    invoke-static {}, Lwq/facemask/MaskPose;->version()I

    move-result v9

    .line 459
    if-ne v9, v4, :cond_9e

    .line 460
    # getter for: Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_83
    .catchall {:try_start_15 .. :try_end_83} :catchall_276

    .line 462
    :try_start_83
    # getter for: Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()Ljava/lang/Object;

    move-result-object v6

    const-wide/16 v7, 0x14

    invoke-virtual {v6, v7, v8}, Ljava/lang/Object;->wait(J)V
    :try_end_8c
    .catch Ljava/lang/InterruptedException; {:try_start_83 .. :try_end_8c} :catch_91
    .catchall {:try_start_83 .. :try_end_8c} :catchall_8f

    .line 463
    nop

    .line 460
    :try_start_8d
    monitor-exit v5

    goto :goto_73

    :catchall_8f
    move-exception v0

    goto :goto_9c

    .line 463
    :catch_91
    move-exception v0

    .line 464
    monitor-exit v5
    :try_end_93
    .catchall {:try_start_8d .. :try_end_93} :catchall_8f

    .line 550
    :goto_93
    nop

    .line 552
    :try_start_94
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_97
    .catchall {:try_start_94 .. :try_end_97} :catchall_99

    goto/16 :goto_2af

    .line 553
    :catchall_99
    move-exception v0

    goto/16 :goto_2af

    .line 460
    :goto_9c
    :try_start_9c
    monitor-exit v5
    :try_end_9d
    .catchall {:try_start_9c .. :try_end_9d} :catchall_8f

    :try_start_9d
    throw v0

    .line 469
    :cond_9e
    nop

    .line 470
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5, v11}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v4

    .line 471
    const-wide/16 v23, 0x1

    if-nez v4, :cond_dd

    .line 472
    aget-object v4, v13, v22

    .line 473
    add-int/lit8 v22, v22, 0x1

    rem-int/lit8 v22, v22, 0x3

    .line 474
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    .line 475
    const/4 v5, 0x0

    :goto_b8
    mul-int/lit8 v6, v0, 0x4

    if-lt v5, v6, :cond_d7

    .line 478
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    .line 479
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$1()I

    move-result v6

    if-ne v5, v6, :cond_d5

    .line 480
    const/4 v5, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IF)V
    invoke-static {v4, v9, v5}, Lwq/facemask/EncoderMaskOverlay;->access$2(Ljava/nio/ByteBuffer;IF)V

    .line 481
    add-long v16, v16, v23

    invoke-static/range {v16 .. v17}, Lwq/facemask/EncoderMaskOverlay;->access$3(J)V

    .line 483
    move v4, v9

    goto :goto_73

    .line 479
    :cond_d5
    move v4, v9

    goto :goto_73

    .line 476
    :cond_d7
    invoke-virtual {v4, v12}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 475
    add-int/lit8 v5, v5, 0x1

    goto :goto_b8

    .line 486
    :cond_dd
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v25

    .line 487
    const/high16 v4, -0x1000000

    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([II)V

    .line 488
    invoke-static {v15, v10}, Ljava/util/Arrays;->fill([II)V

    .line 489
    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    int-to-float v4, v4

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v5

    int-to-float v5, v5

    div-float v27, v4, v5

    .line 490
    invoke-static {}, Lwq/facemask/MaskPose;->animationTime()F

    move-result v28

    .line 491
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 492
    aget v4, v11, v12

    mul-float v8, v4, v27

    const/16 v29, 0x1

    aget v4, v11, v29

    mul-float v30, v4, v27

    const/4 v6, 0x2

    aget v4, v11, v6

    mul-float v31, v4, v27

    .line 493
    aget v32, v11, v14

    const/16 v33, 0x4

    aget v34, v11, v33

    const/16 v35, 0x5

    aget v36, v11, v35

    .line 491
    move-object v4, v3

    move-object v5, v2

    move-object/from16 v37, v2

    const/4 v2, 0x2

    move v6, v7

    move/from16 v38, v9

    move/from16 v9, v30

    const/16 v30, -0x1

    move/from16 v10, v31

    move-object/from16 v31, v11

    move/from16 v11, v32

    const/4 v2, 0x0

    move/from16 v12, v34

    move-object/from16 v34, v13

    move/from16 v13, v36

    const/16 v36, 0x3

    move/from16 v14, v28

    invoke-virtual/range {v4 .. v14}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 494
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 495
    aget v4, v31, v2

    mul-float v8, v4, v27

    aget v4, v31, v29

    mul-float v9, v4, v27

    const/4 v4, 0x2

    aget v5, v31, v4

    mul-float v10, v5, v27

    .line 496
    aget v11, v31, v36

    aget v12, v31, v33

    aget v13, v31, v35

    .line 494
    move-object v4, v3

    move-object v5, v15

    move v6, v7

    move/from16 v14, v28

    invoke-virtual/range {v4 .. v14}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 498
    aget-object v4, v34, v22

    .line 499
    add-int/lit8 v22, v22, 0x1

    rem-int/lit8 v22, v22, 0x3

    .line 500
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    .line 501
    const/4 v12, 0x0

    :goto_15c
    if-lt v12, v0, :cond_1e2

    .line 528
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    .line 529
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$1()I

    move-result v6

    if-ne v5, v6, :cond_1d4

    .line 530
    const/4 v5, 0x6

    aget v5, v31, v5

    move/from16 v6, v38

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IF)V
    invoke-static {v4, v6, v5}, Lwq/facemask/EncoderMaskOverlay;->access$2(Ljava/nio/ByteBuffer;IF)V

    .line 531
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long v4, v4, v25

    long-to-int v5, v4

    invoke-static {v5}, Lwq/facemask/EncoderMaskOverlay;->access$4(I)V

    .line 532
    add-long v4, v20, v23

    invoke-static {v4, v5}, Lwq/facemask/EncoderMaskOverlay;->access$5(J)V

    .line 537
    # getter for: Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$6()I

    move-result v7

    .line 538
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 539
    sub-long v10, v8, v18

    const-wide/16 v12, 0x7d0

    cmp-long v14, v10, v12

    if-lez v14, :cond_1c6

    .line 540
    nop

    .line 541
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "overlay: pose "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " render="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, "ms"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    move-wide/from16 v20, v4

    move v4, v6

    move-wide/from16 v18, v8

    move-object/from16 v11, v31

    move-object/from16 v13, v34

    move-object/from16 v2, v37

    const/4 v10, -0x1

    const/4 v12, 0x0

    const/4 v14, 0x3

    goto/16 :goto_73

    .line 539
    :cond_1c6
    move-wide/from16 v20, v4

    move v4, v6

    move-object/from16 v11, v31

    move-object/from16 v13, v34

    move-object/from16 v2, v37

    const/4 v10, -0x1

    const/4 v12, 0x0

    const/4 v14, 0x3

    goto/16 :goto_73

    .line 529
    :cond_1d4
    move/from16 v6, v38

    move v4, v6

    move-object/from16 v11, v31

    move-object/from16 v13, v34

    move-object/from16 v2, v37

    const/4 v10, -0x1

    const/4 v12, 0x0

    const/4 v14, 0x3

    goto/16 :goto_73

    .line 502
    :cond_1e2
    move/from16 v6, v38

    aget v5, v37, v12

    .line 503
    aget v7, v15, v12

    .line 504
    shr-int/lit8 v8, v7, 0x10

    const/16 v9, 0xff

    and-int/2addr v8, v9

    shr-int/lit8 v10, v5, 0x10

    and-int/2addr v10, v9

    sub-int/2addr v8, v10

    .line 505
    shr-int/lit8 v11, v7, 0x8

    and-int/2addr v11, v9

    shr-int/lit8 v13, v5, 0x8

    and-int/2addr v13, v9

    sub-int/2addr v11, v13

    .line 506
    and-int/2addr v7, v9

    and-int/2addr v5, v9

    sub-int/2addr v7, v5

    .line 507
    if-gez v8, :cond_1fe

    neg-int v8, v8

    .line 508
    :cond_1fe
    if-gez v11, :cond_201

    neg-int v11, v11

    .line 509
    :cond_201
    if-gez v7, :cond_204

    neg-int v7, v7

    .line 510
    :cond_204
    if-le v8, v11, :cond_207

    goto :goto_208

    :cond_207
    move v8, v11

    .line 511
    :goto_208
    if-le v7, v8, :cond_20b

    goto :goto_20c

    :cond_20b
    move v7, v8

    .line 512
    :goto_20c
    rsub-int v7, v7, 0xff

    .line 513
    const/4 v8, 0x2

    if-gt v7, v8, :cond_221

    .line 514
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 515
    goto :goto_24f

    .line 517
    :cond_221
    const/16 v11, 0xfa

    if-lt v7, v11, :cond_227

    .line 518
    const/16 v7, 0xff

    .line 520
    :cond_227
    mul-int/lit16 v10, v10, 0xff

    div-int/2addr v10, v7

    .line 521
    mul-int/lit16 v13, v13, 0xff

    div-int/2addr v13, v7

    .line 522
    mul-int/lit16 v5, v5, 0xff

    div-int/2addr v5, v7

    .line 523
    if-le v10, v9, :cond_234

    const/16 v10, 0xff

    .line 524
    :cond_234
    if-le v13, v9, :cond_238

    const/16 v13, 0xff

    .line 525
    :cond_238
    if-le v5, v9, :cond_23b

    goto :goto_23c

    :cond_23b
    move v9, v5

    .line 526
    :goto_23c
    int-to-byte v5, v10

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v5

    int-to-byte v10, v13

    invoke-virtual {v5, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v5

    int-to-byte v9, v9

    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v5

    int-to-byte v7, v7

    invoke-virtual {v5, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 501
    :goto_24f
    add-int/lit8 v12, v12, 0x1

    move/from16 v38, v6

    goto/16 :goto_15c

    .line 448
    :cond_255
    move-object/from16 v37, v2

    move-object/from16 v34, v13

    const/4 v2, 0x0

    const/16 v36, 0x3

    mul-int/lit8 v5, v0, 0x4

    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    aput-object v5, v34, v4
    :try_end_26c
    .catchall {:try_start_9d .. :try_end_26c} :catchall_276

    .line 447
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v13, v34

    move-object/from16 v2, v37

    const/4 v12, 0x0

    const/4 v14, 0x3

    goto/16 :goto_5d

    .line 544
    :catchall_276
    move-exception v0

    move-object v2, v3

    goto :goto_27a

    :catchall_279
    move-exception v0

    .line 545
    :goto_27a
    :try_start_27a
    iget v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$1()I

    move-result v4

    if-ne v3, v4, :cond_2aa

    .line 546
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "worker "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->access$7(Ljava/lang/String;)V

    .line 547
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "overlay: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$8()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_2aa
    .catchall {:try_start_27a .. :try_end_2aa} :catchall_2b1

    .line 550
    :cond_2aa
    if-eqz v2, :cond_2b0

    .line 552
    :try_start_2ac
    invoke-virtual {v2}, Lwq/facemask/MaskEngine;->close()V
    :try_end_2af
    .catchall {:try_start_2ac .. :try_end_2af} :catchall_99

    .line 553
    :goto_2af
    nop

    .line 557
    :cond_2b0
    return-void

    .line 549
    :catchall_2b1
    move-exception v0

    move-object v3, v0

    .line 550
    if-eqz v2, :cond_2bb

    .line 552
    :try_start_2b5
    invoke-virtual {v2}, Lwq/facemask/MaskEngine;->close()V
    :try_end_2b8
    .catchall {:try_start_2b5 .. :try_end_2b8} :catchall_2b9

    .line 553
    :goto_2b8
    goto :goto_2bb

    :catchall_2b9
    move-exception v0

    goto :goto_2b8

    .line 556
    :cond_2bb
    :goto_2bb
    throw v3
.end method
