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

    .line 863
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 863
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 27

    .line 866
    move-object/from16 v1, p0

    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 867
    nop

    .line 868
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v2

    mul-int v0, v0, v2

    new-array v3, v0, [I

    .line 869
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    .line 871
    nop

    .line 872
    nop

    .line 873
    nop

    .line 875
    const/4 v12, 0x0

    const/4 v13, 0x0

    :try_start_20
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 881
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2
    :try_end_2a
    .catchall {:try_start_20 .. :try_end_2a} :catchall_2ab

    .line 882
    :try_start_2a
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)I

    move-result v0

    .line 883
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v4

    .line 881
    monitor-exit v2
    :try_end_37
    .catchall {:try_start_2a .. :try_end_37} :catchall_2a8

    .line 885
    :try_start_37
    invoke-static {v4}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v2

    .line 889
    const-string v4, "mediapipe"

    iput-object v4, v2, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 890
    new-instance v14, Lwq/facemask/MaskEngine;

    invoke-direct {v14, v2}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_44
    .catchall {:try_start_37 .. :try_end_44} :catchall_2ab

    .line 891
    :try_start_44
    iget-object v2, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v2, :cond_59

    iget-object v2, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_51

    goto :goto_59

    .line 892
    :cond_51
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v2, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 894
    :cond_59
    :goto_59
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v2, v14}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 895
    nop

    .line 896
    const-wide/16 v4, 0x0

    const/4 v15, -0x1

    move v2, v0

    move-wide/from16 v16, v4

    const/4 v0, -0x1

    :goto_66
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v6

    if-nez v6, :cond_70

    .line 1028
    goto/16 :goto_260

    .line 903
    :cond_70
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v6

    monitor-enter v6
    :try_end_77
    .catchall {:try_start_44 .. :try_end_77} :catchall_2a6

    .line 904
    :try_start_77
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)I

    move-result v7

    .line 905
    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v8

    .line 903
    monitor-exit v6
    :try_end_84
    .catchall {:try_start_77 .. :try_end_84} :catchall_2a3

    .line 907
    if-eq v7, v2, :cond_119

    .line 908
    :try_start_86
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v18

    .line 909
    if-ne v7, v0, :cond_90

    .line 910
    cmp-long v6, v18, v4

    if-ltz v6, :cond_119

    .line 911
    :cond_90
    nop

    .line 912
    const-string v0, ""
    :try_end_93
    .catchall {:try_start_86 .. :try_end_93} :catchall_2a6

    .line 914
    :try_start_93
    invoke-static {v8}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v6

    .line 915
    const-string v8, "mediapipe"

    iput-object v8, v6, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 921
    invoke-virtual {v14, v6}, Lwq/facemask/MaskEngine;->applyConfig(Lwq/facemask/Config;)Z

    move-result v6
    :try_end_9f
    .catchall {:try_start_93 .. :try_end_9f} :catchall_ad

    .line 922
    if-nez v6, :cond_ba

    .line 923
    :try_start_a1
    iget-object v0, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-nez v0, :cond_a8

    const-string v0, ""

    goto :goto_aa

    :cond_a8
    iget-object v0, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_aa
    .catchall {:try_start_a1 .. :try_end_aa} :catchall_ab

    .line 925
    :goto_aa
    goto :goto_ba

    :catchall_ab
    move-exception v0

    goto :goto_af

    :catchall_ad
    move-exception v0

    const/4 v6, 0x0

    .line 926
    :goto_af
    :try_start_af
    const-string v8, "facemask-preview"

    const-string v9, "config"

    invoke-static {v8, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 927
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 929
    :cond_ba
    :goto_ba
    if-eqz v6, :cond_e2

    .line 930
    nop

    .line 931
    nop

    .line 932
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2
    :try_end_c5
    .catchall {:try_start_af .. :try_end_c5} :catchall_2a6

    .line 933
    :try_start_c5
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)I

    move-result v0

    if-ne v0, v7, :cond_d2

    .line 934
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v12}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;Z)V

    .line 932
    :cond_d2
    monitor-exit v2
    :try_end_d3
    .catchall {:try_start_c5 .. :try_end_d3} :catchall_df

    .line 937
    :try_start_d3
    const-string v0, "preview: mask config applied"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_d8
    .catchall {:try_start_d3 .. :try_end_d8} :catchall_2a6

    .line 938
    move-wide/from16 v20, v4

    move/from16 v19, v7

    const/16 v18, -0x1

    goto :goto_11f

    .line 932
    :catchall_df
    move-exception v0

    :try_start_e0
    monitor-exit v2
    :try_end_e1
    .catchall {:try_start_e0 .. :try_end_e1} :catchall_df

    :try_start_e1
    throw v0

    .line 942
    :cond_e2
    nop

    .line 943
    const-wide/16 v4, 0x3e8

    add-long v18, v18, v4

    .line 944
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4
    :try_end_ee
    .catchall {:try_start_e1 .. :try_end_ee} :catchall_2a6

    .line 945
    :try_start_ee
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)I

    move-result v5

    if-ne v5, v7, :cond_fc

    .line 946
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v6, 0x1

    invoke-static {v5, v6}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;Z)V

    .line 944
    :cond_fc
    monitor-exit v4
    :try_end_fd
    .catchall {:try_start_ee .. :try_end_fd} :catchall_116

    .line 949
    :try_start_fd
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "preview: config rejected "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_10f
    .catchall {:try_start_fd .. :try_end_10f} :catchall_2a6

    move-wide/from16 v20, v18

    move/from16 v19, v2

    move/from16 v18, v7

    goto :goto_11f

    .line 944
    :catchall_116
    move-exception v0

    :try_start_117
    monitor-exit v4
    :try_end_118
    .catchall {:try_start_117 .. :try_end_118} :catchall_116

    :try_start_118
    throw v0
    :try_end_119
    .catchall {:try_start_118 .. :try_end_119} :catchall_2a6

    .line 955
    :cond_119
    move/from16 v18, v0

    move/from16 v19, v2

    move-wide/from16 v20, v4

    :goto_11f
    :try_start_11f
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$23(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0xc8

    invoke-virtual {v0, v4, v5, v2}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwq/facemask/LivePreview$Frame;
    :try_end_12f
    .catch Ljava/lang/InterruptedException; {:try_start_11f .. :try_end_12f} :catch_256
    .catchall {:try_start_11f .. :try_end_12f} :catchall_2a6

    .line 956
    nop

    .line 963
    if-nez v0, :cond_134

    .line 964
    goto/16 :goto_29b

    .line 966
    :cond_134
    :try_start_134
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v2

    if-nez v2, :cond_13e

    .line 967
    goto/16 :goto_260

    .line 974
    :cond_13e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v22

    .line 975
    iget-object v2, v0, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 976
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v24
    :try_end_148
    .catchall {:try_start_134 .. :try_end_148} :catchall_2a6

    .line 978
    :try_start_148
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v5

    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v8

    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v9

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 984
    cmp-long v4, v22, v16

    if-ltz v4, :cond_174

    .line 985
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    iget-wide v5, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    # invokes: Lwq/facemask/LivePreview;->offerGestureFrame([IJ)Z
    invoke-static {v4, v3, v5, v6}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;[IJ)Z

    move-result v4

    if-eqz v4, :cond_174

    .line 986
    const-wide/16 v4, 0x96

    add-long v22, v22, v4

    move-wide/from16 v16, v22

    .line 991
    :cond_174
    iget-wide v4, v0, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    sub-long/2addr v4, v10

    long-to-float v4, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    .line 994
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v5

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v6

    invoke-virtual {v14, v3, v5, v6, v4}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    .line 995
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v5

    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v8

    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v9

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 996
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->showLayer:Z
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;)Z

    move-result v4

    if-eqz v4, :cond_1ba

    .line 997
    invoke-static {}, Lwq/facemask/LandmarkTrace;->enabled()Z

    move-result v4

    if-eqz v4, :cond_1b5

    .line 998
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V
    invoke-static {v4, v2}, Lwq/facemask/LivePreview;->access$25(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1002
    :cond_1b5
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawHandDots(Landroid/graphics/Bitmap;)V
    invoke-static {v4, v2}, Lwq/facemask/LivePreview;->access$26(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1009
    :cond_1ba
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v4, v2}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1010
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v2, v12}, Lwq/facemask/LivePreview;->access$28(Lwq/facemask/LivePreview;Z)V

    .line 1011
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$29(Lwq/facemask/LivePreview;)J

    move-result-wide v4

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    invoke-static {v2, v4, v5}, Lwq/facemask/LivePreview;->access$30(Lwq/facemask/LivePreview;J)V

    .line 1012
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 1013
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$31(Lwq/facemask/LivePreview;)J

    move-result-wide v6

    sub-long v6, v4, v6

    const-wide/16 v8, 0x7d0

    cmp-long v2, v6, v8

    if-ltz v2, :cond_29b

    .line 1014
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v2, v4, v5}, Lwq/facemask/LivePreview;->access$32(Lwq/facemask/LivePreview;J)V

    .line 1015
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "preview: poses="

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$29(Lwq/facemask/LivePreview;)J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1016
    const-string v6, " process="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-long v6, v4, v24

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "ms"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1017
    const-string v6, " age="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v6, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    sub-long/2addr v4, v6

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1015
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1018
    const-string v2, "facemask-preview"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1019
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_229
    .catchall {:try_start_148 .. :try_end_229} :catchall_22a

    .line 1021
    goto :goto_29b

    :catchall_22a
    move-exception v0

    .line 1022
    :try_start_22b
    const-string v2, "facemask-preview"

    const-string v4, "process"

    invoke-static {v2, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1023
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "preview: process "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1024
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1025
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v12}, Lwq/facemask/LivePreview;->access$28(Lwq/facemask/LivePreview;Z)V

    move/from16 v0, v18

    move/from16 v2, v19

    move-wide/from16 v4, v20

    goto/16 :goto_66

    .line 956
    :catch_256
    move-exception v0

    .line 958
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0
    :try_end_25d
    .catchall {:try_start_22b .. :try_end_25d} :catchall_2a6

    if-nez v0, :cond_29b

    .line 959
    nop

    .line 1034
    :goto_260
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 1035
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1036
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1037
    :try_start_26f
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1036
    monitor-exit v2
    :try_end_279
    .catchall {:try_start_26f .. :try_end_279} :catchall_298

    .line 1039
    nop

    .line 1041
    :try_start_27a
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_27d
    .catchall {:try_start_27a .. :try_end_27d} :catchall_27e

    .line 1042
    goto :goto_286

    :catchall_27e
    move-exception v0

    .line 1043
    const-string v2, "facemask-preview"

    const-string v3, "close"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1046
    :goto_286
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1047
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto :goto_305

    .line 1036
    :catchall_298
    move-exception v0

    :try_start_299
    monitor-exit v2
    :try_end_29a
    .catchall {:try_start_299 .. :try_end_29a} :catchall_298

    throw v0

    .line 896
    :cond_29b
    :goto_29b
    move/from16 v0, v18

    move/from16 v2, v19

    move-wide/from16 v4, v20

    goto/16 :goto_66

    .line 903
    :catchall_2a3
    move-exception v0

    :try_start_2a4
    monitor-exit v6
    :try_end_2a5
    .catchall {:try_start_2a4 .. :try_end_2a5} :catchall_2a3

    :try_start_2a5
    throw v0
    :try_end_2a6
    .catchall {:try_start_2a5 .. :try_end_2a6} :catchall_2a6

    .line 1028
    :catchall_2a6
    move-exception v0

    goto :goto_2ad

    .line 881
    :catchall_2a8
    move-exception v0

    :try_start_2a9
    monitor-exit v2
    :try_end_2aa
    .catchall {:try_start_2a9 .. :try_end_2aa} :catchall_2a8

    :try_start_2aa
    throw v0
    :try_end_2ab
    .catchall {:try_start_2aa .. :try_end_2ab} :catchall_2ab

    .line 1028
    :catchall_2ab
    move-exception v0

    move-object v14, v13

    .line 1029
    :goto_2ad
    :try_start_2ad
    const-string v2, "facemask-preview"

    const-string v3, "init"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1030
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v12}, Lwq/facemask/LivePreview;->access$33(Lwq/facemask/LivePreview;Z)V

    .line 1031
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1032
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$34(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2cd
    .catchall {:try_start_2ad .. :try_end_2cd} :catchall_30c

    .line 1034
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 1035
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1036
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1037
    :try_start_2dc
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1036
    monitor-exit v2
    :try_end_2e6
    .catchall {:try_start_2dc .. :try_end_2e6} :catchall_309

    .line 1039
    if-eqz v14, :cond_2f4

    .line 1041
    :try_start_2e8
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_2eb
    .catchall {:try_start_2e8 .. :try_end_2eb} :catchall_2ec

    .line 1042
    goto :goto_2f4

    :catchall_2ec
    move-exception v0

    .line 1043
    const-string v2, "facemask-preview"

    const-string v3, "close"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1046
    :cond_2f4
    :goto_2f4
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1047
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_305
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1058
    return-void

    .line 1036
    :catchall_309
    move-exception v0

    :try_start_30a
    monitor-exit v2
    :try_end_30b
    .catchall {:try_start_30a .. :try_end_30b} :catchall_309

    throw v0

    .line 1033
    :catchall_30c
    move-exception v0

    move-object v2, v0

    .line 1034
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 1035
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1036
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1037
    :try_start_31d
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1036
    monitor-exit v3
    :try_end_327
    .catchall {:try_start_31d .. :try_end_327} :catchall_34a

    .line 1039
    if-eqz v14, :cond_335

    .line 1041
    :try_start_329
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_32c
    .catchall {:try_start_329 .. :try_end_32c} :catchall_32d

    .line 1042
    goto :goto_335

    :catchall_32d
    move-exception v0

    .line 1043
    const-string v3, "facemask-preview"

    const-string v4, "close"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1046
    :cond_335
    :goto_335
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1047
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v4, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1057
    throw v2

    .line 1036
    :catchall_34a
    move-exception v0

    :try_start_34b
    monitor-exit v3
    :try_end_34c
    .catchall {:try_start_34b .. :try_end_34c} :catchall_34a

    throw v0
.end method
