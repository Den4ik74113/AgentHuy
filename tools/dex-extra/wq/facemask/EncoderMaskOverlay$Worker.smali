.class final Lwq/facemask/EncoderMaskOverlay$Worker;
.super Ljava/lang/Thread;
.source "EncoderMaskOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/EncoderMaskOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Worker"
.end annotation


# instance fields
.field private final capSize:I

.field private final config:Ljava/lang/String;

.field private final gen:I

.field private final headlessMode:Z

.field private final refreshMs:I

.field private volatile running:Z

.field private final size:I


# direct methods
.method constructor <init>(Ljava/lang/String;IIIZI)V
    .registers 8

    .line 1179
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1177
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 1181
    iput-object p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    .line 1182
    iput p2, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1183
    iput p3, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    .line 1184
    iput p4, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    .line 1185
    iput-boolean p5, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z

    .line 1186
    iput p6, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    .line 1187
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V
    .registers 2

    .line 1177
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    return-void
.end method

.method private readPixels(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    .registers 13

    .line 1480
    iget-object v0, p1, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 1481
    iget-object v0, p1, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v0

    .line 1482
    iget-object p1, p1, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    .line 1483
    iget v2, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    .line 1488
    const/4 v3, 0x0

    :goto_14
    iget v4, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    if-lt v3, v4, :cond_19

    .line 1498
    return-void

    .line 1489
    :cond_19
    iget v4, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    add-int/lit8 v4, v4, -0x1

    sub-int/2addr v4, v3

    mul-int v4, v4, v2

    .line 1490
    mul-int v5, v3, v2

    .line 1491
    const/4 v6, 0x0

    :goto_23
    if-lt v6, v2, :cond_28

    .line 1488
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 1492
    :cond_28
    add-int v7, v4, v6

    invoke-virtual {v0, v7}, Ljava/nio/IntBuffer;->get(I)I

    move-result v7

    .line 1494
    add-int v8, v5, v6

    const v9, -0xff0100

    and-int/2addr v9, v7

    .line 1495
    and-int/lit16 v10, v7, 0xff

    shl-int/lit8 v10, v10, 0x10

    or-int/2addr v9, v10

    shr-int/lit8 v7, v7, 0x10

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v7, v9

    .line 1494
    aput v7, p1, v8

    .line 1491
    add-int/lit8 v6, v6, 0x1

    goto :goto_23
.end method

.method private waitBrief(J)V
    .registers 7

    .line 1501
    # getter for: Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$26()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1503
    :try_start_5
    # getter for: Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$26()Ljava/lang/Object;

    move-result-object v1

    const-wide/16 v2, 0x28

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-virtual {v1, p1, p2}, Ljava/lang/Object;->wait(J)V
    :try_end_18
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_18} :catch_1b
    .catchall {:try_start_5 .. :try_end_18} :catchall_19

    .line 1504
    goto :goto_1f

    .line 1501
    :catchall_19
    move-exception p1

    goto :goto_21

    .line 1504
    :catch_1b
    move-exception p1

    .line 1505
    const/4 p1, 0x0

    :try_start_1d
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 1501
    :goto_1f
    monitor-exit v0

    .line 1508
    return-void

    .line 1501
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_19

    throw p1
.end method


# virtual methods
.method public run()V
    .registers 65

    .line 1191
    move-object/from16 v1, p0

    const-string v0, "x"

    const-string v2, "overlay: "

    .line 1192
    nop

    .line 1194
    const/4 v4, 0x0

    :try_start_8
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 1195
    iget-object v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    invoke-static {v5}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v5

    .line 1196
    iget-boolean v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z
    :try_end_13
    .catchall {:try_start_8 .. :try_end_13} :catchall_5f1

    if-eqz v6, :cond_26

    .line 1199
    :try_start_15
    iget-object v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    const-string v7, "ovHeavy"

    # invokes: Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I
    invoke-static {v6, v7, v4}, Lwq/facemask/EncoderMaskOverlay;->access$2(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v6

    invoke-static {v6}, Lwq/facemask/MpFastBackend;->setLiveLandmarkEvery(I)V
    :try_end_20
    .catchall {:try_start_15 .. :try_end_20} :catchall_21

    goto :goto_26

    .line 1458
    :catchall_21
    move-exception v0

    move-object v10, v2

    const/4 v3, 0x0

    goto/16 :goto_5f7

    .line 1201
    :cond_26
    :goto_26
    :try_start_26
    new-instance v6, Lwq/facemask/MaskEngine;

    invoke-direct {v6, v5}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_2b
    .catchall {:try_start_26 .. :try_end_2b} :catchall_5f1

    .line 1202
    :try_start_2b
    iget-object v5, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_2d
    .catchall {:try_start_2b .. :try_end_2d} :catchall_5ea

    if-eqz v5, :cond_50

    :try_start_2f
    iget-object v5, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_50

    .line 1203
    iget-boolean v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z

    if-eqz v0, :cond_43

    .line 1206
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1208
    :cond_43
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4b
    .catchall {:try_start_2f .. :try_end_4b} :catchall_4b

    .line 1458
    :catchall_4b
    move-exception v0

    move-object v10, v2

    move-object v3, v6

    goto/16 :goto_5f7

    .line 1210
    :cond_50
    :try_start_50
    iget-boolean v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z
    :try_end_52
    .catchall {:try_start_50 .. :try_end_52} :catchall_5ea

    const/16 v18, 0x1

    if-eqz v5, :cond_6e

    .line 1217
    :try_start_56
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget-object v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    invoke-static {v5, v7}, Lwq/facemask/MaskPose;->useEncoder(ILjava/lang/String;)V

    .line 1218
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$3(Z)V
    :try_end_60
    .catchall {:try_start_56 .. :try_end_60} :catchall_4b

    .line 1219
    nop

    .line 1220
    :try_start_61
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1221
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$4(Z)V
    :try_end_67
    .catchall {:try_start_61 .. :try_end_67} :catchall_69

    const/4 v5, 0x1

    goto :goto_6f

    .line 1458
    :catchall_69
    move-exception v0

    move-object v10, v2

    :goto_6b
    move-object v3, v6

    goto/16 :goto_5f9

    .line 1210
    :cond_6e
    const/4 v5, 0x0

    .line 1223
    :goto_6f
    :try_start_6f
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "overlay: engine ready ("

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 1224
    iget-boolean v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z
    :try_end_88
    .catchall {:try_start_6f .. :try_end_88} :catchall_5df

    if-eqz v8, :cond_ab

    :try_start_8a
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, ", encoder tracking "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_a5
    .catchall {:try_start_8a .. :try_end_a5} :catchall_a6

    goto :goto_ad

    .line 1458
    :catchall_a6
    move-exception v0

    move-object v10, v2

    move/from16 v18, v5

    goto :goto_6b

    .line 1225
    :cond_ab
    :try_start_ab
    const-string v0, ", preview poses"

    .line 1224
    :goto_ad
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1225
    const-string v7, ")"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1223
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1227
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    mul-int v0, v0, v7

    .line 1228
    new-array v15, v0, [I

    .line 1229
    new-array v14, v0, [I

    .line 1230
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    if-ne v7, v8, :cond_d1

    const/16 v19, 0x0

    goto :goto_d5

    :cond_d1
    new-array v7, v0, [I

    move-object/from16 v19, v7

    .line 1231
    :goto_d5
    const/4 v7, 0x4

    new-array v13, v7, [Ljava/nio/ByteBuffer;

    .line 1232
    const/4 v8, 0x0

    :goto_d9
    if-lt v8, v7, :cond_5af

    .line 1235
    nop

    .line 1236
    nop

    .line 1237
    nop

    .line 1238
    nop

    .line 1239
    const/4 v8, 0x7

    new-array v12, v8, [F

    .line 1240
    nop

    .line 1241
    nop

    .line 1242
    nop

    .line 1243
    nop

    .line 1244
    nop

    .line 1245
    nop

    .line 1246
    nop

    .line 1247
    nop

    .line 1248
    nop

    .line 1249
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v20

    .line 1251
    const/4 v11, -0x1

    const-wide/16 v22, 0x0

    move-wide/from16 v16, v22

    move-wide/from16 v24, v16

    move-wide/from16 v29, v24

    move-wide/from16 v32, v29

    move-wide/from16 v34, v32

    move-wide/from16 v36, v34

    move-wide/from16 v38, v36

    move-wide/from16 v40, v38

    const/4 v10, -0x1

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v31, 0x0

    :cond_10b
    :goto_10b
    iget-boolean v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    if-eqz v8, :cond_589

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v9

    if-eq v8, v9, :cond_11d

    .line 1458
    move/from16 v49, v5

    move-object/from16 v46, v6

    goto/16 :goto_58d

    .line 1252
    :cond_11d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v42

    .line 1253
    # getter for: Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$5()Z

    move-result v8
    :try_end_125
    .catchall {:try_start_ab .. :try_end_125} :catchall_5df

    if-nez v8, :cond_133

    .line 1257
    const-wide/16 v8, 0x14

    :try_start_129
    # invokes: Lwq/facemask/EncoderMaskOverlay;->takeCapture(J)Lwq/facemask/EncoderMaskOverlay$Capture;
    invoke-static {v8, v9}, Lwq/facemask/EncoderMaskOverlay;->access$6(J)Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object v8

    .line 1258
    if-eqz v8, :cond_10b

    .line 1259
    # invokes: Lwq/facemask/EncoderMaskOverlay;->releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    invoke-static {v8}, Lwq/facemask/EncoderMaskOverlay;->access$7(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    :try_end_132
    .catchall {:try_start_129 .. :try_end_132} :catchall_a6

    .line 1261
    goto :goto_10b

    .line 1263
    :cond_133
    const-wide/16 v8, 0x28

    :try_start_135
    # invokes: Lwq/facemask/EncoderMaskOverlay;->takeCapture(J)Lwq/facemask/EncoderMaskOverlay$Capture;
    invoke-static {v8, v9}, Lwq/facemask/EncoderMaskOverlay;->access$6(J)Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object v3
    :try_end_139
    .catchall {:try_start_135 .. :try_end_139} :catchall_5df

    .line 1264
    if-eqz v3, :cond_223

    .line 1266
    if-eqz v5, :cond_210

    :try_start_13d
    # getter for: Lwq/facemask/EncoderMaskOverlay;->headless:Z
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$8()Z

    move-result v9

    if-eqz v9, :cond_210

    .line 1267
    invoke-direct {v1, v3}, Lwq/facemask/EncoderMaskOverlay$Worker;->readPixels(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 1268
    iget-object v9, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    .line 1269
    if-eqz v19, :cond_170

    .line 1275
    iget-object v9, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    .line 1276
    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    move-object/from16 v50, v13

    iget v13, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1275
    move/from16 v46, v8

    move-object/from16 v48, v14

    move-object/from16 v47, v15

    const-wide/16 v14, 0x1

    move-object v8, v9

    move v9, v7

    move v7, v10

    move/from16 v10, v46

    move-object/from16 v11, v19

    move-object/from16 v54, v12

    move v12, v4

    move-object/from16 v4, v50

    # invokes: Lwq/facemask/EncoderMaskOverlay;->scaleRgba([III[III)V
    invoke-static/range {v8 .. v13}, Lwq/facemask/EncoderMaskOverlay;->access$9([III[III)V

    .line 1277
    move-object/from16 v9, v19

    goto :goto_17a

    .line 1269
    :cond_170
    move v7, v10

    move-object/from16 v54, v12

    move-object v4, v13

    move-object/from16 v48, v14

    move-object/from16 v47, v15

    const-wide/16 v14, 0x1

    .line 1279
    :goto_17a
    iget-wide v10, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    sub-long v10, v10, v20

    long-to-float v8, v10

    const/high16 v10, 0x447a0000    # 1000.0f

    div-float/2addr v8, v10

    .line 1280
    nop

    .line 1281
    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v11, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1280
    invoke-virtual {v6, v9, v10, v11, v8}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    move-result-object v8

    .line 1282
    # getter for: Lwq/facemask/EncoderMaskOverlay;->processedFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$10()J

    move-result-wide v9

    add-long/2addr v9, v14

    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->access$11(J)V

    .line 1283
    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v10

    if-ne v9, v10, :cond_1ff

    .line 1284
    if-eqz v8, :cond_1e6

    iget-boolean v9, v8, Lwq/facemask/FaceTracker$Pose;->valid:Z

    if-eqz v9, :cond_1e6

    .line 1285
    iget v9, v8, Lwq/facemask/FaceTracker$Pose;->hw:F

    const/high16 v10, 0x3f800000    # 1.0f

    cmpl-float v9, v9, v10

    if-lez v9, :cond_1e1

    iget v9, v8, Lwq/facemask/FaceTracker$Pose;->fade:F

    const v10, 0x3a83126f    # 0.001f

    cmpl-float v9, v9, v10

    if-lez v9, :cond_1e1

    .line 1286
    iget v9, v8, Lwq/facemask/FaceTracker$Pose;->cx:F

    iget v10, v8, Lwq/facemask/FaceTracker$Pose;->cy:F

    iget v11, v8, Lwq/facemask/FaceTracker$Pose;->hw:F

    .line 1287
    iget v12, v8, Lwq/facemask/FaceTracker$Pose;->roll:F

    iget v13, v8, Lwq/facemask/FaceTracker$Pose;->yaw:F

    iget v14, v8, Lwq/facemask/FaceTracker$Pose;->pitch:F

    .line 1288
    iget v8, v8, Lwq/facemask/FaceTracker$Pose;->fade:F
    :try_end_1c0
    .catchall {:try_start_13d .. :try_end_1c0} :catchall_204

    move/from16 v49, v5

    move-object/from16 v46, v6

    :try_start_1c4
    iget-wide v5, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    .line 1286
    move/from16 v55, v9

    move/from16 v56, v10

    move/from16 v57, v11

    move/from16 v58, v12

    move/from16 v59, v13

    move/from16 v60, v14

    move/from16 v61, v8

    move-wide/from16 v62, v5

    invoke-static/range {v55 .. v63}, Lwq/facemask/MaskPose;->publishEncoder(FFFFFFFJ)V

    .line 1289
    iget-wide v5, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    .line 1290
    nop

    .line 1291
    move-wide/from16 v29, v5

    const/16 v31, 0x1

    goto :goto_21c

    .line 1285
    :cond_1e1
    move/from16 v49, v5

    move-object/from16 v46, v6

    goto :goto_1ea

    .line 1284
    :cond_1e6
    move/from16 v49, v5

    move-object/from16 v46, v6

    .line 1291
    :goto_1ea
    if-eqz v31, :cond_21c

    .line 1292
    iget-wide v5, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    sub-long v5, v5, v29

    const-wide/16 v8, 0x12c

    cmp-long v10, v5, v8

    if-lez v10, :cond_21c

    .line 1296
    invoke-static {}, Lwq/facemask/MaskPose;->clearEncoder()V
    :try_end_1f9
    .catchall {:try_start_1c4 .. :try_end_1f9} :catchall_1fd

    .line 1297
    nop

    .line 1301
    const/16 v31, 0x0

    goto :goto_21c

    :catchall_1fd
    move-exception v0

    goto :goto_209

    .line 1283
    :cond_1ff
    move/from16 v49, v5

    move-object/from16 v46, v6

    goto :goto_21c

    .line 1301
    :catchall_204
    move-exception v0

    move/from16 v49, v5

    move-object/from16 v46, v6

    .line 1302
    :goto_209
    :try_start_209
    # invokes: Lwq/facemask/EncoderMaskOverlay;->releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->access$7(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 1306
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$4(Z)V

    .line 1307
    throw v0

    .line 1266
    :cond_210
    move/from16 v49, v5

    move-object/from16 v46, v6

    move v7, v10

    move-object/from16 v54, v12

    move-object v4, v13

    move-object/from16 v48, v14

    move-object/from16 v47, v15

    .line 1302
    :cond_21c
    :goto_21c
    # invokes: Lwq/facemask/EncoderMaskOverlay;->releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->access$7(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 1306
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$4(Z)V

    goto :goto_22f

    .line 1264
    :cond_223
    move/from16 v49, v5

    move-object/from16 v46, v6

    move v7, v10

    move-object/from16 v54, v12

    move-object v4, v13

    move-object/from16 v48, v14

    move-object/from16 v47, v15

    .line 1309
    :goto_22f
    iget-boolean v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    if-nez v3, :cond_235

    .line 1310
    goto/16 :goto_58d

    .line 1312
    :cond_235
    # getter for: Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$5()Z

    move-result v3

    if-nez v3, :cond_23d

    .line 1313
    goto/16 :goto_2c8

    .line 1319
    :cond_23d
    invoke-static {}, Lwq/facemask/MaskPose;->version()I

    move-result v3

    .line 1320
    # getter for: Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$12()J

    move-result-wide v5

    cmp-long v8, v5, v22

    if-eqz v8, :cond_24e

    # getter for: Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$12()J

    move-result-wide v5

    goto :goto_250

    :cond_24e
    move-wide/from16 v5, v42

    .line 1321
    :goto_250
    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    const/4 v15, 0x2

    if-lez v8, :cond_267

    sub-long v8, v42, v24

    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    sub-int/2addr v10, v15

    int-to-long v10, v10

    cmp-long v12, v8, v10

    if-gez v12, :cond_267

    .line 1322
    iget v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    int-to-long v5, v3

    sub-long/2addr v5, v8

    invoke-direct {v1, v5, v6}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 1323
    goto :goto_2c8

    .line 1325
    :cond_267
    cmp-long v8, v42, v16

    if-ltz v8, :cond_26d

    const/4 v8, 0x1

    goto :goto_26e

    :cond_26d
    const/4 v8, 0x0

    .line 1326
    :goto_26e
    if-nez v8, :cond_27e

    if-ne v3, v7, :cond_27e

    .line 1327
    sub-long v5, v16, v42

    const-wide/16 v8, 0x1

    invoke-static {v8, v9, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    invoke-direct {v1, v5, v6}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 1328
    goto :goto_2c8

    .line 1330
    :cond_27e
    const/4 v8, 0x0

    const-wide/16 v9, 0x21

    if-nez v3, :cond_2be

    if-nez v26, :cond_2be

    .line 1331
    aget-object v5, v4, v27

    .line 1332
    add-int/lit8 v27, v27, 0x1

    const/4 v6, 0x4

    rem-int/lit8 v27, v27, 0x4

    .line 1333
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v5, v0}, Lwq/facemask/EncoderMaskOverlay;->access$13(Ljava/nio/ByteBuffer;I)V

    .line 1334
    iget v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v7

    if-ne v6, v7, :cond_2a7

    .line 1335
    add-int/lit8 v6, v28, 0x1

    const/4 v7, 0x0

    const/4 v11, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v5, v6, v8, v11, v7}, Lwq/facemask/EncoderMaskOverlay;->access$14(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 1336
    const-wide/16 v7, 0x1

    add-long v32, v32, v7

    invoke-static/range {v32 .. v33}, Lwq/facemask/EncoderMaskOverlay;->access$15(J)V

    move/from16 v28, v6

    .line 1338
    :cond_2a7
    nop

    .line 1339
    nop

    .line 1340
    add-long v16, v42, v9

    .line 1341
    move v10, v3

    move-object v13, v4

    move-object/from16 v6, v46

    move-object/from16 v15, v47

    move-object/from16 v14, v48

    move/from16 v5, v49

    move-object/from16 v12, v54

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v11, -0x1

    const/16 v26, 0x1

    goto/16 :goto_10b

    .line 1343
    :cond_2be
    if-eqz v26, :cond_2d9

    if-ne v3, v7, :cond_2d9

    .line 1344
    const-wide/16 v5, 0x28

    invoke-direct {v1, v5, v6}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 1345
    nop

    .line 1251
    :goto_2c8
    move-object v13, v4

    move v10, v7

    move-object/from16 v6, v46

    move-object/from16 v15, v47

    move-object/from16 v14, v48

    move/from16 v5, v49

    move-object/from16 v12, v54

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v11, -0x1

    goto/16 :goto_10b

    .line 1347
    :cond_2d9
    nop

    .line 1348
    add-long v50, v42, v9

    .line 1350
    move-object/from16 v14, v54

    invoke-static {v5, v6, v14}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v5

    .line 1351
    if-nez v5, :cond_332

    .line 1352
    if-nez v26, :cond_31f

    .line 1353
    aget-object v5, v4, v27

    .line 1354
    add-int/lit8 v27, v27, 0x1

    const/4 v6, 0x4

    rem-int/lit8 v27, v27, 0x4

    .line 1355
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v5, v0}, Lwq/facemask/EncoderMaskOverlay;->access$13(Ljava/nio/ByteBuffer;I)V

    .line 1356
    iget v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v7

    if-ne v6, v7, :cond_309

    .line 1357
    add-int/lit8 v6, v28, 0x1

    const/4 v7, 0x0

    const/4 v13, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v5, v6, v8, v7, v13}, Lwq/facemask/EncoderMaskOverlay;->access$14(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 1358
    const-wide/16 v16, 0x1

    add-long v32, v32, v16

    invoke-static/range {v32 .. v33}, Lwq/facemask/EncoderMaskOverlay;->access$15(J)V

    move/from16 v28, v6

    goto :goto_30a

    .line 1356
    :cond_309
    const/4 v13, 0x0

    .line 1360
    :goto_30a
    nop

    .line 1362
    move v10, v3

    move-object v13, v4

    move-object v12, v14

    move-object/from16 v6, v46

    move-object/from16 v15, v47

    move-object/from16 v14, v48

    move/from16 v5, v49

    move-wide/from16 v16, v50

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v11, -0x1

    const/16 v26, 0x1

    goto/16 :goto_10b

    .line 1352
    :cond_31f
    const/4 v13, 0x0

    move v10, v3

    move-object v13, v4

    move-object v12, v14

    move-object/from16 v6, v46

    move-object/from16 v15, v47

    move-object/from16 v14, v48

    move/from16 v5, v49

    move-wide/from16 v16, v50

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v11, -0x1

    goto/16 :goto_10b

    .line 1364
    :cond_332
    const/4 v13, 0x0

    const-wide/16 v16, 0x1

    .line 1366
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 1367
    const/high16 v7, -0x1000000

    move-object/from16 v12, v47

    invoke-static {v12, v7}, Ljava/util/Arrays;->fill([II)V

    .line 1368
    move-object/from16 v11, v48

    const/4 v10, -0x1

    invoke-static {v11, v10}, Ljava/util/Arrays;->fill([II)V

    .line 1369
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    int-to-float v7, v7

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v8

    int-to-float v8, v8

    div-float v26, v7, v8

    .line 1370
    invoke-static {}, Lwq/facemask/MaskPose;->animationTime()F

    move-result v44

    .line 1371
    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1372
    const/4 v7, 0x0

    aget v47, v14, v7

    mul-float v47, v47, v26

    aget v7, v14, v18

    mul-float v48, v7, v26

    aget v7, v14, v15

    mul-float v52, v7, v26

    .line 1373
    const/16 v53, 0x3

    aget v54, v14, v53

    const/4 v7, 0x4

    aget v45, v14, v7

    const/16 v55, 0x5

    aget v56, v14, v55
    :try_end_370
    .catchall {:try_start_209 .. :try_end_370} :catchall_586

    .line 1371
    const/16 v57, 0x4

    move-object/from16 v7, v46

    move/from16 v58, v8

    move-object v8, v12

    const/16 v59, -0x1

    move/from16 v10, v58

    move-object/from16 v58, v11

    move/from16 v11, v47

    move-object/from16 v47, v12

    move/from16 v12, v48

    move-object/from16 v48, v13

    move/from16 v13, v52

    move-wide/from16 v60, v16

    move-object/from16 v52, v58

    move/from16 v58, v3

    move-object v3, v14

    move/from16 v14, v54

    move-object/from16 v54, v2

    const/4 v2, 0x2

    move/from16 v15, v45

    move/from16 v16, v56

    move/from16 v17, v44

    :try_start_399
    invoke-virtual/range {v7 .. v17}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 1374
    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1375
    const/4 v7, 0x0

    aget v8, v3, v7

    mul-float v11, v8, v26

    aget v7, v3, v18

    mul-float v12, v7, v26

    aget v7, v3, v2

    mul-float v13, v7, v26

    .line 1376
    aget v14, v3, v53

    aget v15, v3, v57

    aget v16, v3, v55

    .line 1374
    move-object/from16 v7, v46

    move-object/from16 v8, v52

    move/from16 v17, v44

    invoke-virtual/range {v7 .. v17}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 1378
    aget-object v7, v4, v27

    .line 1379
    add-int/lit8 v27, v27, 0x1

    rem-int/lit8 v27, v27, 0x4

    .line 1380
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v8

    check-cast v8, Ljava/nio/ByteBuffer;

    .line 1381
    nop

    .line 1382
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_3cb
    if-lt v8, v0, :cond_506

    .line 1410
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v8

    check-cast v8, Ljava/nio/ByteBuffer;

    .line 1414
    div-int/lit16 v8, v0, 0x3e8

    const/16 v10, 0x8

    invoke-static {v10, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    if-lt v9, v8, :cond_3df

    const/4 v8, 0x1

    goto :goto_3e0

    :cond_3df
    const/4 v8, 0x0

    .line 1418
    :goto_3e0
    const/4 v9, 0x0

    aget v10, v3, v9

    mul-float v10, v10, v26

    aput v10, v3, v9

    .line 1419
    aget v9, v3, v18

    mul-float v9, v9, v26

    aput v9, v3, v18

    .line 1420
    aget v9, v3, v2

    mul-float v9, v9, v26

    aput v9, v3, v2

    .line 1421
    iget v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v9

    if-ne v2, v9, :cond_4ee

    .line 1422
    add-int/lit8 v2, v28, 0x1

    const/4 v9, 0x6

    aget v9, v3, v9

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v7, v2, v9, v8, v3}, Lwq/facemask/EncoderMaskOverlay;->access$14(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 1423
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    sub-long/2addr v9, v5

    long-to-int v5, v9

    invoke-static {v5}, Lwq/facemask/EncoderMaskOverlay;->access$17(I)V

    .line 1424
    add-long v5, v34, v60

    invoke-static {v5, v6}, Lwq/facemask/EncoderMaskOverlay;->access$18(J)V
    :try_end_411
    .catchall {:try_start_399 .. :try_end_411} :catchall_581

    .line 1425
    if-eqz v8, :cond_427

    .line 1426
    add-long v38, v38, v60

    :try_start_415
    invoke-static/range {v38 .. v39}, Lwq/facemask/EncoderMaskOverlay;->access$19(J)V
    :try_end_418
    .catchall {:try_start_415 .. :try_end_418} :catchall_41e

    .line 1427
    nop

    .line 1428
    move-wide/from16 v36, v22

    move-wide/from16 v7, v38

    goto :goto_42b

    .line 1458
    :catchall_41e
    move-exception v0

    move-object/from16 v3, v46

    move/from16 v18, v49

    move-object/from16 v10, v54

    goto/16 :goto_5f9

    .line 1429
    :cond_427
    add-long v36, v36, v60

    move-wide/from16 v7, v38

    .line 1431
    :goto_42b
    nop

    .line 1436
    :try_start_42c
    # getter for: Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$16()I

    move-result v9

    .line 1437
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10
    :try_end_434
    .catchall {:try_start_42c .. :try_end_434} :catchall_581

    .line 1438
    sub-long v12, v10, v40

    const-wide/16 v14, 0x7d0

    cmp-long v16, v12, v14

    if-lez v16, :cond_487

    .line 1439
    nop

    .line 1440
    :try_start_43d
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "overlay: pose "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " visible="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 1441
    const-string v13, " captured="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    # getter for: Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$20()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 1442
    const-string v13, " processed="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    # getter for: Lwq/facemask/EncoderMaskOverlay;->processedFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$10()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " render="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, "ms"

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 1440
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_485
    .catchall {:try_start_43d .. :try_end_485} :catchall_41e

    move-wide/from16 v40, v10

    .line 1448
    :cond_487
    const-wide/16 v9, 0x18

    cmp-long v11, v36, v9

    if-ltz v11, :cond_4ce

    :try_start_48d
    # getter for: Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$21()J

    move-result-wide v9

    cmp-long v11, v9, v22

    if-nez v11, :cond_4ce

    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v10

    if-ne v9, v10, :cond_4ce

    .line 1449
    const-string v9, "mask rendered no visible pixels"

    invoke-static {v9}, Lwq/facemask/EncoderMaskOverlay;->access$22(Ljava/lang/String;)V

    .line 1450
    new-instance v9, Ljava/lang/StringBuilder;
    :try_end_4a4
    .catchall {:try_start_48d .. :try_end_4a4} :catchall_581

    move-object/from16 v10, v54

    :try_start_4a6
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$23()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " -> post-processing"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1451
    const/4 v9, 0x0

    invoke-static {v9}, Lwq/facemask/EncoderMaskOverlay;->access$24(Z)V

    .line 1452
    invoke-static {v9}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1453
    invoke-static {v9}, Lwq/facemask/EncoderMaskOverlay;->access$25(Z)V

    .line 1454
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1455
    iput-boolean v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    goto :goto_4d0

    .line 1448
    :cond_4ce
    move-object/from16 v10, v54

    .line 1251
    :goto_4d0
    move/from16 v28, v2

    move-object v12, v3

    move-object v13, v4

    move-wide/from16 v34, v5

    move-wide/from16 v38, v7

    move-object v2, v10

    move-wide/from16 v24, v42

    move-object/from16 v6, v46

    move-object/from16 v15, v47

    move/from16 v5, v49

    move-wide/from16 v16, v50

    move-object/from16 v14, v52

    move/from16 v10, v58

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v11, -0x1

    const/16 v26, 0x0

    goto/16 :goto_10b

    .line 1421
    :cond_4ee
    move-object/from16 v10, v54

    move-object v12, v3

    move-object v13, v4

    move-object v2, v10

    move-object/from16 v6, v46

    move-object/from16 v15, v47

    move/from16 v5, v49

    move-wide/from16 v16, v50

    move-object/from16 v14, v52

    move/from16 v10, v58

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v11, -0x1

    const/16 v26, 0x0

    goto/16 :goto_10b

    .line 1383
    :cond_506
    move-object/from16 v10, v54

    aget v11, v47, v8

    .line 1384
    aget v12, v52, v8

    .line 1385
    shr-int/lit8 v13, v12, 0x10

    const/16 v14, 0xff

    and-int/2addr v13, v14

    shr-int/lit8 v15, v11, 0x10

    and-int/2addr v15, v14

    sub-int/2addr v13, v15

    .line 1386
    shr-int/lit8 v2, v12, 0x8

    and-int/2addr v2, v14

    move-object/from16 v54, v3

    shr-int/lit8 v3, v11, 0x8

    and-int/2addr v3, v14

    sub-int/2addr v2, v3

    .line 1387
    and-int/2addr v12, v14

    and-int/2addr v11, v14

    sub-int/2addr v12, v11

    .line 1388
    if-gez v13, :cond_524

    neg-int v13, v13

    .line 1389
    :cond_524
    if-gez v2, :cond_527

    neg-int v2, v2

    .line 1390
    :cond_527
    if-gez v12, :cond_52a

    neg-int v12, v12

    .line 1391
    :cond_52a
    if-le v13, v2, :cond_52d

    goto :goto_52e

    :cond_52d
    move v13, v2

    .line 1392
    :goto_52e
    if-le v12, v13, :cond_531

    goto :goto_532

    :cond_531
    move v12, v13

    .line 1393
    :goto_532
    rsub-int v2, v12, 0xff

    .line 1394
    const/4 v12, 0x2

    if-gt v2, v12, :cond_548

    .line 1395
    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 1396
    goto :goto_578

    .line 1398
    :cond_548
    add-int/lit8 v9, v9, 0x1

    .line 1399
    const/16 v13, 0xfa

    if-lt v2, v13, :cond_550

    .line 1400
    const/16 v2, 0xff

    .line 1402
    :cond_550
    mul-int/lit16 v15, v15, 0xff

    div-int/2addr v15, v2

    .line 1403
    mul-int/lit16 v3, v3, 0xff

    div-int/2addr v3, v2

    .line 1404
    mul-int/lit16 v11, v11, 0xff

    div-int/2addr v11, v2

    .line 1405
    if-le v15, v14, :cond_55d

    const/16 v15, 0xff

    .line 1406
    :cond_55d
    if-le v3, v14, :cond_561

    const/16 v3, 0xff

    .line 1407
    :cond_561
    if-le v11, v14, :cond_564

    goto :goto_565

    :cond_564
    move v14, v11

    .line 1408
    :goto_565
    int-to-byte v11, v15

    invoke-virtual {v7, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v11

    int-to-byte v3, v3

    invoke-virtual {v11, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    int-to-byte v11, v14

    invoke-virtual {v3, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    int-to-byte v2, v2

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;
    :try_end_578
    .catchall {:try_start_4a6 .. :try_end_578} :catchall_5dd

    .line 1382
    :goto_578
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v3, v54

    const/4 v2, 0x2

    move-object/from16 v54, v10

    goto/16 :goto_3cb

    .line 1458
    :catchall_581
    move-exception v0

    move-object/from16 v10, v54

    goto/16 :goto_5e5

    :catchall_586
    move-exception v0

    move-object v10, v2

    goto :goto_5e5

    .line 1251
    :cond_589
    move/from16 v49, v5

    move-object/from16 v46, v6

    .line 1464
    :goto_58d
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_59a

    if-eqz v49, :cond_59a

    .line 1465
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1467
    :cond_59a
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_5a6

    .line 1468
    const/4 v2, 0x0

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1470
    :cond_5a6
    nop

    .line 1472
    :try_start_5a7
    invoke-virtual/range {v46 .. v46}, Lwq/facemask/MaskEngine;->close()V
    :try_end_5aa
    .catchall {:try_start_5a7 .. :try_end_5aa} :catchall_5ac

    goto/16 :goto_645

    .line 1473
    :catchall_5ac
    move-exception v0

    goto/16 :goto_645

    .line 1233
    :cond_5af
    move-object v10, v2

    move/from16 v49, v5

    move-object/from16 v46, v6

    move-object v4, v13

    move-object/from16 v52, v14

    move-object/from16 v47, v15

    const/16 v48, 0x0

    const/16 v57, 0x4

    mul-int/lit8 v2, v0, 0x4

    :try_start_5bf
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    aput-object v2, v4, v8
    :try_end_5cd
    .catchall {:try_start_5bf .. :try_end_5cd} :catchall_5dd

    .line 1232
    add-int/lit8 v8, v8, 0x1

    move-object v13, v4

    move-object v2, v10

    move-object/from16 v6, v46

    move-object/from16 v15, v47

    move/from16 v5, v49

    move-object/from16 v14, v52

    const/4 v4, 0x0

    const/4 v7, 0x4

    goto/16 :goto_d9

    .line 1458
    :catchall_5dd
    move-exception v0

    goto :goto_5e5

    :catchall_5df
    move-exception v0

    move-object v10, v2

    move/from16 v49, v5

    move-object/from16 v46, v6

    :goto_5e5
    move-object/from16 v3, v46

    move/from16 v18, v49

    goto :goto_5f9

    :catchall_5ea
    move-exception v0

    move-object v10, v2

    move-object/from16 v46, v6

    move-object/from16 v3, v46

    goto :goto_5f7

    :catchall_5f1
    move-exception v0

    move-object v10, v2

    const/16 v48, 0x0

    move-object/from16 v3, v48

    :goto_5f7
    const/16 v18, 0x0

    .line 1459
    :goto_5f9
    :try_start_5f9
    iget v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v2, v4, :cond_627

    .line 1460
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "worker "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->access$22(Ljava/lang/String;)V

    .line 1461
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$23()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_627
    .catchall {:try_start_5f9 .. :try_end_627} :catchall_647

    .line 1464
    :cond_627
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_634

    if-eqz v18, :cond_634

    .line 1465
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1467
    :cond_634
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_640

    .line 1468
    const/4 v2, 0x0

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1470
    :cond_640
    if-eqz v3, :cond_646

    .line 1472
    :try_start_642
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_645
    .catchall {:try_start_642 .. :try_end_645} :catchall_5ac

    .line 1473
    :goto_645
    nop

    .line 1477
    :cond_646
    return-void

    .line 1463
    :catchall_647
    move-exception v0

    move-object v2, v0

    .line 1464
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v0, v4, :cond_656

    if-eqz v18, :cond_656

    .line 1465
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1467
    :cond_656
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v0, v4, :cond_662

    .line 1468
    const/4 v4, 0x0

    invoke-static {v4}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1470
    :cond_662
    if-eqz v3, :cond_66a

    .line 1472
    :try_start_664
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_667
    .catchall {:try_start_664 .. :try_end_667} :catchall_668

    .line 1473
    :goto_667
    goto :goto_66a

    :catchall_668
    move-exception v0

    goto :goto_667

    .line 1476
    :cond_66a
    :goto_66a
    throw v2
.end method
