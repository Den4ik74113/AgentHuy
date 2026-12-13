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

    .line 311
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 311
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method

.method static synthetic access$1(Lwq/facemask/LivePreview$Worker;)Lwq/facemask/LivePreview;
    .registers 1

    .line 311
    iget-object p0, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 34

    .line 314
    move-object/from16 v1, p0

    const-string v2, "ms"

    const-string v3, "close"

    const-string v4, "facemask-preview"

    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 315
    nop

    .line 316
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;)I

    move-result v5

    mul-int v0, v0, v5

    new-array v13, v0, [I

    .line 317
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 319
    const/4 v12, 0x0

    const/4 v11, 0x0

    :try_start_23
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 320
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 321
    const-string v5, "mediapipe_hybrid_live"

    iput-object v5, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 322
    new-instance v10, Lwq/facemask/MaskEngine;

    invoke-direct {v10, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_39
    .catchall {:try_start_23 .. :try_end_39} :catchall_22b

    .line 323
    :try_start_39
    iget-object v0, v10, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_3b
    .catchall {:try_start_39 .. :try_end_3b} :catchall_224

    if-eqz v0, :cond_53

    :try_start_3d
    iget-object v0, v10, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_46

    goto :goto_53

    .line 324
    :cond_46
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v2, v10, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4e
    .catchall {:try_start_3d .. :try_end_4e} :catchall_4e

    .line 379
    :catchall_4e
    move-exception v0

    move-object v6, v11

    move-object v11, v10

    goto/16 :goto_22d

    .line 326
    :cond_53
    :goto_53
    :try_start_53
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v10}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 327
    nop

    :goto_59
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Z

    move-result v0
    :try_end_5f
    .catchall {:try_start_53 .. :try_end_5f} :catchall_224

    if-nez v0, :cond_68

    .line 379
    move-object/from16 v18, v3

    move-object/from16 v19, v10

    move-object v6, v11

    goto/16 :goto_1fe

    .line 330
    :cond_68
    :try_start_68
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v0

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0xc8

    invoke-virtual {v0, v6, v7, v5}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwq/facemask/LivePreview$Frame;
    :try_end_78
    .catch Ljava/lang/InterruptedException; {:try_start_68 .. :try_end_78} :catch_1f7
    .catchall {:try_start_68 .. :try_end_78} :catchall_1f3

    .line 331
    nop

    .line 334
    if-nez v0, :cond_7c

    .line 335
    goto :goto_59

    .line 337
    :cond_7c
    :try_start_7c
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Z

    move-result v5

    if-nez v5, :cond_8b

    .line 338
    move-object/from16 v18, v3

    move-object/from16 v19, v10

    move-object v6, v11

    goto/16 :goto_1fe

    .line 340
    :cond_8b
    iget-object v9, v0, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 341
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16
    :try_end_91
    .catchall {:try_start_7c .. :try_end_91} :catchall_1f3

    .line 343
    :try_start_91
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;)I

    move-result v8

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;)I

    move-result v18

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;)I

    move-result v19
    :try_end_a3
    .catchall {:try_start_91 .. :try_end_a3} :catchall_1b1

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

    :try_start_b9
    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 347
    iget-wide v5, v0, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    sub-long/2addr v5, v14

    long-to-float v5, v5

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    .line 348
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;)I

    move-result v6

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;)I

    move-result v7
    :try_end_cf
    .catchall {:try_start_b9 .. :try_end_cf} :catchall_1ad

    move-object/from16 v12, v23

    :try_start_d1
    invoke-virtual {v12, v13, v6, v7, v5}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    move-result-object v11

    .line 349
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;)I

    move-result v8

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;)I

    move-result v19

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;)I

    move-result v20
    :try_end_e7
    .catchall {:try_start_d1 .. :try_end_e7} :catchall_1a9

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v5, v22

    move-object v6, v13

    move-object v3, v11

    move/from16 v11, v19

    move-object/from16 v19, v12

    move/from16 v12, v20

    :try_start_f4
    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 350
    if-eqz v3, :cond_11d

    .line 351
    iget v5, v3, Lwq/facemask/FaceTracker$Pose;->cx:F

    iget v6, v3, Lwq/facemask/FaceTracker$Pose;->cy:F

    iget v7, v3, Lwq/facemask/FaceTracker$Pose;->hw:F

    .line 352
    iget v8, v3, Lwq/facemask/FaceTracker$Pose;->roll:F

    iget v9, v3, Lwq/facemask/FaceTracker$Pose;->yaw:F

    iget v10, v3, Lwq/facemask/FaceTracker$Pose;->pitch:F

    .line 353
    iget v3, v3, Lwq/facemask/FaceTracker$Pose;->fade:F

    iget-wide v11, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    .line 351
    move/from16 v24, v5

    move/from16 v25, v6

    move/from16 v26, v7

    move/from16 v27, v8

    move/from16 v28, v9

    move/from16 v29, v10

    move/from16 v30, v3

    move-wide/from16 v31, v11

    invoke-static/range {v24 .. v32}, Lwq/facemask/MaskPose;->publish(FFFFFFFJ)V

    .line 354
    goto :goto_120

    .line 355
    :cond_11d
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 360
    :goto_120
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;Z)V

    .line 361
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v5, Lwq/facemask/LivePreview$Show;

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    move-object/from16 v7, v22

    invoke-direct {v5, v6, v7}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 362
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)J

    move-result-wide v5

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    invoke-static {v3, v5, v6}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;J)V

    .line 363
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 364
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$10(Lwq/facemask/LivePreview;)J

    move-result-wide v7

    sub-long v7, v5, v7

    const-wide/16 v9, 0x7d0

    cmp-long v3, v7, v9

    if-ltz v3, :cond_19f

    .line 365
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v5, v6}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;J)V

    .line 366
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "preview: poses="

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)J

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 367
    const-string v7, " process="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sub-long v7, v5, v16

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 368
    const-string v7, " age="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v7, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    sub-long/2addr v5, v7

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 366
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 369
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_197
    .catchall {:try_start_f4 .. :try_end_197} :catchall_1a7

    .line 372
    move-object/from16 v3, v18

    move-object/from16 v10, v19

    const/4 v11, 0x0

    const/4 v12, 0x0

    goto/16 :goto_59

    .line 364
    :cond_19f
    move-object/from16 v3, v18

    move-object/from16 v10, v19

    const/4 v11, 0x0

    const/4 v12, 0x0

    goto/16 :goto_59

    .line 372
    :catchall_1a7
    move-exception v0

    goto :goto_1b6

    :catchall_1a9
    move-exception v0

    move-object/from16 v19, v12

    goto :goto_1b6

    :catchall_1ad
    move-exception v0

    move-object/from16 v19, v23

    goto :goto_1b6

    :catchall_1b1
    move-exception v0

    move-object/from16 v18, v3

    move-object/from16 v19, v10

    .line 373
    :goto_1b6
    :try_start_1b6
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;Z)V

    .line 374
    const-string v3, "process"

    invoke-static {v4, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 375
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "preview: process "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 376
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v3, Lwq/facemask/LivePreview$Show;

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;
    :try_end_1dd
    .catchall {:try_start_1b6 .. :try_end_1dd} :catchall_1ee

    const/4 v6, 0x0

    :try_start_1de
    invoke-direct {v3, v5, v6}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1e4
    .catchall {:try_start_1de .. :try_end_1e4} :catchall_1ec

    move-object v11, v6

    move-object/from16 v3, v18

    move-object/from16 v10, v19

    const/4 v12, 0x0

    goto/16 :goto_59

    .line 379
    :catchall_1ec
    move-exception v0

    goto :goto_1f0

    :catchall_1ee
    move-exception v0

    const/4 v6, 0x0

    :goto_1f0
    move-object/from16 v3, v18

    goto :goto_228

    :catchall_1f3
    move-exception v0

    move-object/from16 v18, v3

    goto :goto_225

    .line 331
    :catch_1f7
    move-exception v0

    move-object/from16 v18, v3

    move-object/from16 v19, v10

    move-object v6, v11

    .line 332
    nop

    .line 390
    :goto_1fe
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 391
    nop

    .line 393
    :try_start_204
    invoke-virtual/range {v19 .. v19}, Lwq/facemask/MaskEngine;->close()V
    :try_end_207
    .catchall {:try_start_204 .. :try_end_207} :catchall_208

    .line 394
    goto :goto_20f

    :catchall_208
    move-exception v0

    move-object v2, v0

    .line 395
    move-object/from16 v3, v18

    invoke-static {v4, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 398
    :goto_20f
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 399
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_220
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_278

    .line 379
    :catchall_224
    move-exception v0

    :goto_225
    move-object/from16 v19, v10

    move-object v6, v11

    :goto_228
    move-object/from16 v11, v19

    goto :goto_22d

    :catchall_22b
    move-exception v0

    move-object v6, v11

    .line 380
    :goto_22d
    :try_start_22d
    const-string v2, "init"

    invoke-static {v4, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 381
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;Z)V

    .line 382
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lwq/facemask/LivePreview$Show;

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v2, v5, v6}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 383
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lwq/facemask/LivePreview$Worker$2;

    invoke-direct {v2, v1}, Lwq/facemask/LivePreview$Worker$2;-><init>(Lwq/facemask/LivePreview$Worker;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_256
    .catchall {:try_start_22d .. :try_end_256} :catchall_279

    .line 390
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 391
    if-eqz v11, :cond_266

    .line 393
    :try_start_25d
    invoke-virtual {v11}, Lwq/facemask/MaskEngine;->close()V
    :try_end_260
    .catchall {:try_start_25d .. :try_end_260} :catchall_261

    .line 394
    goto :goto_266

    :catchall_261
    move-exception v0

    move-object v2, v0

    .line 395
    invoke-static {v4, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 398
    :cond_266
    :goto_266
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 399
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto :goto_220

    .line 410
    :goto_278
    return-void

    .line 389
    :catchall_279
    move-exception v0

    move-object v2, v0

    .line 390
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 391
    if-eqz v11, :cond_28b

    .line 393
    :try_start_282
    invoke-virtual {v11}, Lwq/facemask/MaskEngine;->close()V
    :try_end_285
    .catchall {:try_start_282 .. :try_end_285} :catchall_286

    .line 394
    goto :goto_28b

    :catchall_286
    move-exception v0

    move-object v5, v0

    .line 395
    invoke-static {v4, v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 398
    :cond_28b
    :goto_28b
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 399
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v4, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 409
    throw v2
.end method
