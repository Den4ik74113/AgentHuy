.class final Lwq/facemask/MpFastBackend$HeavyWorker;
.super Ljava/lang/Object;
.source "MpFastBackend.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/MpFastBackend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "HeavyWorker"
.end annotation


# instance fields
.field final synthetic this$0:Lwq/facemask/MpFastBackend;


# direct methods
.method private constructor <init>(Lwq/facemask/MpFastBackend;)V
    .registers 2

    .line 312
    iput-object p1, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/MpFastBackend;Lwq/facemask/MpFastBackend$HeavyWorker;)V
    .registers 3

    .line 312
    invoke-direct {p0, p1}, Lwq/facemask/MpFastBackend$HeavyWorker;-><init>(Lwq/facemask/MpFastBackend;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .line 317
    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 327
    :cond_5
    :goto_5
    iget-object v0, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/MpFastBackend;->access$0(Lwq/facemask/MpFastBackend;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 328
    nop

    :goto_d
    :try_start_d
    iget-object v1, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->jobReady:Z
    invoke-static {v1}, Lwq/facemask/MpFastBackend;->access$1(Lwq/facemask/MpFastBackend;)Z

    move-result v1

    if-nez v1, :cond_2b

    iget-object v1, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->closed:Z
    invoke-static {v1}, Lwq/facemask/MpFastBackend;->access$2(Lwq/facemask/MpFastBackend;)Z

    move-result v1
    :try_end_1b
    .catchall {:try_start_d .. :try_end_1b} :catchall_109

    if-eqz v1, :cond_1e

    goto :goto_2b

    .line 330
    :cond_1e
    :try_start_1e
    iget-object v1, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;
    invoke-static {v1}, Lwq/facemask/MpFastBackend;->access$0(Lwq/facemask/MpFastBackend;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_27
    .catch Ljava/lang/InterruptedException; {:try_start_1e .. :try_end_27} :catch_28
    .catchall {:try_start_1e .. :try_end_27} :catchall_109

    .line 331
    goto :goto_d

    :catch_28
    move-exception v1

    .line 332
    :try_start_29
    monitor-exit v0

    return-void

    .line 335
    :cond_2b
    :goto_2b
    iget-object v1, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->closed:Z
    invoke-static {v1}, Lwq/facemask/MpFastBackend;->access$2(Lwq/facemask/MpFastBackend;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 336
    monitor-exit v0

    return-void

    .line 338
    :cond_35
    iget-object v1, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->jobBuffer:Ljava/nio/ByteBuffer;
    invoke-static {v1}, Lwq/facemask/MpFastBackend;->access$3(Lwq/facemask/MpFastBackend;)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 339
    iget-object v1, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->jobPixels:[I
    invoke-static {v1}, Lwq/facemask/MpFastBackend;->access$4(Lwq/facemask/MpFastBackend;)[I

    move-result-object v1

    .line 340
    iget-object v2, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->jobSrcW:I
    invoke-static {v2}, Lwq/facemask/MpFastBackend;->access$5(Lwq/facemask/MpFastBackend;)I

    move-result v4

    .line 341
    iget-object v2, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->jobSrcH:I
    invoke-static {v2}, Lwq/facemask/MpFastBackend;->access$6(Lwq/facemask/MpFastBackend;)I

    move-result v5

    .line 342
    iget-object v2, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->jobOutW:I
    invoke-static {v2}, Lwq/facemask/MpFastBackend;->access$7(Lwq/facemask/MpFastBackend;)I

    move-result v9

    .line 343
    iget-object v2, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->jobOutH:I
    invoke-static {v2}, Lwq/facemask/MpFastBackend;->access$8(Lwq/facemask/MpFastBackend;)I

    move-result v10

    .line 344
    iget-object v2, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->jobTimestamp:F
    invoke-static {v2}, Lwq/facemask/MpFastBackend;->access$9(Lwq/facemask/MpFastBackend;)F

    move-result v8

    .line 345
    iget-object v2, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->jobSample:Lwq/facemask/MpFastBackend$FastSample;
    invoke-static {v2}, Lwq/facemask/MpFastBackend;->access$10(Lwq/facemask/MpFastBackend;)Lwq/facemask/MpFastBackend$FastSample;

    move-result-object v11

    .line 346
    iget-object v2, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    const/4 v12, 0x0

    invoke-static {v2, v12}, Lwq/facemask/MpFastBackend;->access$11(Lwq/facemask/MpFastBackend;Ljava/nio/ByteBuffer;)V

    .line 347
    iget-object v2, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    invoke-static {v2, v12}, Lwq/facemask/MpFastBackend;->access$12(Lwq/facemask/MpFastBackend;[I)V

    .line 348
    iget-object v2, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    invoke-static {v2, v12}, Lwq/facemask/MpFastBackend;->access$13(Lwq/facemask/MpFastBackend;Lwq/facemask/MpFastBackend$FastSample;)V

    .line 349
    iget-object v2, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    const/4 v13, 0x0

    invoke-static {v2, v13}, Lwq/facemask/MpFastBackend;->access$14(Lwq/facemask/MpFastBackend;Z)V

    .line 350
    iget-object v2, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    const/4 v6, 0x1

    invoke-static {v2, v6}, Lwq/facemask/MpFastBackend;->access$15(Lwq/facemask/MpFastBackend;Z)V

    .line 327
    monitor-exit v0
    :try_end_82
    .catchall {:try_start_29 .. :try_end_82} :catchall_109

    .line 353
    nop

    .line 354
    nop

    .line 356
    :try_start_84
    iget-object v0, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->heavyLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/MpFastBackend;->access$16(Lwq/facemask/MpFastBackend;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0
    :try_end_8b
    .catchall {:try_start_84 .. :try_end_8b} :catchall_ae

    .line 357
    if-eqz v3, :cond_9b

    .line 358
    :try_start_8d
    iget-object v1, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;
    invoke-static {v1}, Lwq/facemask/MpFastBackend;->access$17(Lwq/facemask/MpFastBackend;)Lwq/facemask/MpDetector;

    move-result-object v2

    .line 359
    nop

    .line 358
    move v6, v9

    move v7, v10

    invoke-virtual/range {v2 .. v8}, Lwq/facemask/MpDetector;->detectBuffer(Ljava/nio/ByteBuffer;IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v1

    .line 360
    goto :goto_a5

    .line 361
    :cond_9b
    iget-object v2, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->landmarks:Lwq/facemask/MpDetector;
    invoke-static {v2}, Lwq/facemask/MpFastBackend;->access$17(Lwq/facemask/MpFastBackend;)Lwq/facemask/MpDetector;

    move-result-object v2

    invoke-virtual {v2, v1, v4, v5, v8}, Lwq/facemask/MpDetector;->detect([IIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v1
    :try_end_a5
    .catchall {:try_start_8d .. :try_end_a5} :catchall_ab

    .line 356
    :goto_a5
    :try_start_a5
    monitor-exit v0
    :try_end_a6
    .catchall {:try_start_a5 .. :try_end_a6} :catchall_a7

    goto :goto_b3

    :catchall_a7
    move-exception v2

    move-object v12, v1

    move-object v1, v2

    goto :goto_ac

    :catchall_ab
    move-exception v1

    :goto_ac
    :try_start_ac
    monitor-exit v0
    :try_end_ad
    .catchall {:try_start_ac .. :try_end_ad} :catchall_ab

    :try_start_ad
    throw v1
    :try_end_ae
    .catchall {:try_start_ad .. :try_end_ae} :catchall_ae

    .line 364
    :catchall_ae
    move-exception v0

    move-object v14, v12

    move-object v12, v0

    move-object v0, v14

    .line 365
    move-object v1, v0

    .line 368
    :goto_b3
    iget-object v0, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/MpFastBackend;->access$0(Lwq/facemask/MpFastBackend;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 369
    :try_start_ba
    iget-object v0, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    invoke-static {v0, v13}, Lwq/facemask/MpFastBackend;->access$15(Lwq/facemask/MpFastBackend;Z)V

    .line 370
    if-eqz v1, :cond_f1

    invoke-virtual {v1}, Lwq/facemask/FaceBackend$Result;->hasEyes()Z

    move-result v0

    if-eqz v0, :cond_f1

    if-eqz v11, :cond_f1

    iget-object v0, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->closed:Z
    invoke-static {v0}, Lwq/facemask/MpFastBackend;->access$2(Lwq/facemask/MpFastBackend;)Z

    move-result v0

    if-nez v0, :cond_f1

    .line 371
    iget v0, v1, Lwq/facemask/FaceBackend$Result;->rx:F

    iget v3, v1, Lwq/facemask/FaceBackend$Result;->lx:F

    sub-float/2addr v0, v3

    float-to-double v3, v0

    iget v0, v1, Lwq/facemask/FaceBackend$Result;->ry:F

    iget v5, v1, Lwq/facemask/FaceBackend$Result;->ly:F

    sub-float/2addr v0, v5

    float-to-double v5, v0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    const-wide/high16 v5, 0x4010000000000000L    # 4.0

    cmpl-double v0, v3, v5

    if-ltz v0, :cond_f1

    .line 372
    iget-object v0, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    new-instance v3, Lwq/facemask/MpFastBackend$Anchor;

    invoke-direct {v3, v1, v11, v9, v10}, Lwq/facemask/MpFastBackend$Anchor;-><init>(Lwq/facemask/FaceBackend$Result;Lwq/facemask/MpFastBackend$FastSample;II)V

    invoke-static {v0, v3}, Lwq/facemask/MpFastBackend;->access$18(Lwq/facemask/MpFastBackend;Lwq/facemask/MpFastBackend$Anchor;)V

    .line 374
    :cond_f1
    iget-object v0, p0, Lwq/facemask/MpFastBackend$HeavyWorker;->this$0:Lwq/facemask/MpFastBackend;

    # getter for: Lwq/facemask/MpFastBackend;->lock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/MpFastBackend;->access$0(Lwq/facemask/MpFastBackend;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 368
    monitor-exit v2
    :try_end_fb
    .catchall {:try_start_ba .. :try_end_fb} :catchall_106

    .line 376
    if-eqz v12, :cond_5

    .line 377
    const-string v0, "facemask-fast"

    const-string v1, "heavy landmark refresh failed"

    invoke-static {v0, v1, v12}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 318
    goto/16 :goto_5

    .line 368
    :catchall_106
    move-exception v0

    :try_start_107
    monitor-exit v2
    :try_end_108
    .catchall {:try_start_107 .. :try_end_108} :catchall_106

    throw v0

    .line 327
    :catchall_109
    move-exception v1

    :try_start_10a
    monitor-exit v0
    :try_end_10b
    .catchall {:try_start_10a .. :try_end_10b} :catchall_109

    throw v1
.end method
