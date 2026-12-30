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

    .line 1053
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 1053
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 27

    .line 1056
    move-object/from16 v1, p0

    const/4 v2, 0x0

    invoke-static {v2}, Landroid/os/Process;->setThreadPriority(I)V

    .line 1059
    nop

    .line 1060
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v3

    mul-int v0, v0, v3

    new-array v4, v0, [I

    .line 1061
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    .line 1063
    nop

    .line 1064
    nop

    .line 1065
    nop

    .line 1067
    const/4 v13, 0x0

    :try_start_1f
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 1073
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_29
    .catchall {:try_start_1f .. :try_end_29} :catchall_2f5

    .line 1074
    :try_start_29
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;)I

    move-result v0

    .line 1075
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$23(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v5

    .line 1073
    monitor-exit v3
    :try_end_36
    .catchall {:try_start_29 .. :try_end_36} :catchall_2f2

    .line 1077
    :try_start_36
    invoke-static {v5}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v3

    .line 1081
    const-string v5, "mediapipe"

    iput-object v5, v3, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 1082
    new-instance v14, Lwq/facemask/MaskEngine;

    invoke-direct {v14, v3}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_43
    .catchall {:try_start_36 .. :try_end_43} :catchall_2f5

    .line 1083
    :try_start_43
    iget-object v3, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v3, :cond_58

    iget-object v3, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_50

    goto :goto_58

    .line 1084
    :cond_50
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1086
    :cond_58
    :goto_58
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v14}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 1087
    nop

    .line 1088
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

    .line 1245
    goto/16 :goto_2aa

    .line 1095
    :cond_6f
    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_76
    .catchall {:try_start_43 .. :try_end_76} :catchall_2f0

    .line 1096
    :try_start_76
    iget-object v8, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v8}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;)I

    move-result v8

    .line 1097
    iget-object v9, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v9}, Lwq/facemask/LivePreview;->access$23(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v9

    .line 1095
    monitor-exit v7
    :try_end_83
    .catchall {:try_start_76 .. :try_end_83} :catchall_2ed

    .line 1099
    if-eq v8, v3, :cond_118

    .line 1100
    :try_start_85
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v18

    .line 1101
    if-ne v8, v0, :cond_8f

    .line 1102
    cmp-long v7, v18, v5

    if-ltz v7, :cond_118

    .line 1103
    :cond_8f
    nop

    .line 1104
    const-string v0, ""
    :try_end_92
    .catchall {:try_start_85 .. :try_end_92} :catchall_2f0

    .line 1106
    :try_start_92
    invoke-static {v9}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v7

    .line 1107
    const-string v9, "mediapipe"

    iput-object v9, v7, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 1113
    invoke-virtual {v14, v7}, Lwq/facemask/MaskEngine;->applyConfig(Lwq/facemask/Config;)Z

    move-result v7
    :try_end_9e
    .catchall {:try_start_92 .. :try_end_9e} :catchall_ac

    .line 1114
    if-nez v7, :cond_b9

    .line 1115
    :try_start_a0
    iget-object v0, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-nez v0, :cond_a7

    const-string v0, ""

    goto :goto_a9

    :cond_a7
    iget-object v0, v14, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_a9
    .catchall {:try_start_a0 .. :try_end_a9} :catchall_aa

    .line 1117
    :goto_a9
    goto :goto_b9

    :catchall_aa
    move-exception v0

    goto :goto_ae

    :catchall_ac
    move-exception v0

    const/4 v7, 0x0

    .line 1118
    :goto_ae
    :try_start_ae
    const-string v9, "facemask-preview"

    const-string v10, "config"

    invoke-static {v9, v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1119
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1121
    :cond_b9
    :goto_b9
    if-eqz v7, :cond_e1

    .line 1122
    nop

    .line 1123
    nop

    .line 1124
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_c4
    .catchall {:try_start_ae .. :try_end_c4} :catchall_2f0

    .line 1125
    :try_start_c4
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;)I

    move-result v0

    if-ne v0, v8, :cond_d1

    .line 1126
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;Z)V

    .line 1124
    :cond_d1
    monitor-exit v3
    :try_end_d2
    .catchall {:try_start_c4 .. :try_end_d2} :catchall_de

    .line 1129
    :try_start_d2
    const-string v0, "preview: mask config applied"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_d7
    .catchall {:try_start_d2 .. :try_end_d7} :catchall_2f0

    .line 1130
    move-wide/from16 v20, v5

    move/from16 v19, v8

    const/16 v18, -0x1

    goto :goto_11e

    .line 1124
    :catchall_de
    move-exception v0

    :try_start_df
    monitor-exit v3
    :try_end_e0
    .catchall {:try_start_df .. :try_end_e0} :catchall_de

    :try_start_e0
    throw v0

    .line 1134
    :cond_e1
    nop

    .line 1135
    const-wide/16 v5, 0x3e8

    add-long v18, v18, v5

    .line 1136
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5
    :try_end_ed
    .catchall {:try_start_e0 .. :try_end_ed} :catchall_2f0

    .line 1137
    :try_start_ed
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->configVersion:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;)I

    move-result v6

    if-ne v6, v8, :cond_fb

    .line 1138
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v7, 0x1

    invoke-static {v6, v7}, Lwq/facemask/LivePreview;->access$24(Lwq/facemask/LivePreview;Z)V

    .line 1136
    :cond_fb
    monitor-exit v5
    :try_end_fc
    .catchall {:try_start_ed .. :try_end_fc} :catchall_115

    .line 1141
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
    .catchall {:try_start_fc .. :try_end_10e} :catchall_2f0

    move-wide/from16 v20, v18

    move/from16 v19, v3

    move/from16 v18, v8

    goto :goto_11e

    .line 1136
    :catchall_115
    move-exception v0

    :try_start_116
    monitor-exit v5
    :try_end_117
    .catchall {:try_start_116 .. :try_end_117} :catchall_115

    :try_start_117
    throw v0
    :try_end_118
    .catchall {:try_start_117 .. :try_end_118} :catchall_2f0

    .line 1147
    :cond_118
    move/from16 v18, v0

    move/from16 v19, v3

    move-wide/from16 v20, v5

    :goto_11e
    :try_start_11e
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$25(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v0

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0xc8

    invoke-virtual {v0, v5, v6, v3}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwq/facemask/LivePreview$Frame;
    :try_end_12e
    .catch Ljava/lang/InterruptedException; {:try_start_11e .. :try_end_12e} :catch_2a0
    .catchall {:try_start_11e .. :try_end_12e} :catchall_2f0

    .line 1148
    nop

    .line 1155
    if-nez v0, :cond_133

    .line 1156
    goto/16 :goto_2e5

    .line 1158
    :cond_133
    :try_start_133
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v3

    if-nez v3, :cond_13d

    .line 1159
    goto/16 :goto_2aa

    .line 1161
    :cond_13d
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->suspended:Z
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)Z

    move-result v3

    if-eqz v3, :cond_14c

    .line 1165
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$26(Lwq/facemask/LivePreview;Z)V

    .line 1166
    goto/16 :goto_2e5

    .line 1168
    :cond_14c
    iget v3, v0, Lwq/facemask/LivePreview$Frame;->generation:I

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->switchGeneration:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;)I

    move-result v5

    if-ne v3, v5, :cond_29a

    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->switching:Z
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v3

    if-eqz v3, :cond_160

    goto/16 :goto_29a

    .line 1179
    :cond_160
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v22

    .line 1180
    iget-object v3, v0, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 1181
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v24
    :try_end_16a
    .catchall {:try_start_133 .. :try_end_16a} :catchall_2f0

    .line 1183
    :try_start_16a
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v6

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v9

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v10

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1189
    cmp-long v5, v22, v16

    if-ltz v5, :cond_196

    .line 1190
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    iget-wide v6, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    # invokes: Lwq/facemask/LivePreview;->offerGestureFrame([IJ)Z
    invoke-static {v5, v4, v6, v7}, Lwq/facemask/LivePreview;->access$28(Lwq/facemask/LivePreview;[IJ)Z

    move-result v5

    if-eqz v5, :cond_196

    .line 1191
    const-wide/16 v5, 0x96

    add-long v22, v22, v5

    move-wide/from16 v16, v22

    .line 1196
    :cond_196
    iget-wide v5, v0, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    sub-long/2addr v5, v11

    long-to-float v5, v5

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    .line 1199
    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v6

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v7

    invoke-virtual {v14, v4, v6, v7, v5}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    .line 1200
    iget v5, v0, Lwq/facemask/LivePreview$Frame;->generation:I

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->switchGeneration:I
    invoke-static {v6}, Lwq/facemask/LivePreview;->access$27(Lwq/facemask/LivePreview;)I

    move-result v6

    if-ne v5, v6, :cond_267

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->switching:Z
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v5

    if-eqz v5, :cond_1c0

    goto/16 :goto_267

    .line 1206
    :cond_1c0
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->showLayer:Z
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$10(Lwq/facemask/LivePreview;)Z

    move-result v5

    if-eqz v5, :cond_1f6

    .line 1207
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v6

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v9

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v10

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1208
    invoke-static {}, Lwq/facemask/LandmarkTrace;->enabled()Z

    move-result v5

    if-eqz v5, :cond_1eb

    .line 1209
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V
    invoke-static {v5, v3}, Lwq/facemask/LivePreview;->access$29(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1213
    :cond_1eb
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->drawHandDots(Landroid/graphics/Bitmap;)V
    invoke-static {v5, v3}, Lwq/facemask/LivePreview;->access$30(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1220
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v5, v3}, Lwq/facemask/LivePreview;->access$31(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1221
    goto :goto_1fb

    .line 1225
    :cond_1f6
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v3, v13}, Lwq/facemask/LivePreview;->access$31(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1227
    :goto_1fb
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v2}, Lwq/facemask/LivePreview;->access$26(Lwq/facemask/LivePreview;Z)V

    .line 1228
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$32(Lwq/facemask/LivePreview;)J

    move-result-wide v5

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    invoke-static {v3, v5, v6}, Lwq/facemask/LivePreview;->access$33(Lwq/facemask/LivePreview;J)V

    .line 1229
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 1230
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$34(Lwq/facemask/LivePreview;)J

    move-result-wide v7

    sub-long v7, v5, v7

    const-wide/16 v9, 0x7d0

    cmp-long v3, v7, v9

    if-ltz v3, :cond_2e5

    .line 1231
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v5, v6}, Lwq/facemask/LivePreview;->access$35(Lwq/facemask/LivePreview;J)V

    .line 1232
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "preview: poses="

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$32(Lwq/facemask/LivePreview;)J

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1233
    const-string v7, " process="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sub-long v7, v5, v24

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "ms"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1234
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

    .line 1232
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1235
    const-string v3, "facemask-preview"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1236
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1238
    goto/16 :goto_2e5

    .line 1203
    :cond_267
    :goto_267
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$26(Lwq/facemask/LivePreview;Z)V
    :try_end_26c
    .catchall {:try_start_16a .. :try_end_26c} :catchall_26e

    .line 1204
    goto/16 :goto_2e5

    .line 1238
    :catchall_26e
    move-exception v0

    .line 1239
    :try_start_26f
    const-string v3, "facemask-preview"

    const-string v5, "process"

    invoke-static {v3, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1240
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "preview: process "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1241
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$31(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1242
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$26(Lwq/facemask/LivePreview;Z)V

    move/from16 v0, v18

    move/from16 v3, v19

    move-wide/from16 v5, v20

    goto/16 :goto_65

    .line 1171
    :cond_29a
    :goto_29a
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$26(Lwq/facemask/LivePreview;Z)V

    .line 1172
    goto :goto_2e5

    .line 1148
    :catch_2a0
    move-exception v0

    .line 1150
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0
    :try_end_2a7
    .catchall {:try_start_26f .. :try_end_2a7} :catchall_2f0

    if-nez v0, :cond_2e5

    .line 1151
    nop

    .line 1251
    :goto_2aa
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 1252
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1253
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1254
    :try_start_2b9
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1253
    monitor-exit v3
    :try_end_2c3
    .catchall {:try_start_2b9 .. :try_end_2c3} :catchall_2e2

    .line 1256
    nop

    .line 1258
    :try_start_2c4
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_2c7
    .catchall {:try_start_2c4 .. :try_end_2c7} :catchall_2c8

    .line 1259
    goto :goto_2d0

    :catchall_2c8
    move-exception v0

    .line 1260
    const-string v2, "facemask-preview"

    const-string v3, "close"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1263
    :goto_2d0
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1264
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto :goto_34f

    .line 1253
    :catchall_2e2
    move-exception v0

    :try_start_2e3
    monitor-exit v3
    :try_end_2e4
    .catchall {:try_start_2e3 .. :try_end_2e4} :catchall_2e2

    throw v0

    .line 1088
    :cond_2e5
    :goto_2e5
    move/from16 v0, v18

    move/from16 v3, v19

    move-wide/from16 v5, v20

    goto/16 :goto_65

    .line 1095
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

    .line 1245
    :catchall_2f0
    move-exception v0

    goto :goto_2f7

    .line 1073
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

    .line 1245
    :catchall_2f5
    move-exception v0

    move-object v14, v13

    .line 1246
    :goto_2f7
    :try_start_2f7
    const-string v3, "facemask-preview"

    const-string v4, "init"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1247
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$36(Lwq/facemask/LivePreview;Z)V

    .line 1248
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V
    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$31(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 1249
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$37(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_317
    .catchall {:try_start_2f7 .. :try_end_317} :catchall_356

    .line 1251
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 1252
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1253
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1254
    :try_start_326
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1253
    monitor-exit v2
    :try_end_330
    .catchall {:try_start_326 .. :try_end_330} :catchall_353

    .line 1256
    if-eqz v14, :cond_33e

    .line 1258
    :try_start_332
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_335
    .catchall {:try_start_332 .. :try_end_335} :catchall_336

    .line 1259
    goto :goto_33e

    :catchall_336
    move-exception v0

    .line 1260
    const-string v2, "facemask-preview"

    const-string v3, "close"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1263
    :cond_33e
    :goto_33e
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1264
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_34f
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1275
    return-void

    .line 1253
    :catchall_353
    move-exception v0

    :try_start_354
    monitor-exit v2
    :try_end_355
    .catchall {:try_start_354 .. :try_end_355} :catchall_353

    throw v0

    .line 1250
    :catchall_356
    move-exception v0

    move-object v2, v0

    .line 1251
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v13}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 1252
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1253
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1254
    :try_start_367
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 1253
    monitor-exit v3
    :try_end_371
    .catchall {:try_start_367 .. :try_end_371} :catchall_394

    .line 1256
    if-eqz v14, :cond_37f

    .line 1258
    :try_start_373
    invoke-virtual {v14}, Lwq/facemask/MaskEngine;->close()V
    :try_end_376
    .catchall {:try_start_373 .. :try_end_376} :catchall_377

    .line 1259
    goto :goto_37f

    :catchall_377
    move-exception v0

    .line 1260
    const-string v3, "facemask-preview"

    const-string v4, "close"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1263
    :cond_37f
    :goto_37f
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1264
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v4, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1274
    throw v2

    .line 1253
    :catchall_394
    move-exception v0

    :try_start_395
    monitor-exit v3
    :try_end_396
    .catchall {:try_start_395 .. :try_end_396} :catchall_394

    throw v0
.end method
