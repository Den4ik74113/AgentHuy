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

    .line 191
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 191
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method

.method static synthetic access$1(Lwq/facemask/LivePreview$Worker;)Lwq/facemask/LivePreview;
    .registers 1

    .line 191
    iget-object p0, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    return-object p0
.end method


# virtual methods
.method public run()V
    .registers 18

    .line 194
    move-object/from16 v1, p0

    const-string v2, "close"

    const-string v3, "facemask-preview"

    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 195
    nop

    .line 196
    const v0, 0x9000

    new-array v12, v0, [I

    .line 197
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    .line 199
    :try_start_14
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 200
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 201
    const-string v4, "mediapipe_cpu_live"

    iput-object v4, v0, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 202
    new-instance v11, Lwq/facemask/MaskEngine;

    invoke-direct {v11, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_2a
    .catchall {:try_start_14 .. :try_end_2a} :catchall_f8

    .line 203
    :try_start_2a
    iget-object v0, v11, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_2c
    .catchall {:try_start_2a .. :try_end_2c} :catchall_f5

    if-eqz v0, :cond_42

    :try_start_2e
    iget-object v0, v11, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_37

    goto :goto_42

    .line 204
    :cond_37
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v4, v11, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3f
    .catchall {:try_start_2e .. :try_end_3f} :catchall_3f

    .line 231
    :catchall_3f
    move-exception v0

    goto/16 :goto_fa

    .line 206
    :cond_42
    :goto_42
    :try_start_42
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v11}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 207
    nop

    :goto_48
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Z

    move-result v0
    :try_end_4e
    .catchall {:try_start_42 .. :try_end_4e} :catchall_f5

    if-nez v0, :cond_53

    .line 231
    move-object v15, v11

    goto/16 :goto_d0

    .line 210
    :cond_53
    :try_start_53
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v0

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0xc8

    invoke-virtual {v0, v5, v6, v4}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;
    :try_end_63
    .catch Ljava/lang/InterruptedException; {:try_start_53 .. :try_end_63} :catch_cd
    .catchall {:try_start_53 .. :try_end_63} :catchall_f5

    .line 211
    nop

    .line 214
    if-nez v0, :cond_67

    .line 215
    goto :goto_48

    .line 217
    :cond_67
    :try_start_67
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Z

    move-result v4
    :try_end_6d
    .catchall {:try_start_67 .. :try_end_6d} :catchall_f5

    if-nez v4, :cond_71

    .line 218
    move-object v15, v11

    goto :goto_d0

    .line 221
    :cond_71
    const/4 v6, 0x0

    const/16 v7, 0xc0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0xc0

    const/16 v16, 0xc0

    move-object v4, v0

    move-object v5, v12

    move-object v15, v11

    move/from16 v11, v16

    :try_start_7f
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 222
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v13

    long-to-float v4, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    .line 223
    const/16 v5, 0xc0

    invoke-virtual {v15, v12, v5, v5, v4}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    .line 224
    const/4 v6, 0x0

    const/16 v7, 0xc0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0xc0

    const/16 v11, 0xc0

    move-object v4, v0

    move-object v5, v12

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 225
    iget-object v4, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v4

    new-instance v5, Lwq/facemask/LivePreview$Show;

    iget-object v6, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v5, v6, v0}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_ae
    .catchall {:try_start_7f .. :try_end_ae} :catchall_b0

    .line 226
    move-object v11, v15

    goto :goto_48

    :catchall_b0
    move-exception v0

    .line 227
    :try_start_b1
    const-string v4, "process"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 228
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v4, Lwq/facemask/LivePreview$Show;

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v6, 0x0

    invoke-direct {v4, v5, v6}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_c7
    .catchall {:try_start_b1 .. :try_end_c7} :catchall_ca

    move-object v11, v15

    goto/16 :goto_48

    .line 231
    :catchall_ca
    move-exception v0

    move-object v11, v15

    goto :goto_fa

    .line 211
    :catch_cd
    move-exception v0

    move-object v15, v11

    .line 212
    nop

    .line 242
    :goto_d0
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v4, 0x0

    invoke-static {v0, v4}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 243
    nop

    .line 245
    :try_start_d7
    invoke-virtual {v15}, Lwq/facemask/MaskEngine;->close()V
    :try_end_da
    .catchall {:try_start_d7 .. :try_end_da} :catchall_db

    .line 246
    goto :goto_e0

    :catchall_db
    move-exception v0

    move-object v4, v0

    .line 247
    invoke-static {v3, v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 250
    :goto_e0
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 251
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    :goto_f1
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_147

    .line 231
    :catchall_f5
    move-exception v0

    move-object v15, v11

    goto :goto_fa

    :catchall_f8
    move-exception v0

    const/4 v11, 0x0

    .line 232
    :goto_fa
    :try_start_fa
    const-string v4, "init"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 233
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v4, 0x0

    invoke-static {v0, v4}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;Z)V

    .line 234
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v4, Lwq/facemask/LivePreview$Show;

    iget-object v5, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v6, 0x0

    invoke-direct {v4, v5, v6}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 235
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v0

    new-instance v4, Lwq/facemask/LivePreview$Worker$2;

    invoke-direct {v4, v1}, Lwq/facemask/LivePreview$Worker$2;-><init>(Lwq/facemask/LivePreview$Worker;)V

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_124
    .catchall {:try_start_fa .. :try_end_124} :catchall_148

    .line 242
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v4, 0x0

    invoke-static {v0, v4}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 243
    if-eqz v11, :cond_135

    .line 245
    :try_start_12c
    invoke-virtual {v11}, Lwq/facemask/MaskEngine;->close()V
    :try_end_12f
    .catchall {:try_start_12c .. :try_end_12f} :catchall_130

    .line 246
    goto :goto_135

    :catchall_130
    move-exception v0

    move-object v4, v0

    .line 247
    invoke-static {v3, v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 250
    :cond_135
    :goto_135
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 251
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    goto :goto_f1

    .line 262
    :goto_147
    return-void

    .line 241
    :catchall_148
    move-exception v0

    move-object v4, v0

    .line 242
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    const/4 v5, 0x0

    invoke-static {v0, v5}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 243
    if-eqz v11, :cond_15b

    .line 245
    :try_start_152
    invoke-virtual {v11}, Lwq/facemask/MaskEngine;->close()V
    :try_end_155
    .catchall {:try_start_152 .. :try_end_155} :catchall_156

    .line 246
    goto :goto_15b

    :catchall_156
    move-exception v0

    move-object v5, v0

    .line 247
    invoke-static {v3, v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 250
    :cond_15b
    :goto_15b
    iget-object v0, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;

    move-result-object v0

    .line 251
    iget-object v2, v1, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lwq/facemask/LivePreview$Worker$1;

    invoke-direct {v3, v1, v0}, Lwq/facemask/LivePreview$Worker$1;-><init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 261
    throw v4
.end method
