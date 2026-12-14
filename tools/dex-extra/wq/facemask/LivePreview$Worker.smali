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

    .line 489
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$1;)V
    .registers 3

    .line 489
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 29

    .line 492
    move-object/from16 v1, p0

    const-string v2, "close"

    const-string v3, "facemask-preview"

    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 493
    nop

    .line 494
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$400(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$400(Lwq/facemask/LivePreview;)I

    move-result v4

    mul-int v0, v0, v4

    new-array v5, v0, [I

    .line 495
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    .line 497
    const/4 v14, 0x0

    const/4 v15, 0x0

    :try_start_21
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 498
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$500(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 502
    const-string v4, "mediapipe"

    iput-object v4, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 503
    new-instance v4, Lwq/facemask/MaskEngine;

    invoke-direct {v4, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_37
    .catchall {:try_start_21 .. :try_end_37} :catchall_223

    .line 504
    :try_start_37
    iget-object v0, v4, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_39
    .catchall {:try_start_37 .. :try_end_39} :catchall_220

    if-eqz v0, :cond_4b

    :try_start_3b
    iget-object v0, v4, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4b

    .line 505
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v5, v4, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4b
    .catchall {:try_start_3b .. :try_end_4b} :catchall_a1

    .line 507
    :cond_4b
    :try_start_4b
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # setter for: Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;
    invoke-static {v0, v4}, Lwq/facemask/LivePreview;->access$602(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)Lwq/facemask/MaskEngine;

    nop

    .line 508
    :goto_51
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$700(Lwq/facemask/LivePreview;)Z

    move-result v0
    :try_end_57
    .catchall {:try_start_4b .. :try_end_57} :catchall_220

    if-eqz v0, :cond_1fc

    .line 511
    :try_start_59
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$800(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v0

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v7, 0xc8

    invoke-virtual {v0, v7, v8, v6}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwq/facemask/LivePreview$Frame;
    :try_end_69
    .catch Ljava/lang/InterruptedException; {:try_start_59 .. :try_end_69} :catch_1f9
    .catchall {:try_start_59 .. :try_end_69} :catchall_220

    .line 514
    nop

    .line 515
    if-nez v0, :cond_71

    .line 516
    move-object v15, v4

    move-object/from16 v18, v5

    goto/16 :goto_1ec

    .line 518
    :cond_71
    :try_start_71
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$700(Lwq/facemask/LivePreview;)Z

    move-result v6

    if-nez v6, :cond_7c

    .line 519
    move-object v15, v4

    goto/16 :goto_1fd

    .line 521
    :cond_7c
    # getter for: Lwq/facemask/LivePreview;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/LivePreview;->access$900()Z

    move-result v6
    :try_end_80
    .catchall {:try_start_71 .. :try_end_80} :catchall_220

    if-nez v6, :cond_a4

    .line 524
    :try_start_82
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # setter for: Lwq/facemask/LivePreview;->busy:Z
    invoke-static {v0, v14}, Lwq/facemask/LivePreview;->access$1002(Lwq/facemask/LivePreview;Z)Z

    nop

    .line 525
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 526
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1100(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v6, Lwq/facemask/LivePreview$Show;

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v6, v7, v15}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_9b
    .catchall {:try_start_82 .. :try_end_9b} :catchall_a1

    nop

    .line 527
    move-object v15, v4

    move-object/from16 v18, v5

    goto/16 :goto_1ec

    .line 571
    :catchall_a1
    move-exception v0

    goto/16 :goto_225

    .line 529
    :cond_a4
    move-object v6, v4

    :try_start_a5
    iget-object v4, v0, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 530
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16
    :try_end_ab
    .catchall {:try_start_a5 .. :try_end_ab} :catchall_1f5

    .line 532
    :try_start_ab
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$400(Lwq/facemask/LivePreview;)I

    move-result v7

    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$400(Lwq/facemask/LivePreview;)I

    move-result v10

    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$400(Lwq/facemask/LivePreview;)I

    move-result v11
    :try_end_bd
    .catchall {:try_start_ab .. :try_end_bd} :catchall_1b2

    move-object v8, v6

    const/4 v6, 0x0

    move-object v9, v8

    const/4 v8, 0x0

    move-object/from16 v18, v9

    const/4 v9, 0x0

    move-object/from16 v15, v18

    :try_start_c6
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 536
    iget-wide v6, v0, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    sub-long/2addr v6, v12

    long-to-float v6, v6

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v6, v7

    .line 537
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$400(Lwq/facemask/LivePreview;)I

    move-result v7

    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$400(Lwq/facemask/LivePreview;)I

    move-result v8

    invoke-virtual {v15, v5, v7, v8, v6}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    move-result-object v6

    .line 538
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$400(Lwq/facemask/LivePreview;)I

    move-result v7

    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$400(Lwq/facemask/LivePreview;)I

    move-result v10

    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$400(Lwq/facemask/LivePreview;)I

    move-result v11

    move-object v8, v6

    const/4 v6, 0x0

    move-object v9, v8

    const/4 v8, 0x0

    move-object/from16 v18, v9

    const/4 v9, 0x0

    move-object/from16 v14, v18

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 539
    invoke-static {}, Lwq/facemask/LandmarkTrace;->enabled()Z

    move-result v6

    if-eqz v6, :cond_109

    .line 540
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V
    invoke-static {v6, v4}, Lwq/facemask/LivePreview;->access$1200(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 542
    :cond_109
    if-eqz v14, :cond_131

    .line 543
    iget v6, v14, Lwq/facemask/FaceTracker$Pose;->cx:F

    iget v7, v14, Lwq/facemask/FaceTracker$Pose;->cy:F

    iget v8, v14, Lwq/facemask/FaceTracker$Pose;->hw:F

    iget v9, v14, Lwq/facemask/FaceTracker$Pose;->roll:F

    iget v10, v14, Lwq/facemask/FaceTracker$Pose;->yaw:F

    iget v11, v14, Lwq/facemask/FaceTracker$Pose;->pitch:F

    iget v14, v14, Lwq/facemask/FaceTracker$Pose;->fade:F
    :try_end_119
    .catchall {:try_start_c6 .. :try_end_119} :catchall_1ae

    move-object/from16 v18, v5

    move/from16 v19, v6

    :try_start_11d
    iget-wide v5, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    move-wide/from16 v26, v5

    move/from16 v20, v7

    move/from16 v21, v8

    move/from16 v22, v9

    move/from16 v23, v10

    move/from16 v24, v11

    move/from16 v25, v14

    invoke-static/range {v19 .. v27}, Lwq/facemask/MaskPose;->publish(FFFFFFFJ)V

    goto :goto_136

    .line 547
    :cond_131
    move-object/from16 v18, v5

    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 552
    :goto_136
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v6, 0x0

    # setter for: Lwq/facemask/LivePreview;->busy:Z
    invoke-static {v5, v6}, Lwq/facemask/LivePreview;->access$1002(Lwq/facemask/LivePreview;Z)Z

    nop

    .line 553
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$1100(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v5

    new-instance v6, Lwq/facemask/LivePreview$Show;

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v6, v7, v4}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    nop

    .line 554
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # operator++ for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$1308(Lwq/facemask/LivePreview;)J

    nop

    .line 555
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 556
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$1400(Lwq/facemask/LivePreview;)J

    move-result-wide v6

    sub-long v6, v4, v6

    const-wide/16 v8, 0x7d0

    cmp-long v10, v6, v8

    if-ltz v10, :cond_1ab

    .line 557
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # setter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v6, v4, v5}, Lwq/facemask/LivePreview;->access$1402(Lwq/facemask/LivePreview;J)J

    nop

    .line 558
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "preview: poses="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$1300(Lwq/facemask/LivePreview;)J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " process="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sub-long v7, v4, v16

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "ms age="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v7, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    sub-long/2addr v4, v7

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "ms"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 561
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    nop

    .line 562
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_1ab
    .catchall {:try_start_11d .. :try_end_1ab} :catchall_1ac

    .line 569
    :cond_1ab
    goto :goto_1eb

    .line 564
    :catchall_1ac
    move-exception v0

    goto :goto_1b6

    :catchall_1ae
    move-exception v0

    move-object/from16 v18, v5

    goto :goto_1b6

    :catchall_1b2
    move-exception v0

    move-object/from16 v18, v5

    move-object v15, v6

    .line 565
    :goto_1b6
    :try_start_1b6
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v6, 0x0

    # setter for: Lwq/facemask/LivePreview;->busy:Z
    invoke-static {v4, v6}, Lwq/facemask/LivePreview;->access$1002(Lwq/facemask/LivePreview;Z)Z

    nop

    .line 566
    const-string v4, "process"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    nop

    .line 567
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "preview: process "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 568
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1100(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v4, Lwq/facemask/LivePreview$Show;

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v6, 0x0

    invoke-direct {v4, v5, v6}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1ea
    .catchall {:try_start_1b6 .. :try_end_1ea} :catchall_1f3

    nop

    .line 570
    :goto_1eb
    nop

    .line 508
    :goto_1ec
    move-object v4, v15

    move-object/from16 v5, v18

    const/4 v14, 0x0

    const/4 v15, 0x0

    goto/16 :goto_51

    .line 571
    :catchall_1f3
    move-exception v0

    goto :goto_1f7

    :catchall_1f5
    move-exception v0

    move-object v15, v6

    :goto_1f7
    move-object v4, v15

    goto :goto_225

    .line 512
    :catch_1f9
    move-exception v0

    move-object v15, v4

    .line 513
    goto :goto_1fd

    .line 508
    :cond_1fc
    move-object v15, v4

    .line 577
    :goto_1fd
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v6, 0x0

    # setter for: Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$602(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)Lwq/facemask/MaskEngine;

    nop

    .line 578
    nop

    .line 580
    :try_start_205
    invoke-virtual {v15}, Lwq/facemask/MaskEngine;->close()V
    :try_end_208
    .catchall {:try_start_205 .. :try_end_208} :catchall_209

    .line 583
    goto :goto_20e

    .line 581
    :catchall_209
    move-exception v0

    .line 582
    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    nop

    .line 585
    :goto_20e
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1600(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 586
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$1100(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto :goto_277

    .line 571
    :catchall_220
    move-exception v0

    move-object v15, v4

    goto :goto_225

    :catchall_223
    move-exception v0

    const/4 v4, 0x0

    .line 572
    :goto_225
    :try_start_225
    const-string v5, "init"

    invoke-static {v3, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    nop

    .line 573
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v6, 0x0

    # setter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$702(Lwq/facemask/LivePreview;Z)Z

    nop

    .line 574
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1100(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v5, Lwq/facemask/LivePreview$Show;

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v7, 0x0

    invoke-direct {v5, v6, v7}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    nop

    .line 575
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1100(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$1500(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_253
    .catchall {:try_start_225 .. :try_end_253} :catchall_27d

    nop

    .line 577
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v6, 0x0

    # setter for: Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$602(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)Lwq/facemask/MaskEngine;

    nop

    .line 578
    if-eqz v4, :cond_266

    .line 580
    :try_start_25d
    invoke-virtual {v4}, Lwq/facemask/MaskEngine;->close()V
    :try_end_260
    .catchall {:try_start_25d .. :try_end_260} :catchall_261

    .line 583
    goto :goto_266

    .line 581
    :catchall_261
    move-exception v0

    .line 582
    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    nop

    .line 585
    :cond_266
    :goto_266
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1600(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 586
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$1100(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_277
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    nop

    .line 596
    nop

    .line 597
    return-void

    .line 577
    :catchall_27d
    move-exception v0

    move-object v5, v0

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v6, 0x0

    # setter for: Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$602(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)Lwq/facemask/MaskEngine;

    nop

    .line 578
    if-eqz v4, :cond_291

    .line 580
    :try_start_288
    invoke-virtual {v4}, Lwq/facemask/MaskEngine;->close()V
    :try_end_28b
    .catchall {:try_start_288 .. :try_end_28b} :catchall_28c

    .line 583
    goto :goto_291

    .line 581
    :catchall_28c
    move-exception v0

    .line 582
    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    nop

    .line 585
    :cond_291
    :goto_291
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1600(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 586
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$1100(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    nop

    .line 596
    throw v5
.end method
