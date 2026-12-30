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

    .line 936
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 936
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 28

    .line 939
    move-object/from16 v1, p0

    const/4 v2, 0x0

    invoke-static {v2}, Landroid/os/Process;->setThreadPriority(I)V

    .line 942
    nop

    .line 943
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v3

    mul-int v0, v0, v3

    new-array v4, v0, [I

    .line 944
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    .line 946
    nop

    .line 947
    nop

    .line 948
    nop

    .line 950
    const/4 v13, 0x0

    :try_start_1f
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 956
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_29
    .catchall {:try_start_1f .. :try_end_29} :catchall_2f5

    .line 957
    :try_start_29
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$23(Lwq/facemask/LivePreview;)I

    move-result v0

    .line 958
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v5

    .line 956
    monitor-exit v3
    :try_end_36
    .catchall {:try_start_29 .. :try_end_36} :catchall_2f2

    .line 960
    :try_start_36
    invoke-static {v5}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v3

    .line 964
    const-string v5, "mediapipe"

    iput-object v5, v3, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 965
    new-instance v14, Lwq/facemask/MaskEngine;

    invoke-direct {v14, v3}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_43
    .catchall {:try_start_36 .. :try_end_43} :catchall_2f5

    .line 966
    :try_start_43
    iget-object v3, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v3, :cond_58

    iget-object v3, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_50

    goto :goto_58

    .line 967
    :cond_50
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 969
    :cond_58
    :goto_58
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v14}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 970
    nop

    .line 971
    const-wide/16 v5, 0x0

    move v3, v0

    move-wide/from16 v16, v5

    const/4 v0, -0x1

    :goto_64
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v7

    if-nez v7, :cond_6e

    .line 1128
    goto/16 :goto_2a9

    .line 978
    :cond_6e
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_75
    .catchall {:try_start_43 .. :try_end_75} :catchall_2f0

    .line 979
    :try_start_75
    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$23(Lwq/facemask/LivePreview;)I

    move-result v8

    .line 980
    iget-object v9, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v9}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v9

    .line 978
    monitor-exit v7
    :try_end_82
    .catchall {:try_start_75 .. :try_end_82} :catchall_2ed

    .line 982
    if-eq v8, v3, :cond_117

    .line 983
    :try_start_84
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v18

    .line 984
    if-ne v8, v0, :cond_8e

    .line 985
    cmp-long v7, v18, v5

    if-ltz v7, :cond_117

    .line 986
    :cond_8e
    nop

    .line 987
    const-string v0, ""
    :try_end_91
    .catchall {:try_start_84 .. :try_end_91} :catchall_2f0

    .line 989
    :try_start_91
    invoke-static {v9}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v7

    .line 990
    const-string v9, "mediapipe"

    iput-object v9, v7, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 996
    invoke-virtual {v14, v7}, Lwq/facemask/MaskEngine;->applyConfig(Lwq/facemask/Config;)Z

    move-result v7
    :try_end_9d
    .catchall {:try_start_91 .. :try_end_9d} :catchall_ab

    .line 997
    if-nez v7, :cond_b8

    .line 998
    :try_start_9f
    iget-object v0, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-nez v0, :cond_a6

    const-string v0, ""

    goto :goto_a8

    :cond_a6
    iget-object v0, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_a8
    .catchall {:try_start_9f .. :try_end_a8} :catchall_a9

    .line 1000
    :goto_a8
    goto :goto_b8

    :catchall_a9
    move-exception v0

    goto :goto_ad

    :catchall_ab
    move-exception v0

    const/4 v7, 0x0

    .line 1001
    :goto_ad
    :try_start_ad
    const-string v9, "facemask-preview"

    const-string v10, "config"

    invoke-static {v9, v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1002
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1004
    :cond_b8
    :goto_b8
    if-eqz v7, :cond_e0

    .line 1005
    nop

    .line 1006
    nop

    .line 1007
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_c3
    .catchall {:try_start_ad .. :try_end_c3} :catchall_2f0

    .line 1008
    :try_start_c3
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$23(Lwq/facemask/LivePreview;)I

    move-result v0

    if-ne v0, v8, :cond_d0

    .line 1009
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$25(Lwq/facemask/LivePreview;Z)V

    .line 1007
    :cond_d0
    monitor-exit v3
    :try_end_d1
    .catchall {:try_start_c3 .. :try_end_d1} :catchall_dd

    .line 1012
    :try_start_d1
    const-string v0, "preview: mask config applied"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_d6
    .catchall {:try_start_d1 .. :try_end_d6} :catchall_2f0

    .line 1013
    move-wide/from16 v20, v5

    move/from16 v19, v8

    const/16 v18, -0x1

    goto :goto_11d

    .line 1007
    :catchall_dd
    move-exception v0

    :try_start_de
    monitor-exit v3
    :try_end_df
    .catchall {:try_start_de .. :try_end_df} :catchall_dd

    :try_start_df
    throw v0

    .line 1017
    :cond_e0
    nop

    .line 1018
    const-wide/16 v5, 0x3e8

    add-long v18, v18, v5

    .line 1019
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_ec
    .catchall {:try_start_df .. :try_end_ec} :catchall_2f0

    .line 1020
    :try_start_ec
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$23(Lwq/facemask/LivePreview;)I

    move-result v6

    if-ne v6, v8, :cond_fa

    .line 1021
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v7, 0x1

    invoke-static {v6, v7}, Lwq/facemask/LivePreview;->access$25(Lwq/facemask/LivePreview;Z)V

    .line 1019
    :cond_fa
    monitor-exit v5
    :try_end_fb
    .catchall {:try_start_ec .. :try_end_fb} :catchall_114

    .line 1024
    :try_start_fb
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "preview: config rejected "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_10d
    .catchall {:try_start_fb .. :try_end_10d} :catchall_2f0

    move-wide/from16 v20, v18

    move/from16 v19, v3

    move/from16 v18, v8

    goto :goto_11d

    .line 1019
    :catchall_114
    move-exception v0

    :try_start_115
    monitor-exit v5
    :try_end_116
    .catchall {:try_start_115 .. :try_end_116} :catchall_114

    :try_start_116
    throw v0
    :try_end_117
    .catchall {:try_start_116 .. :try_end_117} :catchall_2f0

    .line 1030
    :cond_117
    move/from16 v18, v0

    move/from16 v19, v3

    move-wide/from16 v20, v5

    :goto_11d
    :try_start_11d
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$26(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v0

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0xc8

    invoke-virtual {v0, v5, v6, v3}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lwq/facemask/LivePreview$Frame;
    :try_end_12e
    .catch Ljava/lang/InterruptedException; {:try_start_11d .. :try_end_12e} :catch_29f
    .catchall {:try_start_11d .. :try_end_12e} :catchall_2f0

    .line 1031
    nop

    .line 1038
    if-nez v3, :cond_133

    .line 1039
    goto/16 :goto_2e5

    .line 1041
    :cond_133
    :try_start_133
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_13d

    .line 1042
    goto/16 :goto_2a9

    .line 1044
    :cond_13d
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->suspended:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_14c

    .line 1048
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;Z)V

    .line 1049
    goto/16 :goto_2e5

    .line 1051
    :cond_14c
    iget v0, v3, Lwq/facemask/LivePreview$Frame;->generation:I

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->switchGeneration:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$10(Lwq/facemask/LivePreview;)I

    move-result v5

    if-eq v0, v5, :cond_15d

    .line 1053
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;Z)V

    .line 1054
    goto/16 :goto_2e5

    .line 1061
    :cond_15d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v22

    .line 1062
    move-object v5, v3

    iget-object v3, v5, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 1063
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v24
    :try_end_168
    .catchall {:try_start_133 .. :try_end_168} :catchall_2f0

    .line 1065
    :try_start_168
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v6

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v9

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v10
    :try_end_17a
    .catchall {:try_start_168 .. :try_end_17a} :catchall_270

    move-object v7, v5

    const/4 v5, 0x0

    move-object v8, v7

    const/4 v7, 0x0

    move-object/from16 v26, v8

    const/4 v8, 0x0

    move-object/from16 v15, v26

    :try_start_183
    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1071
    cmp-long v0, v22, v16

    if-ltz v0, :cond_19c

    .line 1072
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    iget-wide v5, v15, Lwq/facemask/LivePreview$Frame;->stampMs:J

    .line 1073
    iget v7, v15, Lwq/facemask/LivePreview$Frame;->generation:I

    .line 1072
    # invokes: Lwq/facemask/LivePreview;->offerGestureFrame([IJI)Z
    invoke-static {v0, v4, v5, v6, v7}, Lwq/facemask/LivePreview;->access$28(Lwq/facemask/LivePreview;[IJI)Z

    move-result v0

    .line 1073
    if-eqz v0, :cond_19c

    .line 1074
    const-wide/16 v5, 0x96

    add-long v22, v22, v5

    move-wide/from16 v16, v22

    .line 1079
    :cond_19c
    iget-wide v5, v15, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    sub-long/2addr v5, v11

    long-to-float v0, v5

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v0, v5

    .line 1082
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v5

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v6

    invoke-virtual {v14, v4, v5, v6, v0}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    .line 1083
    iget v0, v15, Lwq/facemask/LivePreview$Frame;->generation:I

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->switchGeneration:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$10(Lwq/facemask/LivePreview;)I

    move-result v5

    if-eq v0, v5, :cond_1c3

    .line 1086
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;Z)V

    .line 1087
    goto/16 :goto_2e5

    .line 1089
    :cond_1c3
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->showLayer:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_1fb

    .line 1090
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v6

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v9

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v10

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1091
    invoke-static {}, Lwq/facemask/LandmarkTrace;->enabled()Z

    move-result v0

    if-eqz v0, :cond_1ee

    .line 1092
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v3}, Lwq/facemask/LivePreview;->access$29(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1096
    :cond_1ee
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawHandDots(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v3}, Lwq/facemask/LivePreview;->access$30(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1103
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    iget v5, v15, Lwq/facemask/LivePreview$Frame;->generation:I

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;I)V
    invoke-static {v0, v3, v5}, Lwq/facemask/LivePreview;->access$31(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;I)V

    .line 1104
    goto :goto_202

    .line 1108
    :cond_1fb
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    iget v3, v15, Lwq/facemask/LivePreview$Frame;->generation:I

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;I)V
    invoke-static {v0, v13, v3}, Lwq/facemask/LivePreview;->access$31(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;I)V

    .line 1110
    :goto_202
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;Z)V

    .line 1111
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$32(Lwq/facemask/LivePreview;)J

    move-result-wide v5

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    invoke-static {v0, v5, v6}, Lwq/facemask/LivePreview;->access$33(Lwq/facemask/LivePreview;J)V

    .line 1112
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 1113
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$34(Lwq/facemask/LivePreview;)J

    move-result-wide v7

    sub-long v7, v5, v7

    const-wide/16 v9, 0x7d0

    cmp-long v0, v7, v9

    if-ltz v0, :cond_2e5

    .line 1114
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v5, v6}, Lwq/facemask/LivePreview;->access$35(Lwq/facemask/LivePreview;J)V

    .line 1115
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "preview: poses="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$32(Lwq/facemask/LivePreview;)J

    move-result-wide v7

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1116
    const-string v3, " process="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sub-long v7, v5, v24

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "ms"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1117
    const-string v3, " age="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v7, v15, Lwq/facemask/LivePreview$Frame;->stampMs:J

    sub-long/2addr v5, v7

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "ms"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1115
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1118
    const-string v3, "facemask-preview"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1119
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_26c
    .catchall {:try_start_183 .. :try_end_26c} :catchall_26e

    .line 1121
    goto/16 :goto_2e5

    :catchall_26e
    move-exception v0

    goto :goto_272

    :catchall_270
    move-exception v0

    move-object v15, v5

    .line 1122
    :goto_272
    :try_start_272
    const-string v3, "facemask-preview"

    const-string v5, "process"

    invoke-static {v3, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1123
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "preview: process "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1124
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    iget v3, v15, Lwq/facemask/LivePreview$Frame;->generation:I

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;I)V
    invoke-static {v0, v13, v3}, Lwq/facemask/LivePreview;->access$31(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;I)V

    .line 1125
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;Z)V

    move/from16 v0, v18

    move/from16 v3, v19

    move-wide/from16 v5, v20

    goto/16 :goto_64

    .line 1031
    :catch_29f
    move-exception v0

    .line 1033
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v0
    :try_end_2a6
    .catchall {:try_start_272 .. :try_end_2a6} :catchall_2f0

    if-nez v0, :cond_2e5

    .line 1034
    nop

    .line 1134
    :goto_2a9
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 1135
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1136
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1137
    :try_start_2b8
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1136
    monitor-exit v3
    :try_end_2c2
    .catchall {:try_start_2b8 .. :try_end_2c2} :catchall_2e2

    .line 1139
    nop

    .line 1141
    :try_start_2c3
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_2c6
    .catchall {:try_start_2c3 .. :try_end_2c6} :catchall_2c7

    .line 1142
    goto :goto_2cf

    :catchall_2c7
    move-exception v0

    .line 1143
    const-string v2, "facemask-preview"

    const-string v3, "close"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1146
    :goto_2cf
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1147
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto/16 :goto_355

    .line 1136
    :catchall_2e2
    move-exception v0

    :try_start_2e3
    monitor-exit v3
    :try_end_2e4
    .catchall {:try_start_2e3 .. :try_end_2e4} :catchall_2e2

    throw v0

    .line 971
    :cond_2e5
    :goto_2e5
    move/from16 v0, v18

    move/from16 v3, v19

    move-wide/from16 v5, v20

    goto/16 :goto_64

    .line 978
    :catchall_2ed
    move-exception v0

    :try_start_2ee
    monitor-exit v7
    :try_end_2ef
    .catchall {:try_start_2ee .. :try_end_2ef} :catchall_2ed

    :try_start_2ef
    throw v0
    :try_end_2f0
    .catchall {:try_start_2ef .. :try_end_2f0} :catchall_2f0

    .line 1128
    :catchall_2f0
    move-exception v0

    goto :goto_2f7

    .line 956
    :catchall_2f2
    move-exception v0

    :try_start_2f3
    monitor-exit v3
    :try_end_2f4
    .catchall {:try_start_2f3 .. :try_end_2f4} :catchall_2f2

    :try_start_2f4
    throw v0
    :try_end_2f5
    .catchall {:try_start_2f4 .. :try_end_2f5} :catchall_2f5

    .line 1128
    :catchall_2f5
    move-exception v0

    move-object v14, v13

    .line 1129
    :goto_2f7
    :try_start_2f7
    const-string v3, "facemask-preview"

    const-string v4, "init"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1130
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$36(Lwq/facemask/LivePreview;Z)V

    .line 1131
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->switchGeneration:I
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$10(Lwq/facemask/LivePreview;)I

    move-result v2

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;I)V
    invoke-static {v0, v13, v2}, Lwq/facemask/LivePreview;->access$31(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;I)V

    .line 1132
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$37(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_31d
    .catchall {:try_start_2f7 .. :try_end_31d} :catchall_35c

    .line 1134
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 1135
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1136
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1137
    :try_start_32c
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1136
    monitor-exit v2
    :try_end_336
    .catchall {:try_start_32c .. :try_end_336} :catchall_359

    .line 1139
    if-eqz v14, :cond_344

    .line 1141
    :try_start_338
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_33b
    .catchall {:try_start_338 .. :try_end_33b} :catchall_33c

    .line 1142
    goto :goto_344

    :catchall_33c
    move-exception v0

    .line 1143
    const-string v2, "facemask-preview"

    const-string v3, "close"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1146
    :cond_344
    :goto_344
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1147
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_355
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1158
    return-void

    .line 1136
    :catchall_359
    move-exception v0

    :try_start_35a
    monitor-exit v2
    :try_end_35b
    .catchall {:try_start_35a .. :try_end_35b} :catchall_359

    throw v0

    .line 1133
    :catchall_35c
    move-exception v0

    move-object v2, v0

    .line 1134
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 1135
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1136
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1137
    :try_start_36d
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1136
    monitor-exit v3
    :try_end_377
    .catchall {:try_start_36d .. :try_end_377} :catchall_39a

    .line 1139
    if-eqz v14, :cond_385

    .line 1141
    :try_start_379
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_37c
    .catchall {:try_start_379 .. :try_end_37c} :catchall_37d

    .line 1142
    goto :goto_385

    :catchall_37d
    move-exception v0

    .line 1143
    const-string v3, "facemask-preview"

    const-string v4, "close"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1146
    :cond_385
    :goto_385
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1147
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v4, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1157
    throw v2

    .line 1136
    :catchall_39a
    move-exception v0

    :try_start_39b
    monitor-exit v3
    :try_end_39c
    .catchall {:try_start_39b .. :try_end_39c} :catchall_39a

    throw v0
.end method
