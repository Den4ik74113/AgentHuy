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

    .line 803
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 803
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 24

    .line 806
    move-object/from16 v1, p0

    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 807
    nop

    .line 808
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v2

    mul-int v0, v0, v2

    new-array v3, v0, [I

    .line 809
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    .line 810
    nop

    .line 811
    nop

    .line 813
    const/4 v12, 0x0

    :try_start_1e
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 819
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)I

    move-result v0

    .line 820
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v2

    .line 824
    const-string v4, "mediapipe"

    iput-object v4, v2, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 825
    new-instance v14, Lwq/facemask/MaskEngine;

    invoke-direct {v14, v2}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_3a
    .catchall {:try_start_1e .. :try_end_3a} :catchall_244

    .line 826
    :try_start_3a
    iget-object v2, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v2, :cond_4f

    iget-object v2, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_47

    goto :goto_4f

    .line 827
    :cond_47
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v2, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 829
    :cond_4f
    :goto_4f
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v2, v14}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 830
    nop

    .line 831
    const-wide/16 v4, 0x0

    move-wide v15, v4

    :goto_58
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v2
    :try_end_5e
    .catchall {:try_start_3a .. :try_end_5e} :catchall_242

    if-nez v2, :cond_62

    .line 928
    goto/16 :goto_206

    .line 834
    :cond_62
    :try_start_62
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v2

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0xc8

    invoke-virtual {v2, v5, v6, v4}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lwq/facemask/LivePreview$Frame;
    :try_end_72
    .catch Ljava/lang/InterruptedException; {:try_start_62 .. :try_end_72} :catch_204
    .catchall {:try_start_62 .. :try_end_72} :catchall_242

    .line 835
    nop

    .line 838
    if-nez v2, :cond_76

    .line 839
    goto :goto_58

    .line 841
    :cond_76
    :try_start_76
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v4

    if-nez v4, :cond_80

    .line 842
    goto/16 :goto_206

    .line 848
    :cond_80
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)I

    move-result v4

    if-eq v4, v0, :cond_e2

    .line 849
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)I

    move-result v4

    .line 850
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v0
    :try_end_94
    .catchall {:try_start_76 .. :try_end_94} :catchall_242

    .line 851
    nop

    .line 853
    :try_start_95
    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 854
    const-string v5, "mediapipe"

    iput-object v5, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 860
    invoke-virtual {v14, v0}, Lwq/facemask/MaskEngine;->applyConfig(Lwq/facemask/Config;)Z

    move-result v0

    if-eqz v0, :cond_a9

    .line 861
    const-string v0, "preview: mask config applied"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 862
    goto :goto_df

    .line 863
    :cond_a9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "preview: config rejected "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 864
    iget-object v5, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-nez v5, :cond_b7

    const-string v5, ""

    goto :goto_b9

    :cond_b7
    iget-object v5, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    :goto_b9
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 863
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_c4
    .catchall {:try_start_95 .. :try_end_c4} :catchall_c5

    .line 866
    goto :goto_df

    :catchall_c5
    move-exception v0

    .line 867
    :try_start_c6
    const-string v5, "facemask-preview"

    const-string v6, "config"

    invoke-static {v5, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 868
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "preview: config failed "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 876
    :goto_df
    move/from16 v17, v4

    goto :goto_e4

    .line 848
    :cond_e2
    move/from16 v17, v0

    .line 876
    :goto_e4
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v18

    .line 877
    move-object v4, v2

    iget-object v2, v4, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 878
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v20
    :try_end_ef
    .catchall {:try_start_c6 .. :try_end_ef} :catchall_242

    .line 880
    :try_start_ef
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v5

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v8

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v9

    move-object v6, v4

    const/4 v4, 0x0

    move-object v7, v6

    const/4 v6, 0x0

    move-object/from16 v22, v7

    const/4 v7, 0x0

    move-object/from16 v13, v22

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 886
    cmp-long v0, v18, v15

    if-ltz v0, :cond_121

    .line 887
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    iget-wide v4, v13, Lwq/facemask/LivePreview$Frame;->stampMs:J

    # invokes: Lwq/facemask/LivePreview;->offerGestureFrame([IJ)Z
    invoke-static {v0, v3, v4, v5}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;[IJ)Z

    move-result v0

    if-eqz v0, :cond_121

    .line 888
    const-wide/16 v4, 0x96

    add-long v18, v18, v4

    move-wide/from16 v15, v18

    .line 893
    :cond_121
    iget-wide v4, v13, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    sub-long/2addr v4, v10

    long-to-float v0, v4

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v0, v4

    .line 896
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v4

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v5

    invoke-virtual {v14, v3, v4, v5, v0}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    .line 897
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v5

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v8

    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v9

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 898
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->showLayer:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_167

    .line 899
    invoke-static {}, Lwq/facemask/LandmarkTrace;->enabled()Z

    move-result v0

    if-eqz v0, :cond_162

    .line 900
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 904
    :cond_162
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawHandDots(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$23(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 909
    :cond_167
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v12}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;Z)V

    .line 910
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$25(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 911
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$26(Lwq/facemask/LivePreview;)J

    move-result-wide v4

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    invoke-static {v0, v4, v5}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;J)V

    .line 912
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 913
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$28(Lwq/facemask/LivePreview;)J

    move-result-wide v6

    sub-long v6, v4, v6

    const-wide/16 v8, 0x7d0

    cmp-long v0, v6, v8

    if-ltz v0, :cond_1d7

    .line 914
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v4, v5}, Lwq/facemask/LivePreview;->access$29(Lwq/facemask/LivePreview;J)V

    .line 915
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "preview: poses="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$26(Lwq/facemask/LivePreview;)J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 916
    const-string v2, " process="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sub-long v6, v4, v20

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 917
    const-string v2, " age="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v6, v13, Lwq/facemask/LivePreview$Frame;->stampMs:J

    sub-long/2addr v4, v6

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "ms"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 915
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 918
    const-string v2, "facemask-preview"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 919
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_1d6
    .catchall {:try_start_ef .. :try_end_1d6} :catchall_1db

    .line 921
    nop

    .line 831
    :cond_1d7
    move/from16 v0, v17

    goto/16 :goto_58

    .line 921
    :catchall_1db
    move-exception v0

    .line 922
    :try_start_1dc
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v2, v12}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;Z)V

    .line 923
    const-string v2, "facemask-preview"

    const-string v4, "process"

    invoke-static {v2, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 924
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "preview: process "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 925
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v2, 0x0

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$25(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    :try_end_200
    .catchall {:try_start_1dc .. :try_end_200} :catchall_242

    move/from16 v0, v17

    goto/16 :goto_58

    .line 835
    :catch_204
    move-exception v0

    .line 836
    nop

    .line 934
    :goto_206
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 935
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 936
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 937
    :try_start_216
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 936
    monitor-exit v2
    :try_end_220
    .catchall {:try_start_216 .. :try_end_220} :catchall_23f

    .line 939
    nop

    .line 941
    :try_start_221
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_224
    .catchall {:try_start_221 .. :try_end_224} :catchall_225

    .line 942
    goto :goto_22d

    :catchall_225
    move-exception v0

    .line 943
    const-string v2, "facemask-preview"

    const-string v3, "close"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 946
    :goto_22d
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 947
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto :goto_2a0

    .line 936
    :catchall_23f
    move-exception v0

    :try_start_240
    monitor-exit v2
    :try_end_241
    .catchall {:try_start_240 .. :try_end_241} :catchall_23f

    throw v0

    .line 928
    :catchall_242
    move-exception v0

    goto :goto_246

    :catchall_244
    move-exception v0

    const/4 v14, 0x0

    .line 929
    :goto_246
    :try_start_246
    const-string v2, "facemask-preview"

    const-string v3, "init"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 930
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v12}, Lwq/facemask/LivePreview;->access$30(Lwq/facemask/LivePreview;Z)V

    .line 931
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v2, 0x0

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$25(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 932
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$31(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_267
    .catchall {:try_start_246 .. :try_end_267} :catchall_2a7

    .line 934
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 935
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 936
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 937
    :try_start_277
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 936
    monitor-exit v2
    :try_end_281
    .catchall {:try_start_277 .. :try_end_281} :catchall_2a4

    .line 939
    if-eqz v14, :cond_28f

    .line 941
    :try_start_283
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_286
    .catchall {:try_start_283 .. :try_end_286} :catchall_287

    .line 942
    goto :goto_28f

    :catchall_287
    move-exception v0

    .line 943
    const-string v2, "facemask-preview"

    const-string v3, "close"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 946
    :cond_28f
    :goto_28f
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 947
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_2a0
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 958
    return-void

    .line 936
    :catchall_2a4
    move-exception v0

    :try_start_2a5
    monitor-exit v2
    :try_end_2a6
    .catchall {:try_start_2a5 .. :try_end_2a6} :catchall_2a4

    throw v0

    .line 933
    :catchall_2a7
    move-exception v0

    move-object v2, v0

    .line 934
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 935
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 936
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 937
    :try_start_2b9
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 936
    monitor-exit v3
    :try_end_2c3
    .catchall {:try_start_2b9 .. :try_end_2c3} :catchall_2e6

    .line 939
    if-eqz v14, :cond_2d1

    .line 941
    :try_start_2c5
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_2c8
    .catchall {:try_start_2c5 .. :try_end_2c8} :catchall_2c9

    .line 942
    goto :goto_2d1

    :catchall_2c9
    move-exception v0

    .line 943
    const-string v3, "facemask-preview"

    const-string v4, "close"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 946
    :cond_2d1
    :goto_2d1
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 947
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v4, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 957
    throw v2

    .line 936
    :catchall_2e6
    move-exception v0

    :try_start_2e7
    monitor-exit v3
    :try_end_2e8
    .catchall {:try_start_2e7 .. :try_end_2e8} :catchall_2e6

    throw v0
.end method
