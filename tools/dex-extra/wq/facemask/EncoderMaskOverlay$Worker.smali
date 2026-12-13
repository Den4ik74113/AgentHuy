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

    .line 1116
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1114
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 1118
    iput-object p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    .line 1119
    iput p2, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1120
    iput p3, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    .line 1121
    iput p4, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    .line 1122
    iput-boolean p5, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z

    .line 1123
    iput p6, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    .line 1124
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V
    .registers 2

    .line 1114
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    return-void
.end method

.method private readPixels(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    .registers 8

    .line 1404
    iget-object v0, p1, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1405
    iget-object v0, p1, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v0

    .line 1406
    iget-object p1, p1, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    .line 1407
    array-length v2, p1

    .line 1408
    nop

    :goto_10
    if-lt v1, v2, :cond_13

    .line 1413
    return-void

    .line 1409
    :cond_13
    invoke-virtual {v0, v1}, Ljava/nio/IntBuffer;->get(I)I

    move-result v3

    .line 1411
    const v4, -0xff0100

    and-int/2addr v4, v3

    and-int/lit16 v5, v3, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    shr-int/lit8 v3, v3, 0x10

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v3, v4

    aput v3, p1, v1

    .line 1408
    add-int/lit8 v1, v1, 0x1

    goto :goto_10
.end method

.method private waitBrief(J)V
    .registers 7

    .line 1416
    # getter for: Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$25()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1418
    :try_start_5
    # getter for: Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$25()Ljava/lang/Object;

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

    .line 1419
    goto :goto_1f

    .line 1416
    :catchall_19
    move-exception p1

    goto :goto_21

    .line 1419
    :catch_1b
    move-exception p1

    .line 1420
    const/4 p1, 0x0

    :try_start_1d
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 1416
    :goto_1f
    monitor-exit v0

    .line 1423
    return-void

    .line 1416
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_19

    throw p1
.end method


# virtual methods
.method public run()V
    .registers 65

    .line 1128
    move-object/from16 v1, p0

    const-string v0, "x"

    const-string v2, "overlay: "

    .line 1129
    nop

    .line 1131
    const/4 v4, 0x0

    :try_start_8
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 1132
    iget-object v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    invoke-static {v5}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v5

    .line 1133
    iget-boolean v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z
    :try_end_13
    .catchall {:try_start_8 .. :try_end_13} :catchall_5d8

    if-eqz v6, :cond_28

    .line 1136
    :try_start_15
    iget-object v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    const-string v7, "ovHeavy"

    # invokes: Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I
    invoke-static {v6, v7, v4}, Lwq/facemask/EncoderMaskOverlay;->access$2(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v6

    invoke-static {v6}, Lwq/facemask/MpFastBackend;->setLiveLandmarkEvery(I)V
    :try_end_20
    .catchall {:try_start_15 .. :try_end_20} :catchall_21

    goto :goto_28

    .line 1382
    :catchall_21
    move-exception v0

    move-object v10, v2

    move/from16 v18, v4

    const/4 v3, 0x0

    goto/16 :goto_5e0

    .line 1138
    :cond_28
    :goto_28
    :try_start_28
    new-instance v6, Lwq/facemask/MaskEngine;

    invoke-direct {v6, v5}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_2d
    .catchall {:try_start_28 .. :try_end_2d} :catchall_5d8

    .line 1139
    :try_start_2d
    iget-object v5, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_2f
    .catchall {:try_start_2d .. :try_end_2f} :catchall_5d1

    if-eqz v5, :cond_54

    :try_start_31
    iget-object v5, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_54

    .line 1140
    iget-boolean v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z

    if-eqz v0, :cond_45

    .line 1143
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1145
    :cond_45
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4d
    .catchall {:try_start_31 .. :try_end_4d} :catchall_4d

    .line 1382
    :catchall_4d
    move-exception v0

    move-object v10, v2

    move/from16 v18, v4

    :goto_51
    move-object v3, v6

    goto/16 :goto_5e0

    .line 1147
    :cond_54
    :try_start_54
    iget-boolean v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z
    :try_end_56
    .catchall {:try_start_54 .. :try_end_56} :catchall_5d1

    const/16 v18, 0x1

    if-eqz v5, :cond_71

    .line 1154
    :try_start_5a
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget-object v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    invoke-static {v5, v7}, Lwq/facemask/MaskPose;->useEncoder(ILjava/lang/String;)V

    .line 1155
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$3(Z)V
    :try_end_64
    .catchall {:try_start_5a .. :try_end_64} :catchall_4d

    .line 1156
    nop

    .line 1157
    :try_start_65
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1158
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$4(Z)V
    :try_end_6b
    .catchall {:try_start_65 .. :try_end_6b} :catchall_6e

    move/from16 v5, v18

    goto :goto_72

    .line 1382
    :catchall_6e
    move-exception v0

    move-object v10, v2

    goto :goto_51

    .line 1147
    :cond_71
    move v5, v4

    .line 1160
    :goto_72
    :try_start_72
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

    .line 1161
    iget-boolean v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z
    :try_end_8b
    .catchall {:try_start_72 .. :try_end_8b} :catchall_5c6

    if-eqz v8, :cond_ae

    :try_start_8d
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
    :try_end_a8
    .catchall {:try_start_8d .. :try_end_a8} :catchall_a9

    goto :goto_b0

    .line 1382
    :catchall_a9
    move-exception v0

    move-object v10, v2

    move/from16 v18, v5

    goto :goto_51

    .line 1162
    :cond_ae
    :try_start_ae
    const-string v0, ", preview poses"

    .line 1161
    :goto_b0
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1162
    const-string v7, ")"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1160
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1164
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    mul-int/2addr v0, v7

    .line 1165
    new-array v15, v0, [I

    .line 1166
    new-array v14, v0, [I

    .line 1167
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    if-ne v7, v8, :cond_d3

    const/16 v19, 0x0

    goto :goto_d7

    :cond_d3
    new-array v7, v0, [I

    move-object/from16 v19, v7

    .line 1168
    :goto_d7
    const/4 v7, 0x4

    new-array v13, v7, [Ljava/nio/ByteBuffer;

    .line 1169
    move v8, v4

    :goto_db
    if-lt v8, v7, :cond_595

    .line 1172
    nop

    .line 1173
    nop

    .line 1174
    nop

    .line 1175
    nop

    .line 1176
    const/4 v8, 0x7

    new-array v12, v8, [F

    .line 1177
    nop

    .line 1178
    nop

    .line 1179
    nop

    .line 1180
    nop

    .line 1181
    nop

    .line 1182
    nop

    .line 1183
    nop

    .line 1184
    nop

    .line 1185
    nop

    .line 1186
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v20

    .line 1188
    const/4 v11, -0x1

    const-wide/16 v22, 0x0

    move/from16 v26, v4

    move/from16 v27, v26

    move/from16 v28, v27

    move/from16 v33, v28

    move v10, v11

    move-wide/from16 v16, v22

    move-wide/from16 v24, v16

    move-wide/from16 v29, v24

    move-wide/from16 v31, v29

    move-wide/from16 v34, v31

    move-wide/from16 v36, v34

    move-wide/from16 v38, v36

    move-wide/from16 v40, v38

    :goto_10d
    iget-boolean v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    if-eqz v8, :cond_56f

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v9

    if-eq v8, v9, :cond_11f

    .line 1382
    move/from16 v49, v5

    move-object/from16 v46, v6

    goto/16 :goto_573

    .line 1189
    :cond_11f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v42

    .line 1190
    const-wide/16 v8, 0x28

    # invokes: Lwq/facemask/EncoderMaskOverlay;->takeCapture(J)Lwq/facemask/EncoderMaskOverlay$Capture;
    invoke-static {v8, v9}, Lwq/facemask/EncoderMaskOverlay;->access$5(J)Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object v3
    :try_end_129
    .catchall {:try_start_ae .. :try_end_129} :catchall_5c6

    .line 1191
    if-eqz v3, :cond_213

    .line 1193
    if-eqz v5, :cond_200

    :try_start_12d
    # getter for: Lwq/facemask/EncoderMaskOverlay;->headless:Z
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$7()Z

    move-result v9

    if-eqz v9, :cond_200

    .line 1194
    invoke-direct {v1, v3}, Lwq/facemask/EncoderMaskOverlay$Worker;->readPixels(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 1195
    iget-object v9, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    .line 1196
    if-eqz v19, :cond_160

    .line 1202
    iget-object v9, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    .line 1203
    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    move-object/from16 v50, v13

    iget v13, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1202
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
    invoke-static/range {v8 .. v13}, Lwq/facemask/EncoderMaskOverlay;->access$8([III[III)V

    .line 1204
    move-object/from16 v9, v19

    goto :goto_16a

    .line 1196
    :cond_160
    move v7, v10

    move-object/from16 v54, v12

    move-object v4, v13

    move-object/from16 v48, v14

    move-object/from16 v47, v15

    const-wide/16 v14, 0x1

    .line 1206
    :goto_16a
    iget-wide v10, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    sub-long v10, v10, v20

    long-to-float v8, v10

    const/high16 v10, 0x447a0000    # 1000.0f

    div-float/2addr v8, v10

    .line 1207
    nop

    .line 1208
    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v11, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1207
    invoke-virtual {v6, v9, v10, v11, v8}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    move-result-object v8

    .line 1209
    # getter for: Lwq/facemask/EncoderMaskOverlay;->processedFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$9()J

    move-result-wide v9

    add-long/2addr v9, v14

    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->access$10(J)V

    .line 1210
    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v10

    if-ne v9, v10, :cond_1ef

    .line 1211
    if-eqz v8, :cond_1d6

    iget-boolean v9, v8, Lwq/facemask/FaceTracker$Pose;->valid:Z

    if-eqz v9, :cond_1d6

    .line 1212
    iget v9, v8, Lwq/facemask/FaceTracker$Pose;->hw:F

    const/high16 v10, 0x3f800000    # 1.0f

    cmpl-float v9, v9, v10

    if-lez v9, :cond_1d1

    iget v9, v8, Lwq/facemask/FaceTracker$Pose;->fade:F

    const v10, 0x3a83126f    # 0.001f

    cmpl-float v9, v9, v10

    if-lez v9, :cond_1d1

    .line 1213
    iget v9, v8, Lwq/facemask/FaceTracker$Pose;->cx:F

    iget v10, v8, Lwq/facemask/FaceTracker$Pose;->cy:F

    iget v11, v8, Lwq/facemask/FaceTracker$Pose;->hw:F

    .line 1214
    iget v12, v8, Lwq/facemask/FaceTracker$Pose;->roll:F

    iget v13, v8, Lwq/facemask/FaceTracker$Pose;->yaw:F

    iget v14, v8, Lwq/facemask/FaceTracker$Pose;->pitch:F

    .line 1215
    iget v8, v8, Lwq/facemask/FaceTracker$Pose;->fade:F
    :try_end_1b0
    .catchall {:try_start_12d .. :try_end_1b0} :catchall_1f4

    move/from16 v49, v5

    move-object/from16 v46, v6

    :try_start_1b4
    iget-wide v5, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    .line 1213
    move/from16 v55, v9

    move/from16 v56, v10

    move/from16 v57, v11

    move/from16 v58, v12

    move/from16 v59, v13

    move/from16 v60, v14

    move/from16 v61, v8

    move-wide/from16 v62, v5

    invoke-static/range {v55 .. v63}, Lwq/facemask/MaskPose;->publishEncoder(FFFFFFFJ)V

    .line 1216
    iget-wide v5, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    .line 1217
    nop

    .line 1218
    move-wide/from16 v31, v5

    move/from16 v33, v18

    goto :goto_20c

    .line 1212
    :cond_1d1
    move/from16 v49, v5

    move-object/from16 v46, v6

    goto :goto_1da

    .line 1211
    :cond_1d6
    move/from16 v49, v5

    move-object/from16 v46, v6

    .line 1218
    :goto_1da
    if-eqz v33, :cond_20c

    .line 1219
    iget-wide v5, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    sub-long v5, v5, v31

    const-wide/16 v8, 0x12c

    cmp-long v5, v5, v8

    if-lez v5, :cond_20c

    .line 1223
    invoke-static {}, Lwq/facemask/MaskPose;->clearEncoder()V
    :try_end_1e9
    .catchall {:try_start_1b4 .. :try_end_1e9} :catchall_1ed

    .line 1224
    nop

    .line 1228
    const/16 v33, 0x0

    goto :goto_20c

    :catchall_1ed
    move-exception v0

    goto :goto_1f9

    .line 1210
    :cond_1ef
    move/from16 v49, v5

    move-object/from16 v46, v6

    goto :goto_20c

    .line 1228
    :catchall_1f4
    move-exception v0

    move/from16 v49, v5

    move-object/from16 v46, v6

    .line 1229
    :goto_1f9
    :try_start_1f9
    # invokes: Lwq/facemask/EncoderMaskOverlay;->releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->access$6(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 1233
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$4(Z)V

    .line 1234
    throw v0

    .line 1193
    :cond_200
    move/from16 v49, v5

    move-object/from16 v46, v6

    move v7, v10

    move-object/from16 v54, v12

    move-object v4, v13

    move-object/from16 v48, v14

    move-object/from16 v47, v15

    .line 1229
    :cond_20c
    :goto_20c
    # invokes: Lwq/facemask/EncoderMaskOverlay;->releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->access$6(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 1233
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$4(Z)V

    goto :goto_21f

    .line 1191
    :cond_213
    move/from16 v49, v5

    move-object/from16 v46, v6

    move v7, v10

    move-object/from16 v54, v12

    move-object v4, v13

    move-object/from16 v48, v14

    move-object/from16 v47, v15

    .line 1236
    :goto_21f
    iget-boolean v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    if-nez v3, :cond_225

    .line 1237
    goto/16 :goto_573

    .line 1243
    :cond_225
    invoke-static {}, Lwq/facemask/MaskPose;->version()I

    move-result v3

    .line 1244
    # getter for: Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$11()J

    move-result-wide v5

    cmp-long v5, v5, v22

    if-eqz v5, :cond_236

    # getter for: Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$11()J

    move-result-wide v5

    goto :goto_238

    :cond_236
    move-wide/from16 v5, v42

    .line 1245
    :goto_238
    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    const/4 v15, 0x2

    if-lez v8, :cond_24f

    sub-long v8, v42, v24

    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    sub-int/2addr v10, v15

    int-to-long v10, v10

    cmp-long v10, v8, v10

    if-gez v10, :cond_24f

    .line 1246
    iget v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    int-to-long v5, v3

    sub-long/2addr v5, v8

    invoke-direct {v1, v5, v6}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 1247
    goto :goto_2b1

    .line 1249
    :cond_24f
    cmp-long v8, v42, v16

    if-ltz v8, :cond_256

    move/from16 v8, v18

    goto :goto_257

    :cond_256
    const/4 v8, 0x0

    .line 1250
    :goto_257
    if-nez v8, :cond_267

    if-ne v3, v7, :cond_267

    .line 1251
    sub-long v5, v16, v42

    const-wide/16 v8, 0x1

    invoke-static {v8, v9, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    invoke-direct {v1, v5, v6}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 1252
    goto :goto_2b1

    .line 1254
    :cond_267
    const/4 v8, 0x0

    const-wide/16 v9, 0x21

    if-nez v3, :cond_2a7

    if-nez v26, :cond_2a7

    .line 1255
    aget-object v5, v4, v27

    .line 1256
    add-int/lit8 v27, v27, 0x1

    const/4 v6, 0x4

    rem-int/lit8 v27, v27, 0x4

    .line 1257
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v5, v0}, Lwq/facemask/EncoderMaskOverlay;->access$12(Ljava/nio/ByteBuffer;I)V

    .line 1258
    iget v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v7

    if-ne v6, v7, :cond_290

    .line 1259
    add-int/lit8 v6, v28, 0x1

    const/4 v7, 0x0

    const/4 v11, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v5, v6, v8, v11, v7}, Lwq/facemask/EncoderMaskOverlay;->access$13(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 1260
    const-wide/16 v7, 0x1

    add-long v29, v29, v7

    invoke-static/range {v29 .. v30}, Lwq/facemask/EncoderMaskOverlay;->access$14(J)V

    move/from16 v28, v6

    .line 1262
    :cond_290
    nop

    .line 1263
    nop

    .line 1264
    add-long v16, v42, v9

    .line 1265
    move v10, v3

    move-object v13, v4

    move/from16 v26, v18

    move-object/from16 v6, v46

    move-object/from16 v15, v47

    move-object/from16 v14, v48

    move/from16 v5, v49

    move-object/from16 v12, v54

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v11, -0x1

    goto/16 :goto_10d

    .line 1267
    :cond_2a7
    if-eqz v26, :cond_2c2

    if-ne v3, v7, :cond_2c2

    .line 1268
    const-wide/16 v5, 0x28

    invoke-direct {v1, v5, v6}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 1269
    nop

    .line 1188
    :goto_2b1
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

    goto/16 :goto_10d

    .line 1271
    :cond_2c2
    nop

    .line 1272
    add-long v50, v42, v9

    .line 1274
    move-object/from16 v14, v54

    invoke-static {v5, v6, v14}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v5

    .line 1275
    if-nez v5, :cond_31b

    .line 1276
    if-nez v26, :cond_308

    .line 1277
    aget-object v5, v4, v27

    .line 1278
    add-int/lit8 v27, v27, 0x1

    const/4 v6, 0x4

    rem-int/lit8 v27, v27, 0x4

    .line 1279
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v5, v0}, Lwq/facemask/EncoderMaskOverlay;->access$12(Ljava/nio/ByteBuffer;I)V

    .line 1280
    iget v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v7

    if-ne v6, v7, :cond_2f2

    .line 1281
    add-int/lit8 v6, v28, 0x1

    const/4 v7, 0x0

    const/4 v13, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v5, v6, v8, v7, v13}, Lwq/facemask/EncoderMaskOverlay;->access$13(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 1282
    const-wide/16 v16, 0x1

    add-long v29, v29, v16

    invoke-static/range {v29 .. v30}, Lwq/facemask/EncoderMaskOverlay;->access$14(J)V

    move/from16 v28, v6

    goto :goto_2f3

    .line 1280
    :cond_2f2
    const/4 v13, 0x0

    .line 1284
    :goto_2f3
    nop

    .line 1286
    move v10, v3

    move-object v13, v4

    move-object v12, v14

    move/from16 v26, v18

    move-object/from16 v6, v46

    move-object/from16 v15, v47

    move-object/from16 v14, v48

    move/from16 v5, v49

    move-wide/from16 v16, v50

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v11, -0x1

    goto/16 :goto_10d

    .line 1276
    :cond_308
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

    goto/16 :goto_10d

    .line 1288
    :cond_31b
    const/4 v13, 0x0

    const-wide/16 v16, 0x1

    .line 1290
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 1291
    const/high16 v7, -0x1000000

    move-object/from16 v12, v47

    invoke-static {v12, v7}, Ljava/util/Arrays;->fill([II)V

    .line 1292
    move-object/from16 v11, v48

    const/4 v10, -0x1

    invoke-static {v11, v10}, Ljava/util/Arrays;->fill([II)V

    .line 1293
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    int-to-float v7, v7

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v8

    int-to-float v8, v8

    div-float v26, v7, v8

    .line 1294
    invoke-static {}, Lwq/facemask/MaskPose;->animationTime()F

    move-result v44

    .line 1295
    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1296
    const/4 v7, 0x0

    aget v47, v14, v7

    mul-float v47, v47, v26

    aget v7, v14, v18

    mul-float v48, v7, v26

    aget v7, v14, v15

    mul-float v52, v7, v26

    .line 1297
    const/16 v53, 0x3

    aget v54, v14, v53

    const/4 v7, 0x4

    aget v45, v14, v7

    const/16 v55, 0x5

    aget v56, v14, v55
    :try_end_359
    .catchall {:try_start_1f9 .. :try_end_359} :catchall_56b

    .line 1295
    move/from16 v57, v7

    move-object/from16 v7, v46

    move/from16 v58, v8

    move-object v8, v12

    move/from16 v59, v10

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

    move v2, v15

    move/from16 v15, v45

    move/from16 v16, v56

    move/from16 v17, v44

    :try_start_382
    invoke-virtual/range {v7 .. v17}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 1298
    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1299
    const/4 v7, 0x0

    aget v8, v3, v7

    mul-float v11, v8, v26

    aget v7, v3, v18

    mul-float v12, v7, v26

    aget v7, v3, v2

    mul-float v13, v7, v26

    .line 1300
    aget v14, v3, v53

    aget v15, v3, v57

    aget v16, v3, v55

    .line 1298
    move-object/from16 v7, v46

    move-object/from16 v8, v52

    move/from16 v17, v44

    invoke-virtual/range {v7 .. v17}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 1302
    aget-object v7, v4, v27

    .line 1303
    add-int/lit8 v27, v27, 0x1

    rem-int/lit8 v27, v27, 0x4

    .line 1304
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 1305
    nop

    .line 1306
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_3b1
    if-lt v8, v0, :cond_4ee

    .line 1334
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 1338
    div-int/lit16 v8, v0, 0x3e8

    const/16 v10, 0x8

    invoke-static {v10, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    if-lt v9, v8, :cond_3c3

    move/from16 v8, v18

    goto :goto_3c4

    :cond_3c3
    const/4 v8, 0x0

    .line 1342
    :goto_3c4
    const/4 v9, 0x0

    aget v10, v3, v9

    mul-float v10, v10, v26

    aput v10, v3, v9

    .line 1343
    aget v9, v3, v18

    mul-float v9, v9, v26

    aput v9, v3, v18

    .line 1344
    aget v9, v3, v2

    mul-float v9, v9, v26

    aput v9, v3, v2

    .line 1345
    iget v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v9

    if-ne v2, v9, :cond_4d4

    .line 1346
    add-int/lit8 v2, v28, 0x1

    const/4 v9, 0x6

    aget v9, v3, v9

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v7, v2, v9, v8, v3}, Lwq/facemask/EncoderMaskOverlay;->access$13(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 1347
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    sub-long/2addr v9, v5

    long-to-int v5, v9

    invoke-static {v5}, Lwq/facemask/EncoderMaskOverlay;->access$16(I)V

    .line 1348
    add-long v5, v34, v60

    invoke-static {v5, v6}, Lwq/facemask/EncoderMaskOverlay;->access$17(J)V
    :try_end_3f5
    .catchall {:try_start_382 .. :try_end_3f5} :catchall_566

    .line 1349
    if-eqz v8, :cond_40b

    .line 1350
    add-long v38, v38, v60

    :try_start_3f9
    invoke-static/range {v38 .. v39}, Lwq/facemask/EncoderMaskOverlay;->access$18(J)V
    :try_end_3fc
    .catchall {:try_start_3f9 .. :try_end_3fc} :catchall_402

    .line 1351
    nop

    .line 1352
    move-wide/from16 v36, v22

    move-wide/from16 v7, v38

    goto :goto_40f

    .line 1382
    :catchall_402
    move-exception v0

    move-object/from16 v3, v46

    move/from16 v18, v49

    move-object/from16 v10, v54

    goto/16 :goto_5e0

    .line 1353
    :cond_40b
    add-long v36, v36, v60

    move-wide/from16 v7, v38

    .line 1355
    :goto_40f
    nop

    .line 1360
    :try_start_410
    # getter for: Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$15()I

    move-result v9

    .line 1361
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10
    :try_end_418
    .catchall {:try_start_410 .. :try_end_418} :catchall_566

    .line 1362
    sub-long v12, v10, v40

    const-wide/16 v14, 0x7d0

    cmp-long v12, v12, v14

    if-lez v12, :cond_46b

    .line 1363
    nop

    .line 1364
    :try_start_421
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

    .line 1365
    const-string v13, " captured="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    # getter for: Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$19()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 1366
    const-string v13, " processed="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    # getter for: Lwq/facemask/EncoderMaskOverlay;->processedFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$9()J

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

    .line 1364
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_469
    .catchall {:try_start_421 .. :try_end_469} :catchall_402

    move-wide/from16 v40, v10

    .line 1372
    :cond_46b
    const-wide/16 v9, 0x18

    cmp-long v9, v36, v9

    if-ltz v9, :cond_4b2

    :try_start_471
    # getter for: Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$20()J

    move-result-wide v9

    cmp-long v9, v9, v22

    if-nez v9, :cond_4b2

    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v10

    if-ne v9, v10, :cond_4b2

    .line 1373
    const-string v9, "mask rendered no visible pixels"

    invoke-static {v9}, Lwq/facemask/EncoderMaskOverlay;->access$21(Ljava/lang/String;)V

    .line 1374
    new-instance v9, Ljava/lang/StringBuilder;
    :try_end_488
    .catchall {:try_start_471 .. :try_end_488} :catchall_566

    move-object/from16 v10, v54

    :try_start_48a
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$22()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " -> post-processing"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1375
    const/4 v9, 0x0

    invoke-static {v9}, Lwq/facemask/EncoderMaskOverlay;->access$23(Z)V

    .line 1376
    invoke-static {v9}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1377
    invoke-static {v9}, Lwq/facemask/EncoderMaskOverlay;->access$24(Z)V

    .line 1378
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1379
    iput-boolean v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    goto :goto_4b4

    .line 1372
    :cond_4b2
    move-object/from16 v10, v54

    .line 1188
    :goto_4b4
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

    move/from16 v7, v57

    move/from16 v10, v58

    move/from16 v11, v59

    const/4 v4, 0x0

    const/16 v26, 0x0

    goto/16 :goto_10d

    .line 1345
    :cond_4d4
    move-object/from16 v10, v54

    move-object v12, v3

    move-object v13, v4

    move-object v2, v10

    move-object/from16 v6, v46

    move-object/from16 v15, v47

    move/from16 v5, v49

    move-wide/from16 v16, v50

    move-object/from16 v14, v52

    move/from16 v7, v57

    move/from16 v10, v58

    move/from16 v11, v59

    const/4 v4, 0x0

    const/16 v26, 0x0

    goto/16 :goto_10d

    .line 1307
    :cond_4ee
    move-object/from16 v10, v54

    aget v11, v47, v8

    .line 1308
    aget v12, v52, v8

    .line 1309
    shr-int/lit8 v13, v12, 0x10

    const/16 v14, 0xff

    and-int/2addr v13, v14

    shr-int/lit8 v15, v11, 0x10

    and-int/2addr v15, v14

    sub-int/2addr v13, v15

    .line 1310
    shr-int/lit8 v2, v12, 0x8

    and-int/2addr v2, v14

    move-object/from16 v54, v3

    shr-int/lit8 v3, v11, 0x8

    and-int/2addr v3, v14

    sub-int/2addr v2, v3

    .line 1311
    and-int/2addr v12, v14

    and-int/2addr v11, v14

    sub-int/2addr v12, v11

    .line 1312
    if-gez v13, :cond_50c

    neg-int v13, v13

    .line 1313
    :cond_50c
    if-gez v2, :cond_50f

    neg-int v2, v2

    .line 1314
    :cond_50f
    if-gez v12, :cond_512

    neg-int v12, v12

    .line 1315
    :cond_512
    if-le v13, v2, :cond_515

    goto :goto_516

    :cond_515
    move v13, v2

    .line 1316
    :goto_516
    if-le v12, v13, :cond_519

    goto :goto_51a

    :cond_519
    move v12, v13

    .line 1317
    :goto_51a
    rsub-int v2, v12, 0xff

    .line 1318
    const/4 v12, 0x2

    if-gt v2, v12, :cond_530

    .line 1319
    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 1320
    goto :goto_55d

    .line 1322
    :cond_530
    add-int/lit8 v9, v9, 0x1

    .line 1323
    const/16 v13, 0xfa

    if-lt v2, v13, :cond_537

    .line 1324
    move v2, v14

    .line 1326
    :cond_537
    mul-int/lit16 v15, v15, 0xff

    div-int/2addr v15, v2

    .line 1327
    mul-int/lit16 v3, v3, 0xff

    div-int/2addr v3, v2

    .line 1328
    mul-int/lit16 v11, v11, 0xff

    div-int/2addr v11, v2

    .line 1329
    if-le v15, v14, :cond_543

    move v15, v14

    .line 1330
    :cond_543
    if-le v3, v14, :cond_546

    move v3, v14

    .line 1331
    :cond_546
    if-le v11, v14, :cond_549

    goto :goto_54a

    :cond_549
    move v14, v11

    .line 1332
    :goto_54a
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
    :try_end_55d
    .catchall {:try_start_48a .. :try_end_55d} :catchall_5c4

    .line 1306
    :goto_55d
    add-int/lit8 v8, v8, 0x1

    move v2, v12

    move-object/from16 v3, v54

    move-object/from16 v54, v10

    goto/16 :goto_3b1

    .line 1382
    :catchall_566
    move-exception v0

    move-object/from16 v10, v54

    goto/16 :goto_5cc

    :catchall_56b
    move-exception v0

    move-object v10, v2

    goto/16 :goto_5cc

    .line 1188
    :cond_56f
    move/from16 v49, v5

    move-object/from16 v46, v6

    .line 1388
    :goto_573
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_580

    if-eqz v49, :cond_580

    .line 1389
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1391
    :cond_580
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_58c

    .line 1392
    const/4 v2, 0x0

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1394
    :cond_58c
    nop

    .line 1396
    :try_start_58d
    invoke-virtual/range {v46 .. v46}, Lwq/facemask/MaskEngine;->close()V
    :try_end_590
    .catchall {:try_start_58d .. :try_end_590} :catchall_592

    goto/16 :goto_62c

    .line 1397
    :catchall_592
    move-exception v0

    goto/16 :goto_62c

    .line 1170
    :cond_595
    move-object v10, v2

    move/from16 v49, v5

    move-object/from16 v46, v6

    move/from16 v57, v7

    move-object v4, v13

    move-object/from16 v52, v14

    move-object/from16 v47, v15

    const/16 v48, 0x0

    mul-int/lit8 v2, v0, 0x4

    :try_start_5a5
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    aput-object v2, v4, v8
    :try_end_5b3
    .catchall {:try_start_5a5 .. :try_end_5b3} :catchall_5c4

    .line 1169
    add-int/lit8 v8, v8, 0x1

    move-object v13, v4

    move-object v2, v10

    move-object/from16 v6, v46

    move-object/from16 v15, v47

    move/from16 v5, v49

    move-object/from16 v14, v52

    move/from16 v7, v57

    const/4 v4, 0x0

    goto/16 :goto_db

    .line 1382
    :catchall_5c4
    move-exception v0

    goto :goto_5cc

    :catchall_5c6
    move-exception v0

    move-object v10, v2

    move/from16 v49, v5

    move-object/from16 v46, v6

    :goto_5cc
    move-object/from16 v3, v46

    move/from16 v18, v49

    goto :goto_5e0

    :catchall_5d1
    move-exception v0

    move-object v10, v2

    move-object/from16 v46, v6

    move-object/from16 v3, v46

    goto :goto_5de

    :catchall_5d8
    move-exception v0

    move-object v10, v2

    const/16 v48, 0x0

    move-object/from16 v3, v48

    :goto_5de
    const/16 v18, 0x0

    .line 1383
    :goto_5e0
    :try_start_5e0
    iget v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v2, v4, :cond_60e

    .line 1384
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "worker "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->access$21(Ljava/lang/String;)V

    .line 1385
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$22()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_60e
    .catchall {:try_start_5e0 .. :try_end_60e} :catchall_62e

    .line 1388
    :cond_60e
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_61b

    if-eqz v18, :cond_61b

    .line 1389
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1391
    :cond_61b
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_627

    .line 1392
    const/4 v2, 0x0

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1394
    :cond_627
    if-eqz v3, :cond_62d

    .line 1396
    :try_start_629
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_62c
    .catchall {:try_start_629 .. :try_end_62c} :catchall_592

    .line 1397
    :goto_62c
    nop

    .line 1401
    :cond_62d
    return-void

    .line 1387
    :catchall_62e
    move-exception v0

    move-object v2, v0

    .line 1388
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v0, v4, :cond_63d

    if-eqz v18, :cond_63d

    .line 1389
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1391
    :cond_63d
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v0, v4, :cond_649

    .line 1392
    const/4 v4, 0x0

    invoke-static {v4}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1394
    :cond_649
    if-eqz v3, :cond_651

    .line 1396
    :try_start_64b
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_64e
    .catchall {:try_start_64b .. :try_end_64e} :catchall_64f

    .line 1397
    :goto_64e
    goto :goto_651

    :catchall_64f
    move-exception v0

    goto :goto_64e

    .line 1400
    :cond_651
    :goto_651
    throw v2
.end method
