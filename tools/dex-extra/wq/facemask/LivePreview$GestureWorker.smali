.class final Lwq/facemask/LivePreview$GestureWorker;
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
    name = "GestureWorker"
.end annotation


# instance fields
.field private gestureBitmap:Landroid/graphics/Bitmap;

.field private gestures:Lwq/facemask/GestureTracker;

.field final synthetic this$0:Lwq/facemask/LivePreview;


# direct methods
.method private constructor <init>(Lwq/facemask/LivePreview;)V
    .registers 2

    .line 1266
    iput-object p1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$GestureWorker;)V
    .registers 3

    .line 1266
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$GestureWorker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method

.method private releaseGestures()V
    .registers 3

    .line 1272
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 1274
    :try_start_5
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->close()V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 1275
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 1277
    iput-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    .line 1279
    :cond_f
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_25

    .line 1281
    :try_start_13
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_23

    .line 1282
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_20
    .catchall {:try_start_13 .. :try_end_20} :catchall_21

    goto :goto_22

    .line 1284
    :catchall_21
    move-exception v0

    :goto_22
    nop

    .line 1286
    :cond_23
    iput-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    .line 1288
    :cond_25
    return-void
.end method

.method private returnFrame([I)V
    .registers 4

    .line 1292
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1293
    :try_start_7
    iget-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureScratch:[I
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$38(Lwq/facemask/LivePreview;)[I

    move-result-object v1

    if-nez v1, :cond_1c

    .line 1294
    iget-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v1, p1}, Lwq/facemask/LivePreview;->access$39(Lwq/facemask/LivePreview;[I)V

    .line 1292
    :cond_1c
    monitor-exit v0

    .line 1297
    return-void

    .line 1292
    :catchall_1e
    move-exception p1

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_7 .. :try_end_20} :catchall_1e

    throw p1
.end method


# virtual methods
.method public run()V
    .registers 20

    .line 1303
    move-object/from16 v1, p0

    const/4 v0, 0x0

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 1304
    nop

    .line 1305
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1306
    :try_start_e
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    iget-object v3, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v3

    iget-object v4, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v4

    mul-int v3, v3, v4

    new-array v3, v3, [I

    invoke-static {v0, v3}, Lwq/facemask/LivePreview;->access$39(Lwq/facemask/LivePreview;[I)V

    .line 1305
    monitor-exit v2
    :try_end_24
    .catchall {:try_start_e .. :try_end_24} :catchall_235

    const-wide/16 v2, 0x0

    move-wide v4, v2

    .line 1309
    :cond_27
    :goto_27
    const/4 v6, 0x0

    :try_start_28
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_31

    .line 1411
    goto :goto_69

    .line 1312
    :cond_31
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_38
    .catchall {:try_start_28 .. :try_end_38} :catchall_1f4

    .line 1313
    :try_start_38
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_5f

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gesturePending:[I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$41(Lwq/facemask/LivePreview;)[I

    move-result-object v0
    :try_end_46
    .catchall {:try_start_38 .. :try_end_46} :catchall_1f1

    if-nez v0, :cond_5f

    .line 1315
    :try_start_48
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    const-wide/16 v8, 0x64

    invoke-virtual {v0, v8, v9}, Ljava/lang/Object;->wait(J)V
    :try_end_53
    .catch Ljava/lang/InterruptedException; {:try_start_48 .. :try_end_53} :catch_54
    .catchall {:try_start_48 .. :try_end_53} :catchall_1f1

    .line 1316
    goto :goto_5f

    :catch_54
    move-exception v0

    .line 1317
    :try_start_55
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_5f

    .line 1318
    monitor-exit v7

    goto :goto_69

    .line 1312
    :cond_5f
    :goto_5f
    monitor-exit v7
    :try_end_60
    .catchall {:try_start_55 .. :try_end_60} :catchall_1f1

    .line 1323
    :try_start_60
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0
    :try_end_66
    .catchall {:try_start_60 .. :try_end_66} :catchall_1f4

    if-nez v0, :cond_86

    .line 1324
    nop

    .line 1414
    :goto_69
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1415
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1416
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7

    .line 1417
    :try_start_76
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$39(Lwq/facemask/LivePreview;[I)V

    .line 1418
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$40(Lwq/facemask/LivePreview;[I)V

    .line 1416
    monitor-exit v7

    goto/16 :goto_214

    :catchall_83
    move-exception v0

    monitor-exit v7
    :try_end_85
    .catchall {:try_start_76 .. :try_end_85} :catchall_83

    throw v0

    .line 1326
    :cond_86
    :try_start_86
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 1327
    invoke-static {}, Lwq/facemask/TrackSignals;->gesturesEnabled()Z

    move-result v0

    const-wide/16 v9, 0x7d0

    if-nez v0, :cond_a7

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->fruitNinjaWanted()Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$42(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_a7

    .line 1328
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1329
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1330
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1331
    nop

    .line 1332
    move-wide v4, v2

    goto/16 :goto_12a

    :cond_a7
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    if-eqz v0, :cond_c4

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->isFailed()Z

    move-result v0

    if-eqz v0, :cond_c4

    .line 1333
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1334
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1335
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1336
    add-long v4, v7, v9

    .line 1337
    const-string v0, "preview: gesture failed, retry in 2s"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1338
    :cond_c3
    goto :goto_12a

    :cond_c4
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    if-nez v0, :cond_c3

    cmp-long v0, v7, v4

    if-ltz v0, :cond_c3

    .line 1339
    invoke-static {}, Lwq/facemask/TrackSignals;->gestureModelPath()Ljava/lang/String;

    move-result-object v0

    .line 1340
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v11

    const-wide/16 v12, 0x1388

    if-nez v11, :cond_e0

    .line 1341
    const-string v0, "\u043c\u043e\u0434\u0435\u043b\u044c \u0436\u0435\u0441\u0442\u043e\u0432 \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430"

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V
    :try_end_dd
    .catchall {:try_start_86 .. :try_end_dd} :catchall_1f4

    .line 1342
    add-long v4, v7, v12

    .line 1343
    goto :goto_12a

    .line 1345
    :cond_e0
    :try_start_e0
    new-instance v11, Lwq/facemask/GestureTracker;

    iget-object v14, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;
    invoke-static {v14}, Lwq/facemask/LivePreview;->access$43(Lwq/facemask/LivePreview;)Landroid/view/ViewGroup;

    move-result-object v14

    invoke-virtual {v14}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v11, v14, v0}, Lwq/facemask/GestureTracker;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    .line 1346
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v11

    .line 1347
    sget-object v14, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 1346
    invoke-static {v0, v11, v14}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    .line 1348
    const-string v0, "preview: gesture recognizer ready"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_10a
    .catchall {:try_start_e0 .. :try_end_10a} :catchall_10b

    .line 1349
    goto :goto_12a

    :catchall_10b
    move-exception v0

    .line 1350
    :try_start_10c
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1351
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 1352
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "preview: gesture "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1353
    add-long v4, v7, v12

    .line 1359
    :goto_12a
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_131
    .catchall {:try_start_10c .. :try_end_131} :catchall_1f4

    .line 1360
    :try_start_131
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gesturePending:[I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$41(Lwq/facemask/LivePreview;)[I

    move-result-object v12

    .line 1361
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gesturePendingStampMs:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$44(Lwq/facemask/LivePreview;)J

    move-result-wide v13

    .line 1362
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$40(Lwq/facemask/LivePreview;[I)V

    .line 1359
    monitor-exit v7
    :try_end_143
    .catchall {:try_start_131 .. :try_end_143} :catchall_1ee

    .line 1364
    if-nez v12, :cond_147

    .line 1365
    goto/16 :goto_27

    .line 1367
    :cond_147
    :try_start_147
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->suspended:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_154

    .line 1368
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V

    .line 1369
    goto/16 :goto_27

    .line 1371
    :cond_154
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->switching:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_161

    .line 1372
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V

    .line 1373
    goto/16 :goto_27

    .line 1375
    :cond_161
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    if-eqz v0, :cond_1e9

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;
    :try_end_167
    .catchall {:try_start_147 .. :try_end_167} :catchall_1f4

    if-nez v0, :cond_16b

    goto/16 :goto_1e9

    .line 1380
    :cond_16b
    :try_start_16b
    iget-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v7, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v17

    iget-object v7, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)I

    move-result v18

    move-wide v7, v13

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move v14, v0

    invoke-virtual/range {v11 .. v18}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_188
    .catchall {:try_start_16b .. :try_end_188} :catchall_1dc

    .line 1381
    nop

    .line 1389
    :try_start_189
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V
    :try_end_18c
    .catchall {:try_start_189 .. :try_end_18c} :catchall_1f4

    .line 1391
    :try_start_18c
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    iget-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v11, v7, v8}, Lwq/facemask/GestureTracker;->detect(Landroid/graphics/Bitmap;J)Ljava/lang/String;
    :try_end_193
    .catchall {:try_start_18c .. :try_end_193} :catchall_194

    .line 1392
    goto :goto_1b1

    :catchall_194
    move-exception v0

    .line 1393
    :try_start_195
    const-string v7, "facemask-preview"

    const-string v8, "gesture"

    invoke-static {v7, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1394
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "gesture "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 1395
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1397
    :goto_1b1
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->switching:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_1bf

    .line 1400
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1401
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1403
    :cond_1bf
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->isFailed()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1404
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1405
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1406
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1407
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    add-long/2addr v4, v9

    .line 1408
    const-string v0, "preview: gesture failed, retry in 2s"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    goto/16 :goto_27

    .line 1381
    :catchall_1dc
    move-exception v0

    .line 1382
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V

    .line 1383
    const-string v7, "facemask-preview"

    const-string v8, "gesture bitmap"

    invoke-static {v7, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1384
    goto/16 :goto_27

    .line 1376
    :cond_1e9
    :goto_1e9
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V
    :try_end_1ec
    .catchall {:try_start_195 .. :try_end_1ec} :catchall_1f4

    .line 1377
    goto/16 :goto_27

    .line 1359
    :catchall_1ee
    move-exception v0

    :try_start_1ef
    monitor-exit v7
    :try_end_1f0
    .catchall {:try_start_1ef .. :try_end_1f0} :catchall_1ee

    :try_start_1f0
    throw v0
    :try_end_1f1
    .catchall {:try_start_1f0 .. :try_end_1f1} :catchall_1f4

    .line 1312
    :catchall_1f1
    move-exception v0

    :try_start_1f2
    monitor-exit v7
    :try_end_1f3
    .catchall {:try_start_1f2 .. :try_end_1f3} :catchall_1f1

    :try_start_1f3
    throw v0
    :try_end_1f4
    .catchall {:try_start_1f3 .. :try_end_1f4} :catchall_1f4

    .line 1411
    :catchall_1f4
    move-exception v0

    .line 1412
    :try_start_1f5
    const-string v2, "facemask-preview"

    const-string v3, "gesture init"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1fc
    .catchall {:try_start_1f5 .. :try_end_1fc} :catchall_218

    .line 1414
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1415
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1416
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1417
    :try_start_209
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$39(Lwq/facemask/LivePreview;[I)V

    .line 1418
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$40(Lwq/facemask/LivePreview;[I)V

    .line 1416
    monitor-exit v2

    .line 1421
    :goto_214
    return-void

    .line 1416
    :catchall_215
    move-exception v0

    monitor-exit v2
    :try_end_217
    .catchall {:try_start_209 .. :try_end_217} :catchall_215

    throw v0

    .line 1413
    :catchall_218
    move-exception v0

    .line 1414
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1415
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1416
    iget-object v2, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1417
    :try_start_226
    iget-object v2, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v2, v6}, Lwq/facemask/LivePreview;->access$39(Lwq/facemask/LivePreview;[I)V

    .line 1418
    iget-object v2, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v2, v6}, Lwq/facemask/LivePreview;->access$40(Lwq/facemask/LivePreview;[I)V

    .line 1416
    monitor-exit v3
    :try_end_231
    .catchall {:try_start_226 .. :try_end_231} :catchall_232

    .line 1420
    throw v0

    .line 1416
    :catchall_232
    move-exception v0

    :try_start_233
    monitor-exit v3
    :try_end_234
    .catchall {:try_start_233 .. :try_end_234} :catchall_232

    throw v0

    .line 1305
    :catchall_235
    move-exception v0

    :try_start_236
    monitor-exit v2
    :try_end_237
    .catchall {:try_start_236 .. :try_end_237} :catchall_235

    throw v0
.end method
