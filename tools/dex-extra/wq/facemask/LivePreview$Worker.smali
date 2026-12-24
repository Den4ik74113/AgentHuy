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

    .line 897
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 897
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 27

    .line 900
    move-object/from16 v1, p0

    const/4 v2, 0x0

    invoke-static {v2}, Landroid/os/Process;->setThreadPriority(I)V

    .line 903
    nop

    .line 904
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v3

    mul-int v0, v0, v3

    new-array v4, v0, [I

    .line 905
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    .line 907
    nop

    .line 908
    nop

    .line 909
    nop

    .line 911
    const/4 v13, 0x0

    :try_start_1f
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 917
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_29
    .catchall {:try_start_1f .. :try_end_29} :catchall_2bf

    .line 918
    :try_start_29
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)I

    move-result v0

    .line 919
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v5

    .line 917
    monitor-exit v3
    :try_end_36
    .catchall {:try_start_29 .. :try_end_36} :catchall_2bc

    .line 921
    :try_start_36
    invoke-static {v5}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v3

    .line 925
    const-string v5, "mediapipe"

    iput-object v5, v3, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 926
    new-instance v14, Lwq/facemask/MaskEngine;

    invoke-direct {v14, v3}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_43
    .catchall {:try_start_36 .. :try_end_43} :catchall_2bf

    .line 927
    :try_start_43
    iget-object v3, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v3, :cond_58

    iget-object v3, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_50

    goto :goto_58

    .line 928
    :cond_50
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 930
    :cond_58
    :goto_58
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v14}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 931
    nop

    .line 932
    const-wide/16 v5, 0x0

    const/4 v15, -0x1

    move v3, v0

    move-wide/from16 v16, v5

    const/4 v0, -0x1

    :goto_65
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v7

    if-nez v7, :cond_6f

    .line 1077
    goto/16 :goto_274

    .line 939
    :cond_6f
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_76
    .catchall {:try_start_43 .. :try_end_76} :catchall_2ba

    .line 940
    :try_start_76
    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)I

    move-result v8

    .line 941
    iget-object v9, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v9}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v9

    .line 939
    monitor-exit v7
    :try_end_83
    .catchall {:try_start_76 .. :try_end_83} :catchall_2b7

    .line 943
    if-eq v8, v3, :cond_118

    .line 944
    :try_start_85
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v18

    .line 945
    if-ne v8, v0, :cond_8f

    .line 946
    cmp-long v7, v18, v5

    if-ltz v7, :cond_118

    .line 947
    :cond_8f
    nop

    .line 948
    const-string v0, ""
    :try_end_92
    .catchall {:try_start_85 .. :try_end_92} :catchall_2ba

    .line 950
    :try_start_92
    invoke-static {v9}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v7

    .line 951
    const-string v9, "mediapipe"

    iput-object v9, v7, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 957
    invoke-virtual {v14, v7}, Lwq/facemask/MaskEngine;->applyConfig(Lwq/facemask/Config;)Z

    move-result v7
    :try_end_9e
    .catchall {:try_start_92 .. :try_end_9e} :catchall_ac

    .line 958
    if-nez v7, :cond_b9

    .line 959
    :try_start_a0
    iget-object v0, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-nez v0, :cond_a7

    const-string v0, ""

    goto :goto_a9

    :cond_a7
    iget-object v0, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_a9
    .catchall {:try_start_a0 .. :try_end_a9} :catchall_aa

    .line 961
    :goto_a9
    goto :goto_b9

    :catchall_aa
    move-exception v0

    goto :goto_ae

    :catchall_ac
    move-exception v0

    const/4 v7, 0x0

    .line 962
    :goto_ae
    :try_start_ae
    const-string v9, "facemask-preview"

    const-string v10, "config"

    invoke-static {v9, v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 963
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 965
    :cond_b9
    :goto_b9
    if-eqz v7, :cond_e1

    .line 966
    nop

    .line 967
    nop

    .line 968
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_c4
    .catchall {:try_start_ae .. :try_end_c4} :catchall_2ba

    .line 969
    :try_start_c4
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)I

    move-result v0

    if-ne v0, v8, :cond_d1

    .line 970
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;Z)V

    .line 968
    :cond_d1
    monitor-exit v3
    :try_end_d2
    .catchall {:try_start_c4 .. :try_end_d2} :catchall_de

    .line 973
    :try_start_d2
    const-string v0, "preview: mask config applied"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_d7
    .catchall {:try_start_d2 .. :try_end_d7} :catchall_2ba

    .line 974
    move-wide/from16 v20, v5

    move/from16 v19, v8

    const/16 v18, -0x1

    goto :goto_11e

    .line 968
    :catchall_de
    move-exception v0

    :try_start_df
    monitor-exit v3
    :try_end_e0
    .catchall {:try_start_df .. :try_end_e0} :catchall_de

    :try_start_e0
    throw v0

    .line 978
    :cond_e1
    nop

    .line 979
    const-wide/16 v5, 0x3e8

    add-long v18, v18, v5

    .line 980
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_ed
    .catchall {:try_start_e0 .. :try_end_ed} :catchall_2ba

    .line 981
    :try_start_ed
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)I

    move-result v6

    if-ne v6, v8, :cond_fb

    .line 982
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v7, 0x1

    invoke-static {v6, v7}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;Z)V

    .line 980
    :cond_fb
    monitor-exit v5
    :try_end_fc
    .catchall {:try_start_ed .. :try_end_fc} :catchall_115

    .line 985
    :try_start_fc
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "preview: config rejected "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_10e
    .catchall {:try_start_fc .. :try_end_10e} :catchall_2ba

    move-wide/from16 v20, v18

    move/from16 v19, v3

    move/from16 v18, v8

    goto :goto_11e

    .line 980
    :catchall_115
    move-exception v0

    :try_start_116
    monitor-exit v5
    :try_end_117
    .catchall {:try_start_116 .. :try_end_117} :catchall_115

    :try_start_117
    throw v0
    :try_end_118
    .catchall {:try_start_117 .. :try_end_118} :catchall_2ba

    .line 991
    :cond_118
    move/from16 v18, v0

    move/from16 v19, v3

    move-wide/from16 v20, v5

    :goto_11e
    :try_start_11e
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$23(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v0

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0xc8

    invoke-virtual {v0, v5, v6, v3}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwq/facemask/LivePreview$Frame;
    :try_end_12e
    .catch Ljava/lang/InterruptedException; {:try_start_11e .. :try_end_12e} :catch_26a
    .catchall {:try_start_11e .. :try_end_12e} :catchall_2ba

    .line 992
    nop

    .line 999
    if-nez v0, :cond_133

    .line 1000
    goto/16 :goto_2af

    .line 1002
    :cond_133
    :try_start_133
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v3

    if-nez v3, :cond_13d

    .line 1003
    goto/16 :goto_274

    .line 1005
    :cond_13d
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->suspended:Z
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)Z

    move-result v3

    if-eqz v3, :cond_14c

    .line 1009
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;Z)V

    .line 1010
    goto/16 :goto_2af

    .line 1017
    :cond_14c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v22

    .line 1018
    iget-object v3, v0, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 1019
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v24
    :try_end_156
    .catchall {:try_start_133 .. :try_end_156} :catchall_2ba

    .line 1021
    :try_start_156
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v6

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v9

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v10

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1027
    cmp-long v5, v22, v16

    if-ltz v5, :cond_182

    .line 1028
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    iget-wide v6, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    # invokes: Lwq/facemask/LivePreview;->offerGestureFrame([IJ)Z
    invoke-static {v5, v4, v6, v7}, Lwq/facemask/LivePreview;->access$25(Lwq/facemask/LivePreview;[IJ)Z

    move-result v5

    if-eqz v5, :cond_182

    .line 1029
    const-wide/16 v5, 0x96

    add-long v22, v22, v5

    move-wide/from16 v16, v22

    .line 1034
    :cond_182
    iget-wide v5, v0, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    sub-long/2addr v5, v11

    long-to-float v5, v5

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    .line 1037
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v6

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v7

    invoke-virtual {v14, v4, v6, v7, v5}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    .line 1038
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->showLayer:Z
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;)Z

    move-result v5

    if-eqz v5, :cond_1ce

    .line 1039
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v6

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v9

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v10

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1040
    invoke-static {}, Lwq/facemask/LandmarkTrace;->enabled()Z

    move-result v5

    if-eqz v5, :cond_1c3

    .line 1041
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V
    invoke-static {v5, v3}, Lwq/facemask/LivePreview;->access$26(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1045
    :cond_1c3
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawHandDots(Landroid/graphics/Bitmap;)V
    invoke-static {v5, v3}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1052
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v5, v3}, Lwq/facemask/LivePreview;->access$28(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1053
    goto :goto_1d3

    .line 1057
    :cond_1ce
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v3, v13}, Lwq/facemask/LivePreview;->access$28(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1059
    :goto_1d3
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v2}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;Z)V

    .line 1060
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$29(Lwq/facemask/LivePreview;)J

    move-result-wide v5

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    invoke-static {v3, v5, v6}, Lwq/facemask/LivePreview;->access$30(Lwq/facemask/LivePreview;J)V

    .line 1061
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 1062
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$31(Lwq/facemask/LivePreview;)J

    move-result-wide v7

    sub-long v7, v5, v7

    const-wide/16 v9, 0x7d0

    cmp-long v3, v7, v9

    if-ltz v3, :cond_2af

    .line 1063
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v5, v6}, Lwq/facemask/LivePreview;->access$32(Lwq/facemask/LivePreview;J)V

    .line 1064
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "preview: poses="

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$29(Lwq/facemask/LivePreview;)J

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1065
    const-string v7, " process="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sub-long v7, v5, v24

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "ms"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1066
    const-string v7, " age="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v7, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    sub-long/2addr v5, v7

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "ms"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1064
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1067
    const-string v3, "facemask-preview"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1068
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_23d
    .catchall {:try_start_156 .. :try_end_23d} :catchall_23e

    .line 1070
    goto :goto_2af

    :catchall_23e
    move-exception v0

    .line 1071
    :try_start_23f
    const-string v3, "facemask-preview"

    const-string v5, "process"

    invoke-static {v3, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1072
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "preview: process "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1073
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$28(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1074
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;Z)V

    move/from16 v0, v18

    move/from16 v3, v19

    move-wide/from16 v5, v20

    goto/16 :goto_65

    .line 992
    :catch_26a
    move-exception v0

    .line 994
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0
    :try_end_271
    .catchall {:try_start_23f .. :try_end_271} :catchall_2ba

    if-nez v0, :cond_2af

    .line 995
    nop

    .line 1083
    :goto_274
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 1084
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1085
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1086
    :try_start_283
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1085
    monitor-exit v3
    :try_end_28d
    .catchall {:try_start_283 .. :try_end_28d} :catchall_2ac

    .line 1088
    nop

    .line 1090
    :try_start_28e
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_291
    .catchall {:try_start_28e .. :try_end_291} :catchall_292

    .line 1091
    goto :goto_29a

    :catchall_292
    move-exception v0

    .line 1092
    const-string v2, "facemask-preview"

    const-string v3, "close"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1095
    :goto_29a
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1096
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto :goto_319

    .line 1085
    :catchall_2ac
    move-exception v0

    :try_start_2ad
    monitor-exit v3
    :try_end_2ae
    .catchall {:try_start_2ad .. :try_end_2ae} :catchall_2ac

    throw v0

    .line 932
    :cond_2af
    :goto_2af
    move/from16 v0, v18

    move/from16 v3, v19

    move-wide/from16 v5, v20

    goto/16 :goto_65

    .line 939
    :catchall_2b7
    move-exception v0

    :try_start_2b8
    monitor-exit v7
    :try_end_2b9
    .catchall {:try_start_2b8 .. :try_end_2b9} :catchall_2b7

    :try_start_2b9
    throw v0
    :try_end_2ba
    .catchall {:try_start_2b9 .. :try_end_2ba} :catchall_2ba

    .line 1077
    :catchall_2ba
    move-exception v0

    goto :goto_2c1

    .line 917
    :catchall_2bc
    move-exception v0

    :try_start_2bd
    monitor-exit v3
    :try_end_2be
    .catchall {:try_start_2bd .. :try_end_2be} :catchall_2bc

    :try_start_2be
    throw v0
    :try_end_2bf
    .catchall {:try_start_2be .. :try_end_2bf} :catchall_2bf

    .line 1077
    :catchall_2bf
    move-exception v0

    move-object v14, v13

    .line 1078
    :goto_2c1
    :try_start_2c1
    const-string v3, "facemask-preview"

    const-string v4, "init"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1079
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$33(Lwq/facemask/LivePreview;Z)V

    .line 1080
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$28(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1081
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$34(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2e1
    .catchall {:try_start_2c1 .. :try_end_2e1} :catchall_320

    .line 1083
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 1084
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1085
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1086
    :try_start_2f0
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1085
    monitor-exit v2
    :try_end_2fa
    .catchall {:try_start_2f0 .. :try_end_2fa} :catchall_31d

    .line 1088
    if-eqz v14, :cond_308

    .line 1090
    :try_start_2fc
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_2ff
    .catchall {:try_start_2fc .. :try_end_2ff} :catchall_300

    .line 1091
    goto :goto_308

    :catchall_300
    move-exception v0

    .line 1092
    const-string v2, "facemask-preview"

    const-string v3, "close"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1095
    :cond_308
    :goto_308
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1096
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_319
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1107
    return-void

    .line 1085
    :catchall_31d
    move-exception v0

    :try_start_31e
    monitor-exit v2
    :try_end_31f
    .catchall {:try_start_31e .. :try_end_31f} :catchall_31d

    throw v0

    .line 1082
    :catchall_320
    move-exception v0

    move-object v2, v0

    .line 1083
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 1084
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1085
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1086
    :try_start_331
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1085
    monitor-exit v3
    :try_end_33b
    .catchall {:try_start_331 .. :try_end_33b} :catchall_35e

    .line 1088
    if-eqz v14, :cond_349

    .line 1090
    :try_start_33d
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_340
    .catchall {:try_start_33d .. :try_end_340} :catchall_341

    .line 1091
    goto :goto_349

    :catchall_341
    move-exception v0

    .line 1092
    const-string v3, "facemask-preview"

    const-string v4, "close"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1095
    :cond_349
    :goto_349
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1096
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v4, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1106
    throw v2

    .line 1085
    :catchall_35e
    move-exception v0

    :try_start_35f
    monitor-exit v3
    :try_end_360
    .catchall {:try_start_35f .. :try_end_360} :catchall_35e

    throw v0
.end method
