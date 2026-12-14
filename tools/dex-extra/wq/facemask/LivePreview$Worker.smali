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

    .line 606
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 606
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 45

    .line 609
    move-object/from16 v1, p0

    const-string v2, "ms"

    const-string v3, "mediapipe"

    const-string v4, "close"

    const-string v5, "facemask-preview"

    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 610
    nop

    .line 611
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

    .line 612
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v15

    .line 613
    nop

    .line 614
    nop

    .line 615
    nop

    .line 616
    nop

    .line 617
    nop

    .line 619
    :try_start_28
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 620
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 624
    iput-object v3, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 625
    new-instance v6, Lwq/facemask/MaskEngine;

    invoke-direct {v6, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_3c
    .catchall {:try_start_28 .. :try_end_3c} :catchall_45f

    .line 626
    :try_start_3c
    iget-object v0, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_3e
    .catchall {:try_start_3c .. :try_end_3e} :catchall_459

    if-eqz v0, :cond_58

    :try_start_40
    iget-object v0, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_49

    goto :goto_58

    .line 627
    :cond_49
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v2, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_51
    .catchall {:try_start_40 .. :try_end_51} :catchall_51

    .line 772
    :catchall_51
    move-exception v0

    move-object v3, v4

    move-object v12, v6

    const/4 v7, 0x0

    const/4 v9, 0x0

    goto/16 :goto_464

    .line 629
    :cond_58
    :goto_58
    :try_start_58
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 630
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)I

    move-result v0
    :try_end_63
    .catchall {:try_start_58 .. :try_end_63} :catchall_459

    .line 631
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
    .catchall {:try_start_69 .. :try_end_6f} :catchall_454

    if-nez v11, :cond_76

    .line 772
    move-object/from16 v30, v4

    const/4 v7, 0x0

    goto/16 :goto_424

    .line 634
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
    .catch Ljava/lang/InterruptedException; {:try_start_76 .. :try_end_89} :catch_41f
    .catchall {:try_start_76 .. :try_end_89} :catchall_41b

    .line 635
    nop

    .line 638
    if-nez v14, :cond_8f

    .line 639
    move-object/from16 v14, v21

    goto :goto_69

    .line 641
    :cond_8f
    :try_start_8f
    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v11

    if-nez v11, :cond_9c

    .line 642
    move-object/from16 v30, v4

    const/4 v7, 0x0

    goto/16 :goto_424

    .line 647
    :cond_9c
    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)I

    move-result v11
    :try_end_a2
    .catchall {:try_start_8f .. :try_end_a2} :catchall_41b

    if-eq v11, v0, :cond_10e

    .line 648
    :try_start_a4
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)I

    move-result v11
    :try_end_aa
    .catchall {:try_start_a4 .. :try_end_aa} :catchall_108

    .line 649
    nop

    .line 651
    :try_start_ab
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 652
    iput-object v3, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 653
    new-instance v12, Lwq/facemask/MaskEngine;

    invoke-direct {v12, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V

    .line 654
    iget-object v0, v12, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v0, :cond_d1

    iget-object v0, v12, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c9

    goto :goto_d1

    .line 655
    :cond_c9
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v12, v12, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v12}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d1
    .catchall {:try_start_ab .. :try_end_d1} :catchall_ec

    .line 657
    :cond_d1
    :goto_d1
    nop

    .line 658
    nop

    .line 659
    :try_start_d3
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v12}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V
    :try_end_d8
    .catchall {:try_start_d3 .. :try_end_d8} :catchall_e9

    .line 660
    if-eqz v6, :cond_e0

    .line 662
    :try_start_da
    invoke-virtual {v6}, Lwq/facemask/MaskEngine;->close()V
    :try_end_dd
    .catchall {:try_start_da .. :try_end_dd} :catchall_de

    .line 663
    :goto_dd
    goto :goto_e0

    :catchall_de
    move-exception v0

    goto :goto_dd

    .line 666
    :cond_e0
    :goto_e0
    :try_start_e0
    const-string v0, "preview: mask config applied"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_e5
    .catchall {:try_start_e0 .. :try_end_e5} :catchall_e9

    .line 667
    move/from16 v22, v11

    move-object v13, v12

    goto :goto_111

    :catchall_e9
    move-exception v0

    move-object v6, v12

    goto :goto_ed

    :catchall_ec
    move-exception v0

    .line 668
    :goto_ed
    :try_start_ed
    const-string v12, "config"

    invoke-static {v5, v12, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 669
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

    .line 772
    :catchall_108
    move-exception v0

    move-object v3, v4

    move-object v12, v6

    :goto_10b
    const/4 v7, 0x0

    goto/16 :goto_464

    .line 647
    :cond_10e
    move/from16 v22, v0

    move-object v13, v6

    .line 672
    :goto_111
    :try_start_111
    # getter for: Lwq/facemask/LivePreview;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/LivePreview;->access$10()Z

    move-result v0
    :try_end_115
    .catchall {:try_start_111 .. :try_end_115} :catchall_413

    if-nez v0, :cond_14d

    .line 675
    :try_start_117
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v12, 0x0

    invoke-static {v0, v12}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;Z)V

    .line 676
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 677
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 678
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 679
    const-string v0, ""

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setHudText(Ljava/lang/String;)V

    .line 680
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v6, Lwq/facemask/LivePreview$Show;

    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;
    :try_end_135
    .catchall {:try_start_117 .. :try_end_135} :catchall_149

    const/4 v14, 0x0

    :try_start_136
    invoke-direct {v6, v11, v14}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_13c
    .catchall {:try_start_136 .. :try_end_13c} :catchall_143

    .line 681
    move-object v6, v13

    move-object/from16 v14, v21

    move/from16 v0, v22

    goto/16 :goto_69

    .line 772
    :catchall_143
    move-exception v0

    move-object v3, v4

    move-object v12, v13

    move-object v7, v14

    goto/16 :goto_464

    :catchall_149
    move-exception v0

    move-object v3, v4

    move-object v12, v13

    goto :goto_10b

    .line 683
    :cond_14d
    const/4 v12, 0x0

    const/16 v19, 0x0

    :try_start_150
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v23

    .line 684
    invoke-static {}, Lwq/facemask/TrackSignals;->gesturesEnabled()Z

    move-result v0
    :try_end_158
    .catchall {:try_start_150 .. :try_end_158} :catchall_40d

    if-nez v0, :cond_175

    .line 685
    if-eqz v9, :cond_163

    .line 686
    :try_start_15c
    invoke-virtual {v9}, Lwq/facemask/GestureTracker;->close()V

    .line 687
    nop

    .line 688
    move-object/from16 v9, v19

    move-object v10, v9

    .line 690
    :cond_163
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 691
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 692
    move-wide/from16 v25, v7

    move-object v11, v9

    goto/16 :goto_1de

    .line 772
    :catchall_16e
    move-exception v0

    move-object v3, v4

    move-object v12, v13

    move-object/from16 v7, v19

    goto/16 :goto_464

    .line 692
    :cond_175
    if-nez v9, :cond_1db

    cmp-long v0, v23, v7

    if-ltz v0, :cond_1db

    .line 693
    invoke-static {}, Lwq/facemask/TrackSignals;->gestureModelPath()Ljava/lang/String;

    move-result-object v0

    .line 694
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    const-wide/16 v25, 0x1388

    if-nez v6, :cond_190

    .line 695
    const-string v0, "\u0420\u0458\u0420\u0455\u0420\u0491\u0420\u00b5\u0420\u00bb\u0421\u040a \u0420\u00b6\u0420\u00b5\u0421\u0403\u0421\u201a\u0420\u0455\u0420\u0406 \u0420\u0405\u0420\u00b5 \u0421\u0453\u0421\u0403\u0421\u201a\u0420\u00b0\u0420\u0405\u0420\u0455\u0420\u0406\u0420\u00bb\u0420\u00b5\u0420\u0405\u0420\u00b0"

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V
    :try_end_18c
    .catchall {:try_start_15c .. :try_end_18c} :catchall_16e

    .line 696
    add-long v25, v23, v25

    .line 697
    move-object v11, v9

    goto :goto_1de

    .line 699
    :cond_190
    :try_start_190
    new-instance v6, Lwq/facemask/GestureTracker;

    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;)Landroid/view/ViewGroup;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v6, v11, v0}, Lwq/facemask/GestureTracker;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_19f
    .catchall {:try_start_190 .. :try_end_19f} :catchall_1bd

    .line 700
    :try_start_19f
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v9, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v9}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v9

    .line 701
    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 700
    invoke-static {v0, v9, v11}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 702
    const-string v0, "preview: gesture recognizer ready"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_1b6
    .catchall {:try_start_19f .. :try_end_1b6} :catchall_1ba

    .line 703
    move-object v11, v6

    move-wide/from16 v25, v7

    goto :goto_1de

    :catchall_1ba
    move-exception v0

    move-object v9, v6

    goto :goto_1be

    :catchall_1bd
    move-exception v0

    .line 704
    :goto_1be
    :try_start_1be
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 705
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "preview: gesture "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_1d7
    .catchall {:try_start_1be .. :try_end_1d7} :catchall_16e

    .line 706
    add-long v25, v23, v25

    move-object v11, v9

    goto :goto_1de

    .line 710
    :cond_1db
    move-wide/from16 v25, v7

    move-object v11, v9

    :goto_1de
    :try_start_1de
    iget-object v9, v14, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 711
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v27
    :try_end_1e4
    .catchall {:try_start_1de .. :try_end_1e4} :catchall_3ff

    .line 712
    nop

    .line 714
    const/4 v8, 0x0

    :try_start_1e6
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
    :try_end_1fc
    .catchall {:try_start_1e6 .. :try_end_1fc} :catchall_3af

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

    :try_start_213
    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    :try_end_216
    .catchall {:try_start_213 .. :try_end_216} :catchall_3a7

    .line 715
    move-object/from16 v13, v34

    if-eqz v13, :cond_265

    move-object/from16 v12, v33

    if-eqz v12, :cond_25f

    .line 716
    cmp-long v0, v23, v17

    if-ltz v0, :cond_259

    .line 719
    const/4 v8, 0x0

    :try_start_223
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
    :try_end_237
    .catchall {:try_start_223 .. :try_end_237} :catchall_24f

    move-object v6, v12

    move-object/from16 v7, v21

    move-object/from16 v35, v12

    move v12, v0

    move-object/from16 v30, v4

    move-object v4, v13

    move/from16 v13, v29

    :try_start_242
    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 720
    nop

    .line 721
    const-wide/16 v6, 0x5a

    add-long v23, v23, v6

    const/4 v13, 0x1

    move-wide/from16 v17, v23

    const/4 v0, 0x1

    goto :goto_26b

    .line 765
    :catchall_24f
    move-exception v0

    move-object/from16 v30, v4

    move-object/from16 v23, v3

    move-object v10, v12

    move-object/from16 v34, v13

    goto/16 :goto_3b8

    .line 716
    :cond_259
    move-object/from16 v30, v4

    move-object/from16 v35, v12

    move-object v4, v13

    goto :goto_26a

    .line 715
    :cond_25f
    move-object/from16 v30, v4

    move-object/from16 v35, v12

    move-object v4, v13

    goto :goto_26a

    :cond_265
    move-object/from16 v30, v4

    move-object v4, v13

    move-object/from16 v35, v33

    .line 726
    :goto_26a
    const/4 v0, 0x0

    :goto_26b
    iget-wide v6, v14, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    sub-long/2addr v6, v15

    long-to-float v6, v6

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v6, v7

    .line 727
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v7

    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)I

    move-result v8
    :try_end_27e
    .catchall {:try_start_242 .. :try_end_27e} :catchall_39f

    move-object/from16 v13, v21

    :try_start_280
    invoke-virtual {v3, v13, v7, v8, v6}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    move-result-object v12

    .line 728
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
    :try_end_299
    .catchall {:try_start_280 .. :try_end_299} :catchall_397

    move-object/from16 v6, v32

    move-object v7, v13

    move-object/from16 v36, v12

    move/from16 v12, v21

    move-object/from16 v21, v13

    move/from16 v13, v23

    :try_start_2a4
    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_2a7
    .catchall {:try_start_2a4 .. :try_end_2a7} :catchall_39f

    .line 729
    if-eqz v0, :cond_2bf

    .line 731
    :try_start_2a9
    iget-wide v6, v14, Lwq/facemask/LivePreview$Frame;->stampMs:J
    :try_end_2ab
    .catchall {:try_start_2a9 .. :try_end_2ab} :catchall_2b3

    move-object/from16 v10, v35

    :try_start_2ad
    invoke-virtual {v4, v10, v6, v7}, Lwq/facemask/GestureTracker;->detect(Landroid/graphics/Bitmap;J)Ljava/lang/String;
    :try_end_2b0
    .catchall {:try_start_2ad .. :try_end_2b0} :catchall_2b1

    .line 732
    goto :goto_2c1

    :catchall_2b1
    move-exception v0

    goto :goto_2b6

    :catchall_2b3
    move-exception v0

    move-object/from16 v10, v35

    .line 733
    :goto_2b6
    :try_start_2b6
    const-string v6, "gesture"

    invoke-static {v5, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 734
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    goto :goto_2c1

    .line 729
    :cond_2bf
    move-object/from16 v10, v35

    .line 737
    :goto_2c1
    invoke-static {}, Lwq/facemask/LandmarkTrace;->enabled()Z

    move-result v0

    if-eqz v0, :cond_2cf

    .line 738
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    move-object/from16 v6, v32

    # invokes: Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    goto :goto_2d1

    .line 737
    :cond_2cf
    move-object/from16 v6, v32

    .line 742
    :goto_2d1
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawHandDots(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 743
    move-object/from16 v7, v36

    if-eqz v7, :cond_302

    .line 744
    iget v0, v7, Lwq/facemask/FaceTracker$Pose;->cx:F

    iget v8, v7, Lwq/facemask/FaceTracker$Pose;->cy:F

    iget v9, v7, Lwq/facemask/FaceTracker$Pose;->hw:F

    .line 745
    iget v11, v7, Lwq/facemask/FaceTracker$Pose;->roll:F

    iget v12, v7, Lwq/facemask/FaceTracker$Pose;->yaw:F

    iget v13, v7, Lwq/facemask/FaceTracker$Pose;->pitch:F

    .line 746
    iget v7, v7, Lwq/facemask/FaceTracker$Pose;->fade:F
    :try_end_2e8
    .catchall {:try_start_2b6 .. :try_end_2e8} :catchall_391

    move-object/from16 v23, v3

    move-object/from16 v34, v4

    :try_start_2ec
    iget-wide v3, v14, Lwq/facemask/LivePreview$Frame;->stampMs:J

    .line 744
    move/from16 v35, v0

    move/from16 v36, v8

    move/from16 v37, v9

    move/from16 v38, v11

    move/from16 v39, v12

    move/from16 v40, v13

    move/from16 v41, v7

    move-wide/from16 v42, v3

    invoke-static/range {v35 .. v43}, Lwq/facemask/MaskPose;->publish(FFFFFFFJ)V

    .line 747
    goto :goto_309

    .line 748
    :cond_302
    move-object/from16 v23, v3

    move-object/from16 v34, v4

    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 753
    :goto_309
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;Z)V

    .line 754
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v3, Lwq/facemask/LivePreview$Show;

    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v3, v4, v6}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 755
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)J

    move-result-wide v3

    const-wide/16 v6, 0x1

    add-long/2addr v3, v6

    invoke-static {v0, v3, v4}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;J)V

    .line 756
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 757
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)J

    move-result-wide v6

    sub-long v6, v3, v6

    const-wide/16 v8, 0x7d0

    cmp-long v0, v6, v8

    if-ltz v0, :cond_37f

    .line 758
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v3, v4}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;J)V

    .line 759
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "preview: poses="

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 760
    const-string v6, " process="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sub-long v6, v3, v27

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 761
    const-string v6, " age="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v6, v14, Lwq/facemask/LivePreview$Frame;->stampMs:J

    sub-long/2addr v3, v6

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 759
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 762
    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 763
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_37e
    .catchall {:try_start_2ec .. :try_end_37e} :catchall_38f

    .line 765
    nop

    .line 631
    :cond_37f
    move-object/from16 v3, v20

    move-object/from16 v14, v21

    move/from16 v0, v22

    move-object/from16 v6, v23

    move-wide/from16 v7, v25

    move-object/from16 v4, v30

    move-object/from16 v9, v34

    goto/16 :goto_69

    .line 765
    :catchall_38f
    move-exception v0

    goto :goto_3b8

    :catchall_391
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v34, v4

    goto :goto_3b8

    :catchall_397
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v34, v4

    move-object/from16 v21, v13

    goto :goto_3a4

    :catchall_39f
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v34, v4

    :goto_3a4
    move-object/from16 v10, v35

    goto :goto_3b8

    :catchall_3a7
    move-exception v0

    move-object/from16 v23, v3

    move-object/from16 v30, v4

    move-object/from16 v10, v33

    goto :goto_3b8

    :catchall_3af
    move-exception v0

    move-object/from16 v20, v3

    move-object/from16 v30, v4

    move-object/from16 v34, v11

    move-object/from16 v23, v13

    .line 766
    :goto_3b8
    :try_start_3b8
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;Z)V

    .line 767
    const-string v3, "process"

    invoke-static {v5, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 768
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "preview: process "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 769
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v3, Lwq/facemask/LivePreview$Show;

    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;
    :try_end_3df
    .catchall {:try_start_3b8 .. :try_end_3df} :catchall_3f8

    const/4 v7, 0x0

    :try_start_3e0
    invoke-direct {v3, v4, v7}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3e6
    .catchall {:try_start_3e0 .. :try_end_3e6} :catchall_3f6

    move-object/from16 v3, v20

    move-object/from16 v14, v21

    move/from16 v0, v22

    move-object/from16 v6, v23

    move-wide/from16 v7, v25

    move-object/from16 v4, v30

    move-object/from16 v9, v34

    goto/16 :goto_69

    .line 772
    :catchall_3f6
    move-exception v0

    goto :goto_3fa

    :catchall_3f8
    move-exception v0

    const/4 v7, 0x0

    :goto_3fa
    move-object/from16 v12, v23

    move-object/from16 v3, v30

    goto :goto_409

    :catchall_3ff
    move-exception v0

    move-object/from16 v34, v11

    move-object/from16 v23, v13

    move-object/from16 v7, v19

    move-object v3, v4

    move-object/from16 v12, v23

    :goto_409
    move-object/from16 v9, v34

    goto/16 :goto_464

    :catchall_40d
    move-exception v0

    move-object/from16 v23, v13

    move-object/from16 v7, v19

    goto :goto_417

    :catchall_413
    move-exception v0

    move-object/from16 v23, v13

    const/4 v7, 0x0

    :goto_417
    move-object v3, v4

    move-object/from16 v12, v23

    goto :goto_464

    :catchall_41b
    move-exception v0

    const/4 v7, 0x0

    move-object v3, v4

    goto :goto_457

    .line 635
    :catch_41f
    move-exception v0

    move-object/from16 v30, v4

    const/4 v7, 0x0

    .line 636
    nop

    .line 778
    :goto_424
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v7}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 779
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 780
    if-eqz v9, :cond_434

    .line 782
    :try_start_42e
    invoke-virtual {v9}, Lwq/facemask/GestureTracker;->close()V
    :try_end_431
    .catchall {:try_start_42e .. :try_end_431} :catchall_432

    .line 783
    :goto_431
    goto :goto_434

    :catchall_432
    move-exception v0

    goto :goto_431

    .line 786
    :cond_434
    :goto_434
    if-eqz v6, :cond_441

    .line 788
    :try_start_436
    invoke-virtual {v6}, Lwq/facemask/MaskEngine;->close()V
    :try_end_439
    .catchall {:try_start_436 .. :try_end_439} :catchall_43a

    .line 789
    goto :goto_441

    :catchall_43a
    move-exception v0

    move-object v2, v0

    .line 790
    move-object/from16 v3, v30

    invoke-static {v5, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 793
    :cond_441
    :goto_441
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 794
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto/16 :goto_4ba

    .line 772
    :catchall_454
    move-exception v0

    move-object v3, v4

    const/4 v7, 0x0

    :goto_457
    move-object v12, v6

    goto :goto_464

    :catchall_459
    move-exception v0

    move-object v3, v4

    const/4 v7, 0x0

    move-object v12, v6

    move-object v9, v7

    goto :goto_464

    :catchall_45f
    move-exception v0

    move-object v3, v4

    const/4 v7, 0x0

    move-object v9, v7

    move-object v12, v9

    .line 773
    :goto_464
    :try_start_464
    const-string v2, "init"

    invoke-static {v5, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 774
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;Z)V

    .line 775
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lwq/facemask/LivePreview$Show;

    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v2, v4, v7}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 776
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_48e
    .catchall {:try_start_464 .. :try_end_48e} :catchall_4be

    .line 778
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v7}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 779
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 780
    if-eqz v9, :cond_49e

    .line 782
    :try_start_498
    invoke-virtual {v9}, Lwq/facemask/GestureTracker;->close()V
    :try_end_49b
    .catchall {:try_start_498 .. :try_end_49b} :catchall_49c

    .line 783
    :goto_49b
    goto :goto_49e

    :catchall_49c
    move-exception v0

    goto :goto_49b

    .line 786
    :cond_49e
    :goto_49e
    if-eqz v12, :cond_4a9

    .line 788
    :try_start_4a0
    invoke-virtual {v12}, Lwq/facemask/MaskEngine;->close()V
    :try_end_4a3
    .catchall {:try_start_4a0 .. :try_end_4a3} :catchall_4a4

    .line 789
    goto :goto_4a9

    :catchall_4a4
    move-exception v0

    move-object v2, v0

    .line 790
    invoke-static {v5, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 793
    :cond_4a9
    :goto_4a9
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 794
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_4ba
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 805
    return-void

    .line 777
    :catchall_4be
    move-exception v0

    move-object v2, v0

    .line 778
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v7}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 779
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 780
    if-eqz v9, :cond_4d0

    .line 782
    :try_start_4ca
    invoke-virtual {v9}, Lwq/facemask/GestureTracker;->close()V
    :try_end_4cd
    .catchall {:try_start_4ca .. :try_end_4cd} :catchall_4ce

    .line 783
    :goto_4cd
    goto :goto_4d0

    :catchall_4ce
    move-exception v0

    goto :goto_4cd

    .line 786
    :cond_4d0
    :goto_4d0
    if-eqz v12, :cond_4db

    .line 788
    :try_start_4d2
    invoke-virtual {v12}, Lwq/facemask/MaskEngine;->close()V
    :try_end_4d5
    .catchall {:try_start_4d2 .. :try_end_4d5} :catchall_4d6

    .line 789
    goto :goto_4db

    :catchall_4d6
    move-exception v0

    move-object v4, v0

    .line 790
    invoke-static {v5, v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 793
    :cond_4db
    :goto_4db
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 794
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v4, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 804
    throw v2
.end method
