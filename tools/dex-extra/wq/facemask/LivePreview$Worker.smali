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

    .line 553
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 553
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 45

    .line 556
    move-object/from16 v1, p0

    const-string v2, "ms"

    const-string v3, "mediapipe"

    const-string v4, "close"

    const-string v5, "facemask-preview"

    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 557
    nop

    .line 558
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v6

    mul-int v0, v0, v6

    new-array v14, v0, [I

    .line 559
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v15

    .line 560
    nop

    .line 561
    nop

    .line 562
    nop

    .line 563
    nop

    .line 564
    nop

    .line 566
    :try_start_28
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 567
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 571
    iput-object v3, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 572
    new-instance v6, Lwq/facemask/MaskEngine;

    invoke-direct {v6, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_3c
    .catchall {:try_start_28 .. :try_end_3c} :catchall_44e

    .line 573
    :try_start_3c
    iget-object v0, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_3e
    .catchall {:try_start_3c .. :try_end_3e} :catchall_448

    if-eqz v0, :cond_58

    :try_start_40
    iget-object v0, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_49

    goto :goto_58

    .line 574
    :cond_49
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v2, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_51
    .catchall {:try_start_40 .. :try_end_51} :catchall_51

    .line 713
    :catchall_51
    move-exception v0

    move-object v3, v4

    move-object v12, v6

    const/4 v7, 0x0

    const/4 v9, 0x0

    goto/16 :goto_453

    .line 576
    :cond_58
    :goto_58
    :try_start_58
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 577
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)I

    move-result v0
    :try_end_63
    .catchall {:try_start_58 .. :try_end_63} :catchall_448

    .line 578
    const-wide/16 v7, 0x0

    move-wide/from16 v17, v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_69
    :try_start_69
    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v11
    :try_end_6f
    .catchall {:try_start_69 .. :try_end_6f} :catchall_443

    if-nez v11, :cond_76

    .line 713
    move-object/from16 v30, v4

    const/4 v7, 0x0

    goto/16 :goto_416

    .line 581
    :cond_76
    :try_start_76
    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v11

    sget-object v12, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-object/from16 v21, v14

    const-wide/16 v13, 0xc8

    invoke-virtual {v11, v13, v14, v12}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v11

    move-object v14, v11

    check-cast v14, Lwq/facemask/LivePreview$Frame;
    :try_end_89
    .catch Ljava/lang/InterruptedException; {:try_start_76 .. :try_end_89} :catch_411
    .catchall {:try_start_76 .. :try_end_89} :catchall_40d

    .line 582
    nop

    .line 585
    if-nez v14, :cond_8f

    .line 586
    move-object/from16 v14, v21

    goto :goto_69

    .line 588
    :cond_8f
    :try_start_8f
    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v11

    if-nez v11, :cond_9c

    .line 589
    move-object/from16 v30, v4

    const/4 v7, 0x0

    goto/16 :goto_416

    .line 594
    :cond_9c
    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)I

    move-result v11
    :try_end_a2
    .catchall {:try_start_8f .. :try_end_a2} :catchall_40d

    if-eq v11, v0, :cond_10e

    .line 595
    :try_start_a4
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)I

    move-result v11
    :try_end_aa
    .catchall {:try_start_a4 .. :try_end_aa} :catchall_108

    .line 596
    nop

    .line 598
    :try_start_ab
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 599
    iput-object v3, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 600
    new-instance v12, Lwq/facemask/MaskEngine;

    invoke-direct {v12, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V

    .line 601
    iget-object v0, v12, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v0, :cond_d1

    iget-object v0, v12, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c9

    goto :goto_d1

    .line 602
    :cond_c9
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v12, v12, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v12}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d1
    .catchall {:try_start_ab .. :try_end_d1} :catchall_ec

    .line 604
    :cond_d1
    :goto_d1
    nop

    .line 605
    nop

    .line 606
    :try_start_d3
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v12}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V
    :try_end_d8
    .catchall {:try_start_d3 .. :try_end_d8} :catchall_e9

    .line 607
    if-eqz v6, :cond_e0

    .line 609
    :try_start_da
    invoke-virtual {v6}, Lwq/facemask/MaskEngine;->close()V
    :try_end_dd
    .catchall {:try_start_da .. :try_end_dd} :catchall_de

    .line 610
    :goto_dd
    goto :goto_e0

    :catchall_de
    move-exception v0

    goto :goto_dd

    .line 613
    :cond_e0
    :goto_e0
    :try_start_e0
    const-string v0, "preview: mask config applied"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_e5
    .catchall {:try_start_e0 .. :try_end_e5} :catchall_e9

    .line 614
    move/from16 v22, v11

    move-object v13, v12

    goto :goto_111

    :catchall_e9
    move-exception v0

    move-object v6, v12

    goto :goto_ed

    :catchall_ec
    move-exception v0

    .line 615
    :goto_ed
    :try_start_ed
    const-string v12, "config"

    invoke-static {v5, v12, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 616
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "preview: config failed "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_104
    .catchall {:try_start_ed .. :try_end_104} :catchall_108

    move-object v13, v6

    move/from16 v22, v11

    goto :goto_111

    .line 713
    :catchall_108
    move-exception v0

    move-object v3, v4

    move-object v12, v6

    :goto_10b
    const/4 v7, 0x0

    goto/16 :goto_453

    .line 594
    :cond_10e
    move/from16 v22, v0

    move-object v13, v6

    .line 619
    :goto_111
    :try_start_111
    # getter for: Lwq/facemask/LivePreview;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/LivePreview;->access$10()Z

    move-result v0
    :try_end_115
    .catchall {:try_start_111 .. :try_end_115} :catchall_405

    if-nez v0, :cond_14a

    .line 622
    :try_start_117
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v12, 0x0

    invoke-static {v0, v12}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;Z)V

    .line 623
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 624
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 625
    const-string v0, ""

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setHudText(Ljava/lang/String;)V

    .line 626
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v6, Lwq/facemask/LivePreview$Show;

    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;
    :try_end_132
    .catchall {:try_start_117 .. :try_end_132} :catchall_146

    const/4 v14, 0x0

    :try_start_133
    invoke-direct {v6, v11, v14}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_139
    .catchall {:try_start_133 .. :try_end_139} :catchall_140

    .line 627
    move-object v6, v13

    move-object/from16 v14, v21

    move/from16 v0, v22

    goto/16 :goto_69

    .line 713
    :catchall_140
    move-exception v0

    move-object v3, v4

    move-object v12, v13

    move-object v7, v14

    goto/16 :goto_453

    :catchall_146
    move-exception v0

    move-object v3, v4

    move-object v12, v13

    goto :goto_10b

    .line 629
    :cond_14a
    const/4 v12, 0x0

    const/16 v19, 0x0

    :try_start_14d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v23

    .line 630
    invoke-static {}, Lwq/facemask/TrackSignals;->gesturesEnabled()Z

    move-result v0
    :try_end_155
    .catchall {:try_start_14d .. :try_end_155} :catchall_3ff

    if-nez v0, :cond_16f

    .line 631
    if-eqz v9, :cond_160

    .line 632
    :try_start_159
    invoke-virtual {v9}, Lwq/facemask/GestureTracker;->close()V

    .line 633
    nop

    .line 634
    move-object/from16 v9, v19

    move-object v10, v9

    .line 636
    :cond_160
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 637
    move-wide/from16 v25, v7

    move-object v11, v9

    goto/16 :goto_1d8

    .line 713
    :catchall_168
    move-exception v0

    move-object v3, v4

    move-object v12, v13

    move-object/from16 v7, v19

    goto/16 :goto_453

    .line 637
    :cond_16f
    if-nez v9, :cond_1d5

    cmp-long v0, v23, v7

    if-ltz v0, :cond_1d5

    .line 638
    invoke-static {}, Lwq/facemask/TrackSignals;->gestureModelPath()Ljava/lang/String;

    move-result-object v0

    .line 639
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    const-wide/16 v25, 0x1388

    if-nez v6, :cond_18a

    .line 640
    const-string v0, "\u0420\u0458\u0420\u0455\u0420\u0491\u0420\u00b5\u0420\u00bb\u0421\u040a \u0420\u00b6\u0420\u00b5\u0421\u0403\u0421\u201a\u0420\u0455\u0420\u0406 \u0420\u0405\u0420\u00b5 \u0421\u0453\u0421\u0403\u0421\u201a\u0420\u00b0\u0420\u0405\u0420\u0455\u0420\u0406\u0420\u00bb\u0420\u00b5\u0420\u0405\u0420\u00b0"

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V
    :try_end_186
    .catchall {:try_start_159 .. :try_end_186} :catchall_168

    .line 641
    add-long v25, v23, v25

    .line 642
    move-object v11, v9

    goto :goto_1d8

    .line 644
    :cond_18a
    :try_start_18a
    new-instance v6, Lwq/facemask/GestureTracker;

    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;)Landroid/view/ViewGroup;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v6, v11, v0}, Lwq/facemask/GestureTracker;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_199
    .catchall {:try_start_18a .. :try_end_199} :catchall_1b7

    .line 645
    :try_start_199
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v9, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v9}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v9

    .line 646
    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 645
    invoke-static {v0, v9, v11}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 647
    const-string v0, "preview: gesture recognizer ready"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_1b0
    .catchall {:try_start_199 .. :try_end_1b0} :catchall_1b4

    .line 648
    move-object v11, v6

    move-wide/from16 v25, v7

    goto :goto_1d8

    :catchall_1b4
    move-exception v0

    move-object v9, v6

    goto :goto_1b8

    :catchall_1b7
    move-exception v0

    .line 649
    :goto_1b8
    :try_start_1b8
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 650
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "preview: gesture "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_1d1
    .catchall {:try_start_1b8 .. :try_end_1d1} :catchall_168

    .line 651
    add-long v25, v23, v25

    move-object v11, v9

    goto :goto_1d8

    .line 655
    :cond_1d5
    move-wide/from16 v25, v7

    move-object v11, v9

    :goto_1d8
    :try_start_1d8
    iget-object v9, v14, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 656
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v27
    :try_end_1de
    .catchall {:try_start_1d8 .. :try_end_1de} :catchall_3f1

    .line 657
    nop

    .line 659
    const/4 v8, 0x0

    :try_start_1e0
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v0

    const/16 v20, 0x0

    const/16 v29, 0x0

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v30

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v31
    :try_end_1f6
    .catchall {:try_start_1e0 .. :try_end_1f6} :catchall_3a1

    move-object v6, v9

    move-object/from16 v7, v21

    move-object/from16 v32, v9

    move v9, v0

    move-object/from16 v33, v10

    move/from16 v10, v20

    move-object/from16 v34, v11

    move/from16 v11, v29

    const/16 v19, 0x0

    move/from16 v12, v30

    move-object/from16 v20, v3

    move-object v3, v13

    move/from16 v13, v31

    :try_start_20d
    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    :try_end_210
    .catchall {:try_start_20d .. :try_end_210} :catchall_399

    .line 660
    move-object/from16 v13, v34

    if-eqz v13, :cond_25f

    move-object/from16 v12, v33

    if-eqz v12, :cond_259

    .line 661
    cmp-long v0, v23, v17

    if-ltz v0, :cond_253

    .line 664
    const/4 v8, 0x0

    :try_start_21d
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v29
    :try_end_231
    .catchall {:try_start_21d .. :try_end_231} :catchall_249

    move-object v6, v12

    move-object/from16 v7, v21

    move-object/from16 v35, v12

    move v12, v0

    move-object/from16 v30, v4

    move-object v4, v13

    move/from16 v13, v29

    :try_start_23c
    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 665
    nop

    .line 666
    const-wide/16 v6, 0x5a

    add-long v23, v23, v6

    const/4 v13, 0x1

    move-wide/from16 v17, v23

    const/4 v0, 0x1

    goto :goto_265

    .line 706
    :catchall_249
    move-exception v0

    move-object/from16 v30, v4

    move-object/from16 v23, v3

    move-object v10, v12

    move-object/from16 v34, v13

    goto/16 :goto_3aa

    .line 661
    :cond_253
    move-object/from16 v30, v4

    move-object/from16 v35, v12

    move-object v4, v13

    goto :goto_264

    .line 660
    :cond_259
    move-object/from16 v30, v4

    move-object/from16 v35, v12

    move-object v4, v13

    goto :goto_264

    :cond_25f
    move-object/from16 v30, v4

    move-object v4, v13

    move-object/from16 v35, v33

    .line 671
    :goto_264
    const/4 v0, 0x0

    :goto_265
    iget-wide v6, v14, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    sub-long/2addr v6, v15

    long-to-float v6, v6

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v6, v7

    .line 672
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v7

    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v8
    :try_end_278
    .catchall {:try_start_23c .. :try_end_278} :catchall_391

    move-object/from16 v13, v21

    :try_start_27a
    invoke-virtual {v3, v13, v7, v8, v6}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    move-result-object v12

    .line 673
    const/4 v8, 0x0

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v21

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v23
    :try_end_293
    .catchall {:try_start_27a .. :try_end_293} :catchall_389

    move-object/from16 v6, v32

    move-object v7, v13

    move-object/from16 v36, v12

    move/from16 v12, v21

    move-object/from16 v21, v13

    move/from16 v13, v23

    :try_start_29e
    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_2a1
    .catchall {:try_start_29e .. :try_end_2a1} :catchall_391

    .line 674
    if-eqz v0, :cond_2b6

    .line 676
    :try_start_2a3
    iget-wide v6, v14, Lwq/facemask/LivePreview$Frame;->stampMs:J
    :try_end_2a5
    .catchall {:try_start_2a3 .. :try_end_2a5} :catchall_2ad

    move-object/from16 v10, v35

    :try_start_2a7
    invoke-virtual {v4, v10, v6, v7}, Lwq/facemask/GestureTracker;->detect(Landroid/graphics/Bitmap;J)Ljava/lang/String;
    :try_end_2aa
    .catchall {:try_start_2a7 .. :try_end_2aa} :catchall_2ab

    .line 677
    goto :goto_2b8

    :catchall_2ab
    move-exception v0

    goto :goto_2b0

    :catchall_2ad
    move-exception v0

    move-object/from16 v10, v35

    .line 678
    :goto_2b0
    :try_start_2b0
    const-string v6, "gesture"

    invoke-static {v5, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2b8

    .line 674
    :cond_2b6
    move-object/from16 v10, v35

    .line 681
    :goto_2b8
    invoke-static {}, Lwq/facemask/LandmarkTrace;->enabled()Z

    move-result v0

    if-eqz v0, :cond_2c6

    .line 682
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    move-object/from16 v6, v32

    # invokes: Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    goto :goto_2c8

    .line 681
    :cond_2c6
    move-object/from16 v6, v32

    .line 684
    :goto_2c8
    move-object/from16 v7, v36

    if-eqz v7, :cond_2f4

    .line 685
    iget v0, v7, Lwq/facemask/FaceTracker$Pose;->cx:F

    iget v8, v7, Lwq/facemask/FaceTracker$Pose;->cy:F

    iget v9, v7, Lwq/facemask/FaceTracker$Pose;->hw:F

    .line 686
    iget v11, v7, Lwq/facemask/FaceTracker$Pose;->roll:F

    iget v12, v7, Lwq/facemask/FaceTracker$Pose;->yaw:F

    iget v13, v7, Lwq/facemask/FaceTracker$Pose;->pitch:F

    .line 687
    iget v7, v7, Lwq/facemask/FaceTracker$Pose;->fade:F
    :try_end_2da
    .catchall {:try_start_2b0 .. :try_end_2da} :catchall_383

    move-object/from16 v23, v3

    move-object/from16 v34, v4

    :try_start_2de
    iget-wide v3, v14, Lwq/facemask/LivePreview$Frame;->stampMs:J

    .line 685
    move/from16 v35, v0

    move/from16 v36, v8

    move/from16 v37, v9

    move/from16 v38, v11

    move/from16 v39, v12

    move/from16 v40, v13

    move/from16 v41, v7

    move-wide/from16 v42, v3

    invoke-static/range {v35 .. v43}, Lwq/facemask/MaskPose;->publish(FFFFFFFJ)V

    .line 688
    goto :goto_2fb

    .line 689
    :cond_2f4
    move-object/from16 v23, v3

    move-object/from16 v34, v4

    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 694
    :goto_2fb
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;Z)V

    .line 695
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v3, Lwq/facemask/LivePreview$Show;

    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v3, v4, v6}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 696
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)J

    move-result-wide v3

    const-wide/16 v6, 0x1

    add-long/2addr v3, v6

    invoke-static {v0, v3, v4}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;J)V

    .line 697
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 698
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)J

    move-result-wide v6

    sub-long v6, v3, v6

    const-wide/16 v8, 0x7d0

    cmp-long v0, v6, v8

    if-ltz v0, :cond_371

    .line 699
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v3, v4}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;J)V

    .line 700
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "preview: poses="

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 701
    const-string v6, " process="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sub-long v6, v3, v27

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 702
    const-string v6, " age="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v6, v14, Lwq/facemask/LivePreview$Frame;->stampMs:J

    sub-long/2addr v3, v6

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 700
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 703
    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 704
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_370
    .catchall {:try_start_2de .. :try_end_370} :catchall_381

    .line 706
    nop

    .line 578
    :cond_371
    move-object/from16 v3, v20

    move-object/from16 v14, v21

    move/from16 v0, v22

    move-object/from16 v6, v23

    move-wide/from16 v7, v25

    move-object/from16 v4, v30

    move-object/from16 v9, v34

    goto/16 :goto_69

    .line 706
    :catchall_381
    move-exception v0

    goto :goto_3aa

    :catchall_383
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v34, v4

    goto :goto_3aa

    :catchall_389
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v34, v4

    move-object/from16 v21, v13

    goto :goto_396

    :catchall_391
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v34, v4

    :goto_396
    move-object/from16 v10, v35

    goto :goto_3aa

    :catchall_399
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v30, v4

    move-object/from16 v10, v33

    goto :goto_3aa

    :catchall_3a1
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v30, v4

    move-object/from16 v34, v11

    move-object/from16 v23, v13

    .line 707
    :goto_3aa
    :try_start_3aa
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;Z)V

    .line 708
    const-string v3, "process"

    invoke-static {v5, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 709
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "preview: process "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 710
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v3, Lwq/facemask/LivePreview$Show;

    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;
    :try_end_3d1
    .catchall {:try_start_3aa .. :try_end_3d1} :catchall_3ea

    const/4 v7, 0x0

    :try_start_3d2
    invoke-direct {v3, v4, v7}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3d8
    .catchall {:try_start_3d2 .. :try_end_3d8} :catchall_3e8

    move-object/from16 v3, v20

    move-object/from16 v14, v21

    move/from16 v0, v22

    move-object/from16 v6, v23

    move-wide/from16 v7, v25

    move-object/from16 v4, v30

    move-object/from16 v9, v34

    goto/16 :goto_69

    .line 713
    :catchall_3e8
    move-exception v0

    goto :goto_3ec

    :catchall_3ea
    move-exception v0

    const/4 v7, 0x0

    :goto_3ec
    move-object/from16 v12, v23

    move-object/from16 v3, v30

    goto :goto_3fb

    :catchall_3f1
    move-exception v0

    move-object/from16 v34, v11

    move-object/from16 v23, v13

    move-object/from16 v7, v19

    move-object v3, v4

    move-object/from16 v12, v23

    :goto_3fb
    move-object/from16 v9, v34

    goto/16 :goto_453

    :catchall_3ff
    move-exception v0

    move-object/from16 v23, v13

    move-object/from16 v7, v19

    goto :goto_409

    :catchall_405
    move-exception v0

    move-object/from16 v23, v13

    const/4 v7, 0x0

    :goto_409
    move-object v3, v4

    move-object/from16 v12, v23

    goto :goto_453

    :catchall_40d
    move-exception v0

    const/4 v7, 0x0

    move-object v3, v4

    goto :goto_446

    .line 582
    :catch_411
    move-exception v0

    move-object/from16 v30, v4

    const/4 v7, 0x0

    .line 583
    nop

    .line 719
    :goto_416
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v7}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 720
    if-eqz v9, :cond_423

    .line 722
    :try_start_41d
    invoke-virtual {v9}, Lwq/facemask/GestureTracker;->close()V
    :try_end_420
    .catchall {:try_start_41d .. :try_end_420} :catchall_421

    .line 723
    :goto_420
    goto :goto_423

    :catchall_421
    move-exception v0

    goto :goto_420

    .line 726
    :cond_423
    :goto_423
    if-eqz v6, :cond_430

    .line 728
    :try_start_425
    invoke-virtual {v6}, Lwq/facemask/MaskEngine;->close()V
    :try_end_428
    .catchall {:try_start_425 .. :try_end_428} :catchall_429

    .line 729
    goto :goto_430

    :catchall_429
    move-exception v0

    move-object v2, v0

    .line 730
    move-object/from16 v3, v30

    invoke-static {v5, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 733
    :cond_430
    :goto_430
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 734
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto/16 :goto_4a6

    .line 713
    :catchall_443
    move-exception v0

    move-object v3, v4

    const/4 v7, 0x0

    :goto_446
    move-object v12, v6

    goto :goto_453

    :catchall_448
    move-exception v0

    move-object v3, v4

    const/4 v7, 0x0

    move-object v12, v6

    move-object v9, v7

    goto :goto_453

    :catchall_44e
    move-exception v0

    move-object v3, v4

    const/4 v7, 0x0

    move-object v9, v7

    move-object v12, v9

    .line 714
    :goto_453
    :try_start_453
    const-string v2, "init"

    invoke-static {v5, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 715
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;Z)V

    .line 716
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lwq/facemask/LivePreview$Show;

    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v2, v4, v7}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 717
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_47d
    .catchall {:try_start_453 .. :try_end_47d} :catchall_4aa

    .line 719
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v7}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 720
    if-eqz v9, :cond_48a

    .line 722
    :try_start_484
    invoke-virtual {v9}, Lwq/facemask/GestureTracker;->close()V
    :try_end_487
    .catchall {:try_start_484 .. :try_end_487} :catchall_488

    .line 723
    :goto_487
    goto :goto_48a

    :catchall_488
    move-exception v0

    goto :goto_487

    .line 726
    :cond_48a
    :goto_48a
    if-eqz v12, :cond_495

    .line 728
    :try_start_48c
    invoke-virtual {v12}, Lwq/facemask/MaskEngine;->close()V
    :try_end_48f
    .catchall {:try_start_48c .. :try_end_48f} :catchall_490

    .line 729
    goto :goto_495

    :catchall_490
    move-exception v0

    move-object v2, v0

    .line 730
    invoke-static {v5, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 733
    :cond_495
    :goto_495
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 734
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_4a6
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 745
    return-void

    .line 718
    :catchall_4aa
    move-exception v0

    move-object v2, v0

    .line 719
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v7}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 720
    if-eqz v9, :cond_4b9

    .line 722
    :try_start_4b3
    invoke-virtual {v9}, Lwq/facemask/GestureTracker;->close()V
    :try_end_4b6
    .catchall {:try_start_4b3 .. :try_end_4b6} :catchall_4b7

    .line 723
    :goto_4b6
    goto :goto_4b9

    :catchall_4b7
    move-exception v0

    goto :goto_4b6

    .line 726
    :cond_4b9
    :goto_4b9
    if-eqz v12, :cond_4c4

    .line 728
    :try_start_4bb
    invoke-virtual {v12}, Lwq/facemask/MaskEngine;->close()V
    :try_end_4be
    .catchall {:try_start_4bb .. :try_end_4be} :catchall_4bf

    .line 729
    goto :goto_4c4

    :catchall_4bf
    move-exception v0

    move-object v4, v0

    .line 730
    invoke-static {v5, v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 733
    :cond_4c4
    :goto_4c4
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 734
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v4, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 744
    throw v2
.end method
