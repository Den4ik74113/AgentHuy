.class final Lwq/facemask/LivePreview$Worker;
.super Ljava/lang/Object;
.source "LivePreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/LivePreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Worker"
.end annotation


# instance fields
.field final synthetic this$0:Lwq/facemask/LivePreview;


# direct methods
.method private constructor <init>(Lwq/facemask/LivePreview;)V
    .registers 2

    .line 446
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 446
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method

.method static synthetic access$1(Lwq/facemask/LivePreview$Worker;)Lwq/facemask/LivePreview;
    .registers 1

    .line 446
    iget-object p0, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 34

    .line 449
    move-object/from16 v1, p0

    const-string v2, "ms"

    const-string v3, "close"

    const-string v4, "facemask-preview"

    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 450
    nop

    .line 451
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)I

    move-result v5

    mul-int v0, v0, v5

    new-array v13, v0, [I

    .line 452
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 454
    const/4 v12, 0x0

    const/4 v11, 0x0

    :try_start_23
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 455
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 459
    const-string v5, "mediapipe"

    iput-object v5, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 460
    new-instance v10, Lwq/facemask/MaskEngine;

    invoke-direct {v10, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_39
    .catchall {:try_start_23 .. :try_end_39} :catchall_268

    .line 461
    :try_start_39
    iget-object v0, v10, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_3b
    .catchall {:try_start_39 .. :try_end_3b} :catchall_261

    if-eqz v0, :cond_53

    :try_start_3d
    iget-object v0, v10, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_46

    goto :goto_53

    .line 462
    :cond_46
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v2, v10, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4e
    .catchall {:try_start_3d .. :try_end_4e} :catchall_4e

    .line 528
    :catchall_4e
    move-exception v0

    move-object v6, v11

    move-object v11, v10

    goto/16 :goto_26a

    .line 464
    :cond_53
    :goto_53
    :try_start_53
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v10}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 465
    nop

    :goto_59
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0
    :try_end_5f
    .catchall {:try_start_53 .. :try_end_5f} :catchall_261

    if-nez v0, :cond_68

    .line 528
    move-object/from16 v18, v3

    move-object/from16 v19, v10

    move-object v6, v11

    goto/16 :goto_23b

    .line 468
    :cond_68
    :try_start_68
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v0

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0xc8

    invoke-virtual {v0, v6, v7, v5}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwq/facemask/LivePreview$Frame;
    :try_end_78
    .catch Ljava/lang/InterruptedException; {:try_start_68 .. :try_end_78} :catch_234
    .catchall {:try_start_68 .. :try_end_78} :catchall_230

    .line 469
    nop

    .line 472
    if-nez v0, :cond_7c

    .line 473
    goto :goto_59

    .line 475
    :cond_7c
    :try_start_7c
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v5

    if-nez v5, :cond_8b

    .line 476
    move-object/from16 v18, v3

    move-object/from16 v19, v10

    move-object v6, v11

    goto/16 :goto_23b

    .line 478
    :cond_8b
    # getter for: Lwq/facemask/LivePreview;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/LivePreview;->access$8()Z

    move-result v5
    :try_end_8f
    .catchall {:try_start_7c .. :try_end_8f} :catchall_230

    if-nez v5, :cond_aa

    .line 481
    :try_start_91
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v12}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;Z)V

    .line 482
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 483
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v5, Lwq/facemask/LivePreview$Show;

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v5, v6, v11}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_a9
    .catchall {:try_start_91 .. :try_end_a9} :catchall_4e

    .line 484
    goto :goto_59

    .line 486
    :cond_aa
    :try_start_aa
    iget-object v9, v0, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 487
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16
    :try_end_b0
    .catchall {:try_start_aa .. :try_end_b0} :catchall_230

    .line 489
    :try_start_b0
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)I

    move-result v8

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)I

    move-result v18

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)I

    move-result v19
    :try_end_c2
    .catchall {:try_start_b0 .. :try_end_c2} :catchall_1ea

    const/4 v7, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object v5, v9

    move-object v6, v13

    move-object/from16 v22, v9

    move/from16 v9, v20

    move-object/from16 v23, v10

    move/from16 v10, v21

    move/from16 v11, v18

    move-object/from16 v18, v3

    const/4 v3, 0x0

    move/from16 v12, v19

    :try_start_d8
    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 493
    iget-wide v5, v0, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    sub-long/2addr v5, v14

    long-to-float v5, v5

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    .line 494
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)I

    move-result v6

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)I

    move-result v7
    :try_end_ee
    .catchall {:try_start_d8 .. :try_end_ee} :catchall_1e4

    move-object/from16 v12, v23

    :try_start_f0
    invoke-virtual {v12, v13, v6, v7, v5}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    move-result-object v11

    .line 495
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)I

    move-result v8

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)I

    move-result v19

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)I

    move-result v20
    :try_end_106
    .catchall {:try_start_f0 .. :try_end_106} :catchall_1e0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v5, v22

    move-object v6, v13

    move-object v3, v11

    move/from16 v11, v19

    move-object/from16 v19, v12

    move/from16 v12, v20

    :try_start_113
    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 496
    invoke-static {}, Lwq/facemask/LandmarkTrace;->enabled()Z

    move-result v5

    if-eqz v5, :cond_124

    .line 497
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    move-object/from16 v6, v22

    # invokes: Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V
    invoke-static {v5, v6}, Lwq/facemask/LivePreview;->access$10(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    goto :goto_126

    .line 496
    :cond_124
    move-object/from16 v6, v22

    .line 499
    :goto_126
    if-eqz v3, :cond_14e

    .line 500
    iget v5, v3, Lwq/facemask/FaceTracker$Pose;->cx:F

    iget v7, v3, Lwq/facemask/FaceTracker$Pose;->cy:F

    iget v8, v3, Lwq/facemask/FaceTracker$Pose;->hw:F

    .line 501
    iget v9, v3, Lwq/facemask/FaceTracker$Pose;->roll:F

    iget v10, v3, Lwq/facemask/FaceTracker$Pose;->yaw:F

    iget v11, v3, Lwq/facemask/FaceTracker$Pose;->pitch:F

    .line 502
    iget v3, v3, Lwq/facemask/FaceTracker$Pose;->fade:F
    :try_end_136
    .catchall {:try_start_113 .. :try_end_136} :catchall_1de

    move-object/from16 v20, v13

    :try_start_138
    iget-wide v12, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    .line 500
    move/from16 v24, v5

    move/from16 v25, v7

    move/from16 v26, v8

    move/from16 v27, v9

    move/from16 v28, v10

    move/from16 v29, v11

    move/from16 v30, v3

    move-wide/from16 v31, v12

    invoke-static/range {v24 .. v32}, Lwq/facemask/MaskPose;->publish(FFFFFFFJ)V

    .line 503
    goto :goto_153

    .line 504
    :cond_14e
    move-object/from16 v20, v13

    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 509
    :goto_153
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;Z)V

    .line 510
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v5, Lwq/facemask/LivePreview$Show;

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v5, v7, v6}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 511
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)J

    move-result-wide v5

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    invoke-static {v3, v5, v6}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;J)V

    .line 512
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 513
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)J

    move-result-wide v7

    sub-long v7, v5, v7

    const-wide/16 v9, 0x7d0

    cmp-long v3, v7, v9

    if-ltz v3, :cond_1d2

    .line 514
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v5, v6}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;J)V

    .line 515
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "preview: poses="

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)J

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 516
    const-string v7, " process="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sub-long v7, v5, v16

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 517
    const-string v7, " age="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v7, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    sub-long/2addr v5, v7

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 515
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 518
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_1c8
    .catchall {:try_start_138 .. :try_end_1c8} :catchall_1dc

    .line 521
    move-object/from16 v3, v18

    move-object/from16 v10, v19

    move-object/from16 v13, v20

    const/4 v11, 0x0

    const/4 v12, 0x0

    goto/16 :goto_59

    .line 513
    :cond_1d2
    move-object/from16 v3, v18

    move-object/from16 v10, v19

    move-object/from16 v13, v20

    const/4 v11, 0x0

    const/4 v12, 0x0

    goto/16 :goto_59

    .line 521
    :catchall_1dc
    move-exception v0

    goto :goto_1f1

    :catchall_1de
    move-exception v0

    goto :goto_1ef

    :catchall_1e0
    move-exception v0

    move-object/from16 v19, v12

    goto :goto_1ef

    :catchall_1e4
    move-exception v0

    move-object/from16 v20, v13

    move-object/from16 v19, v23

    goto :goto_1f1

    :catchall_1ea
    move-exception v0

    move-object/from16 v18, v3

    move-object/from16 v19, v10

    :goto_1ef
    move-object/from16 v20, v13

    .line 522
    :goto_1f1
    :try_start_1f1
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;Z)V

    .line 523
    const-string v3, "process"

    invoke-static {v4, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 524
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "preview: process "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 525
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v3, Lwq/facemask/LivePreview$Show;

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;
    :try_end_218
    .catchall {:try_start_1f1 .. :try_end_218} :catchall_22b

    const/4 v6, 0x0

    :try_start_219
    invoke-direct {v3, v5, v6}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_21f
    .catchall {:try_start_219 .. :try_end_21f} :catchall_229

    move-object v11, v6

    move-object/from16 v3, v18

    move-object/from16 v10, v19

    move-object/from16 v13, v20

    const/4 v12, 0x0

    goto/16 :goto_59

    .line 528
    :catchall_229
    move-exception v0

    goto :goto_22d

    :catchall_22b
    move-exception v0

    const/4 v6, 0x0

    :goto_22d
    move-object/from16 v3, v18

    goto :goto_265

    :catchall_230
    move-exception v0

    move-object/from16 v18, v3

    goto :goto_262

    .line 469
    :catch_234
    move-exception v0

    move-object/from16 v18, v3

    move-object/from16 v19, v10

    move-object v6, v11

    .line 470
    nop

    .line 539
    :goto_23b
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 540
    nop

    .line 542
    :try_start_241
    invoke-virtual/range {v19 .. v19}, Lwq/facemask/MaskEngine;->close()V
    :try_end_244
    .catchall {:try_start_241 .. :try_end_244} :catchall_245

    .line 543
    goto :goto_24c

    :catchall_245
    move-exception v0

    move-object v2, v0

    .line 544
    move-object/from16 v3, v18

    invoke-static {v4, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 547
    :goto_24c
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 548
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_25d
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2b5

    .line 528
    :catchall_261
    move-exception v0

    :goto_262
    move-object/from16 v19, v10

    move-object v6, v11

    :goto_265
    move-object/from16 v11, v19

    goto :goto_26a

    :catchall_268
    move-exception v0

    move-object v6, v11

    .line 529
    :goto_26a
    :try_start_26a
    const-string v2, "init"

    invoke-static {v4, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 530
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;Z)V

    .line 531
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lwq/facemask/LivePreview$Show;

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v2, v5, v6}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 532
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lwq/facemask/LivePreview$Worker$2;

    invoke-direct {v2, v1}, Lwq/facemask/LivePreview$Worker$2;-><init>(Lwq/facemask/LivePreview$Worker;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_293
    .catchall {:try_start_26a .. :try_end_293} :catchall_2b6

    .line 539
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 540
    if-eqz v11, :cond_2a3

    .line 542
    :try_start_29a
    invoke-virtual {v11}, Lwq/facemask/MaskEngine;->close()V
    :try_end_29d
    .catchall {:try_start_29a .. :try_end_29d} :catchall_29e

    .line 543
    goto :goto_2a3

    :catchall_29e
    move-exception v0

    move-object v2, v0

    .line 544
    invoke-static {v4, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 547
    :cond_2a3
    :goto_2a3
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 548
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto :goto_25d

    .line 559
    :goto_2b5
    return-void

    .line 538
    :catchall_2b6
    move-exception v0

    move-object v2, v0

    .line 539
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 540
    if-eqz v11, :cond_2c8

    .line 542
    :try_start_2bf
    invoke-virtual {v11}, Lwq/facemask/MaskEngine;->close()V
    :try_end_2c2
    .catchall {:try_start_2bf .. :try_end_2c2} :catchall_2c3

    .line 543
    goto :goto_2c8

    :catchall_2c3
    move-exception v0

    move-object v5, v0

    .line 544
    invoke-static {v4, v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 547
    :cond_2c8
    :goto_2c8
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 548
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v4, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 558
    throw v2
.end method
