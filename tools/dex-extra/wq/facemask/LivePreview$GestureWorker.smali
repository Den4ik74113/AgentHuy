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

    .line 1167
    iput-object p1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$GestureWorker;)V
    .registers 3

    .line 1167
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$GestureWorker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method

.method private releaseGestures()V
    .registers 3

    .line 1173
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 1175
    :try_start_5
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->close()V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 1176
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 1178
    iput-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    .line 1180
    :cond_f
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_25

    .line 1182
    :try_start_13
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_23

    .line 1183
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_20
    .catchall {:try_start_13 .. :try_end_20} :catchall_21

    goto :goto_22

    .line 1185
    :catchall_21
    move-exception v0

    :goto_22
    nop

    .line 1187
    :cond_23
    iput-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    .line 1189
    :cond_25
    return-void
.end method

.method private returnFrame([I)V
    .registers 4

    .line 1193
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1194
    :try_start_7
    iget-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureScratch:[I
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$38(Lwq/facemask/LivePreview;)[I

    move-result-object v1

    if-nez v1, :cond_1c

    .line 1195
    iget-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v1, p1}, Lwq/facemask/LivePreview;->access$39(Lwq/facemask/LivePreview;[I)V

    .line 1193
    :cond_1c
    monitor-exit v0

    .line 1198
    return-void

    .line 1193
    :catchall_1e
    move-exception p1

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_7 .. :try_end_20} :catchall_1e

    throw p1
.end method


# virtual methods
.method public run()V
    .registers 22

    .line 1204
    move-object/from16 v1, p0

    const/4 v0, 0x0

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 1205
    nop

    .line 1206
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1207
    :try_start_e
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    iget-object v3, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v3

    iget-object v4, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v4

    mul-int v3, v3, v4

    new-array v3, v3, [I

    invoke-static {v0, v3}, Lwq/facemask/LivePreview;->access$39(Lwq/facemask/LivePreview;[I)V

    .line 1206
    monitor-exit v2
    :try_end_24
    .catchall {:try_start_e .. :try_end_24} :catchall_240

    const-wide/16 v4, 0x0

    .line 1210
    :cond_26
    :goto_26
    const/4 v6, 0x0

    :try_start_27
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_30

    .line 1314
    goto :goto_68

    .line 1213
    :cond_30
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_37
    .catchall {:try_start_27 .. :try_end_37} :catchall_1ff

    .line 1214
    :try_start_37
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_5e

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gesturePending:[I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$41(Lwq/facemask/LivePreview;)[I

    move-result-object v0
    :try_end_45
    .catchall {:try_start_37 .. :try_end_45} :catchall_1fc

    if-nez v0, :cond_5e

    .line 1216
    :try_start_47
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    const-wide/16 v8, 0x64

    invoke-virtual {v0, v8, v9}, Ljava/lang/Object;->wait(J)V
    :try_end_52
    .catch Ljava/lang/InterruptedException; {:try_start_47 .. :try_end_52} :catch_53
    .catchall {:try_start_47 .. :try_end_52} :catchall_1fc

    .line 1217
    goto :goto_5e

    :catch_53
    move-exception v0

    .line 1218
    :try_start_54
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_5e

    .line 1219
    monitor-exit v7

    goto :goto_68

    .line 1213
    :cond_5e
    :goto_5e
    monitor-exit v7
    :try_end_5f
    .catchall {:try_start_54 .. :try_end_5f} :catchall_1fc

    .line 1224
    :try_start_5f
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v0
    :try_end_65
    .catchall {:try_start_5f .. :try_end_65} :catchall_1ff

    if-nez v0, :cond_85

    .line 1225
    nop

    .line 1317
    :goto_68
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1318
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1319
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7

    .line 1320
    :try_start_75
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$39(Lwq/facemask/LivePreview;[I)V

    .line 1321
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$40(Lwq/facemask/LivePreview;[I)V

    .line 1319
    monitor-exit v7

    goto/16 :goto_21f

    :catchall_82
    move-exception v0

    monitor-exit v7
    :try_end_84
    .catchall {:try_start_75 .. :try_end_84} :catchall_82

    throw v0

    .line 1227
    :cond_85
    :try_start_85
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 1228
    invoke-static {}, Lwq/facemask/TrackSignals;->gesturesEnabled()Z

    move-result v0

    const-wide/16 v9, 0x7d0

    if-nez v0, :cond_a7

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->fruitNinjaWanted()Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$42(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_a7

    .line 1229
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1230
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1231
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1232
    nop

    .line 1233
    const-wide/16 v4, 0x0

    goto/16 :goto_12a

    :cond_a7
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    if-eqz v0, :cond_c4

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->isFailed()Z

    move-result v0

    if-eqz v0, :cond_c4

    .line 1234
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1235
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1236
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1237
    add-long v4, v7, v9

    .line 1238
    const-string v0, "preview: gesture failed, retry in 2s"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1239
    :cond_c3
    goto :goto_12a

    :cond_c4
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    if-nez v0, :cond_c3

    cmp-long v0, v7, v4

    if-ltz v0, :cond_c3

    .line 1240
    invoke-static {}, Lwq/facemask/TrackSignals;->gestureModelPath()Ljava/lang/String;

    move-result-object v0

    .line 1241
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v11

    const-wide/16 v12, 0x1388

    if-nez v11, :cond_e0

    .line 1242
    const-string v0, "\u043c\u043e\u0434\u0435\u043b\u044c \u0436\u0435\u0441\u0442\u043e\u0432 \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430"

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V
    :try_end_dd
    .catchall {:try_start_85 .. :try_end_dd} :catchall_1ff

    .line 1243
    add-long v4, v7, v12

    .line 1244
    goto :goto_12a

    .line 1246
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

    .line 1247
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v11

    .line 1248
    sget-object v14, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 1247
    invoke-static {v0, v11, v14}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    .line 1249
    const-string v0, "preview: gesture recognizer ready"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_10a
    .catchall {:try_start_e0 .. :try_end_10a} :catchall_10b

    .line 1250
    goto :goto_12a

    :catchall_10b
    move-exception v0

    .line 1251
    :try_start_10c
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1252
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 1253
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "preview: gesture "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1254
    add-long v4, v7, v12

    .line 1261
    :goto_12a
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_131
    .catchall {:try_start_10c .. :try_end_131} :catchall_1ff

    .line 1262
    :try_start_131
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gesturePending:[I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$41(Lwq/facemask/LivePreview;)[I

    move-result-object v12

    .line 1263
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gesturePendingStampMs:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$44(Lwq/facemask/LivePreview;)J

    move-result-wide v13

    .line 1264
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gesturePendingGeneration:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$45(Lwq/facemask/LivePreview;)I

    move-result v8

    .line 1265
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$40(Lwq/facemask/LivePreview;[I)V

    .line 1261
    monitor-exit v7
    :try_end_149
    .catchall {:try_start_131 .. :try_end_149} :catchall_1f9

    .line 1267
    if-nez v12, :cond_14d

    .line 1268
    goto/16 :goto_26

    .line 1270
    :cond_14d
    :try_start_14d
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->suspended:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_15a

    .line 1271
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V

    .line 1272
    goto/16 :goto_26

    .line 1274
    :cond_15a
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->switchGeneration:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$10(Lwq/facemask/LivePreview;)I

    move-result v0

    if-eq v8, v0, :cond_167

    .line 1275
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V

    .line 1276
    goto/16 :goto_26

    .line 1278
    :cond_167
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    if-eqz v0, :cond_1f4

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;
    :try_end_16d
    .catchall {:try_start_14d .. :try_end_16d} :catchall_1ff

    if-nez v0, :cond_171

    goto/16 :goto_1f4

    .line 1283
    :cond_171
    :try_start_171
    iget-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v7, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v17

    iget-object v7, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$17(Lwq/facemask/LivePreview;)I

    move-result v18

    move-wide v14, v13

    const/4 v13, 0x0

    move-wide/from16 v19, v14

    const/4 v15, 0x0

    const/16 v16, 0x0

    move v14, v0

    move-wide/from16 v2, v19

    invoke-virtual/range {v11 .. v18}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_192
    .catchall {:try_start_171 .. :try_end_192} :catchall_1e7

    .line 1284
    nop

    .line 1292
    :try_start_193
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V
    :try_end_196
    .catchall {:try_start_193 .. :try_end_196} :catchall_1ff

    .line 1294
    :try_start_196
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    iget-object v7, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v7, v2, v3}, Lwq/facemask/GestureTracker;->detect(Landroid/graphics/Bitmap;J)Ljava/lang/String;
    :try_end_19d
    .catchall {:try_start_196 .. :try_end_19d} :catchall_19e

    .line 1295
    goto :goto_1bb

    :catchall_19e
    move-exception v0

    .line 1296
    :try_start_19f
    const-string v2, "facemask-preview"

    const-string v3, "gesture"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1297
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "gesture "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 1298
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1300
    :goto_1bb
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->switchGeneration:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$10(Lwq/facemask/LivePreview;)I

    move-result v0

    if-eq v8, v0, :cond_1c9

    .line 1303
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1304
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1306
    :cond_1c9
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->isFailed()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 1307
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1308
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1309
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1310
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    add-long v4, v2, v9

    .line 1311
    const-string v0, "preview: gesture failed, retry in 2s"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    goto/16 :goto_26

    .line 1284
    :catchall_1e7
    move-exception v0

    .line 1285
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V

    .line 1286
    const-string v2, "facemask-preview"

    const-string v3, "gesture bitmap"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1287
    goto/16 :goto_26

    .line 1279
    :cond_1f4
    :goto_1f4
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V
    :try_end_1f7
    .catchall {:try_start_19f .. :try_end_1f7} :catchall_1ff

    .line 1280
    goto/16 :goto_26

    .line 1261
    :catchall_1f9
    move-exception v0

    :try_start_1fa
    monitor-exit v7
    :try_end_1fb
    .catchall {:try_start_1fa .. :try_end_1fb} :catchall_1f9

    :try_start_1fb
    throw v0
    :try_end_1fc
    .catchall {:try_start_1fb .. :try_end_1fc} :catchall_1ff

    .line 1213
    :catchall_1fc
    move-exception v0

    :try_start_1fd
    monitor-exit v7
    :try_end_1fe
    .catchall {:try_start_1fd .. :try_end_1fe} :catchall_1fc

    :try_start_1fe
    throw v0
    :try_end_1ff
    .catchall {:try_start_1fe .. :try_end_1ff} :catchall_1ff

    .line 1314
    :catchall_1ff
    move-exception v0

    .line 1315
    :try_start_200
    const-string v2, "facemask-preview"

    const-string v3, "gesture init"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_207
    .catchall {:try_start_200 .. :try_end_207} :catchall_223

    .line 1317
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1318
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1319
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1320
    :try_start_214
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$39(Lwq/facemask/LivePreview;[I)V

    .line 1321
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$40(Lwq/facemask/LivePreview;[I)V

    .line 1319
    monitor-exit v2

    .line 1324
    :goto_21f
    return-void

    .line 1319
    :catchall_220
    move-exception v0

    monitor-exit v2
    :try_end_222
    .catchall {:try_start_214 .. :try_end_222} :catchall_220

    throw v0

    .line 1316
    :catchall_223
    move-exception v0

    .line 1317
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1318
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1319
    iget-object v2, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1320
    :try_start_231
    iget-object v2, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v2, v6}, Lwq/facemask/LivePreview;->access$39(Lwq/facemask/LivePreview;[I)V

    .line 1321
    iget-object v2, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v2, v6}, Lwq/facemask/LivePreview;->access$40(Lwq/facemask/LivePreview;[I)V

    .line 1319
    monitor-exit v3
    :try_end_23c
    .catchall {:try_start_231 .. :try_end_23c} :catchall_23d

    .line 1323
    throw v0

    .line 1319
    :catchall_23d
    move-exception v0

    :try_start_23e
    monitor-exit v3
    :try_end_23f
    .catchall {:try_start_23e .. :try_end_23f} :catchall_23d

    throw v0

    .line 1206
    :catchall_240
    move-exception v0

    :try_start_241
    monitor-exit v2
    :try_end_242
    .catchall {:try_start_241 .. :try_end_242} :catchall_240

    throw v0
.end method
