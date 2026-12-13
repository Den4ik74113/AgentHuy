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

.field private final lookahead:I

.field private final refreshMs:I

.field private volatile running:Z

.field private final size:I


# direct methods
.method constructor <init>(Ljava/lang/String;IIIZII)V
    .registers 9

    .line 910
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 908
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 912
    iput-object p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    .line 913
    iput p2, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 914
    iput p3, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    .line 915
    iput p4, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    .line 916
    iput-boolean p5, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z

    .line 917
    iput p6, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->lookahead:I

    .line 918
    iput p7, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    .line 919
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V
    .registers 2

    .line 908
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    return-void
.end method

.method private readPixels(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    .registers 8

    .line 1186
    iget-object v0, p1, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1187
    iget-object v0, p1, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v0

    .line 1188
    iget-object p1, p1, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    .line 1189
    array-length v2, p1

    .line 1190
    nop

    :goto_10
    if-lt v1, v2, :cond_13

    .line 1195
    return-void

    .line 1191
    :cond_13
    invoke-virtual {v0, v1}, Ljava/nio/IntBuffer;->get(I)I

    move-result v3

    .line 1193
    const v4, -0xff0100

    and-int/2addr v4, v3

    and-int/lit16 v5, v3, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    shr-int/lit8 v3, v3, 0x10

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v3, v4

    aput v3, p1, v1

    .line 1190
    add-int/lit8 v1, v1, 0x1

    goto :goto_10
.end method

.method private waitBrief(J)V
    .registers 7

    .line 1198
    # getter for: Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$25()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1200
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

    .line 1201
    goto :goto_1f

    .line 1198
    :catchall_19
    move-exception p1

    goto :goto_21

    .line 1201
    :catch_1b
    move-exception p1

    .line 1202
    const/4 p1, 0x0

    :try_start_1d
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 1198
    :goto_1f
    monitor-exit v0

    .line 1205
    return-void

    .line 1198
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_19

    throw p1
.end method


# virtual methods
.method public run()V
    .registers 61

    .line 923
    move-object/from16 v1, p0

    const-string v0, "x"

    const-string v2, "overlay: "

    .line 924
    nop

    .line 926
    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_9
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 927
    iget-object v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    invoke-static {v5}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v5

    .line 928
    iget-boolean v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z

    if-eqz v6, :cond_21

    .line 931
    iget-object v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    const-string v7, "ovHeavy"

    # invokes: Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I
    invoke-static {v6, v7, v4}, Lwq/facemask/EncoderMaskOverlay;->access$2(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v6

    invoke-static {v6}, Lwq/facemask/MpFastBackend;->setLiveLandmarkEvery(I)V

    .line 933
    :cond_21
    new-instance v6, Lwq/facemask/MaskEngine;

    invoke-direct {v6, v5}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_26
    .catchall {:try_start_9 .. :try_end_26} :catchall_558

    .line 934
    :try_start_26
    iget-object v5, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v5, :cond_46

    iget-object v5, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_46

    .line 935
    iget-boolean v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z

    if-eqz v0, :cond_3e

    .line 938
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 940
    :cond_3e
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v6, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 942
    :cond_46
    iget-boolean v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z

    const/16 v18, 0x1

    if-eqz v5, :cond_63

    .line 949
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget-object v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    invoke-static {v5, v7}, Lwq/facemask/MaskPose;->useEncoder(ILjava/lang/String;)V

    .line 950
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$3(Z)V
    :try_end_56
    .catchall {:try_start_26 .. :try_end_56} :catchall_554

    .line 951
    nop

    .line 952
    :try_start_57
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 953
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$4(Z)V
    :try_end_5d
    .catchall {:try_start_57 .. :try_end_5d} :catchall_5f

    const/4 v5, 0x1

    goto :goto_64

    .line 1164
    :catchall_5f
    move-exception v0

    move-object v10, v2

    goto/16 :goto_552

    .line 942
    :cond_63
    const/4 v5, 0x0

    .line 955
    :goto_64
    :try_start_64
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

    .line 956
    iget-boolean v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->headlessMode:Z

    if-eqz v8, :cond_9b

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

    goto :goto_9d

    .line 957
    :cond_9b
    const-string v0, ", preview poses"

    .line 956
    :goto_9d
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 957
    const-string v7, ")"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 955
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 959
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    mul-int v0, v0, v7

    .line 960
    new-array v15, v0, [I

    .line 961
    new-array v14, v0, [I

    .line 962
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    if-ne v7, v8, :cond_bf

    goto :goto_c1

    :cond_bf
    new-array v3, v0, [I

    .line 963
    :goto_c1
    const/4 v13, 0x4

    new-array v12, v13, [Ljava/nio/ByteBuffer;

    .line 964
    const/4 v7, 0x0

    :goto_c5
    if-lt v7, v13, :cond_522

    .line 967
    nop

    .line 968
    nop

    .line 969
    nop

    .line 970
    nop

    .line 971
    const/4 v7, 0x7

    new-array v11, v7, [F

    .line 972
    nop

    .line 973
    nop

    .line 974
    nop

    .line 975
    nop

    .line 976
    nop

    .line 977
    nop

    .line 978
    nop

    .line 979
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v19

    .line 981
    const-wide/16 v21, 0x0

    move-wide/from16 v16, v21

    move-wide/from16 v23, v16

    move-wide/from16 v28, v23

    move-wide/from16 v30, v28

    move-wide/from16 v32, v30

    move-wide/from16 v34, v32

    move-wide/from16 v36, v34

    const/4 v9, -0x1

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    :goto_f0
    iget-boolean v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    if-eqz v7, :cond_500

    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v8

    if-eq v7, v8, :cond_fe

    .line 1164
    goto/16 :goto_500

    .line 982
    :cond_fe
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v38

    .line 983
    const-wide/16 v7, 0x28

    # invokes: Lwq/facemask/EncoderMaskOverlay;->takeCapture(J)Lwq/facemask/EncoderMaskOverlay$Capture;
    invoke-static {v7, v8}, Lwq/facemask/EncoderMaskOverlay;->access$5(J)Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object v4
    :try_end_108
    .catchall {:try_start_64 .. :try_end_108} :catchall_54e

    .line 984
    move-object/from16 v40, v14

    if-eqz v4, :cond_1d0

    .line 986
    if-eqz v5, :cond_1b7

    :try_start_10e
    # getter for: Lwq/facemask/EncoderMaskOverlay;->headless:Z
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$7()Z

    move-result v42

    if-eqz v42, :cond_1b7

    .line 987
    invoke-direct {v1, v4}, Lwq/facemask/EncoderMaskOverlay$Worker;->readPixels(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 988
    iget-object v7, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    .line 989
    if-eqz v3, :cond_137

    .line 995
    iget-object v7, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->capSize:I

    .line 996
    iget v13, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v14, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I
    :try_end_125
    .catchall {:try_start_10e .. :try_end_125} :catchall_1ad

    .line 995
    move-object/from16 v42, v2

    move v2, v9

    move v9, v10

    move-object v10, v3

    move-object/from16 v43, v3

    move-object v3, v11

    move v11, v13

    move-object/from16 v44, v12

    move v12, v14

    :try_start_131
    # invokes: Lwq/facemask/EncoderMaskOverlay;->scaleRgba([III[III)V
    invoke-static/range {v7 .. v12}, Lwq/facemask/EncoderMaskOverlay;->access$8([III[III)V

    .line 997
    move-object/from16 v7, v43

    goto :goto_13f

    .line 989
    :cond_137
    move-object/from16 v42, v2

    move-object/from16 v43, v3

    move v2, v9

    move-object v3, v11

    move-object/from16 v44, v12

    .line 999
    :goto_13f
    iget-wide v8, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    sub-long v8, v8, v19

    long-to-float v8, v8

    const/high16 v9, 0x447a0000    # 1000.0f

    div-float/2addr v8, v9

    .line 1000
    nop

    .line 1001
    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1000
    invoke-virtual {v6, v7, v9, v10, v8}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    move-result-object v7

    .line 1002
    # getter for: Lwq/facemask/EncoderMaskOverlay;->processedFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$9()J

    move-result-wide v8

    const-wide/16 v10, 0x1

    add-long/2addr v8, v10

    invoke-static {v8, v9}, Lwq/facemask/EncoderMaskOverlay;->access$10(J)V

    .line 1003
    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v9

    if-ne v8, v9, :cond_1a8

    .line 1004
    if-eqz v7, :cond_1a2

    iget-boolean v8, v7, Lwq/facemask/FaceTracker$Pose;->valid:Z

    if-eqz v8, :cond_1a2

    .line 1005
    iget v8, v7, Lwq/facemask/FaceTracker$Pose;->hw:F

    const/high16 v9, 0x3f800000    # 1.0f

    cmpl-float v8, v8, v9

    if-lez v8, :cond_19f

    iget v8, v7, Lwq/facemask/FaceTracker$Pose;->fade:F

    const v9, 0x3a83126f    # 0.001f

    cmpl-float v8, v8, v9

    if-lez v8, :cond_19f

    .line 1006
    iget v8, v7, Lwq/facemask/FaceTracker$Pose;->cx:F

    iget v9, v7, Lwq/facemask/FaceTracker$Pose;->cy:F

    iget v10, v7, Lwq/facemask/FaceTracker$Pose;->hw:F

    .line 1007
    iget v11, v7, Lwq/facemask/FaceTracker$Pose;->roll:F

    iget v12, v7, Lwq/facemask/FaceTracker$Pose;->yaw:F

    iget v13, v7, Lwq/facemask/FaceTracker$Pose;->pitch:F

    .line 1008
    iget v7, v7, Lwq/facemask/FaceTracker$Pose;->fade:F

    move-object/from16 v59, v15

    iget-wide v14, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    .line 1006
    move/from16 v50, v8

    move/from16 v51, v9

    move/from16 v52, v10

    move/from16 v53, v11

    move/from16 v54, v12

    move/from16 v55, v13

    move/from16 v56, v7

    move-wide/from16 v57, v14

    invoke-static/range {v50 .. v58}, Lwq/facemask/MaskPose;->publishEncoder(FFFFFFFJ)V

    .line 1009
    goto :goto_1c1

    .line 1005
    :cond_19f
    move-object/from16 v59, v15

    goto :goto_1a4

    .line 1004
    :cond_1a2
    move-object/from16 v59, v15

    .line 1010
    :goto_1a4
    invoke-static {}, Lwq/facemask/MaskPose;->clearEncoder()V
    :try_end_1a7
    .catchall {:try_start_131 .. :try_end_1a7} :catchall_1ab

    .line 1014
    goto :goto_1c1

    .line 1003
    :cond_1a8
    move-object/from16 v59, v15

    goto :goto_1c1

    .line 1014
    :catchall_1ab
    move-exception v0

    goto :goto_1b0

    :catchall_1ad
    move-exception v0

    move-object/from16 v42, v2

    .line 1015
    :goto_1b0
    :try_start_1b0
    # invokes: Lwq/facemask/EncoderMaskOverlay;->releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    invoke-static {v4}, Lwq/facemask/EncoderMaskOverlay;->access$6(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 1019
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$4(Z)V

    .line 1020
    throw v0

    .line 986
    :cond_1b7
    move-object/from16 v42, v2

    move-object/from16 v43, v3

    move v2, v9

    move-object v3, v11

    move-object/from16 v44, v12

    move-object/from16 v59, v15

    .line 1015
    :goto_1c1
    # invokes: Lwq/facemask/EncoderMaskOverlay;->releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    invoke-static {v4}, Lwq/facemask/EncoderMaskOverlay;->access$6(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 1019
    invoke-static/range {v18 .. v18}, Lwq/facemask/EncoderMaskOverlay;->access$4(Z)V
    :try_end_1c7
    .catchall {:try_start_1b0 .. :try_end_1c7} :catchall_1c8

    goto :goto_1da

    .line 1164
    :catchall_1c8
    move-exception v0

    move/from16 v18, v5

    move-object v3, v6

    move-object/from16 v10, v42

    goto/16 :goto_55c

    .line 984
    :cond_1d0
    move-object/from16 v42, v2

    move-object/from16 v43, v3

    move v2, v9

    move-object v3, v11

    move-object/from16 v44, v12

    move-object/from16 v59, v15

    .line 1022
    :goto_1da
    :try_start_1da
    iget-boolean v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z
    :try_end_1dc
    .catchall {:try_start_1da .. :try_end_1dc} :catchall_4fc

    if-nez v4, :cond_1e0

    .line 1023
    goto/16 :goto_500

    .line 1028
    :cond_1e0
    if-eqz v5, :cond_1f0

    :try_start_1e2
    # getter for: Lwq/facemask/EncoderMaskOverlay;->headless:Z
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$7()Z

    move-result v4

    if-eqz v4, :cond_1f0

    invoke-static {}, Lwq/facemask/MaskPose;->encoderMode()Z

    move-result v4
    :try_end_1ec
    .catchall {:try_start_1e2 .. :try_end_1ec} :catchall_1c8

    if-eqz v4, :cond_1f0

    const/4 v4, 0x1

    goto :goto_1f1

    :cond_1f0
    const/4 v4, 0x0

    .line 1029
    :goto_1f1
    :try_start_1f1
    invoke-static {}, Lwq/facemask/MaskPose;->version()I

    move-result v15
    :try_end_1f5
    .catchall {:try_start_1f1 .. :try_end_1f5} :catchall_4fc

    .line 1030
    if-eqz v4, :cond_200

    .line 1031
    :try_start_1f7
    # getter for: Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$11()J

    move-result-wide v7

    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->lookahead:I
    :try_end_1fd
    .catchall {:try_start_1f7 .. :try_end_1fd} :catchall_1c8

    int-to-long v9, v4

    add-long/2addr v7, v9

    goto :goto_205

    .line 1032
    :cond_200
    :try_start_200
    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->lookahead:I

    int-to-long v7, v4

    add-long v7, v38, v7

    .line 1030
    :goto_205
    nop

    .line 1033
    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I
    :try_end_208
    .catchall {:try_start_200 .. :try_end_208} :catchall_4fc

    const/4 v14, 0x2

    if-lez v4, :cond_21d

    sub-long v9, v38, v23

    :try_start_20d
    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    sub-int/2addr v4, v14

    int-to-long v11, v4

    cmp-long v4, v9, v11

    if-gez v4, :cond_21d

    .line 1034
    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    int-to-long v7, v4

    sub-long/2addr v7, v9

    invoke-direct {v1, v7, v8}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 1035
    goto :goto_27c

    .line 1037
    :cond_21d
    cmp-long v4, v38, v16

    if-ltz v4, :cond_223

    const/4 v4, 0x1

    goto :goto_224

    :cond_223
    const/4 v4, 0x0

    .line 1038
    :goto_224
    if-nez v4, :cond_234

    if-ne v15, v2, :cond_234

    .line 1039
    sub-long v7, v16, v38

    const-wide/16 v9, 0x1

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    invoke-direct {v1, v7, v8}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 1040
    goto :goto_27c

    .line 1042
    :cond_234
    const/4 v4, 0x0

    const-wide/16 v9, 0x21

    if-nez v15, :cond_272

    if-nez v25, :cond_272

    .line 1043
    aget-object v2, v44, v26

    .line 1044
    add-int/lit8 v26, v26, 0x1

    const/4 v7, 0x4

    rem-int/lit8 v26, v26, 0x4

    .line 1045
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v2, v0}, Lwq/facemask/EncoderMaskOverlay;->access$12(Ljava/nio/ByteBuffer;I)V

    .line 1046
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v8

    if-ne v7, v8, :cond_25c

    .line 1047
    add-int/lit8 v7, v27, 0x1

    const/4 v8, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ)V
    invoke-static {v2, v7, v4, v8}, Lwq/facemask/EncoderMaskOverlay;->access$13(Ljava/nio/ByteBuffer;IFZ)V

    .line 1048
    const-wide/16 v11, 0x1

    add-long v28, v28, v11

    invoke-static/range {v28 .. v29}, Lwq/facemask/EncoderMaskOverlay;->access$14(J)V

    move/from16 v27, v7

    .line 1050
    :cond_25c
    nop

    .line 1051
    nop

    .line 1052
    add-long v16, v38, v9

    .line 1053
    move-object v11, v3

    move v9, v15

    move-object/from16 v14, v40

    move-object/from16 v2, v42

    move-object/from16 v3, v43

    move-object/from16 v12, v44

    move-object/from16 v15, v59

    const/4 v4, 0x0

    const/4 v13, 0x4

    const/16 v25, 0x1

    goto/16 :goto_f0

    .line 1055
    :cond_272
    if-eqz v25, :cond_28c

    if-ne v15, v2, :cond_28c

    .line 1056
    const-wide/16 v7, 0x28

    invoke-direct {v1, v7, v8}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V
    :try_end_27b
    .catchall {:try_start_20d .. :try_end_27b} :catchall_1c8

    .line 1057
    nop

    .line 981
    :goto_27c
    move v9, v2

    move-object v11, v3

    move-object/from16 v14, v40

    move-object/from16 v2, v42

    move-object/from16 v3, v43

    move-object/from16 v12, v44

    move-object/from16 v15, v59

    const/4 v4, 0x0

    const/4 v13, 0x4

    goto/16 :goto_f0

    .line 1059
    :cond_28c
    nop

    .line 1060
    add-long v47, v38, v9

    .line 1062
    :try_start_28f
    invoke-static {v7, v8, v3}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v2
    :try_end_293
    .catchall {:try_start_28f .. :try_end_293} :catchall_4fc

    .line 1063
    if-nez v2, :cond_2df

    .line 1064
    if-nez v25, :cond_2cd

    .line 1065
    :try_start_297
    aget-object v2, v44, v26

    .line 1066
    add-int/lit8 v26, v26, 0x1

    const/4 v7, 0x4

    rem-int/lit8 v26, v26, 0x4

    .line 1067
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v2, v0}, Lwq/facemask/EncoderMaskOverlay;->access$12(Ljava/nio/ByteBuffer;I)V

    .line 1068
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v8

    if-ne v7, v8, :cond_2b8

    .line 1069
    add-int/lit8 v7, v27, 0x1

    const/4 v8, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ)V
    invoke-static {v2, v7, v4, v8}, Lwq/facemask/EncoderMaskOverlay;->access$13(Ljava/nio/ByteBuffer;IFZ)V

    .line 1070
    const-wide/16 v16, 0x1

    add-long v28, v28, v16

    invoke-static/range {v28 .. v29}, Lwq/facemask/EncoderMaskOverlay;->access$14(J)V
    :try_end_2b6
    .catchall {:try_start_297 .. :try_end_2b6} :catchall_1c8

    move/from16 v27, v7

    .line 1072
    :cond_2b8
    nop

    .line 1074
    move-object v11, v3

    move v9, v15

    move-object/from16 v14, v40

    move-object/from16 v2, v42

    move-object/from16 v3, v43

    move-object/from16 v12, v44

    move-wide/from16 v16, v47

    move-object/from16 v15, v59

    const/4 v4, 0x0

    const/4 v13, 0x4

    const/16 v25, 0x1

    goto/16 :goto_f0

    .line 1064
    :cond_2cd
    move-object v11, v3

    move v9, v15

    move-object/from16 v14, v40

    move-object/from16 v2, v42

    move-object/from16 v3, v43

    move-object/from16 v12, v44

    move-wide/from16 v16, v47

    move-object/from16 v15, v59

    const/4 v4, 0x0

    const/4 v13, 0x4

    goto/16 :goto_f0

    .line 1076
    :cond_2df
    const-wide/16 v16, 0x1

    .line 1078
    :try_start_2e1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v45

    .line 1079
    const/high16 v2, -0x1000000

    move-object/from16 v4, v59

    invoke-static {v4, v2}, Ljava/util/Arrays;->fill([II)V

    .line 1080
    move-object/from16 v2, v40

    const/4 v13, -0x1

    invoke-static {v2, v13}, Ljava/util/Arrays;->fill([II)V

    .line 1081
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    int-to-float v7, v7

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v8

    int-to-float v8, v8

    div-float v25, v7, v8

    .line 1082
    invoke-static {}, Lwq/facemask/MaskPose;->animationTime()F

    move-result v40

    .line 1083
    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1084
    const/4 v7, 0x0

    aget v8, v3, v7

    mul-float v11, v8, v25

    aget v7, v3, v18

    mul-float v12, v7, v25

    aget v7, v3, v14

    mul-float v49, v7, v25

    .line 1085
    const/16 v50, 0x3

    aget v51, v3, v50

    const/16 v41, 0x4

    aget v52, v3, v41

    const/16 v53, 0x5

    aget v54, v3, v53

    .line 1083
    move-object v7, v6

    move-object v8, v4

    move-wide/from16 v56, v16

    const/16 v41, -0x1

    const/16 v55, 0x4

    move/from16 v13, v49

    move-object/from16 v59, v4

    const/4 v4, 0x2

    move/from16 v14, v51

    move/from16 v51, v15

    move-object/from16 v49, v59

    move/from16 v15, v52

    move/from16 v16, v54

    move/from16 v17, v40

    invoke-virtual/range {v7 .. v17}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 1086
    iget v9, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 1087
    const/4 v7, 0x0

    aget v8, v3, v7

    mul-float v11, v8, v25

    aget v7, v3, v18

    mul-float v12, v7, v25

    aget v7, v3, v4

    mul-float v13, v7, v25

    .line 1088
    aget v14, v3, v50

    aget v15, v3, v55

    aget v16, v3, v53

    .line 1086
    move-object v7, v6

    move-object v8, v2

    move/from16 v17, v40

    invoke-virtual/range {v7 .. v17}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 1090
    aget-object v7, v44, v26

    .line 1091
    add-int/lit8 v26, v26, 0x1

    rem-int/lit8 v26, v26, 0x4

    .line 1092
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 1093
    nop

    .line 1094
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_363
    if-lt v8, v0, :cond_481

    .line 1122
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 1126
    div-int/lit16 v4, v0, 0x3e8

    const/16 v8, 0x8

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    if-lt v9, v4, :cond_374

    const/4 v4, 0x1

    goto :goto_375

    :cond_374
    const/4 v4, 0x0

    .line 1127
    :goto_375
    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v9

    if-ne v8, v9, :cond_46c

    .line 1128
    add-int/lit8 v8, v27, 0x1

    const/4 v9, 0x6

    aget v9, v3, v9

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ)V
    invoke-static {v7, v8, v9, v4}, Lwq/facemask/EncoderMaskOverlay;->access$13(Ljava/nio/ByteBuffer;IFZ)V

    .line 1129
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    sub-long v9, v9, v45

    long-to-int v7, v9

    invoke-static {v7}, Lwq/facemask/EncoderMaskOverlay;->access$16(I)V

    .line 1130
    add-long v9, v30, v56

    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->access$17(J)V
    :try_end_394
    .catchall {:try_start_2e1 .. :try_end_394} :catchall_4fc

    .line 1131
    if-eqz v4, :cond_3a1

    .line 1132
    add-long v34, v34, v56

    :try_start_398
    invoke-static/range {v34 .. v35}, Lwq/facemask/EncoderMaskOverlay;->access$18(J)V
    :try_end_39b
    .catchall {:try_start_398 .. :try_end_39b} :catchall_1c8

    .line 1133
    nop

    .line 1134
    move-wide/from16 v32, v21

    move-wide/from16 v11, v34

    goto :goto_3a5

    .line 1135
    :cond_3a1
    add-long v32, v32, v56

    move-wide/from16 v11, v34

    .line 1137
    :goto_3a5
    nop

    .line 1142
    :try_start_3a6
    # getter for: Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$15()I

    move-result v4

    .line 1143
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13
    :try_end_3ae
    .catchall {:try_start_3a6 .. :try_end_3ae} :catchall_4fc

    .line 1144
    sub-long v15, v13, v36

    const-wide/16 v23, 0x7d0

    cmp-long v7, v15, v23

    if-lez v7, :cond_405

    .line 1145
    nop

    .line 1146
    :try_start_3b7
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v15, "overlay: pose "

    invoke-direct {v7, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v15, " visible="

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 1147
    const-string v15, " captured="

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move v15, v8

    move-wide/from16 v16, v9

    # getter for: Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$19()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 1148
    const-string v8, " processed="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    # getter for: Lwq/facemask/EncoderMaskOverlay;->processedFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$9()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " render="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "ms"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1146
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_402
    .catchall {:try_start_3b7 .. :try_end_402} :catchall_1c8

    move-wide/from16 v36, v13

    goto :goto_408

    .line 1144
    :cond_405
    move v15, v8

    move-wide/from16 v16, v9

    .line 1154
    :goto_408
    const-wide/16 v7, 0x18

    cmp-long v4, v32, v7

    if-ltz v4, :cond_44f

    :try_start_40e
    # getter for: Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$20()J

    move-result-wide v7

    cmp-long v4, v7, v21

    if-nez v4, :cond_44f

    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v7

    if-ne v4, v7, :cond_44f

    .line 1155
    const-string v4, "mask rendered no visible pixels"

    invoke-static {v4}, Lwq/facemask/EncoderMaskOverlay;->access$21(Ljava/lang/String;)V

    .line 1156
    new-instance v4, Ljava/lang/StringBuilder;
    :try_end_425
    .catchall {:try_start_40e .. :try_end_425} :catchall_4fc

    move-object/from16 v10, v42

    :try_start_427
    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$22()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " -> post-processing"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1157
    const/4 v4, 0x0

    invoke-static {v4}, Lwq/facemask/EncoderMaskOverlay;->access$23(Z)V

    .line 1158
    invoke-static {v4}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1159
    invoke-static {v4}, Lwq/facemask/EncoderMaskOverlay;->access$24(Z)V

    .line 1160
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1161
    iput-boolean v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    goto :goto_451

    .line 1154
    :cond_44f
    move-object/from16 v10, v42

    .line 981
    :goto_451
    move-object v14, v2

    move-object v2, v10

    move-wide/from16 v34, v11

    move/from16 v27, v15

    move-wide/from16 v30, v16

    move-wide/from16 v23, v38

    move-object/from16 v12, v44

    move-wide/from16 v16, v47

    move-object/from16 v15, v49

    move/from16 v9, v51

    const/4 v4, 0x0

    const/4 v13, 0x4

    const/16 v25, 0x0

    move-object v11, v3

    move-object/from16 v3, v43

    goto/16 :goto_f0

    .line 1127
    :cond_46c
    move-object/from16 v10, v42

    move-object v14, v2

    move-object v11, v3

    move-object v2, v10

    move-object/from16 v3, v43

    move-object/from16 v12, v44

    move-wide/from16 v16, v47

    move-object/from16 v15, v49

    move/from16 v9, v51

    const/4 v4, 0x0

    const/4 v13, 0x4

    const/16 v25, 0x0

    goto/16 :goto_f0

    .line 1095
    :cond_481
    move-object/from16 v10, v42

    aget v11, v49, v8

    .line 1096
    aget v12, v2, v8

    .line 1097
    shr-int/lit8 v13, v12, 0x10

    const/16 v14, 0xff

    and-int/2addr v13, v14

    shr-int/lit8 v15, v11, 0x10

    and-int/2addr v15, v14

    sub-int/2addr v13, v15

    .line 1098
    shr-int/lit8 v4, v12, 0x8

    and-int/2addr v4, v14

    move-object/from16 v40, v2

    shr-int/lit8 v2, v11, 0x8

    and-int/2addr v2, v14

    sub-int/2addr v4, v2

    .line 1099
    and-int/2addr v12, v14

    and-int/2addr v11, v14

    sub-int/2addr v12, v11

    .line 1100
    if-gez v13, :cond_49f

    neg-int v13, v13

    .line 1101
    :cond_49f
    if-gez v4, :cond_4a2

    neg-int v4, v4

    .line 1102
    :cond_4a2
    if-gez v12, :cond_4a5

    neg-int v12, v12

    .line 1103
    :cond_4a5
    if-le v13, v4, :cond_4a8

    goto :goto_4a9

    :cond_4a8
    move v13, v4

    .line 1104
    :goto_4a9
    if-le v12, v13, :cond_4ac

    goto :goto_4ad

    :cond_4ac
    move v12, v13

    .line 1105
    :goto_4ad
    rsub-int v4, v12, 0xff

    .line 1106
    const/4 v12, 0x2

    if-gt v4, v12, :cond_4c3

    .line 1107
    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 1108
    goto :goto_4f3

    .line 1110
    :cond_4c3
    add-int/lit8 v9, v9, 0x1

    .line 1111
    const/16 v13, 0xfa

    if-lt v4, v13, :cond_4cb

    .line 1112
    const/16 v4, 0xff

    .line 1114
    :cond_4cb
    mul-int/lit16 v15, v15, 0xff

    div-int/2addr v15, v4

    .line 1115
    mul-int/lit16 v2, v2, 0xff

    div-int/2addr v2, v4

    .line 1116
    mul-int/lit16 v11, v11, 0xff

    div-int/2addr v11, v4

    .line 1117
    if-le v15, v14, :cond_4d8

    const/16 v15, 0xff

    .line 1118
    :cond_4d8
    if-le v2, v14, :cond_4dc

    const/16 v2, 0xff

    .line 1119
    :cond_4dc
    if-le v11, v14, :cond_4df

    goto :goto_4e0

    :cond_4df
    move v14, v11

    .line 1120
    :goto_4e0
    int-to-byte v11, v15

    invoke-virtual {v7, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v11

    int-to-byte v2, v2

    invoke-virtual {v11, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    int-to-byte v11, v14

    invoke-virtual {v2, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    int-to-byte v4, v4

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;
    :try_end_4f3
    .catchall {:try_start_427 .. :try_end_4f3} :catchall_54c

    .line 1094
    :goto_4f3
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v42, v10

    move-object/from16 v2, v40

    const/4 v4, 0x2

    goto/16 :goto_363

    .line 1164
    :catchall_4fc
    move-exception v0

    move-object/from16 v10, v42

    goto :goto_550

    .line 1170
    :cond_500
    :goto_500
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_50d

    if-eqz v5, :cond_50d

    .line 1171
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1173
    :cond_50d
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_519

    .line 1174
    const/4 v2, 0x0

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1176
    :cond_519
    nop

    .line 1178
    :try_start_51a
    invoke-virtual {v6}, Lwq/facemask/MaskEngine;->close()V
    :try_end_51d
    .catchall {:try_start_51a .. :try_end_51d} :catchall_51f

    goto/16 :goto_5a8

    .line 1179
    :catchall_51f
    move-exception v0

    goto/16 :goto_5a8

    .line 965
    :cond_522
    move-object v10, v2

    move-object/from16 v43, v3

    move-object/from16 v44, v12

    move-object/from16 v40, v14

    move-object/from16 v49, v15

    const/16 v55, 0x4

    mul-int/lit8 v2, v0, 0x4

    :try_start_52f
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    aput-object v2, v44, v7
    :try_end_53d
    .catchall {:try_start_52f .. :try_end_53d} :catchall_54c

    .line 964
    add-int/lit8 v7, v7, 0x1

    move-object v2, v10

    move-object/from16 v14, v40

    move-object/from16 v3, v43

    move-object/from16 v12, v44

    move-object/from16 v15, v49

    const/4 v4, 0x0

    const/4 v13, 0x4

    goto/16 :goto_c5

    .line 1164
    :catchall_54c
    move-exception v0

    goto :goto_550

    :catchall_54e
    move-exception v0

    move-object v10, v2

    :goto_550
    move/from16 v18, v5

    :goto_552
    move-object v3, v6

    goto :goto_55c

    :catchall_554
    move-exception v0

    move-object v10, v2

    move-object v3, v6

    goto :goto_55a

    :catchall_558
    move-exception v0

    move-object v10, v2

    :goto_55a
    const/16 v18, 0x0

    .line 1165
    :goto_55c
    :try_start_55c
    iget v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v2, v4, :cond_58a

    .line 1166
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "worker "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->access$21(Ljava/lang/String;)V

    .line 1167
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
    :try_end_58a
    .catchall {:try_start_55c .. :try_end_58a} :catchall_5aa

    .line 1170
    :cond_58a
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_597

    if-eqz v18, :cond_597

    .line 1171
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1173
    :cond_597
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v2

    if-ne v0, v2, :cond_5a3

    .line 1174
    const/4 v2, 0x0

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1176
    :cond_5a3
    if-eqz v3, :cond_5a9

    .line 1178
    :try_start_5a5
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_5a8
    .catchall {:try_start_5a5 .. :try_end_5a8} :catchall_51f

    .line 1179
    :goto_5a8
    nop

    .line 1183
    :cond_5a9
    return-void

    .line 1169
    :catchall_5aa
    move-exception v0

    move-object v2, v0

    .line 1170
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v0, v4, :cond_5b9

    if-eqz v18, :cond_5b9

    .line 1171
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 1173
    :cond_5b9
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v0, v4, :cond_5c5

    .line 1174
    const/4 v4, 0x0

    invoke-static {v4}, Lwq/facemask/EncoderMaskOverlay;->access$1(Z)V

    .line 1176
    :cond_5c5
    if-eqz v3, :cond_5cd

    .line 1178
    :try_start_5c7
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_5ca
    .catchall {:try_start_5c7 .. :try_end_5ca} :catchall_5cb

    .line 1179
    :goto_5ca
    goto :goto_5cd

    :catchall_5cb
    move-exception v0

    goto :goto_5ca

    .line 1182
    :cond_5cd
    :goto_5cd
    throw v2
.end method
