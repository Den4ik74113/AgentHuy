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

    .line 1013
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1011
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 1015
    iput-object p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    .line 1016
    iput p2, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1017
    iput p3, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    .line 1018
    iput p4, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    .line 1019
    iput-boolean p5, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z

    .line 1020
    iput p6, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    .line 1021
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V
    .registers 2

    .line 1011
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    return-void
.end method

.method private readPixels(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    .registers 8

    .line 1301
    iget-object v0, p1, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 1302
    iget-object v0, p1, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v0

    .line 1303
    iget-object p1, p1, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    .line 1304
    array-length v2, p1

    .line 1305
    nop

    :goto_13
    if-lt v1, v2, :cond_16

    .line 1310
    return-void

    .line 1306
    :cond_16
    invoke-virtual {v0, v1}, Ljava/nio/IntBuffer;->get(I)I

    move-result v3

    .line 1308
    const v4, -0xff0100

    and-int/2addr v4, v3

    and-int/lit16 v5, v3, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    shr-int/lit8 v3, v3, 0x10

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v3, v4

    aput v3, p1, v1

    .line 1305
    add-int/lit8 v1, v1, 0x1

    goto :goto_13
.end method

.method private waitBrief(J)V
    .registers 7

    .line 1313
    # getter for: Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$25()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1315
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

    .line 1316
    goto :goto_1f

    .line 1313
    :catchall_19
    move-exception p1

    goto :goto_21

    .line 1316
    :catch_1b
    move-exception p1

    .line 1317
    const/4 p1, 0x0

    :try_start_1d
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 1313
    :goto_1f
    monitor-exit v0

    .line 1320
    return-void

    .line 1313
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_19

    throw p1
.end method


# virtual methods
.method public run()V
    .registers 65

    .line 1025
    move-object/from16 v1, p0

    const-string v0, "x"

    const-string v2, "overlay: "

    .line 1026
    nop

    .line 1028
    const/4 v4, 0x0

    :try_start_8
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 1029
    iget-object v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    invoke-static {v5}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v5

    .line 1030
    iget-boolean v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z
    :try_end_13
    .catchall {:try_start_8 .. :try_end_13} :catchall_5d7

    if-eqz v6, :cond_26

    .line 1033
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

    .line 1279
    :catchall_21
    move-exception v0

    move-object v10, v2

    const/4 v3, 0x0

    goto/16 :goto_5dd

    .line 1035
    :cond_26
    :goto_26
    :try_start_26
    new-instance v6, Lwq/facemask/MaskEngine;

    invoke-direct {v6, v5}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_2b
    .catchall {:try_start_26 .. :try_end_2b} :catchall_5d7

    .line 1036
    :try_start_2b
    iget-object v5, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_2d
    .catchall {:try_start_2b .. :try_end_2d} :catchall_5d0

    if-eqz v5, :cond_50

    :try_start_2f
    iget-object v5, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_50

    .line 1037
    iget-boolean v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z

    if-eqz v0, :cond_43

    .line 1040
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1042
    :cond_43
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4b
    .catchall {:try_start_2f .. :try_end_4b} :catchall_4b

    .line 1279
    :catchall_4b
    move-exception v0

    move-object v10, v2

    move-object v3, v6

    goto/16 :goto_5dd

    .line 1044
    :cond_50
    :try_start_50
    iget-boolean v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z
    :try_end_52
    .catchall {:try_start_50 .. :try_end_52} :catchall_5d0

    const/16 v18, 0x1

    if-eqz v5, :cond_6e

    .line 1051
    :try_start_56
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget-object v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    invoke-static {v5, v7}, Lwq/facemask/MaskPose;->useEncoder(ILjava/lang/String;)V

    .line 1052
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$3(Z)V
    :try_end_60
    .catchall {:try_start_56 .. :try_end_60} :catchall_4b

    .line 1053
    nop

    .line 1054
    :try_start_61
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1055
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$4(Z)V
    :try_end_67
    .catchall {:try_start_61 .. :try_end_67} :catchall_69

    const/4 v5, 0x1

    goto :goto_6f

    .line 1279
    :catchall_69
    move-exception v0

    move-object v10, v2

    :goto_6b
    move-object v3, v6

    goto/16 :goto_5df

    .line 1044
    :cond_6e
    const/4 v5, 0x0

    .line 1057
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

    .line 1058
    iget-boolean v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z
    :try_end_88
    .catchall {:try_start_6f .. :try_end_88} :catchall_5c5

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

    .line 1279
    :catchall_a6
    move-exception v0

    move-object v10, v2

    move/from16 v18, v5

    goto :goto_6b

    .line 1059
    :cond_ab
    :try_start_ab
    const-string v0, ", preview poses"

    .line 1058
    :goto_ad
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1059
    const-string v7, ")"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1057
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1061
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    mul-int v0, v0, v7

    .line 1062
    new-array v15, v0, [I

    .line 1063
    new-array v14, v0, [I

    .line 1064
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    if-ne v7, v8, :cond_d1

    const/16 v19, 0x0

    goto :goto_d5

    :cond_d1
    new-array v7, v0, [I

    move-object/from16 v19, v7

    .line 1065
    :goto_d5
    const/4 v7, 0x4

    new-array v13, v7, [Ljava/nio/ByteBuffer;

    .line 1066
    const/4 v8, 0x0

    :goto_d9
    if-lt v8, v7, :cond_595

    .line 1069
    nop

    .line 1070
    nop

    .line 1071
    nop

    .line 1072
    nop

    .line 1073
    const/4 v8, 0x7

    new-array v12, v8, [F

    .line 1074
    nop

    .line 1075
    nop

    .line 1076
    nop

    .line 1077
    nop

    .line 1078
    nop

    .line 1079
    nop

    .line 1080
    nop

    .line 1081
    nop

    .line 1082
    nop

    .line 1083
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v20

    .line 1085
    const/4 v11, -0x1

    const-wide/16 v22, 0x0

    move-wide/from16 v16, v22

    move-wide/from16 v24, v16

    move-wide/from16 v29, v24

    move-wide/from16 v31, v29

    move-wide/from16 v34, v31

    move-wide/from16 v36, v34

    move-wide/from16 v38, v36

    move-wide/from16 v40, v38

    const/4 v10, -0x1

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v33, 0x0

    :goto_10b
    iget-boolean v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    if-eqz v8, :cond_56f

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v9

    if-eq v8, v9, :cond_11d

    .line 1279
    move/from16 v49, v5

    move-object/from16 v46, v6

    goto/16 :goto_573

    .line 1086
    :cond_11d
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v42

    .line 1087
    const-wide/16 v8, 0x28

    # invokes: Lwq/facemask/EncoderMaskOverlay;->takeCapture(J)Lwq/facemask/EncoderMaskOverlay$Capture;
    invoke-static {v8, v9}, Lwq/facemask/EncoderMaskOverlay;->access$5(J)Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object v3
    :try_end_127
    .catchall {:try_start_ab .. :try_end_127} :catchall_5c5

    .line 1088
    if-eqz v3, :cond_211

    .line 1090
    if-eqz v5, :cond_1fe

    :try_start_12b
    # getter for: Lwq/facemask/EncoderMaskOverlay;->headless:Z
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$7()Z

    move-result v9

    if-eqz v9, :cond_1fe

    .line 1091
    invoke-direct {v1, v3}, Lwq/facemask/EncoderMaskOverlay$Worker;->readPixels(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 1092
    iget-object v9, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    .line 1093
    if-eqz v19, :cond_15e

    .line 1099
    iget-object v9, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    .line 1100
    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    move-object/from16 v50, v13

    iget v13, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1099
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

    .line 1101
    move-object/from16 v9, v19

    goto :goto_168

    .line 1093
    :cond_15e
    move v7, v10

    move-object/from16 v54, v12

    move-object v4, v13

    move-object/from16 v48, v14

    move-object/from16 v47, v15

    const-wide/16 v14, 0x1

    .line 1103
    :goto_168
    iget-wide v10, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    sub-long v10, v10, v20

    long-to-float v8, v10

    const/high16 v10, 0x447a0000    # 1000.0f

    div-float/2addr v8, v10

    .line 1104
    nop

    .line 1105
    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v11, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1104
    invoke-virtual {v6, v9, v10, v11, v8}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    move-result-object v8

    .line 1106
    # getter for: Lwq/facemask/EncoderMaskOverlay;->processedFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$9()J

    move-result-wide v9

    add-long/2addr v9, v14

    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->access$10(J)V

    .line 1107
    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v10

    if-ne v9, v10, :cond_1ed

    .line 1108
    if-eqz v8, :cond_1d4

    iget-boolean v9, v8, Lwq/facemask/FaceTracker$Pose;->valid:Z

    if-eqz v9, :cond_1d4

    .line 1109
    iget v9, v8, Lwq/facemask/FaceTracker$Pose;->hw:F

    const/high16 v10, 0x3f800000    # 1.0f

    cmpl-float v9, v9, v10

    if-lez v9, :cond_1cf

    iget v9, v8, Lwq/facemask/FaceTracker$Pose;->fade:F

    const v10, 0x3a83126f    # 0.001f

    cmpl-float v9, v9, v10

    if-lez v9, :cond_1cf

    .line 1110
    iget v9, v8, Lwq/facemask/FaceTracker$Pose;->cx:F

    iget v10, v8, Lwq/facemask/FaceTracker$Pose;->cy:F

    iget v11, v8, Lwq/facemask/FaceTracker$Pose;->hw:F

    .line 1111
    iget v12, v8, Lwq/facemask/FaceTracker$Pose;->roll:F

    iget v13, v8, Lwq/facemask/FaceTracker$Pose;->yaw:F

    iget v14, v8, Lwq/facemask/FaceTracker$Pose;->pitch:F

    .line 1112
    iget v8, v8, Lwq/facemask/FaceTracker$Pose;->fade:F
    :try_end_1ae
    .catchall {:try_start_12b .. :try_end_1ae} :catchall_1f2

    move/from16 v49, v5

    move-object/from16 v46, v6

    :try_start_1b2
    iget-wide v5, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    .line 1110
    move/from16 v55, v9

    move/from16 v56, v10

    move/from16 v57, v11

    move/from16 v58, v12

    move/from16 v59, v13

    move/from16 v60, v14

    move/from16 v61, v8

    move-wide/from16 v62, v5

    invoke-static/range {v55 .. v63}, Lwq/facemask/MaskPose;->publishEncoder(FFFFFFFJ)V

    .line 1113
    iget-wide v5, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    .line 1114
    nop

    .line 1115
    move-wide/from16 v31, v5

    const/16 v33, 0x1

    goto :goto_20a

    .line 1109
    :cond_1cf
    move/from16 v49, v5

    move-object/from16 v46, v6

    goto :goto_1d8

    .line 1108
    :cond_1d4
    move/from16 v49, v5

    move-object/from16 v46, v6

    .line 1115
    :goto_1d8
    if-eqz v33, :cond_20a

    .line 1116
    iget-wide v5, v3, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    sub-long v5, v5, v31

    const-wide/16 v8, 0x12c

    cmp-long v10, v5, v8

    if-lez v10, :cond_20a

    .line 1120
    invoke-static {}, Lwq/facemask/MaskPose;->clearEncoder()V
    :try_end_1e7
    .catchall {:try_start_1b2 .. :try_end_1e7} :catchall_1eb

    .line 1121
    nop

    .line 1125
    const/16 v33, 0x0

    goto :goto_20a

    :catchall_1eb
    move-exception v0

    goto :goto_1f7

    .line 1107
    :cond_1ed
    move/from16 v49, v5

    move-object/from16 v46, v6

    goto :goto_20a

    .line 1125
    :catchall_1f2
    move-exception v0

    move/from16 v49, v5

    move-object/from16 v46, v6

    .line 1126
    :goto_1f7
    :try_start_1f7
    # invokes: Lwq/facemask/EncoderMaskOverlay;->releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->access$6(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 1130
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$4(Z)V

    .line 1131
    throw v0

    .line 1090
    :cond_1fe
    move/from16 v49, v5

    move-object/from16 v46, v6

    move v7, v10

    move-object/from16 v54, v12

    move-object v4, v13

    move-object/from16 v48, v14

    move-object/from16 v47, v15

    .line 1126
    :cond_20a
    :goto_20a
    # invokes: Lwq/facemask/EncoderMaskOverlay;->releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->access$6(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 1130
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$4(Z)V

    goto :goto_21d

    .line 1088
    :cond_211
    move/from16 v49, v5

    move-object/from16 v46, v6

    move v7, v10

    move-object/from16 v54, v12

    move-object v4, v13

    move-object/from16 v48, v14

    move-object/from16 v47, v15

    .line 1133
    :goto_21d
    iget-boolean v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    if-nez v3, :cond_223

    .line 1134
    goto/16 :goto_573

    .line 1140
    :cond_223
    invoke-static {}, Lwq/facemask/MaskPose;->version()I

    move-result v3

    .line 1141
    # getter for: Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$11()J

    move-result-wide v5

    cmp-long v8, v5, v22

    if-eqz v8, :cond_234

    # getter for: Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$11()J

    move-result-wide v5

    goto :goto_236

    :cond_234
    move-wide/from16 v5, v42

    .line 1142
    :goto_236
    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    const/4 v15, 0x2

    if-lez v8, :cond_24d

    sub-long v8, v42, v24

    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    sub-int/2addr v10, v15

    int-to-long v10, v10

    cmp-long v12, v8, v10

    if-gez v12, :cond_24d

    .line 1143
    iget v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    int-to-long v5, v3

    sub-long/2addr v5, v8

    invoke-direct {v1, v5, v6}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 1144
    goto :goto_2ae

    .line 1146
    :cond_24d
    cmp-long v8, v42, v16

    if-ltz v8, :cond_253

    const/4 v8, 0x1

    goto :goto_254

    :cond_253
    const/4 v8, 0x0

    .line 1147
    :goto_254
    if-nez v8, :cond_264

    if-ne v3, v7, :cond_264

    .line 1148
    sub-long v5, v16, v42

    const-wide/16 v8, 0x1

    invoke-static {v8, v9, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    invoke-direct {v1, v5, v6}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 1149
    goto :goto_2ae

    .line 1151
    :cond_264
    const/4 v8, 0x0

    const-wide/16 v9, 0x21

    if-nez v3, :cond_2a4

    if-nez v26, :cond_2a4

    .line 1152
    aget-object v5, v4, v27

    .line 1153
    add-int/lit8 v27, v27, 0x1

    const/4 v6, 0x4

    rem-int/lit8 v27, v27, 0x4

    .line 1154
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v5, v0}, Lwq/facemask/EncoderMaskOverlay;->access$12(Ljava/nio/ByteBuffer;I)V

    .line 1155
    iget v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v7

    if-ne v6, v7, :cond_28d

    .line 1156
    add-int/lit8 v6, v28, 0x1

    const/4 v7, 0x0

    const/4 v11, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v5, v6, v8, v11, v7}, Lwq/facemask/EncoderMaskOverlay;->access$13(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 1157
    const-wide/16 v7, 0x1

    add-long v29, v29, v7

    invoke-static/range {v29 .. v30}, Lwq/facemask/EncoderMaskOverlay;->access$14(J)V

    move/from16 v28, v6

    .line 1159
    :cond_28d
    nop

    .line 1160
    nop

    .line 1161
    add-long v16, v42, v9

    .line 1162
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

    .line 1164
    :cond_2a4
    if-eqz v26, :cond_2bf

    if-ne v3, v7, :cond_2bf

    .line 1165
    const-wide/16 v5, 0x28

    invoke-direct {v1, v5, v6}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 1166
    nop

    .line 1085
    :goto_2ae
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

    .line 1168
    :cond_2bf
    nop

    .line 1169
    add-long v50, v42, v9

    .line 1171
    move-object/from16 v14, v54

    invoke-static {v5, v6, v14}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v5

    .line 1172
    if-nez v5, :cond_318

    .line 1173
    if-nez v26, :cond_305

    .line 1174
    aget-object v5, v4, v27

    .line 1175
    add-int/lit8 v27, v27, 0x1

    const/4 v6, 0x4

    rem-int/lit8 v27, v27, 0x4

    .line 1176
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v5, v0}, Lwq/facemask/EncoderMaskOverlay;->access$12(Ljava/nio/ByteBuffer;I)V

    .line 1177
    iget v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v7

    if-ne v6, v7, :cond_2ef

    .line 1178
    add-int/lit8 v6, v28, 0x1

    const/4 v7, 0x0

    const/4 v13, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v5, v6, v8, v7, v13}, Lwq/facemask/EncoderMaskOverlay;->access$13(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 1179
    const-wide/16 v16, 0x1

    add-long v29, v29, v16

    invoke-static/range {v29 .. v30}, Lwq/facemask/EncoderMaskOverlay;->access$14(J)V

    move/from16 v28, v6

    goto :goto_2f0

    .line 1177
    :cond_2ef
    const/4 v13, 0x0

    .line 1181
    :goto_2f0
    nop

    .line 1183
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

    .line 1173
    :cond_305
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

    .line 1185
    :cond_318
    const/4 v13, 0x0

    const-wide/16 v16, 0x1

    .line 1187
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 1188
    const/high16 v7, -0x1000000

    move-object/from16 v12, v47

    invoke-static {v12, v7}, Ljava/util/Arrays;->fill([II)V

    .line 1189
    move-object/from16 v11, v48

    const/4 v10, -0x1

    invoke-static {v11, v10}, Ljava/util/Arrays;->fill([II)V

    .line 1190
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    int-to-float v7, v7

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v8

    int-to-float v8, v8

    div-float v26, v7, v8

    .line 1191
    invoke-static {}, Lwq/facemask/MaskPose;->animationTime()F

    move-result v44

    .line 1192
    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1193
    const/4 v7, 0x0

    aget v47, v14, v7

    mul-float v47, v47, v26

    aget v7, v14, v18

    mul-float v48, v7, v26

    aget v7, v14, v15

    mul-float v52, v7, v26

    .line 1194
    const/16 v53, 0x3

    aget v54, v14, v53

    const/4 v7, 0x4

    aget v45, v14, v7

    const/16 v55, 0x5

    aget v56, v14, v55
    :try_end_356
    .catchall {:try_start_1f7 .. :try_end_356} :catchall_56c

    .line 1192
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

    :try_start_37f
    invoke-virtual/range {v7 .. v17}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 1195
    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1196
    const/4 v7, 0x0

    aget v8, v3, v7

    mul-float v11, v8, v26

    aget v7, v3, v18

    mul-float v12, v7, v26

    aget v7, v3, v2

    mul-float v13, v7, v26

    .line 1197
    aget v14, v3, v53

    aget v15, v3, v57

    aget v16, v3, v55

    .line 1195
    move-object/from16 v7, v46

    move-object/from16 v8, v52

    move/from16 v17, v44

    invoke-virtual/range {v7 .. v17}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 1199
    aget-object v7, v4, v27

    .line 1200
    add-int/lit8 v27, v27, 0x1

    rem-int/lit8 v27, v27, 0x4

    .line 1201
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v8

    check-cast v8, Ljava/nio/ByteBuffer;

    .line 1202
    nop

    .line 1203
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_3b1
    if-lt v8, v0, :cond_4ec

    .line 1231
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v8

    check-cast v8, Ljava/nio/ByteBuffer;

    .line 1235
    div-int/lit16 v8, v0, 0x3e8

    const/16 v10, 0x8

    invoke-static {v10, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    if-lt v9, v8, :cond_3c5

    const/4 v8, 0x1

    goto :goto_3c6

    :cond_3c5
    const/4 v8, 0x0

    .line 1239
    :goto_3c6
    const/4 v9, 0x0

    aget v10, v3, v9

    mul-float v10, v10, v26

    aput v10, v3, v9

    .line 1240
    aget v9, v3, v18

    mul-float v9, v9, v26

    aput v9, v3, v18

    .line 1241
    aget v9, v3, v2

    mul-float v9, v9, v26

    aput v9, v3, v2

    .line 1242
    iget v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v9

    if-ne v2, v9, :cond_4d4

    .line 1243
    add-int/lit8 v2, v28, 0x1

    const/4 v9, 0x6

    aget v9, v3, v9

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v7, v2, v9, v8, v3}, Lwq/facemask/EncoderMaskOverlay;->access$13(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 1244
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    sub-long/2addr v9, v5

    long-to-int v5, v9

    invoke-static {v5}, Lwq/facemask/EncoderMaskOverlay;->access$16(I)V

    .line 1245
    add-long v5, v34, v60

    invoke-static {v5, v6}, Lwq/facemask/EncoderMaskOverlay;->access$17(J)V
    :try_end_3f7
    .catchall {:try_start_37f .. :try_end_3f7} :catchall_567

    .line 1246
    if-eqz v8, :cond_40d

    .line 1247
    add-long v38, v38, v60

    :try_start_3fb
    invoke-static/range {v38 .. v39}, Lwq/facemask/EncoderMaskOverlay;->access$18(J)V
    :try_end_3fe
    .catchall {:try_start_3fb .. :try_end_3fe} :catchall_404

    .line 1248
    nop

    .line 1249
    move-wide/from16 v36, v22

    move-wide/from16 v7, v38

    goto :goto_411

    .line 1279
    :catchall_404
    move-exception v0

    move-object/from16 v3, v46

    move/from16 v18, v49

    move-object/from16 v10, v54

    goto/16 :goto_5df

    .line 1250
    :cond_40d
    add-long v36, v36, v60

    move-wide/from16 v7, v38

    .line 1252
    :goto_411
    nop

    .line 1257
    :try_start_412
    # getter for: Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$15()I

    move-result v9

    .line 1258
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10
    :try_end_41a
    .catchall {:try_start_412 .. :try_end_41a} :catchall_567

    .line 1259
    sub-long v12, v10, v40

    const-wide/16 v14, 0x7d0

    cmp-long v16, v12, v14

    if-lez v16, :cond_46d

    .line 1260
    nop

    .line 1261
    :try_start_423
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

    .line 1262
    const-string v13, " captured="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    # getter for: Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$19()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 1263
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

    .line 1261
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_46b
    .catchall {:try_start_423 .. :try_end_46b} :catchall_404

    move-wide/from16 v40, v10

    .line 1269
    :cond_46d
    const-wide/16 v9, 0x18

    cmp-long v11, v36, v9

    if-ltz v11, :cond_4b4

    :try_start_473
    # getter for: Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$20()J

    move-result-wide v9

    cmp-long v11, v9, v22

    if-nez v11, :cond_4b4

    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v10

    if-ne v9, v10, :cond_4b4

    .line 1270
    const-string v9, "mask rendered no visible pixels"

    invoke-static {v9}, Lwq/facemask/EncoderMaskOverlay;->access$21(Ljava/lang/String;)V

    .line 1271
    new-instance v9, Ljava/lang/StringBuilder;
    :try_end_48a
    .catchall {:try_start_473 .. :try_end_48a} :catchall_567

    move-object/from16 v10, v54

    :try_start_48c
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

    .line 1272
    const/4 v9, 0x0

    invoke-static {v9}, Lwq/facemask/EncoderMaskOverlay;->access$23(Z)V

    .line 1273
    invoke-static {v9}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1274
    invoke-static {v9}, Lwq/facemask/EncoderMaskOverlay;->access$24(Z)V

    .line 1275
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1276
    iput-boolean v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    goto :goto_4b6

    .line 1269
    :cond_4b4
    move-object/from16 v10, v54

    .line 1085
    :goto_4b6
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

    .line 1242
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

    move/from16 v10, v58

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v11, -0x1

    const/16 v26, 0x0

    goto/16 :goto_10b

    .line 1204
    :cond_4ec
    move-object/from16 v10, v54

    aget v11, v47, v8

    .line 1205
    aget v12, v52, v8

    .line 1206
    shr-int/lit8 v13, v12, 0x10

    const/16 v14, 0xff

    and-int/2addr v13, v14

    shr-int/lit8 v15, v11, 0x10

    and-int/2addr v15, v14

    sub-int/2addr v13, v15

    .line 1207
    shr-int/lit8 v2, v12, 0x8

    and-int/2addr v2, v14

    move-object/from16 v54, v3

    shr-int/lit8 v3, v11, 0x8

    and-int/2addr v3, v14

    sub-int/2addr v2, v3

    .line 1208
    and-int/2addr v12, v14

    and-int/2addr v11, v14

    sub-int/2addr v12, v11

    .line 1209
    if-gez v13, :cond_50a

    neg-int v13, v13

    .line 1210
    :cond_50a
    if-gez v2, :cond_50d

    neg-int v2, v2

    .line 1211
    :cond_50d
    if-gez v12, :cond_510

    neg-int v12, v12

    .line 1212
    :cond_510
    if-le v13, v2, :cond_513

    goto :goto_514

    :cond_513
    move v13, v2

    .line 1213
    :goto_514
    if-le v12, v13, :cond_517

    goto :goto_518

    :cond_517
    move v12, v13

    .line 1214
    :goto_518
    rsub-int v2, v12, 0xff

    .line 1215
    const/4 v12, 0x2

    if-gt v2, v12, :cond_52e

    .line 1216
    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 1217
    goto :goto_55e

    .line 1219
    :cond_52e
    add-int/lit8 v9, v9, 0x1

    .line 1220
    const/16 v13, 0xfa

    if-lt v2, v13, :cond_536

    .line 1221
    const/16 v2, 0xff

    .line 1223
    :cond_536
    mul-int/lit16 v15, v15, 0xff

    div-int/2addr v15, v2

    .line 1224
    mul-int/lit16 v3, v3, 0xff

    div-int/2addr v3, v2

    .line 1225
    mul-int/lit16 v11, v11, 0xff

    div-int/2addr v11, v2

    .line 1226
    if-le v15, v14, :cond_543

    const/16 v15, 0xff

    .line 1227
    :cond_543
    if-le v3, v14, :cond_547

    const/16 v3, 0xff

    .line 1228
    :cond_547
    if-le v11, v14, :cond_54a

    goto :goto_54b

    :cond_54a
    move v14, v11

    .line 1229
    :goto_54b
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
    :try_end_55e
    .catchall {:try_start_48c .. :try_end_55e} :catchall_5c3

    .line 1203
    :goto_55e
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v3, v54

    const/4 v2, 0x2

    move-object/from16 v54, v10

    goto/16 :goto_3b1

    .line 1279
    :catchall_567
    move-exception v0

    move-object/from16 v10, v54

    goto/16 :goto_5cb

    :catchall_56c
    move-exception v0

    move-object v10, v2

    goto :goto_5cb

    .line 1085
    :cond_56f
    move/from16 v49, v5

    move-object/from16 v46, v6

    .line 1285
    :goto_573
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_580

    if-eqz v49, :cond_580

    .line 1286
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1288
    :cond_580
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_58c

    .line 1289
    const/4 v2, 0x0

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1291
    :cond_58c
    nop

    .line 1293
    :try_start_58d
    invoke-virtual/range {v46 .. v46}, Lwq/facemask/MaskEngine;->close()V
    :try_end_590
    .catchall {:try_start_58d .. :try_end_590} :catchall_592

    goto/16 :goto_62b

    .line 1294
    :catchall_592
    move-exception v0

    goto/16 :goto_62b

    .line 1067
    :cond_595
    move-object v10, v2

    move/from16 v49, v5

    move-object/from16 v46, v6

    move-object v4, v13

    move-object/from16 v52, v14

    move-object/from16 v47, v15

    const/16 v48, 0x0

    const/16 v57, 0x4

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
    .catchall {:try_start_5a5 .. :try_end_5b3} :catchall_5c3

    .line 1066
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

    .line 1279
    :catchall_5c3
    move-exception v0

    goto :goto_5cb

    :catchall_5c5
    move-exception v0

    move-object v10, v2

    move/from16 v49, v5

    move-object/from16 v46, v6

    :goto_5cb
    move-object/from16 v3, v46

    move/from16 v18, v49

    goto :goto_5df

    :catchall_5d0
    move-exception v0

    move-object v10, v2

    move-object/from16 v46, v6

    move-object/from16 v3, v46

    goto :goto_5dd

    :catchall_5d7
    move-exception v0

    move-object v10, v2

    const/16 v48, 0x0

    move-object/from16 v3, v48

    :goto_5dd
    const/16 v18, 0x0

    .line 1280
    :goto_5df
    :try_start_5df
    iget v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v2, v4, :cond_60d

    .line 1281
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "worker "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->access$21(Ljava/lang/String;)V

    .line 1282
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
    :try_end_60d
    .catchall {:try_start_5df .. :try_end_60d} :catchall_62d

    .line 1285
    :cond_60d
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_61a

    if-eqz v18, :cond_61a

    .line 1286
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1288
    :cond_61a
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_626

    .line 1289
    const/4 v2, 0x0

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1291
    :cond_626
    if-eqz v3, :cond_62c

    .line 1293
    :try_start_628
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_62b
    .catchall {:try_start_628 .. :try_end_62b} :catchall_592

    .line 1294
    :goto_62b
    nop

    .line 1298
    :cond_62c
    return-void

    .line 1284
    :catchall_62d
    move-exception v0

    move-object v2, v0

    .line 1285
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v0, v4, :cond_63c

    if-eqz v18, :cond_63c

    .line 1286
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1288
    :cond_63c
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v0, v4, :cond_648

    .line 1289
    const/4 v4, 0x0

    invoke-static {v4}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1291
    :cond_648
    if-eqz v3, :cond_650

    .line 1293
    :try_start_64a
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_64d
    .catchall {:try_start_64a .. :try_end_64d} :catchall_64e

    .line 1294
    :goto_64d
    goto :goto_650

    :catchall_64e
    move-exception v0

    goto :goto_64d

    .line 1297
    :cond_650
    :goto_650
    throw v2
.end method
