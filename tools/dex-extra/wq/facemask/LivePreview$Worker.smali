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
.field private gestureBitmap:Landroid/graphics/Bitmap;

.field private gestures:Lwq/facemask/GestureTracker;

.field final synthetic this$0:Lwq/facemask/LivePreview;


# direct methods
.method private constructor <init>(Lwq/facemask/LivePreview;)V
    .registers 2

    .line 758
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 758
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method

.method private releaseGestures()V
    .registers 3

    .line 764
    iget-object v0, p0, Lwq/facemask/LivePreview$Worker;->gestures:Lwq/facemask/GestureTracker;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 766
    :try_start_5
    iget-object v0, p0, Lwq/facemask/LivePreview$Worker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->close()V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 767
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 769
    iput-object v1, p0, Lwq/facemask/LivePreview$Worker;->gestures:Lwq/facemask/GestureTracker;

    .line 771
    :cond_f
    iget-object v0, p0, Lwq/facemask/LivePreview$Worker;->gestureBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_25

    .line 773
    :try_start_13
    iget-object v0, p0, Lwq/facemask/LivePreview$Worker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_23

    .line 774
    iget-object v0, p0, Lwq/facemask/LivePreview$Worker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_20
    .catchall {:try_start_13 .. :try_end_20} :catchall_21

    goto :goto_22

    .line 776
    :catchall_21
    move-exception v0

    :goto_22
    nop

    .line 778
    :cond_23
    iput-object v1, p0, Lwq/facemask/LivePreview$Worker;->gestureBitmap:Landroid/graphics/Bitmap;

    .line 780
    :cond_25
    return-void
.end method


# virtual methods
.method public run()V
    .registers 33

    .line 784
    move-object/from16 v1, p0

    const-string v2, "ms"

    const-string v3, "mediapipe"

    const-string v4, "close"

    const-string v5, "facemask-preview"

    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 785
    nop

    .line 786
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v6

    mul-int v0, v0, v6

    new-array v7, v0, [I

    .line 787
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 788
    nop

    .line 789
    nop

    .line 790
    nop

    .line 792
    const/4 v8, 0x0

    :try_start_27
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 798
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v0

    .line 799
    iget-object v9, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v9}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v9

    .line 803
    iput-object v3, v9, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 804
    new-instance v10, Lwq/facemask/MaskEngine;

    invoke-direct {v10, v9}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_41
    .catchall {:try_start_27 .. :try_end_41} :catchall_37a

    .line 805
    :try_start_41
    iget-object v9, v10, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_43
    .catchall {:try_start_41 .. :try_end_43} :catchall_375

    if-eqz v9, :cond_5b

    :try_start_45
    iget-object v9, v10, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_4e

    goto :goto_5b

    .line 806
    :cond_4e
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v2, v10, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_56
    .catchall {:try_start_45 .. :try_end_56} :catchall_56

    .line 952
    :catchall_56
    move-exception v0

    move-object v6, v8

    move-object v8, v10

    goto/16 :goto_37c

    .line 808
    :cond_5b
    :goto_5b
    :try_start_5b
    iget-object v9, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v9, v10}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 809
    nop

    .line 810
    const-wide/16 v11, 0x0

    move-wide/from16 v16, v11

    :goto_65
    iget-object v9, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v9}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v9
    :try_end_6b
    .catchall {:try_start_5b .. :try_end_6b} :catchall_375

    if-nez v9, :cond_71

    .line 952
    move-object v6, v8

    move-object v3, v10

    goto/16 :goto_34f

    .line 813
    :cond_71
    :try_start_71
    iget-object v9, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v9}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v9

    sget-object v13, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-object/from16 v18, v7

    const-wide/16 v6, 0xc8

    invoke-virtual {v9, v6, v7, v13}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lwq/facemask/LivePreview$Frame;
    :try_end_83
    .catch Ljava/lang/InterruptedException; {:try_start_71 .. :try_end_83} :catch_34b
    .catchall {:try_start_71 .. :try_end_83} :catchall_375

    .line 814
    nop

    .line 817
    if-nez v6, :cond_89

    .line 818
    move-object/from16 v7, v18

    goto :goto_65

    .line 820
    :cond_89
    :try_start_89
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v7

    if-nez v7, :cond_95

    .line 821
    move-object v6, v8

    move-object v3, v10

    goto/16 :goto_34f

    .line 827
    :cond_95
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v7
    :try_end_9b
    .catchall {:try_start_89 .. :try_end_9b} :catchall_375

    if-eq v7, v0, :cond_f3

    .line 828
    :try_start_9d
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v7

    .line 829
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v0
    :try_end_a9
    .catchall {:try_start_9d .. :try_end_a9} :catchall_56

    .line 830
    nop

    .line 832
    :try_start_aa
    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 833
    iput-object v3, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 839
    invoke-virtual {v10, v0}, Lwq/facemask/MaskEngine;->applyConfig(Lwq/facemask/Config;)Z

    move-result v0

    if-eqz v0, :cond_bc

    .line 840
    const-string v0, "preview: mask config applied"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 841
    goto :goto_f0

    .line 842
    :cond_bc
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v9, "preview: config rejected "

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 843
    iget-object v9, v10, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-nez v9, :cond_ca

    const-string v9, ""

    goto :goto_cc

    :cond_ca
    iget-object v9, v10, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    :goto_cc
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 842
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_d7
    .catchall {:try_start_aa .. :try_end_d7} :catchall_d8

    .line 845
    goto :goto_f0

    :catchall_d8
    move-exception v0

    .line 846
    :try_start_d9
    const-string v9, "config"

    invoke-static {v5, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 847
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v13, "preview: config failed "

    invoke-direct {v9, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_f0
    .catchall {:try_start_d9 .. :try_end_f0} :catchall_56

    .line 855
    :goto_f0
    move/from16 v19, v7

    goto :goto_f5

    .line 827
    :cond_f3
    move/from16 v19, v0

    .line 855
    :goto_f5
    :try_start_f5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v20

    .line 856
    invoke-static {}, Lwq/facemask/TrackSignals;->gesturesEnabled()Z

    move-result v0
    :try_end_fd
    .catchall {:try_start_f5 .. :try_end_fd} :catchall_375

    const-string v22, "preview: gesture failed, retry in 2s"

    const-wide/16 v23, 0x7d0

    if-nez v0, :cond_10e

    .line 857
    :try_start_103
    invoke-direct {v1}, Lwq/facemask/LivePreview$Worker;->releaseGestures()V

    .line 858
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 859
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V
    :try_end_10c
    .catchall {:try_start_103 .. :try_end_10c} :catchall_56

    .line 860
    goto/16 :goto_196

    :cond_10e
    :try_start_10e
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->gestures:Lwq/facemask/GestureTracker;
    :try_end_110
    .catchall {:try_start_10e .. :try_end_110} :catchall_375

    if-eqz v0, :cond_12b

    :try_start_112
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->isFailed()Z

    move-result v0

    if-eqz v0, :cond_12b

    .line 861
    invoke-direct {v1}, Lwq/facemask/LivePreview$Worker;->releaseGestures()V

    .line 862
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 863
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 864
    add-long v11, v20, v23

    .line 865
    invoke-static/range {v22 .. v22}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_128
    .catchall {:try_start_112 .. :try_end_128} :catchall_56

    .line 866
    move-wide/from16 v25, v11

    goto :goto_198

    :cond_12b
    :try_start_12b
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->gestures:Lwq/facemask/GestureTracker;
    :try_end_12d
    .catchall {:try_start_12b .. :try_end_12d} :catchall_375

    if-nez v0, :cond_196

    cmp-long v0, v20, v11

    if-ltz v0, :cond_196

    .line 867
    :try_start_133
    invoke-static {}, Lwq/facemask/TrackSignals;->gestureModelPath()Ljava/lang/String;

    move-result-object v0

    .line 868
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    const-wide/16 v25, 0x1388

    if-nez v7, :cond_149

    .line 869
    const-string v0, "\u043c\u043e\u0434\u0435\u043b\u044c \u0436\u0435\u0441\u0442\u043e\u0432 \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430"

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V
    :try_end_144
    .catchall {:try_start_133 .. :try_end_144} :catchall_56

    .line 870
    add-long v11, v20, v25

    .line 871
    move-wide/from16 v25, v11

    goto :goto_198

    .line 873
    :cond_149
    :try_start_149
    new-instance v7, Lwq/facemask/GestureTracker;

    iget-object v9, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;
    invoke-static {v9}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)Landroid/view/ViewGroup;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v7, v9, v0}, Lwq/facemask/GestureTracker;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v7, v1, Lwq/facemask/LivePreview$Worker;->gestures:Lwq/facemask/GestureTracker;

    .line 874
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v7

    .line 875
    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 874
    invoke-static {v0, v7, v9}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v1, Lwq/facemask/LivePreview$Worker;->gestureBitmap:Landroid/graphics/Bitmap;

    .line 876
    const-string v0, "preview: gesture recognizer ready"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_173
    .catchall {:try_start_149 .. :try_end_173} :catchall_174

    .line 877
    goto :goto_196

    :catchall_174
    move-exception v0

    .line 878
    :try_start_175
    invoke-direct {v1}, Lwq/facemask/LivePreview$Worker;->releaseGestures()V

    .line 879
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 880
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "preview: gesture "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_191
    .catchall {:try_start_175 .. :try_end_191} :catchall_56

    .line 881
    add-long v11, v20, v25

    move-wide/from16 v25, v11

    goto :goto_198

    .line 885
    :cond_196
    :goto_196
    move-wide/from16 v25, v11

    :goto_198
    move-object v7, v6

    :try_start_199
    iget-object v6, v7, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 886
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v27
    :try_end_19f
    .catchall {:try_start_199 .. :try_end_19f} :catchall_375

    .line 887
    nop

    .line 889
    :try_start_1a0
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v9

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v12

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v13
    :try_end_1b2
    .catchall {:try_start_1a0 .. :try_end_1b2} :catchall_30f

    move-object v11, v8

    const/4 v8, 0x0

    move-object/from16 v29, v10

    const/4 v10, 0x0

    move-object/from16 v30, v11

    const/4 v11, 0x0

    move-object/from16 v31, v3

    move-object/from16 v3, v29

    move-wide/from16 v29, v14

    move-object v14, v7

    move-object/from16 v7, v18

    :try_start_1c3
    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move-object v15, v6

    .line 890
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->gestures:Lwq/facemask/GestureTracker;

    if-eqz v0, :cond_1f7

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->gestureBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1f7

    .line 891
    cmp-long v0, v20, v16

    if-ltz v0, :cond_1f7

    .line 894
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->gestureBitmap:Landroid/graphics/Bitmap;

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v9

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v12

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v13

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 895
    nop

    .line 896
    const-wide/16 v8, 0x96

    add-long v20, v20, v8

    const/4 v6, 0x1

    move-wide/from16 v16, v20

    const/4 v0, 0x1

    goto :goto_1f8

    .line 901
    :cond_1f7
    const/4 v0, 0x0

    :goto_1f8
    iget-wide v8, v14, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    sub-long v8, v8, v29

    long-to-float v6, v8

    const/high16 v8, 0x447a0000    # 1000.0f

    div-float/2addr v6, v8

    .line 904
    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v8

    iget-object v9, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v9}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v9

    invoke-virtual {v3, v7, v8, v9, v6}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    .line 905
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v9

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v12

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v13

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v6, v15

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_228
    .catchall {:try_start_1c3 .. :try_end_228} :catchall_30b

    .line 906
    if-eqz v0, :cond_271

    .line 908
    :try_start_22a
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->gestures:Lwq/facemask/GestureTracker;

    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->gestureBitmap:Landroid/graphics/Bitmap;

    iget-wide v9, v14, Lwq/facemask/LivePreview$Frame;->stampMs:J

    invoke-virtual {v0, v8, v9, v10}, Lwq/facemask/GestureTracker;->detect(Landroid/graphics/Bitmap;J)Ljava/lang/String;
    :try_end_233
    .catchall {:try_start_22a .. :try_end_233} :catchall_234

    .line 909
    goto :goto_24f

    :catchall_234
    move-exception v0

    .line 910
    :try_start_235
    const-string v8, "gesture"

    invoke-static {v5, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 911
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "gesture "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 912
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 914
    :goto_24f
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->isFailed()Z

    move-result v0

    if-eqz v0, :cond_271

    .line 915
    invoke-direct {v1}, Lwq/facemask/LivePreview$Worker;->releaseGestures()V

    .line 916
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 917
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 918
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8
    :try_end_264
    .catchall {:try_start_235 .. :try_end_264} :catchall_30b

    add-long v8, v8, v23

    .line 919
    :try_start_266
    invoke-static/range {v22 .. v22}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_269
    .catchall {:try_start_266 .. :try_end_269} :catchall_26b

    move-wide v11, v8

    goto :goto_273

    .line 945
    :catchall_26b
    move-exception v0

    move-object/from16 v18, v7

    move-wide v11, v8

    goto/16 :goto_317

    .line 922
    :cond_271
    move-wide/from16 v11, v25

    :goto_273
    :try_start_273
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->showLayer:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_28b

    .line 923
    invoke-static {}, Lwq/facemask/LandmarkTrace;->enabled()Z

    move-result v0

    if-eqz v0, :cond_286

    .line 924
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 928
    :cond_286
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawHandDots(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 933
    :cond_28b
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v8, 0x0

    invoke-static {v0, v8}, Lwq/facemask/LivePreview;->access$23(Lwq/facemask/LivePreview;Z)V

    .line 934
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 935
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$25(Lwq/facemask/LivePreview;)J

    move-result-wide v8

    const-wide/16 v20, 0x1

    add-long v8, v8, v20

    invoke-static {v0, v8, v9}, Lwq/facemask/LivePreview;->access$26(Lwq/facemask/LivePreview;J)V

    .line 936
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 937
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;)J

    move-result-wide v20

    sub-long v20, v8, v20

    cmp-long v0, v20, v23

    if-ltz v0, :cond_2f9

    .line 938
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v8, v9}, Lwq/facemask/LivePreview;->access$28(Lwq/facemask/LivePreview;J)V

    .line 939
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "preview: poses="

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;
    :try_end_2c1
    .catchall {:try_start_273 .. :try_end_2c1} :catchall_307

    move-object/from16 v18, v7

    :try_start_2c3
    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$25(Lwq/facemask/LivePreview;)J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 940
    const-string v6, " process="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sub-long v6, v8, v27

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 941
    const-string v6, " age="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v6, v14, Lwq/facemask/LivePreview$Frame;->stampMs:J

    sub-long/2addr v8, v6

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 939
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 942
    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 943
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_2f6
    .catchall {:try_start_2c3 .. :try_end_2f6} :catchall_2f7

    .line 945
    goto :goto_2fb

    :catchall_2f7
    move-exception v0

    goto :goto_317

    .line 937
    :cond_2f9
    move-object/from16 v18, v7

    .line 810
    :goto_2fb
    move-object v10, v3

    move-object/from16 v7, v18

    move/from16 v0, v19

    move-wide/from16 v14, v29

    move-object/from16 v3, v31

    const/4 v8, 0x0

    goto/16 :goto_65

    .line 945
    :catchall_307
    move-exception v0

    move-object/from16 v18, v7

    goto :goto_317

    :catchall_30b
    move-exception v0

    move-object/from16 v18, v7

    goto :goto_315

    :catchall_30f
    move-exception v0

    move-object/from16 v31, v3

    move-object v3, v10

    move-wide/from16 v29, v14

    :goto_315
    move-wide/from16 v11, v25

    .line 946
    :goto_317
    :try_start_317
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v8, 0x0

    invoke-static {v6, v8}, Lwq/facemask/LivePreview;->access$23(Lwq/facemask/LivePreview;Z)V

    .line 947
    const-string v6, "process"

    invoke-static {v5, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 948
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "preview: process "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 949
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;
    :try_end_336
    .catchall {:try_start_317 .. :try_end_336} :catchall_348

    const/4 v6, 0x0

    :try_start_337
    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    :try_end_33a
    .catchall {:try_start_337 .. :try_end_33a} :catchall_346

    move-object v10, v3

    move-object v8, v6

    move-object/from16 v7, v18

    move/from16 v0, v19

    move-wide/from16 v14, v29

    move-object/from16 v3, v31

    goto/16 :goto_65

    .line 952
    :catchall_346
    move-exception v0

    goto :goto_378

    :catchall_348
    move-exception v0

    const/4 v6, 0x0

    goto :goto_378

    .line 814
    :catch_34b
    move-exception v0

    move-object v6, v8

    move-object v3, v10

    .line 815
    nop

    .line 958
    :goto_34f
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 959
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 960
    invoke-direct {v1}, Lwq/facemask/LivePreview$Worker;->releaseGestures()V

    .line 961
    nop

    .line 963
    :try_start_35b
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_35e
    .catchall {:try_start_35b .. :try_end_35e} :catchall_35f

    .line 964
    goto :goto_363

    :catchall_35f
    move-exception v0

    .line 965
    invoke-static {v5, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 968
    :goto_363
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 969
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto :goto_3c1

    .line 952
    :catchall_375
    move-exception v0

    move-object v6, v8

    move-object v3, v10

    :goto_378
    move-object v8, v3

    goto :goto_37c

    :catchall_37a
    move-exception v0

    move-object v6, v8

    .line 953
    :goto_37c
    :try_start_37c
    const-string v2, "init"

    invoke-static {v5, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 954
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$29(Lwq/facemask/LivePreview;Z)V

    .line 955
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 956
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$30(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_39b
    .catchall {:try_start_37c .. :try_end_39b} :catchall_3c5

    .line 958
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 959
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 960
    invoke-direct {v1}, Lwq/facemask/LivePreview$Worker;->releaseGestures()V

    .line 961
    if-eqz v8, :cond_3b0

    .line 963
    :try_start_3a8
    invoke-virtual {v8}, Lwq/facemask/MaskEngine;->close()V
    :try_end_3ab
    .catchall {:try_start_3a8 .. :try_end_3ab} :catchall_3ac

    .line 964
    goto :goto_3b0

    :catchall_3ac
    move-exception v0

    .line 965
    invoke-static {v5, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 968
    :cond_3b0
    :goto_3b0
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 969
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_3c1
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 980
    return-void

    .line 957
    :catchall_3c5
    move-exception v0

    move-object v2, v0

    .line 958
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 959
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 960
    invoke-direct {v1}, Lwq/facemask/LivePreview$Worker;->releaseGestures()V

    .line 961
    if-eqz v8, :cond_3dc

    .line 963
    :try_start_3d4
    invoke-virtual {v8}, Lwq/facemask/MaskEngine;->close()V
    :try_end_3d7
    .catchall {:try_start_3d4 .. :try_end_3d7} :catchall_3d8

    .line 964
    goto :goto_3dc

    :catchall_3d8
    move-exception v0

    .line 965
    invoke-static {v5, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 968
    :cond_3dc
    :goto_3dc
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 969
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v4, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 979
    throw v2
.end method
