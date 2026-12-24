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

    .line 1116
    iput-object p1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$GestureWorker;)V
    .registers 3

    .line 1116
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$GestureWorker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method

.method private releaseGestures()V
    .registers 3

    .line 1122
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 1124
    :try_start_5
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->close()V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 1125
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 1127
    iput-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    .line 1129
    :cond_f
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_25

    .line 1131
    :try_start_13
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_23

    .line 1132
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_20
    .catchall {:try_start_13 .. :try_end_20} :catchall_21

    goto :goto_22

    .line 1134
    :catchall_21
    move-exception v0

    :goto_22
    nop

    .line 1136
    :cond_23
    iput-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    .line 1138
    :cond_25
    return-void
.end method

.method private returnFrame([I)V
    .registers 4

    .line 1142
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1143
    :try_start_7
    iget-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureScratch:[I
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$35(Lwq/facemask/LivePreview;)[I

    move-result-object v1

    if-nez v1, :cond_1c

    .line 1144
    iget-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v1, p1}, Lwq/facemask/LivePreview;->access$36(Lwq/facemask/LivePreview;[I)V

    .line 1142
    :cond_1c
    monitor-exit v0

    .line 1147
    return-void

    .line 1142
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

    .line 1153
    move-object/from16 v1, p0

    const/4 v0, 0x0

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 1154
    nop

    .line 1155
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1156
    :try_start_e
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    iget-object v3, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v3

    iget-object v4, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v4

    mul-int v3, v3, v4

    new-array v3, v3, [I

    invoke-static {v0, v3}, Lwq/facemask/LivePreview;->access$36(Lwq/facemask/LivePreview;[I)V

    .line 1155
    monitor-exit v2
    :try_end_24
    .catchall {:try_start_e .. :try_end_24} :catchall_219

    const-wide/16 v2, 0x0

    move-wide v4, v2

    .line 1159
    :cond_27
    :goto_27
    const/4 v6, 0x0

    :try_start_28
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_31

    .line 1251
    goto :goto_69

    .line 1162
    :cond_31
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_38
    .catchall {:try_start_28 .. :try_end_38} :catchall_1d8

    .line 1163
    :try_start_38
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_5f

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gesturePending:[I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$38(Lwq/facemask/LivePreview;)[I

    move-result-object v0
    :try_end_46
    .catchall {:try_start_38 .. :try_end_46} :catchall_1d5

    if-nez v0, :cond_5f

    .line 1165
    :try_start_48
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    const-wide/16 v8, 0x64

    invoke-virtual {v0, v8, v9}, Ljava/lang/Object;->wait(J)V
    :try_end_53
    .catch Ljava/lang/InterruptedException; {:try_start_48 .. :try_end_53} :catch_54
    .catchall {:try_start_48 .. :try_end_53} :catchall_1d5

    .line 1166
    goto :goto_5f

    :catch_54
    move-exception v0

    .line 1167
    :try_start_55
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_5f

    .line 1168
    monitor-exit v7

    goto :goto_69

    .line 1162
    :cond_5f
    :goto_5f
    monitor-exit v7
    :try_end_60
    .catchall {:try_start_55 .. :try_end_60} :catchall_1d5

    .line 1173
    :try_start_60
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0
    :try_end_66
    .catchall {:try_start_60 .. :try_end_66} :catchall_1d8

    if-nez v0, :cond_86

    .line 1174
    nop

    .line 1254
    :goto_69
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1255
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1256
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7

    .line 1257
    :try_start_76
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$36(Lwq/facemask/LivePreview;[I)V

    .line 1258
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$37(Lwq/facemask/LivePreview;[I)V

    .line 1256
    monitor-exit v7

    goto/16 :goto_1f8

    :catchall_83
    move-exception v0

    monitor-exit v7
    :try_end_85
    .catchall {:try_start_76 .. :try_end_85} :catchall_83

    throw v0

    .line 1176
    :cond_86
    :try_start_86
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 1177
    invoke-static {}, Lwq/facemask/TrackSignals;->gesturesEnabled()Z

    move-result v0

    const-wide/16 v9, 0x7d0

    if-nez v0, :cond_a7

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->fruitNinjaWanted()Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$39(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_a7

    .line 1178
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1179
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1180
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1181
    nop

    .line 1182
    move-wide v4, v2

    goto/16 :goto_12a

    :cond_a7
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    if-eqz v0, :cond_c4

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->isFailed()Z

    move-result v0

    if-eqz v0, :cond_c4

    .line 1183
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1184
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1185
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1186
    add-long v4, v7, v9

    .line 1187
    const-string v0, "preview: gesture failed, retry in 2s"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1188
    :cond_c3
    goto :goto_12a

    :cond_c4
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    if-nez v0, :cond_c3

    cmp-long v0, v7, v4

    if-ltz v0, :cond_c3

    .line 1189
    invoke-static {}, Lwq/facemask/TrackSignals;->gestureModelPath()Ljava/lang/String;

    move-result-object v0

    .line 1190
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v11

    const-wide/16 v12, 0x1388

    if-nez v11, :cond_e0

    .line 1191
    const-string v0, "\u043c\u043e\u0434\u0435\u043b\u044c \u0436\u0435\u0441\u0442\u043e\u0432 \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430"

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V
    :try_end_dd
    .catchall {:try_start_86 .. :try_end_dd} :catchall_1d8

    .line 1192
    add-long v4, v7, v12

    .line 1193
    goto :goto_12a

    .line 1195
    :cond_e0
    :try_start_e0
    new-instance v11, Lwq/facemask/GestureTracker;

    iget-object v14, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;
    invoke-static {v14}, Lwq/facemask/LivePreview;->access$40(Lwq/facemask/LivePreview;)Landroid/view/ViewGroup;

    move-result-object v14

    invoke-virtual {v14}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v11, v14, v0}, Lwq/facemask/GestureTracker;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    .line 1196
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v11

    .line 1197
    sget-object v14, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 1196
    invoke-static {v0, v11, v14}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    .line 1198
    const-string v0, "preview: gesture recognizer ready"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_10a
    .catchall {:try_start_e0 .. :try_end_10a} :catchall_10b

    .line 1199
    goto :goto_12a

    :catchall_10b
    move-exception v0

    .line 1200
    :try_start_10c
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1201
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 1202
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "preview: gesture "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1203
    add-long v4, v7, v12

    .line 1209
    :goto_12a
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_131
    .catchall {:try_start_10c .. :try_end_131} :catchall_1d8

    .line 1210
    :try_start_131
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gesturePending:[I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$38(Lwq/facemask/LivePreview;)[I

    move-result-object v12

    .line 1211
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gesturePendingStampMs:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$41(Lwq/facemask/LivePreview;)J

    move-result-wide v13

    .line 1212
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$37(Lwq/facemask/LivePreview;[I)V

    .line 1209
    monitor-exit v7
    :try_end_143
    .catchall {:try_start_131 .. :try_end_143} :catchall_1d2

    .line 1214
    if-nez v12, :cond_147

    .line 1215
    goto/16 :goto_27

    .line 1217
    :cond_147
    :try_start_147
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->suspended:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_154

    .line 1218
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V

    .line 1219
    goto/16 :goto_27

    .line 1221
    :cond_154
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    if-eqz v0, :cond_1cd

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;
    :try_end_15a
    .catchall {:try_start_147 .. :try_end_15a} :catchall_1d8

    if-nez v0, :cond_15d

    goto :goto_1cd

    .line 1226
    :cond_15d
    :try_start_15d
    iget-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v7, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v17

    iget-object v7, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)I

    move-result v18

    move-wide v7, v13

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move v14, v0

    invoke-virtual/range {v11 .. v18}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_17a
    .catchall {:try_start_15d .. :try_end_17a} :catchall_1c0

    .line 1227
    nop

    .line 1235
    :try_start_17b
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V
    :try_end_17e
    .catchall {:try_start_17b .. :try_end_17e} :catchall_1d8

    .line 1237
    :try_start_17e
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    iget-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v11, v7, v8}, Lwq/facemask/GestureTracker;->detect(Landroid/graphics/Bitmap;J)Ljava/lang/String;
    :try_end_185
    .catchall {:try_start_17e .. :try_end_185} :catchall_186

    .line 1238
    goto :goto_1a3

    :catchall_186
    move-exception v0

    .line 1239
    :try_start_187
    const-string v7, "facemask-preview"

    const-string v8, "gesture"

    invoke-static {v7, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1240
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "gesture "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 1241
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1243
    :goto_1a3
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->isFailed()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1244
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1245
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1246
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1247
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    add-long/2addr v4, v9

    .line 1248
    const-string v0, "preview: gesture failed, retry in 2s"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    goto/16 :goto_27

    .line 1227
    :catchall_1c0
    move-exception v0

    .line 1228
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V

    .line 1229
    const-string v7, "facemask-preview"

    const-string v8, "gesture bitmap"

    invoke-static {v7, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1230
    goto/16 :goto_27

    .line 1222
    :cond_1cd
    :goto_1cd
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V
    :try_end_1d0
    .catchall {:try_start_187 .. :try_end_1d0} :catchall_1d8

    .line 1223
    goto/16 :goto_27

    .line 1209
    :catchall_1d2
    move-exception v0

    :try_start_1d3
    monitor-exit v7
    :try_end_1d4
    .catchall {:try_start_1d3 .. :try_end_1d4} :catchall_1d2

    :try_start_1d4
    throw v0
    :try_end_1d5
    .catchall {:try_start_1d4 .. :try_end_1d5} :catchall_1d8

    .line 1162
    :catchall_1d5
    move-exception v0

    :try_start_1d6
    monitor-exit v7
    :try_end_1d7
    .catchall {:try_start_1d6 .. :try_end_1d7} :catchall_1d5

    :try_start_1d7
    throw v0
    :try_end_1d8
    .catchall {:try_start_1d7 .. :try_end_1d8} :catchall_1d8

    .line 1251
    :catchall_1d8
    move-exception v0

    .line 1252
    :try_start_1d9
    const-string v2, "facemask-preview"

    const-string v3, "gesture init"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1e0
    .catchall {:try_start_1d9 .. :try_end_1e0} :catchall_1fc

    .line 1254
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1255
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1256
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1257
    :try_start_1ed
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$36(Lwq/facemask/LivePreview;[I)V

    .line 1258
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$37(Lwq/facemask/LivePreview;[I)V

    .line 1256
    monitor-exit v2

    .line 1261
    :goto_1f8
    return-void

    .line 1256
    :catchall_1f9
    move-exception v0

    monitor-exit v2
    :try_end_1fb
    .catchall {:try_start_1ed .. :try_end_1fb} :catchall_1f9

    throw v0

    .line 1253
    :catchall_1fc
    move-exception v0

    .line 1254
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1255
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1256
    iget-object v2, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1257
    :try_start_20a
    iget-object v2, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v2, v6}, Lwq/facemask/LivePreview;->access$36(Lwq/facemask/LivePreview;[I)V

    .line 1258
    iget-object v2, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v2, v6}, Lwq/facemask/LivePreview;->access$37(Lwq/facemask/LivePreview;[I)V

    .line 1256
    monitor-exit v3
    :try_end_215
    .catchall {:try_start_20a .. :try_end_215} :catchall_216

    .line 1260
    throw v0

    .line 1256
    :catchall_216
    move-exception v0

    :try_start_217
    monitor-exit v3
    :try_end_218
    .catchall {:try_start_217 .. :try_end_218} :catchall_216

    throw v0

    .line 1155
    :catchall_219
    move-exception v0

    :try_start_21a
    monitor-exit v2
    :try_end_21b
    .catchall {:try_start_21a .. :try_end_21b} :catchall_219

    throw v0
.end method
