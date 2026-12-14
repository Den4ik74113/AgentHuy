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
.field private final config:Ljava/lang/String;

.field private final gen:I

.field private final refreshMs:I

.field private volatile running:Z

.field private final size:I


# direct methods
.method constructor <init>(Ljava/lang/String;III)V
    .registers 6

    .line 889
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 887
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 890
    iput-object p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    .line 891
    iput p2, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 892
    iput p3, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    .line 893
    iput p4, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    .line 894
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V
    .registers 2

    .line 887
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    return-void
.end method

.method static synthetic access$1(Lwq/facemask/EncoderMaskOverlay$Worker;)I
    .registers 1

    .line 886
    iget p0, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    return p0
.end method

.method private waitBrief(J)V
    .registers 7

    .line 1093
    # getter for: Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$15()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1095
    :try_start_5
    # getter for: Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$15()Ljava/lang/Object;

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

    .line 1096
    goto :goto_1f

    .line 1093
    :catchall_19
    move-exception p1

    goto :goto_21

    .line 1096
    :catch_1b
    move-exception p1

    .line 1097
    const/4 p1, 0x0

    :try_start_1d
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 1093
    :goto_1f
    monitor-exit v0

    .line 1100
    return-void

    .line 1093
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_19

    throw p1
.end method


# virtual methods
.method public run()V
    .registers 58

    .line 898
    move-object/from16 v1, p0

    const-string v2, "overlay: "

    .line 900
    :try_start_4
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 901
    iget-object v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 902
    new-instance v15, Lwq/facemask/MaskEngine;

    invoke-direct {v15, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_3ed

    .line 903
    :try_start_12
    iget-object v0, v15, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v0, :cond_27

    iget-object v0, v15, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_1f

    goto :goto_27

    .line 904
    :cond_1f
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v15, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 906
    :cond_27
    :goto_27
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "overlay: engine ready ("

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "x"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 907
    const-string v4, ", preview poses)"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 906
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 909
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    mul-int v0, v0, v0

    .line 910
    new-array v14, v0, [I

    .line 911
    new-array v13, v0, [I

    .line 912
    const/4 v12, 0x4

    new-array v11, v12, [Ljava/nio/ByteBuffer;

    .line 913
    const/4 v4, 0x0

    :goto_59
    if-lt v4, v12, :cond_3c1

    .line 916
    nop

    .line 917
    nop

    .line 918
    nop

    .line 919
    nop

    .line 920
    const/4 v4, 0x7

    new-array v9, v4, [F

    .line 921
    nop

    .line 922
    nop

    .line 923
    nop

    .line 924
    nop

    .line 925
    nop

    .line 926
    nop

    .line 927
    nop

    .line 929
    const-wide/16 v16, 0x0

    move-object/from16 v22, v9

    move-wide/from16 v4, v16

    move-wide v8, v4

    move-wide/from16 v18, v8

    move-wide/from16 v24, v18

    move-wide/from16 v26, v24

    move-wide/from16 v28, v26

    move-wide/from16 v30, v28

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    :goto_80
    iget-boolean v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    if-eqz v3, :cond_3b9

    iget v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v10

    if-eq v3, v10, :cond_8e

    .line 1077
    goto/16 :goto_3b9

    .line 930
    :cond_8e
    # getter for: Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$1()Z

    move-result v3

    move-object/from16 v34, v13

    const-wide/16 v12, 0x28

    if-nez v3, :cond_9f

    .line 931
    invoke-direct {v1, v12, v13}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 932
    move-object/from16 v39, v2

    goto/16 :goto_137

    .line 934
    :cond_9f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v36

    .line 935
    invoke-static {}, Lwq/facemask/MaskPose;->version()I

    move-result v3

    .line 936
    invoke-static {}, Lwq/facemask/MaskPose;->published()I

    move-result v10

    const/16 v38, 0x1

    if-lez v10, :cond_b2

    .line 937
    invoke-static/range {v38 .. v38}, Lwq/facemask/EncoderMaskOverlay;->access$2(Z)V

    .line 943
    :cond_b2
    # getter for: Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$3()J

    move-result-wide v39

    cmp-long v10, v39, v16

    if-eqz v10, :cond_c1

    # getter for: Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$3()J

    move-result-wide v39

    move-wide/from16 v41, v39

    goto :goto_c3

    :cond_c1
    move-wide/from16 v41, v36

    .line 944
    :goto_c3
    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    if-lez v10, :cond_d9

    sub-long v39, v36, v18

    add-int/lit8 v12, v10, -0x2

    int-to-long v12, v12

    cmp-long v45, v39, v12

    if-gez v45, :cond_d9

    .line 945
    int-to-long v12, v10

    sub-long v12, v12, v39

    invoke-direct {v1, v12, v13}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V
    :try_end_d6
    .catchall {:try_start_12 .. :try_end_d6} :catchall_3e9

    .line 946
    move-object/from16 v39, v2

    goto :goto_137

    .line 948
    :cond_d9
    cmp-long v10, v36, v4

    if-ltz v10, :cond_df

    const/4 v10, 0x1

    goto :goto_e0

    :cond_df
    const/4 v10, 0x0

    .line 949
    :goto_e0
    const-wide/16 v12, 0x1

    if-nez v10, :cond_f8

    if-ne v3, v6, :cond_f8

    .line 950
    move-object/from16 v39, v2

    sub-long v2, v4, v36

    :try_start_ea
    invoke-static {v12, v13, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 951
    goto :goto_137

    .line 1077
    :catchall_f2
    move-exception v0

    move-object v3, v15

    move-object/from16 v11, v39

    goto/16 :goto_3f0

    .line 949
    :cond_f8
    move-object/from16 v39, v2

    .line 953
    const/4 v2, 0x0

    const-wide/16 v45, 0x21

    if-nez v3, :cond_12d

    if-nez v7, :cond_12d

    .line 954
    aget-object v4, v11, v20

    .line 955
    add-int/lit8 v20, v20, 0x1

    const/4 v5, 0x4

    rem-int/lit8 v20, v20, 0x4

    .line 956
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v4, v0}, Lwq/facemask/EncoderMaskOverlay;->access$4(Ljava/nio/ByteBuffer;I)V

    .line 957
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v6

    if-ne v5, v6, :cond_120

    .line 958
    add-int/lit8 v5, v21, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v4, v5, v2, v6, v7}, Lwq/facemask/EncoderMaskOverlay;->access$5(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 959
    add-long/2addr v8, v12

    invoke-static {v8, v9}, Lwq/facemask/EncoderMaskOverlay;->access$6(J)V

    move/from16 v21, v5

    .line 961
    :cond_120
    nop

    .line 962
    nop

    .line 963
    add-long v4, v36, v45

    .line 964
    move v6, v3

    move-object/from16 v13, v34

    move-object/from16 v2, v39

    const/4 v7, 0x1

    const/4 v12, 0x4

    goto/16 :goto_80

    .line 966
    :cond_12d
    if-eqz v7, :cond_13e

    if-ne v3, v6, :cond_13e

    .line 967
    const-wide/16 v2, 0x28

    invoke-direct {v1, v2, v3}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V
    :try_end_136
    .catchall {:try_start_ea .. :try_end_136} :catchall_f2

    .line 968
    nop

    .line 929
    :goto_137
    move-object/from16 v13, v34

    move-object/from16 v2, v39

    :goto_13b
    const/4 v12, 0x4

    goto/16 :goto_80

    .line 970
    :cond_13e
    nop

    .line 971
    add-long v43, v36, v45

    .line 973
    move-object/from16 v10, v22

    move-wide/from16 v4, v41

    :try_start_145
    invoke-static {v4, v5, v10}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v4
    :try_end_149
    .catchall {:try_start_145 .. :try_end_149} :catchall_3b5

    .line 974
    if-nez v4, :cond_189

    .line 975
    if-nez v7, :cond_17c

    .line 976
    :try_start_14d
    aget-object v4, v11, v20

    .line 977
    add-int/lit8 v20, v20, 0x1

    const/4 v5, 0x4

    rem-int/lit8 v20, v20, 0x4

    .line 978
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v4, v0}, Lwq/facemask/EncoderMaskOverlay;->access$4(Ljava/nio/ByteBuffer;I)V

    .line 979
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v6

    if-ne v5, v6, :cond_16d

    .line 980
    add-int/lit8 v5, v21, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v4, v5, v2, v6, v7}, Lwq/facemask/EncoderMaskOverlay;->access$5(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 981
    add-long/2addr v8, v12

    invoke-static {v8, v9}, Lwq/facemask/EncoderMaskOverlay;->access$6(J)V
    :try_end_16a
    .catchall {:try_start_14d .. :try_end_16a} :catchall_f2

    move/from16 v21, v5

    goto :goto_16e

    .line 979
    :cond_16d
    const/4 v7, 0x0

    .line 983
    :goto_16e
    nop

    .line 985
    move v6, v3

    move-object/from16 v22, v10

    move-object/from16 v13, v34

    move-object/from16 v2, v39

    move-wide/from16 v4, v43

    const/4 v7, 0x1

    const/4 v12, 0x4

    goto/16 :goto_80

    .line 975
    :cond_17c
    const/4 v2, 0x0

    move v6, v3

    move-object/from16 v22, v10

    move-object/from16 v13, v34

    move-object/from16 v2, v39

    move-wide/from16 v4, v43

    const/4 v12, 0x4

    goto/16 :goto_80

    .line 987
    :cond_189
    const/4 v2, 0x0

    .line 989
    :try_start_18a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v40

    .line 990
    const/high16 v4, -0x1000000

    invoke-static {v14, v4}, Ljava/util/Arrays;->fill([II)V

    .line 991
    move-object/from16 v7, v34

    const/4 v6, -0x1

    invoke-static {v7, v6}, Ljava/util/Arrays;->fill([II)V

    .line 992
    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    int-to-float v4, v4

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v5

    int-to-float v5, v5

    div-float v22, v4, v5

    .line 993
    invoke-static {}, Lwq/facemask/MaskPose;->animationTime()F

    move-result v23

    .line 994
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 995
    const/16 v32, 0x0

    aget v4, v10, v32

    mul-float v33, v4, v22

    aget v4, v10, v38

    mul-float v34, v4, v22

    const/4 v4, 0x2

    aget v42, v10, v4

    mul-float v42, v42, v22

    .line 996
    const/16 v45, 0x3

    aget v46, v10, v45

    const/16 v35, 0x4

    aget v47, v10, v35

    const/16 v48, 0x5

    aget v49, v10, v48

    .line 994
    const/4 v2, 0x2

    move-object v4, v15

    move/from16 v50, v5

    move-object v5, v14

    const/16 v51, -0x1

    move/from16 v6, v50

    move-object/from16 v52, v7

    move/from16 v7, v50

    move-wide/from16 v53, v8

    const/16 v50, -0x1

    move/from16 v8, v33

    move/from16 v9, v34

    move/from16 v32, v3

    move-object v3, v10

    const/4 v2, 0x0

    move/from16 v10, v42

    move-object/from16 v34, v11

    move/from16 v11, v46

    move-wide/from16 v55, v12

    move/from16 v12, v47

    move-object/from16 v42, v52

    move/from16 v13, v49

    move-object/from16 v46, v14

    move/from16 v14, v23

    invoke-virtual/range {v4 .. v14}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 997
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 998
    aget v4, v3, v2

    mul-float v8, v4, v22

    aget v4, v3, v38

    mul-float v9, v4, v22

    const/4 v4, 0x2

    aget v5, v3, v4

    mul-float v10, v5, v22

    .line 999
    aget v11, v3, v45

    aget v12, v3, v35

    aget v13, v3, v48

    .line 997
    move-object v4, v15

    move-object/from16 v5, v42

    move v6, v7

    move/from16 v14, v23

    invoke-virtual/range {v4 .. v14}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 1001
    aget-object v4, v34, v20

    .line 1002
    add-int/lit8 v20, v20, 0x1

    rem-int/lit8 v20, v20, 0x4

    .line 1003
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    .line 1004
    nop

    .line 1005
    const/4 v5, 0x0

    const/4 v10, 0x0

    :goto_21f
    if-lt v10, v0, :cond_335

    .line 1033
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v6

    check-cast v6, Ljava/nio/ByteBuffer;

    .line 1037
    div-int/lit16 v6, v0, 0x3e8

    const/16 v7, 0x8

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    if-lt v5, v6, :cond_233

    const/4 v10, 0x1

    goto :goto_234

    :cond_233
    const/4 v10, 0x0

    .line 1041
    :goto_234
    aget v5, v3, v2

    mul-float v5, v5, v22

    aput v5, v3, v2

    .line 1042
    aget v5, v3, v38

    mul-float v5, v5, v22

    aput v5, v3, v38

    .line 1043
    const/4 v5, 0x2

    aget v6, v3, v5

    mul-float v6, v6, v22

    aput v6, v3, v5

    .line 1044
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v6

    if-ne v5, v6, :cond_31f

    .line 1045
    add-int/lit8 v5, v21, 0x1

    const/4 v6, 0x6

    aget v6, v3, v6

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v4, v5, v6, v10, v3}, Lwq/facemask/EncoderMaskOverlay;->access$5(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 1046
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sub-long v6, v6, v40

    long-to-int v4, v6

    invoke-static {v4}, Lwq/facemask/EncoderMaskOverlay;->access$8(I)V

    .line 1047
    add-long v6, v24, v55

    invoke-static {v6, v7}, Lwq/facemask/EncoderMaskOverlay;->access$9(J)V
    :try_end_266
    .catchall {:try_start_18a .. :try_end_266} :catchall_3b5

    .line 1048
    if-eqz v10, :cond_273

    .line 1049
    add-long v28, v28, v55

    :try_start_26a
    invoke-static/range {v28 .. v29}, Lwq/facemask/EncoderMaskOverlay;->access$10(J)V
    :try_end_26d
    .catchall {:try_start_26a .. :try_end_26d} :catchall_f2

    .line 1050
    nop

    .line 1051
    move-wide/from16 v26, v16

    move-wide/from16 v8, v28

    goto :goto_277

    .line 1052
    :cond_273
    add-long v26, v26, v55

    move-wide/from16 v8, v28

    .line 1054
    :goto_277
    nop

    .line 1059
    :try_start_278
    # getter for: Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$7()I

    move-result v4

    .line 1060
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10
    :try_end_280
    .catchall {:try_start_278 .. :try_end_280} :catchall_3b5

    .line 1061
    sub-long v12, v10, v30

    const-wide/16 v18, 0x7d0

    cmp-long v14, v12, v18

    if-lez v14, :cond_2c4

    .line 1062
    nop

    .line 1063
    :try_start_289
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "overlay: pose "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, " visible="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    .line 1064
    const-string v13, " empty="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    move-wide/from16 v13, v53

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v2, " render="

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "ms"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1063
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_2c1
    .catchall {:try_start_289 .. :try_end_2c1} :catchall_f2

    move-wide/from16 v30, v10

    goto :goto_2c6

    .line 1061
    :cond_2c4
    move-wide/from16 v13, v53

    .line 1070
    :goto_2c6
    const-wide/16 v10, 0x18

    cmp-long v2, v26, v10

    if-ltz v2, :cond_304

    :try_start_2cc
    # getter for: Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$11()J

    move-result-wide v10

    cmp-long v2, v10, v16

    if-nez v2, :cond_304

    iget v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v2, v4, :cond_304

    .line 1071
    const-string v2, "mask rendered no visible pixels"

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->access$12(Ljava/lang/String;)V

    .line 1072
    new-instance v2, Ljava/lang/StringBuilder;
    :try_end_2e3
    .catchall {:try_start_2cc .. :try_end_2e3} :catchall_3b5

    move-object/from16 v11, v39

    :try_start_2e5
    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$13()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " -> post-processing"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1073
    const/4 v2, 0x0

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->access$14(Z)V

    .line 1074
    iput-boolean v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    goto :goto_306

    .line 1070
    :cond_304
    move-object/from16 v11, v39

    .line 929
    :goto_306
    move-object/from16 v22, v3

    move/from16 v21, v5

    move-wide/from16 v24, v6

    move-wide/from16 v28, v8

    move-object v2, v11

    move-wide v8, v13

    move/from16 v6, v32

    move-object/from16 v11, v34

    move-wide/from16 v18, v36

    move-object/from16 v13, v42

    move-wide/from16 v4, v43

    move-object/from16 v14, v46

    const/4 v7, 0x0

    goto/16 :goto_13b

    .line 1044
    :cond_31f
    move-object/from16 v11, v39

    move-wide/from16 v13, v53

    move-object/from16 v22, v3

    move-object v2, v11

    move-wide v8, v13

    move/from16 v6, v32

    move-object/from16 v11, v34

    move-object/from16 v13, v42

    move-wide/from16 v4, v43

    move-object/from16 v14, v46

    const/4 v7, 0x0

    const/4 v12, 0x4

    goto/16 :goto_80

    .line 1006
    :cond_335
    move-object/from16 v11, v39

    move-wide/from16 v13, v53

    aget v2, v46, v10

    .line 1007
    aget v6, v42, v10

    .line 1008
    shr-int/lit8 v7, v6, 0x10

    const/16 v8, 0xff

    and-int/2addr v7, v8

    shr-int/lit8 v9, v2, 0x10

    and-int/2addr v9, v8

    sub-int/2addr v7, v9

    .line 1009
    shr-int/lit8 v12, v6, 0x8

    and-int/2addr v12, v8

    move-object/from16 v39, v3

    shr-int/lit8 v3, v2, 0x8

    and-int/2addr v3, v8

    sub-int/2addr v12, v3

    .line 1010
    and-int/2addr v6, v8

    and-int/2addr v2, v8

    sub-int/2addr v6, v2

    .line 1011
    if-gez v7, :cond_355

    neg-int v7, v7

    .line 1012
    :cond_355
    if-gez v12, :cond_358

    neg-int v12, v12

    .line 1013
    :cond_358
    if-gez v6, :cond_35b

    neg-int v6, v6

    .line 1014
    :cond_35b
    if-le v7, v12, :cond_35e

    goto :goto_35f

    :cond_35e
    move v7, v12

    .line 1015
    :goto_35f
    if-le v6, v7, :cond_362

    goto :goto_363

    :cond_362
    move v6, v7

    .line 1016
    :goto_363
    rsub-int v6, v6, 0xff

    .line 1017
    const/4 v7, 0x2

    if-gt v6, v7, :cond_379

    .line 1018
    const/4 v12, 0x0

    invoke-virtual {v4, v12}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 1019
    goto :goto_3aa

    .line 1021
    :cond_379
    const/4 v12, 0x0

    add-int/lit8 v5, v5, 0x1

    .line 1022
    const/16 v7, 0xfa

    if-lt v6, v7, :cond_382

    .line 1023
    const/16 v6, 0xff

    .line 1025
    :cond_382
    mul-int/lit16 v9, v9, 0xff

    div-int/2addr v9, v6

    .line 1026
    mul-int/lit16 v3, v3, 0xff

    div-int/2addr v3, v6

    .line 1027
    mul-int/lit16 v2, v2, 0xff

    div-int/2addr v2, v6

    .line 1028
    if-le v9, v8, :cond_38f

    const/16 v9, 0xff

    .line 1029
    :cond_38f
    if-le v3, v8, :cond_393

    const/16 v3, 0xff

    .line 1030
    :cond_393
    if-le v2, v8, :cond_396

    goto :goto_397

    :cond_396
    move v8, v2

    .line 1031
    :goto_397
    int-to-byte v2, v9

    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    int-to-byte v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    int-to-byte v3, v8

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    int-to-byte v3, v6

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;
    :try_end_3aa
    .catchall {:try_start_2e5 .. :try_end_3aa} :catchall_3e7

    .line 1005
    :goto_3aa
    add-int/lit8 v10, v10, 0x1

    move-wide/from16 v53, v13

    move-object/from16 v3, v39

    const/4 v2, 0x0

    move-object/from16 v39, v11

    goto/16 :goto_21f

    .line 1077
    :catchall_3b5
    move-exception v0

    move-object/from16 v11, v39

    goto :goto_3eb

    .line 1083
    :cond_3b9
    :goto_3b9
    nop

    .line 1085
    :try_start_3ba
    invoke-virtual {v15}, Lwq/facemask/MaskEngine;->close()V
    :try_end_3bd
    .catchall {:try_start_3ba .. :try_end_3bd} :catchall_3bf

    goto/16 :goto_423

    .line 1086
    :catchall_3bf
    move-exception v0

    goto :goto_423

    .line 914
    :cond_3c1
    move-object/from16 v34, v11

    move-object/from16 v42, v13

    move-object/from16 v46, v14

    const/4 v12, 0x0

    const/16 v35, 0x4

    move-object v11, v2

    mul-int/lit8 v2, v0, 0x4

    :try_start_3cd
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    aput-object v2, v34, v4
    :try_end_3db
    .catchall {:try_start_3cd .. :try_end_3db} :catchall_3e7

    .line 913
    add-int/lit8 v4, v4, 0x1

    move-object v2, v11

    move-object/from16 v11, v34

    move-object/from16 v13, v42

    move-object/from16 v14, v46

    const/4 v12, 0x4

    goto/16 :goto_59

    .line 1077
    :catchall_3e7
    move-exception v0

    goto :goto_3eb

    :catchall_3e9
    move-exception v0

    move-object v11, v2

    :goto_3eb
    move-object v3, v15

    goto :goto_3f0

    :catchall_3ed
    move-exception v0

    move-object v11, v2

    const/4 v3, 0x0

    .line 1078
    :goto_3f0
    :try_start_3f0
    iget v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v2, v4, :cond_41e

    .line 1079
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "worker "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->access$12(Ljava/lang/String;)V

    .line 1080
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$13()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_41e
    .catchall {:try_start_3f0 .. :try_end_41e} :catchall_425

    .line 1083
    :cond_41e
    if-eqz v3, :cond_424

    .line 1085
    :try_start_420
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_423
    .catchall {:try_start_420 .. :try_end_423} :catchall_3bf

    .line 1086
    :goto_423
    nop

    .line 1090
    :cond_424
    return-void

    .line 1082
    :catchall_425
    move-exception v0

    move-object v2, v0

    .line 1083
    if-eqz v3, :cond_42f

    .line 1085
    :try_start_429
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_42c
    .catchall {:try_start_429 .. :try_end_42c} :catchall_42d

    .line 1086
    :goto_42c
    goto :goto_42f

    :catchall_42d
    move-exception v0

    goto :goto_42c

    .line 1089
    :cond_42f
    :goto_42f
    throw v2
.end method
