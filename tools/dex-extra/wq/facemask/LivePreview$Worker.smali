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

    .line 208
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 208
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method

.method static synthetic access$1(Lwq/facemask/LivePreview$Worker;)Lwq/facemask/LivePreview;
    .registers 1

    .line 208
    iget-object p0, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 33

    .line 211
    move-object/from16 v1, p0

    const-string v2, "ms"

    const-string v3, "close"

    const-string v4, "facemask-preview"

    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 212
    nop

    .line 213
    const v0, 0x9000

    new-array v13, v0, [I

    .line 214
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 216
    const/4 v12, 0x0

    :try_start_17
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 217
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 218
    const-string v5, "mediapipe_cpu_live"

    iput-object v5, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 219
    new-instance v11, Lwq/facemask/MaskEngine;

    invoke-direct {v11, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_2d
    .catchall {:try_start_17 .. :try_end_2d} :catchall_1e1

    .line 220
    :try_start_2d
    iget-object v0, v11, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_2f
    .catchall {:try_start_2d .. :try_end_2f} :catchall_1db

    if-eqz v0, :cond_46

    :try_start_31
    iget-object v0, v11, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3a

    goto :goto_46

    .line 221
    :cond_3a
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v2, v11, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_42
    .catchall {:try_start_31 .. :try_end_42} :catchall_42

    .line 269
    :catchall_42
    move-exception v0

    move-object v12, v11

    goto/16 :goto_1e3

    .line 223
    :cond_46
    :goto_46
    :try_start_46
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v11}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 224
    nop

    :goto_4c
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Z

    move-result v0
    :try_end_52
    .catchall {:try_start_46 .. :try_end_52} :catchall_1db

    if-nez v0, :cond_5a

    .line 269
    move-object/from16 v18, v3

    move-object/from16 v19, v11

    goto/16 :goto_1b4

    .line 227
    :cond_5a
    :try_start_5a
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v0

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0xc8

    invoke-virtual {v0, v6, v7, v5}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwq/facemask/LivePreview$Frame;
    :try_end_6a
    .catch Ljava/lang/InterruptedException; {:try_start_5a .. :try_end_6a} :catch_1ae
    .catchall {:try_start_5a .. :try_end_6a} :catchall_1db

    .line 228
    nop

    .line 231
    if-nez v0, :cond_6e

    .line 232
    goto :goto_4c

    .line 234
    :cond_6e
    :try_start_6e
    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Z

    move-result v5

    if-nez v5, :cond_7c

    .line 235
    move-object/from16 v18, v3

    move-object/from16 v19, v11

    goto/16 :goto_1b4

    .line 237
    :cond_7c
    iget-object v10, v0, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 238
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16
    :try_end_82
    .catchall {:try_start_6e .. :try_end_82} :catchall_1db

    .line 240
    const/4 v7, 0x0

    const/16 v8, 0xc0

    const/4 v9, 0x0

    const/16 v18, 0x0

    const/16 v19, 0xc0

    const/16 v20, 0xc0

    move-object v5, v10

    move-object v6, v13

    move-object/from16 v21, v10

    move/from16 v10, v18

    move-object/from16 v22, v11

    move/from16 v11, v19

    move-object/from16 v18, v3

    move-object v3, v12

    move/from16 v12, v20

    :try_start_9b
    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 241
    iget-wide v5, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J
    :try_end_a0
    .catchall {:try_start_9b .. :try_end_a0} :catchall_178

    sub-long/2addr v5, v14

    long-to-float v5, v5

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    .line 242
    const/16 v6, 0xc0

    move-object/from16 v12, v22

    :try_start_a9
    invoke-virtual {v12, v13, v6, v6, v5}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    move-result-object v11
    :try_end_ad
    .catchall {:try_start_a9 .. :try_end_ad} :catchall_174

    .line 243
    const/4 v7, 0x0

    const/16 v8, 0xc0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v19, 0xc0

    const/16 v20, 0xc0

    move-object/from16 v5, v21

    move-object v6, v13

    move-object v3, v11

    move/from16 v11, v19

    move-object/from16 v19, v12

    move/from16 v12, v20

    :try_start_c0
    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 244
    if-eqz v3, :cond_e9

    .line 245
    iget v5, v3, Lwq/facemask/FaceTracker$Pose;->cx:F

    iget v6, v3, Lwq/facemask/FaceTracker$Pose;->cy:F

    iget v7, v3, Lwq/facemask/FaceTracker$Pose;->hw:F

    .line 246
    iget v8, v3, Lwq/facemask/FaceTracker$Pose;->roll:F

    iget v9, v3, Lwq/facemask/FaceTracker$Pose;->yaw:F

    iget v10, v3, Lwq/facemask/FaceTracker$Pose;->pitch:F

    .line 247
    iget v3, v3, Lwq/facemask/FaceTracker$Pose;->fade:F

    iget-wide v11, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    .line 245
    move/from16 v23, v5

    move/from16 v24, v6

    move/from16 v25, v7

    move/from16 v26, v8

    move/from16 v27, v9

    move/from16 v28, v10

    move/from16 v29, v3

    move-wide/from16 v30, v11

    invoke-static/range {v23 .. v31}, Lwq/facemask/MaskPose;->publish(FFFFFFFJ)V

    .line 248
    goto :goto_ec

    .line 249
    :cond_e9
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 251
    :goto_ec
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v5, Lwq/facemask/LivePreview$Show;

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    move-object/from16 v7, v21

    invoke-direct {v5, v6, v7}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 252
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)J

    move-result-wide v5

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    invoke-static {v3, v5, v6}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;J)V

    .line 253
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    iget-wide v5, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    invoke-static {v3, v5, v6}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;J)V

    .line 254
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 255
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->lastStatsMs:J
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;)J

    move-result-wide v7

    sub-long v7, v5, v7

    const-wide/16 v9, 0x7d0

    cmp-long v3, v7, v9

    if-ltz v3, :cond_16b

    .line 256
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v5, v6}, Lwq/facemask/LivePreview;->access$10(Lwq/facemask/LivePreview;J)V

    .line 257
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "preview: poses="

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->processed:J
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)J

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 258
    const-string v7, " process="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sub-long v7, v5, v16

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 259
    const-string v7, " age="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v7, v0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    sub-long/2addr v5, v7

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 257
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 260
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_164
    .catchall {:try_start_c0 .. :try_end_164} :catchall_172

    .line 263
    move-object/from16 v3, v18

    move-object/from16 v11, v19

    const/4 v12, 0x0

    goto/16 :goto_4c

    .line 255
    :cond_16b
    move-object/from16 v3, v18

    move-object/from16 v11, v19

    const/4 v12, 0x0

    goto/16 :goto_4c

    .line 263
    :catchall_172
    move-exception v0

    goto :goto_17b

    :catchall_174
    move-exception v0

    move-object/from16 v19, v12

    goto :goto_17b

    :catchall_178
    move-exception v0

    move-object/from16 v19, v22

    .line 264
    :goto_17b
    :try_start_17b
    const-string v3, "process"

    invoke-static {v4, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 265
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "preview: process "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 266
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v3, Lwq/facemask/LivePreview$Show;

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v6, 0x0

    invoke-direct {v3, v5, v6}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1a3
    .catchall {:try_start_17b .. :try_end_1a3} :catchall_1aa

    move-object/from16 v3, v18

    move-object/from16 v11, v19

    const/4 v12, 0x0

    goto/16 :goto_4c

    .line 269
    :catchall_1aa
    move-exception v0

    move-object/from16 v3, v18

    goto :goto_1de

    .line 228
    :catch_1ae
    move-exception v0

    move-object/from16 v18, v3

    move-object/from16 v19, v11

    .line 229
    nop

    .line 280
    :goto_1b4
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 281
    nop

    .line 283
    :try_start_1bb
    invoke-virtual/range {v19 .. v19}, Lwq/facemask/MaskEngine;->close()V
    :try_end_1be
    .catchall {:try_start_1bb .. :try_end_1be} :catchall_1bf

    .line 284
    goto :goto_1c6

    :catchall_1bf
    move-exception v0

    move-object v2, v0

    .line 285
    move-object/from16 v3, v18

    invoke-static {v4, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 288
    :goto_1c6
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 289
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_1d7
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_230

    .line 269
    :catchall_1db
    move-exception v0

    move-object/from16 v19, v11

    :goto_1de
    move-object/from16 v12, v19

    goto :goto_1e3

    :catchall_1e1
    move-exception v0

    const/4 v12, 0x0

    .line 270
    :goto_1e3
    :try_start_1e3
    const-string v2, "init"

    invoke-static {v4, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 271
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;Z)V

    .line 272
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lwq/facemask/LivePreview$Show;

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v6, 0x0

    invoke-direct {v2, v5, v6}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 273
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lwq/facemask/LivePreview$Worker$2;

    invoke-direct {v2, v1}, Lwq/facemask/LivePreview$Worker$2;-><init>(Lwq/facemask/LivePreview$Worker;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_20d
    .catchall {:try_start_1e3 .. :try_end_20d} :catchall_231

    .line 280
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 281
    if-eqz v12, :cond_21e

    .line 283
    :try_start_215
    invoke-virtual {v12}, Lwq/facemask/MaskEngine;->close()V
    :try_end_218
    .catchall {:try_start_215 .. :try_end_218} :catchall_219

    .line 284
    goto :goto_21e

    :catchall_219
    move-exception v0

    move-object v2, v0

    .line 285
    invoke-static {v4, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 288
    :cond_21e
    :goto_21e
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 289
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto :goto_1d7

    .line 300
    :goto_230
    return-void

    .line 279
    :catchall_231
    move-exception v0

    move-object v2, v0

    .line 280
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v5, 0x0

    invoke-static {v0, v5}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 281
    if-eqz v12, :cond_244

    .line 283
    :try_start_23b
    invoke-virtual {v12}, Lwq/facemask/MaskEngine;->close()V
    :try_end_23e
    .catchall {:try_start_23b .. :try_end_23e} :catchall_23f

    .line 284
    goto :goto_244

    :catchall_23f
    move-exception v0

    move-object v5, v0

    .line 285
    invoke-static {v4, v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 288
    :cond_244
    :goto_244
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 289
    iget-object v3, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v4, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 299
    throw v2
.end method
