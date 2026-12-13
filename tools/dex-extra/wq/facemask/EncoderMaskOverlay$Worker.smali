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

    .line 432
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 430
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 433
    iput-object p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    .line 434
    iput p2, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 435
    iput p3, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    .line 436
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V
    .registers 2

    .line 430
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    return-void
.end method


# virtual methods
.method public run()V
    .registers 44

    .line 440
    move-object/from16 v1, p0

    .line 442
    const/4 v2, 0x0

    :try_start_3
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 443
    iget-object v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 446
    const-string v3, "builtin"

    iput-object v3, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 447
    new-instance v3, Lwq/facemask/MaskEngine;

    invoke-direct {v3, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_2fd

    .line 448
    :try_start_15
    iget-object v0, v3, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v0, :cond_2a

    iget-object v0, v3, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_22

    goto :goto_2a

    .line 449
    :cond_22
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v2, v3, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 451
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

    .line 453
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    mul-int v0, v0, v0

    .line 454
    new-array v2, v0, [I

    .line 455
    new-array v15, v0, [I

    .line 456
    const/4 v14, 0x4

    new-array v13, v14, [Ljava/nio/ByteBuffer;

    .line 457
    const/4 v4, 0x0

    :goto_5c
    if-lt v4, v14, :cond_2da

    .line 460
    nop

    .line 461
    nop

    .line 462
    nop

    .line 463
    nop

    .line 464
    const/4 v4, 0x7

    new-array v11, v4, [F

    .line 465
    nop

    .line 466
    nop

    .line 467
    nop

    .line 472
    nop

    .line 474
    const-wide/16 v4, 0x0

    move-wide/from16 v16, v4

    move-wide/from16 v18, v16

    move-wide/from16 v20, v18

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/16 v22, 0x0

    const/16 v23, 0x0

    :goto_77
    iget-boolean v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    if-nez v8, :cond_7d

    .line 596
    goto/16 :goto_ef

    .line 475
    :cond_7d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 476
    invoke-static {}, Lwq/facemask/MaskPose;->version()I

    move-result v10

    .line 480
    move-object/from16 v25, v15

    const-wide/16 v14, 0x64

    if-nez v10, :cond_a5

    if-nez v6, :cond_a5

    .line 481
    # getter for: Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()Ljava/lang/Object;

    move-result-object v8

    monitor-enter v8
    :try_end_92
    .catchall {:try_start_15 .. :try_end_92} :catchall_2fa

    .line 483
    :try_start_92
    # getter for: Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v9, v14, v15}, Ljava/lang/Object;->wait(J)V
    :try_end_99
    .catch Ljava/lang/InterruptedException; {:try_start_92 .. :try_end_99} :catch_a0
    .catchall {:try_start_92 .. :try_end_99} :catchall_9e

    .line 484
    nop

    .line 481
    :try_start_9a
    monitor-exit v8

    move-object/from16 v27, v13

    goto :goto_e5

    :catchall_9e
    move-exception v0

    goto :goto_a3

    .line 484
    :catch_a0
    move-exception v0

    .line 485
    monitor-exit v8

    goto :goto_ef

    .line 481
    :goto_a3
    monitor-exit v8
    :try_end_a4
    .catchall {:try_start_9a .. :try_end_a4} :catchall_9e

    :try_start_a4
    throw v0

    .line 492
    :cond_a5
    if-eqz v6, :cond_c1

    if-ne v10, v7, :cond_c1

    .line 493
    # getter for: Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()Ljava/lang/Object;

    move-result-object v8

    monitor-enter v8
    :try_end_ae
    .catchall {:try_start_a4 .. :try_end_ae} :catchall_2fa

    .line 495
    :try_start_ae
    # getter for: Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v9, v14, v15}, Ljava/lang/Object;->wait(J)V
    :try_end_b5
    .catch Ljava/lang/InterruptedException; {:try_start_ae .. :try_end_b5} :catch_bc
    .catchall {:try_start_ae .. :try_end_b5} :catchall_ba

    .line 496
    nop

    .line 493
    :try_start_b6
    monitor-exit v8

    move-object/from16 v27, v13

    goto :goto_e5

    :catchall_ba
    move-exception v0

    goto :goto_bf

    .line 496
    :catch_bc
    move-exception v0

    .line 497
    monitor-exit v8

    goto :goto_ef

    .line 493
    :goto_bf
    monitor-exit v8
    :try_end_c0
    .catchall {:try_start_b6 .. :try_end_c0} :catchall_ba

    :try_start_c0
    throw v0

    .line 502
    :cond_c1
    const/4 v15, 0x1

    cmp-long v14, v8, v4

    if-ltz v14, :cond_c8

    const/4 v14, 0x1

    goto :goto_c9

    :cond_c8
    const/4 v14, 0x0

    .line 503
    :goto_c9
    move-object/from16 v27, v13

    const-wide/16 v12, 0x1

    if-nez v14, :cond_fa

    if-ne v10, v7, :cond_fa

    .line 504
    # getter for: Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()Ljava/lang/Object;

    move-result-object v10

    monitor-enter v10
    :try_end_d6
    .catchall {:try_start_c0 .. :try_end_d6} :catchall_2fa

    .line 506
    :try_start_d6
    # getter for: Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()Ljava/lang/Object;

    move-result-object v14

    sub-long v8, v4, v8

    invoke-static {v12, v13, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    invoke-virtual {v14, v8, v9}, Ljava/lang/Object;->wait(J)V
    :try_end_e3
    .catch Ljava/lang/InterruptedException; {:try_start_d6 .. :try_end_e3} :catch_ed
    .catchall {:try_start_d6 .. :try_end_e3} :catchall_eb

    .line 507
    nop

    .line 504
    :try_start_e4
    monitor-exit v10

    .line 474
    :goto_e5
    move-object/from16 v15, v25

    move-object/from16 v13, v27

    const/4 v14, 0x4

    goto :goto_77

    .line 504
    :catchall_eb
    move-exception v0

    goto :goto_f8

    .line 507
    :catch_ed
    move-exception v0

    .line 508
    monitor-exit v10
    :try_end_ef
    .catchall {:try_start_e4 .. :try_end_ef} :catchall_eb

    .line 602
    :goto_ef
    nop

    .line 604
    :try_start_f0
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_f3
    .catchall {:try_start_f0 .. :try_end_f3} :catchall_f5

    goto/16 :goto_333

    .line 605
    :catchall_f5
    move-exception v0

    goto/16 :goto_333

    .line 504
    :goto_f8
    :try_start_f8
    monitor-exit v10
    :try_end_f9
    .catchall {:try_start_f8 .. :try_end_f9} :catchall_eb

    :try_start_f9
    throw v0

    .line 513
    :cond_fa
    nop

    .line 514
    const-wide/16 v4, 0x21

    add-long v29, v8, v4

    .line 518
    const-wide/16 v4, 0x12

    add-long/2addr v8, v4

    invoke-static {v8, v9, v11}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v4

    .line 519
    if-nez v4, :cond_154

    .line 520
    if-nez v6, :cond_14a

    .line 521
    aget-object v4, v27, v22

    .line 522
    add-int/lit8 v22, v22, 0x1

    const/4 v5, 0x4

    rem-int/lit8 v22, v22, 0x4

    .line 523
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    .line 524
    const/4 v5, 0x0

    :goto_118
    mul-int/lit8 v6, v0, 0x4

    if-lt v5, v6, :cond_143

    .line 527
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    .line 528
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$1()I

    move-result v6

    if-ne v5, v6, :cond_137

    .line 529
    add-int/lit8 v5, v23, 0x1

    const/4 v6, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IF)V
    invoke-static {v4, v5, v6}, Lwq/facemask/EncoderMaskOverlay;->access$2(Ljava/nio/ByteBuffer;IF)V

    .line 530
    add-long v16, v16, v12

    invoke-static/range {v16 .. v17}, Lwq/facemask/EncoderMaskOverlay;->access$3(J)V

    move/from16 v23, v5

    .line 532
    :cond_137
    nop

    .line 534
    move v7, v10

    move-object/from16 v15, v25

    move-object/from16 v13, v27

    move-wide/from16 v4, v29

    const/4 v6, 0x1

    const/4 v14, 0x4

    goto/16 :goto_77

    .line 525
    :cond_143
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 524
    add-int/lit8 v5, v5, 0x1

    goto :goto_118

    .line 520
    :cond_14a
    move v7, v10

    move-object/from16 v15, v25

    move-object/from16 v13, v27

    move-wide/from16 v4, v29

    const/4 v14, 0x4

    goto/16 :goto_77

    .line 536
    :cond_154
    nop

    .line 538
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v31

    .line 539
    const/high16 v4, -0x1000000

    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([II)V

    .line 540
    move-object/from16 v14, v25

    const/4 v9, -0x1

    invoke-static {v14, v9}, Ljava/util/Arrays;->fill([II)V

    .line 541
    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    int-to-float v4, v4

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v5

    int-to-float v5, v5

    div-float v24, v4, v5

    .line 542
    invoke-static {}, Lwq/facemask/MaskPose;->animationTime()F

    move-result v25

    .line 543
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 544
    const/16 v28, 0x0

    aget v4, v11, v28

    mul-float v8, v4, v24

    aget v4, v11, v15

    mul-float v33, v4, v24

    const/4 v6, 0x2

    aget v4, v11, v6

    mul-float v34, v4, v24

    .line 545
    const/16 v35, 0x3

    aget v36, v11, v35

    const/16 v26, 0x4

    aget v37, v11, v26

    const/16 v38, 0x5

    aget v39, v11, v38

    .line 543
    move-object v4, v3

    move-object v5, v2

    move v6, v7

    const/16 v40, -0x1

    move/from16 v9, v33

    move/from16 v33, v10

    move/from16 v10, v34

    move-object/from16 v34, v11

    move/from16 v11, v36

    move-wide/from16 v41, v12

    const/4 v13, 0x0

    move/from16 v12, v37

    const/4 v15, 0x0

    move/from16 v13, v39

    move-object/from16 v26, v14

    const/16 v36, 0x4

    move/from16 v14, v25

    invoke-virtual/range {v4 .. v14}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 546
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 547
    aget v4, v34, v15

    mul-float v8, v4, v24

    const/4 v4, 0x1

    aget v4, v34, v4

    mul-float v9, v4, v24

    const/4 v14, 0x2

    aget v4, v34, v14

    mul-float v10, v4, v24

    .line 548
    aget v11, v34, v35

    aget v12, v34, v36

    aget v13, v34, v38

    .line 546
    move-object v4, v3

    move-object/from16 v5, v26

    move v6, v7

    const/4 v15, 0x2

    move/from16 v14, v25

    invoke-virtual/range {v4 .. v14}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 550
    aget-object v4, v27, v22

    .line 551
    add-int/lit8 v22, v22, 0x1

    rem-int/lit8 v22, v22, 0x4

    .line 552
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    .line 553
    const/4 v12, 0x0

    :goto_1dc
    if-lt v12, v0, :cond_26a

    .line 580
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    .line 581
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$1()I

    move-result v6

    if-ne v5, v6, :cond_25c

    .line 582
    add-int/lit8 v5, v23, 0x1

    const/4 v6, 0x6

    aget v6, v34, v6

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IF)V
    invoke-static {v4, v5, v6}, Lwq/facemask/EncoderMaskOverlay;->access$2(Ljava/nio/ByteBuffer;IF)V

    .line 583
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sub-long v6, v6, v31

    long-to-int v4, v6

    invoke-static {v4}, Lwq/facemask/EncoderMaskOverlay;->access$4(I)V

    .line 584
    add-long v6, v20, v41

    invoke-static {v6, v7}, Lwq/facemask/EncoderMaskOverlay;->access$5(J)V

    .line 589
    # getter for: Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$6()I

    move-result v4

    .line 590
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 591
    sub-long v10, v8, v18

    const-wide/16 v12, 0x7d0

    cmp-long v14, v10, v12

    if-lez v14, :cond_24a

    .line 592
    nop

    .line 593
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "overlay: pose "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " render="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, "ms"

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    move/from16 v23, v5

    move-wide/from16 v20, v6

    move-wide/from16 v18, v8

    move-object/from16 v15, v26

    move-object/from16 v13, v27

    move-wide/from16 v4, v29

    move/from16 v7, v33

    move-object/from16 v11, v34

    const/4 v6, 0x0

    const/4 v14, 0x4

    goto/16 :goto_77

    .line 591
    :cond_24a
    move/from16 v23, v5

    move-wide/from16 v20, v6

    move-object/from16 v15, v26

    move-object/from16 v13, v27

    move-wide/from16 v4, v29

    move/from16 v7, v33

    move-object/from16 v11, v34

    const/4 v6, 0x0

    const/4 v14, 0x4

    goto/16 :goto_77

    .line 581
    :cond_25c
    move-object/from16 v15, v26

    move-object/from16 v13, v27

    move-wide/from16 v4, v29

    move/from16 v7, v33

    move-object/from16 v11, v34

    const/4 v6, 0x0

    const/4 v14, 0x4

    goto/16 :goto_77

    .line 554
    :cond_26a
    aget v5, v2, v12

    .line 555
    aget v6, v26, v12

    .line 556
    shr-int/lit8 v7, v6, 0x10

    const/16 v8, 0xff

    and-int/2addr v7, v8

    shr-int/lit8 v9, v5, 0x10

    and-int/2addr v9, v8

    sub-int/2addr v7, v9

    .line 557
    shr-int/lit8 v10, v6, 0x8

    and-int/2addr v10, v8

    shr-int/lit8 v11, v5, 0x8

    and-int/2addr v11, v8

    sub-int/2addr v10, v11

    .line 558
    and-int/2addr v6, v8

    and-int/2addr v5, v8

    sub-int/2addr v6, v5

    .line 559
    if-gez v7, :cond_284

    neg-int v7, v7

    .line 560
    :cond_284
    if-gez v10, :cond_287

    neg-int v10, v10

    .line 561
    :cond_287
    if-gez v6, :cond_28a

    neg-int v6, v6

    .line 562
    :cond_28a
    if-le v7, v10, :cond_28d

    goto :goto_28e

    :cond_28d
    move v7, v10

    .line 563
    :goto_28e
    if-le v6, v7, :cond_291

    goto :goto_292

    :cond_291
    move v6, v7

    .line 564
    :goto_292
    rsub-int v6, v6, 0xff

    .line 565
    if-gt v6, v15, :cond_2a7

    .line 566
    const/4 v7, 0x0

    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 567
    goto :goto_2d6

    .line 569
    :cond_2a7
    const/4 v7, 0x0

    const/16 v10, 0xfa

    if-lt v6, v10, :cond_2ae

    .line 570
    const/16 v6, 0xff

    .line 572
    :cond_2ae
    mul-int/lit16 v9, v9, 0xff

    div-int/2addr v9, v6

    .line 573
    mul-int/lit16 v11, v11, 0xff

    div-int/2addr v11, v6

    .line 574
    mul-int/lit16 v5, v5, 0xff

    div-int/2addr v5, v6

    .line 575
    if-le v9, v8, :cond_2bb

    const/16 v9, 0xff

    .line 576
    :cond_2bb
    if-le v11, v8, :cond_2bf

    const/16 v11, 0xff

    .line 577
    :cond_2bf
    if-le v5, v8, :cond_2c2

    goto :goto_2c3

    :cond_2c2
    move v8, v5

    .line 578
    :goto_2c3
    int-to-byte v5, v9

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v5

    int-to-byte v9, v11

    invoke-virtual {v5, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v5

    int-to-byte v8, v8

    invoke-virtual {v5, v8}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v5

    int-to-byte v6, v6

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 553
    :goto_2d6
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_1dc

    .line 458
    :cond_2da
    move-object/from16 v27, v13

    move-object/from16 v26, v15

    const/4 v7, 0x0

    const/16 v36, 0x4

    mul-int/lit8 v5, v0, 0x4

    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    aput-object v5, v27, v4
    :try_end_2f1
    .catchall {:try_start_f9 .. :try_end_2f1} :catchall_2fa

    .line 457
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v15, v26

    move-object/from16 v13, v27

    const/4 v14, 0x4

    goto/16 :goto_5c

    .line 596
    :catchall_2fa
    move-exception v0

    move-object v2, v3

    goto :goto_2fe

    :catchall_2fd
    move-exception v0

    .line 597
    :goto_2fe
    :try_start_2fe
    iget v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$1()I

    move-result v4

    if-ne v3, v4, :cond_32e

    .line 598
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "worker "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->access$7(Ljava/lang/String;)V

    .line 599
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
    :try_end_32e
    .catchall {:try_start_2fe .. :try_end_32e} :catchall_335

    .line 602
    :cond_32e
    if-eqz v2, :cond_334

    .line 604
    :try_start_330
    invoke-virtual {v2}, Lwq/facemask/MaskEngine;->close()V
    :try_end_333
    .catchall {:try_start_330 .. :try_end_333} :catchall_f5

    .line 605
    :goto_333
    nop

    .line 609
    :cond_334
    return-void

    .line 601
    :catchall_335
    move-exception v0

    move-object v3, v0

    .line 602
    if-eqz v2, :cond_33f

    .line 604
    :try_start_339
    invoke-virtual {v2}, Lwq/facemask/MaskEngine;->close()V
    :try_end_33c
    .catchall {:try_start_339 .. :try_end_33c} :catchall_33d

    .line 605
    :goto_33c
    goto :goto_33f

    :catchall_33d
    move-exception v0

    goto :goto_33c

    .line 608
    :cond_33f
    :goto_33f
    throw v3
.end method
