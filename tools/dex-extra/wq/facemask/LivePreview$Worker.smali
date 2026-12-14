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

    .line 735
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 735
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 37

    .line 738
    move-object/from16 v1, p0

    const-string v2, "ms"

    const-string v3, "mediapipe"

    const-string v4, "close"

    const-string v5, "facemask-preview"

    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 739
    nop

    .line 740
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v6

    mul-int v0, v0, v6

    new-array v14, v0, [I

    .line 741
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v15

    .line 742
    nop

    .line 743
    nop

    .line 744
    nop

    .line 745
    nop

    .line 746
    nop

    .line 748
    :try_start_28
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 749
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 753
    iput-object v3, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 754
    new-instance v6, Lwq/facemask/MaskEngine;

    invoke-direct {v6, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_3c
    .catchall {:try_start_28 .. :try_end_3c} :catchall_3e4

    .line 755
    :try_start_3c
    iget-object v0, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_3e
    .catchall {:try_start_3c .. :try_end_3e} :catchall_3de

    if-eqz v0, :cond_58

    :try_start_40
    iget-object v0, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_49

    goto :goto_58

    .line 756
    :cond_49
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v2, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_51
    .catchall {:try_start_40 .. :try_end_51} :catchall_51

    .line 897
    :catchall_51
    move-exception v0

    move-object v3, v4

    move-object v12, v6

    const/4 v7, 0x0

    const/4 v9, 0x0

    goto/16 :goto_3e9

    .line 758
    :cond_58
    :goto_58
    :try_start_58
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 759
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v0
    :try_end_63
    .catchall {:try_start_58 .. :try_end_63} :catchall_3de

    .line 760
    const-wide/16 v7, 0x0

    move-wide/from16 v17, v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_69
    :try_start_69
    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v11
    :try_end_6f
    .catchall {:try_start_69 .. :try_end_6f} :catchall_3d9

    if-nez v11, :cond_76

    .line 897
    move-object/from16 v30, v4

    const/4 v7, 0x0

    goto/16 :goto_3aa

    .line 763
    :cond_76
    :try_start_76
    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v11

    sget-object v12, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-object/from16 v21, v14

    const-wide/16 v13, 0xc8

    invoke-virtual {v11, v13, v14, v12}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v11

    move-object v14, v11

    check-cast v14, Lwq/facemask/LivePreview$Frame;
    :try_end_89
    .catch Ljava/lang/InterruptedException; {:try_start_76 .. :try_end_89} :catch_3a5
    .catchall {:try_start_76 .. :try_end_89} :catchall_3a1

    .line 764
    nop

    .line 767
    if-nez v14, :cond_8f

    .line 768
    move-object/from16 v14, v21

    goto :goto_69

    .line 770
    :cond_8f
    :try_start_8f
    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v11

    if-nez v11, :cond_9c

    .line 771
    move-object/from16 v30, v4

    const/4 v7, 0x0

    goto/16 :goto_3aa

    .line 776
    :cond_9c
    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v11
    :try_end_a2
    .catchall {:try_start_8f .. :try_end_a2} :catchall_3a1

    if-eq v11, v0, :cond_10e

    .line 777
    :try_start_a4
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v11
    :try_end_aa
    .catchall {:try_start_a4 .. :try_end_aa} :catchall_108

    .line 778
    nop

    .line 780
    :try_start_ab
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 781
    iput-object v3, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 782
    new-instance v12, Lwq/facemask/MaskEngine;

    invoke-direct {v12, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V

    .line 783
    iget-object v0, v12, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v0, :cond_d1

    iget-object v0, v12, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c9

    goto :goto_d1

    .line 784
    :cond_c9
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v12, v12, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v12}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d1
    .catchall {:try_start_ab .. :try_end_d1} :catchall_ec

    .line 786
    :cond_d1
    :goto_d1
    nop

    .line 787
    nop

    .line 788
    :try_start_d3
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v12}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V
    :try_end_d8
    .catchall {:try_start_d3 .. :try_end_d8} :catchall_e9

    .line 789
    if-eqz v6, :cond_e0

    .line 791
    :try_start_da
    invoke-virtual {v6}, Lwq/facemask/MaskEngine;->close()V
    :try_end_dd
    .catchall {:try_start_da .. :try_end_dd} :catchall_de

    .line 792
    :goto_dd
    goto :goto_e0

    :catchall_de
    move-exception v0

    goto :goto_dd

    .line 795
    :cond_e0
    :goto_e0
    :try_start_e0
    const-string v0, "preview: mask config applied"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_e5
    .catchall {:try_start_e0 .. :try_end_e5} :catchall_e9

    .line 796
    move/from16 v22, v11

    move-object v13, v12

    goto :goto_111

    :catchall_e9
    move-exception v0

    move-object v6, v12

    goto :goto_ed

    :catchall_ec
    move-exception v0

    .line 797
    :goto_ed
    :try_start_ed
    const-string v12, "config"

    invoke-static {v5, v12, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 798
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

    .line 897
    :catchall_108
    move-exception v0

    move-object v3, v4

    move-object v12, v6

    :goto_10b
    const/4 v7, 0x0

    goto/16 :goto_3e9

    .line 776
    :cond_10e
    move/from16 v22, v0

    move-object v13, v6

    .line 801
    :goto_111
    :try_start_111
    # getter for: Lwq/facemask/LivePreview;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/LivePreview;->access$9()Z

    move-result v0
    :try_end_115
    .catchall {:try_start_111 .. :try_end_115} :catchall_39b

    if-nez v0, :cond_13c

    .line 804
    :try_start_117
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v12, 0x0

    invoke-static {v0, v12}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;Z)V

    .line 805
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 806
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 807
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 808
    const-string v0, ""

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setHudText(Ljava/lang/String;)V

    .line 809
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;
    :try_end_12d
    .catchall {:try_start_117 .. :try_end_12d} :catchall_138

    const/4 v11, 0x0

    :try_start_12e
    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v11}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    :try_end_131
    .catchall {:try_start_12e .. :try_end_131} :catchall_15b

    .line 810
    move-object v6, v13

    move-object/from16 v14, v21

    move/from16 v0, v22

    goto/16 :goto_69

    .line 897
    :catchall_138
    move-exception v0

    move-object v3, v4

    move-object v12, v13

    goto :goto_10b

    .line 812
    :cond_13c
    const/4 v11, 0x0

    const/4 v12, 0x0

    :try_start_13e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v19

    .line 813
    invoke-static {}, Lwq/facemask/TrackSignals;->gesturesEnabled()Z

    move-result v0
    :try_end_146
    .catchall {:try_start_13e .. :try_end_146} :catchall_397

    if-nez v0, :cond_161

    .line 814
    if-eqz v9, :cond_150

    .line 815
    :try_start_14a
    invoke-virtual {v9}, Lwq/facemask/GestureTracker;->close()V

    .line 816
    nop

    .line 817
    move-object v9, v11

    move-object v10, v9

    .line 819
    :cond_150
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 820
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 821
    move-wide/from16 v23, v7

    move-object v11, v9

    goto/16 :goto_1ca

    .line 897
    :catchall_15b
    move-exception v0

    move-object v3, v4

    move-object v7, v11

    move-object v12, v13

    goto/16 :goto_3e9

    .line 821
    :cond_161
    if-nez v9, :cond_1c7

    cmp-long v0, v19, v7

    if-ltz v0, :cond_1c7

    .line 822
    invoke-static {}, Lwq/facemask/TrackSignals;->gestureModelPath()Ljava/lang/String;

    move-result-object v0

    .line 823
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    const-wide/16 v23, 0x1388

    if-nez v6, :cond_17c

    .line 824
    const-string v0, "\u0420\u0458\u0420\u0455\u0420\u0491\u0420\u00b5\u0420\u00bb\u0421\u040a \u0420\u00b6\u0420\u00b5\u0421\u0403\u0421\u201a\u0420\u0455\u0420\u0406 \u0420\u0405\u0420\u00b5 \u0421\u0453\u0421\u0403\u0421\u201a\u0420\u00b0\u0420\u0405\u0420\u0455\u0420\u0406\u0420\u00bb\u0420\u00b5\u0420\u0405\u0420\u00b0"

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V
    :try_end_178
    .catchall {:try_start_14a .. :try_end_178} :catchall_15b

    .line 825
    add-long v23, v19, v23

    .line 826
    move-object v11, v9

    goto :goto_1ca

    .line 828
    :cond_17c
    :try_start_17c
    new-instance v6, Lwq/facemask/GestureTracker;

    iget-object v11, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)Landroid/view/ViewGroup;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v6, v11, v0}, Lwq/facemask/GestureTracker;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_18b
    .catchall {:try_start_17c .. :try_end_18b} :catchall_1a9

    .line 829
    :try_start_18b
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v9, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v9}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v9

    .line 830
    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 829
    invoke-static {v0, v9, v11}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 831
    const-string v0, "preview: gesture recognizer ready"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_1a2
    .catchall {:try_start_18b .. :try_end_1a2} :catchall_1a6

    .line 832
    move-object v11, v6

    move-wide/from16 v23, v7

    goto :goto_1ca

    :catchall_1a6
    move-exception v0

    move-object v9, v6

    goto :goto_1aa

    :catchall_1a9
    move-exception v0

    .line 833
    :goto_1aa
    :try_start_1aa
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 834
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "preview: gesture "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_1c3
    .catchall {:try_start_1aa .. :try_end_1c3} :catchall_138

    .line 835
    add-long v23, v19, v23

    move-object v11, v9

    goto :goto_1ca

    .line 839
    :cond_1c7
    move-wide/from16 v23, v7

    move-object v11, v9

    :goto_1ca
    :try_start_1ca
    iget-object v9, v14, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 840
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v26
    :try_end_1d0
    .catchall {:try_start_1ca .. :try_end_1d0} :catchall_38b

    .line 841
    nop

    .line 843
    const/4 v8, 0x0

    :try_start_1d2
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v0

    const/16 v28, 0x0

    const/16 v29, 0x0

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v30

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v31
    :try_end_1e8
    .catchall {:try_start_1d2 .. :try_end_1e8} :catchall_34d

    move-object v6, v9

    move-object/from16 v7, v21

    move-object/from16 v32, v9

    move v9, v0

    move-object/from16 v33, v10

    move/from16 v10, v28

    move-object/from16 v34, v11

    const/16 v25, 0x0

    move/from16 v11, v29

    const/16 v25, 0x0

    move/from16 v12, v30

    move-object/from16 v28, v3

    move-object v3, v13

    move/from16 v13, v31

    :try_start_201
    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    :try_end_204
    .catchall {:try_start_201 .. :try_end_204} :catchall_343

    .line 844
    move-object/from16 v13, v34

    if-eqz v13, :cond_250

    move-object/from16 v12, v33

    if-eqz v12, :cond_24a

    .line 845
    cmp-long v0, v19, v17

    if-ltz v0, :cond_244

    .line 848
    const/4 v8, 0x0

    :try_start_211
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v29
    :try_end_225
    .catchall {:try_start_211 .. :try_end_225} :catchall_23d

    move-object v6, v12

    move-object/from16 v7, v21

    move-object/from16 v35, v12

    move v12, v0

    move-object/from16 v30, v4

    move-object v4, v13

    move/from16 v13, v29

    :try_start_230
    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 849
    nop

    .line 850
    const-wide/16 v6, 0x96

    add-long v19, v19, v6

    const/4 v13, 0x1

    move-wide/from16 v17, v19

    const/4 v0, 0x1

    goto :goto_256

    .line 890
    :catchall_23d
    move-exception v0

    move-object/from16 v30, v4

    move-object v4, v13

    move-object v10, v12

    goto/16 :goto_354

    .line 845
    :cond_244
    move-object/from16 v30, v4

    move-object/from16 v35, v12

    move-object v4, v13

    goto :goto_255

    .line 844
    :cond_24a
    move-object/from16 v30, v4

    move-object/from16 v35, v12

    move-object v4, v13

    goto :goto_255

    :cond_250
    move-object/from16 v30, v4

    move-object v4, v13

    move-object/from16 v35, v33

    .line 855
    :goto_255
    const/4 v0, 0x0

    :goto_256
    iget-wide v6, v14, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    sub-long/2addr v6, v15

    long-to-float v6, v6

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v6, v7

    .line 859
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v7

    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v8
    :try_end_269
    .catchall {:try_start_230 .. :try_end_269} :catchall_33d

    move-object/from16 v13, v21

    :try_start_26b
    invoke-virtual {v3, v13, v7, v8, v6}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    .line 860
    const/4 v8, 0x0

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v12

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)I

    move-result v19
    :try_end_283
    .catchall {:try_start_26b .. :try_end_283} :catchall_339

    move-object/from16 v6, v32

    move-object v7, v13

    move-object/from16 v20, v13

    move/from16 v13, v19

    :try_start_28a
    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_28d
    .catchall {:try_start_28a .. :try_end_28d} :catchall_337

    .line 861
    if-eqz v0, :cond_2a5

    .line 863
    :try_start_28f
    iget-wide v6, v14, Lwq/facemask/LivePreview$Frame;->stampMs:J
    :try_end_291
    .catchall {:try_start_28f .. :try_end_291} :catchall_299

    move-object/from16 v10, v35

    :try_start_293
    invoke-virtual {v4, v10, v6, v7}, Lwq/facemask/GestureTracker;->detect(Landroid/graphics/Bitmap;J)Ljava/lang/String;
    :try_end_296
    .catchall {:try_start_293 .. :try_end_296} :catchall_297

    .line 864
    goto :goto_2a7

    :catchall_297
    move-exception v0

    goto :goto_29c

    :catchall_299
    move-exception v0

    move-object/from16 v10, v35

    .line 865
    :goto_29c
    :try_start_29c
    const-string v6, "gesture"

    invoke-static {v5, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 866
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    goto :goto_2a7

    .line 861
    :cond_2a5
    move-object/from16 v10, v35

    .line 869
    :goto_2a7
    invoke-static {}, Lwq/facemask/LandmarkTrace;->enabled()Z

    move-result v0

    if-eqz v0, :cond_2b5

    .line 870
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    move-object/from16 v6, v32

    # invokes: Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    goto :goto_2b7

    .line 869
    :cond_2b5
    move-object/from16 v6, v32

    .line 874
    :goto_2b7
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawHandDots(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 878
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v7, 0x0

    invoke-static {v0, v7}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;Z)V

    .line 879
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 880
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$23(Lwq/facemask/LivePreview;)J

    move-result-wide v6

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    invoke-static {v0, v6, v7}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;J)V

    .line 881
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 882
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$25(Lwq/facemask/LivePreview;)J

    move-result-wide v8

    sub-long v8, v6, v8

    const-wide/16 v11, 0x7d0

    cmp-long v0, v8, v11

    if-ltz v0, :cond_327

    .line 883
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6, v7}, Lwq/facemask/LivePreview;->access$26(Lwq/facemask/LivePreview;J)V

    .line 884
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, "preview: poses="

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$23(Lwq/facemask/LivePreview;)J

    move-result-wide v8

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 885
    const-string v8, " process="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sub-long v8, v6, v26

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 886
    const-string v8, " age="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v8, v14, Lwq/facemask/LivePreview$Frame;->stampMs:J

    sub-long/2addr v6, v8

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 884
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 887
    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 888
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_326
    .catchall {:try_start_29c .. :try_end_326} :catchall_335

    .line 890
    nop

    .line 760
    :cond_327
    move-object v6, v3

    move-object v9, v4

    move-object/from16 v14, v20

    move/from16 v0, v22

    move-wide/from16 v7, v23

    move-object/from16 v3, v28

    move-object/from16 v4, v30

    goto/16 :goto_69

    .line 890
    :catchall_335
    move-exception v0

    goto :goto_356

    :catchall_337
    move-exception v0

    goto :goto_340

    :catchall_339
    move-exception v0

    move-object/from16 v20, v13

    goto :goto_340

    :catchall_33d
    move-exception v0

    move-object/from16 v20, v21

    :goto_340
    move-object/from16 v10, v35

    goto :goto_356

    :catchall_343
    move-exception v0

    move-object/from16 v30, v4

    move-object/from16 v20, v21

    move-object/from16 v10, v33

    move-object/from16 v4, v34

    goto :goto_356

    :catchall_34d
    move-exception v0

    move-object/from16 v28, v3

    move-object/from16 v30, v4

    move-object v4, v11

    move-object v3, v13

    :goto_354
    move-object/from16 v20, v21

    .line 891
    :goto_356
    :try_start_356
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;Z)V

    .line 892
    const-string v6, "process"

    invoke-static {v5, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 893
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "preview: process "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 894
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;
    :try_end_375
    .catchall {:try_start_356 .. :try_end_375} :catchall_389

    const/4 v7, 0x0

    :try_start_376
    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v7}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    :try_end_379
    .catchall {:try_start_376 .. :try_end_379} :catchall_387

    move-object v6, v3

    move-object v9, v4

    move-object/from16 v14, v20

    move/from16 v0, v22

    move-wide/from16 v7, v23

    move-object/from16 v3, v28

    move-object/from16 v4, v30

    goto/16 :goto_69

    .line 897
    :catchall_387
    move-exception v0

    goto :goto_391

    :catchall_389
    move-exception v0

    goto :goto_390

    :catchall_38b
    move-exception v0

    move-object/from16 v30, v4

    move-object v4, v11

    move-object v3, v13

    :goto_390
    const/4 v7, 0x0

    :goto_391
    move-object v12, v3

    move-object v9, v4

    move-object/from16 v3, v30

    goto/16 :goto_3e9

    :catchall_397
    move-exception v0

    move-object v7, v11

    move-object v3, v13

    goto :goto_39e

    :catchall_39b
    move-exception v0

    move-object v3, v13

    const/4 v7, 0x0

    :goto_39e
    move-object v12, v3

    move-object v3, v4

    goto :goto_3e9

    :catchall_3a1
    move-exception v0

    const/4 v7, 0x0

    move-object v3, v4

    goto :goto_3dc

    .line 764
    :catch_3a5
    move-exception v0

    move-object/from16 v30, v4

    const/4 v7, 0x0

    .line 765
    nop

    .line 903
    :goto_3aa
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v7}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 904
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 905
    if-eqz v9, :cond_3ba

    .line 907
    :try_start_3b4
    invoke-virtual {v9}, Lwq/facemask/GestureTracker;->close()V
    :try_end_3b7
    .catchall {:try_start_3b4 .. :try_end_3b7} :catchall_3b8

    .line 908
    :goto_3b7
    goto :goto_3ba

    :catchall_3b8
    move-exception v0

    goto :goto_3b7

    .line 911
    :cond_3ba
    :goto_3ba
    if-eqz v6, :cond_3c7

    .line 913
    :try_start_3bc
    invoke-virtual {v6}, Lwq/facemask/MaskEngine;->close()V
    :try_end_3bf
    .catchall {:try_start_3bc .. :try_end_3bf} :catchall_3c0

    .line 914
    goto :goto_3c7

    :catchall_3c0
    move-exception v0

    move-object v2, v0

    .line 915
    move-object/from16 v3, v30

    invoke-static {v5, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 918
    :cond_3c7
    :goto_3c7
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 919
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto :goto_434

    .line 897
    :catchall_3d9
    move-exception v0

    move-object v3, v4

    const/4 v7, 0x0

    :goto_3dc
    move-object v12, v6

    goto :goto_3e9

    :catchall_3de
    move-exception v0

    move-object v3, v4

    const/4 v7, 0x0

    move-object v12, v6

    move-object v9, v7

    goto :goto_3e9

    :catchall_3e4
    move-exception v0

    move-object v3, v4

    const/4 v7, 0x0

    move-object v9, v7

    move-object v12, v9

    .line 898
    :goto_3e9
    :try_start_3e9
    const-string v2, "init"

    invoke-static {v5, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 899
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;Z)V

    .line 900
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v7}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 901
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$28(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_408
    .catchall {:try_start_3e9 .. :try_end_408} :catchall_438

    .line 903
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v7}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 904
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 905
    if-eqz v9, :cond_418

    .line 907
    :try_start_412
    invoke-virtual {v9}, Lwq/facemask/GestureTracker;->close()V
    :try_end_415
    .catchall {:try_start_412 .. :try_end_415} :catchall_416

    .line 908
    :goto_415
    goto :goto_418

    :catchall_416
    move-exception v0

    goto :goto_415

    .line 911
    :cond_418
    :goto_418
    if-eqz v12, :cond_423

    .line 913
    :try_start_41a
    invoke-virtual {v12}, Lwq/facemask/MaskEngine;->close()V
    :try_end_41d
    .catchall {:try_start_41a .. :try_end_41d} :catchall_41e

    .line 914
    goto :goto_423

    :catchall_41e
    move-exception v0

    move-object v2, v0

    .line 915
    invoke-static {v5, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 918
    :cond_423
    :goto_423
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 919
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_434
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 930
    return-void

    .line 902
    :catchall_438
    move-exception v0

    move-object v2, v0

    .line 903
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v7}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 904
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 905
    if-eqz v9, :cond_44a

    .line 907
    :try_start_444
    invoke-virtual {v9}, Lwq/facemask/GestureTracker;->close()V
    :try_end_447
    .catchall {:try_start_444 .. :try_end_447} :catchall_448

    .line 908
    :goto_447
    goto :goto_44a

    :catchall_448
    move-exception v0

    goto :goto_447

    .line 911
    :cond_44a
    :goto_44a
    if-eqz v12, :cond_455

    .line 913
    :try_start_44c
    invoke-virtual {v12}, Lwq/facemask/MaskEngine;->close()V
    :try_end_44f
    .catchall {:try_start_44c .. :try_end_44f} :catchall_450

    .line 914
    goto :goto_455

    :catchall_450
    move-exception v0

    move-object v4, v0

    .line 915
    invoke-static {v5, v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 918
    :cond_455
    :goto_455
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 919
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v4, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 929
    throw v2
.end method
