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

    .line 751
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 749
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 752
    iput-object p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    .line 753
    iput p2, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 754
    iput p3, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    .line 755
    iput p4, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    .line 756
    return-void
.end method

.method static synthetic access$002(Lwq/facemask/EncoderMaskOverlay$Worker;Z)Z
    .registers 2

    .line 743
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    return p1
.end method

.method private waitBrief(J)V
    .registers 7

    .line 955
    # getter for: Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$1400()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 957
    :try_start_5
    # getter for: Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$1400()Ljava/lang/Object;

    move-result-object v1

    const-wide/16 v2, 0x28

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-virtual {v1, p1, p2}, Ljava/lang/Object;->wait(J)V
    :try_end_18
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_18} :catch_19
    .catchall {:try_start_5 .. :try_end_18} :catchall_21

    .line 960
    goto :goto_1d

    .line 958
    :catch_19
    move-exception p1

    .line 959
    const/4 p1, 0x0

    :try_start_1b
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 961
    :goto_1d
    monitor-exit v0

    .line 962
    return-void

    .line 961
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_21

    throw p1

    :catchall_21
    move-exception p1

    goto :goto_1f
.end method


# virtual methods
.method public run()V
    .registers 54

    .line 760
    move-object/from16 v1, p0

    const-string v2, "overlay: "

    .line 762
    :try_start_4
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 763
    iget-object v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 764
    new-instance v4, Lwq/facemask/MaskEngine;

    invoke-direct {v4, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_42f

    .line 765
    :try_start_12
    iget-object v0, v4, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;
    :try_end_14
    .catchall {:try_start_12 .. :try_end_14} :catchall_42b

    if-eqz v0, :cond_26

    :try_start_16
    iget-object v0, v4, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_26

    .line 766
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v4, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_352

    .line 768
    :cond_26
    :try_start_26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "overlay: engine ready ("

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "x"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", preview poses)"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 771
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    mul-int v0, v0, v5

    .line 772
    new-array v5, v0, [I

    .line 773
    new-array v15, v0, [I

    .line 774
    const/4 v6, 0x4

    new-array v7, v6, [Ljava/nio/ByteBuffer;
    :try_end_5d
    .catchall {:try_start_26 .. :try_end_5d} :catchall_42b

    .line 775
    const/4 v9, 0x0

    :goto_5e
    if-ge v9, v6, :cond_73

    .line 776
    mul-int/lit8 v10, v0, 0x4

    :try_start_62
    invoke-static {v10}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v10

    aput-object v10, v7, v9
    :try_end_70
    .catchall {:try_start_62 .. :try_end_70} :catchall_352

    .line 775
    add-int/lit8 v9, v9, 0x1

    goto :goto_5e

    .line 778
    :cond_73
    nop

    .line 779
    nop

    .line 780
    nop

    .line 781
    nop

    .line 782
    const/4 v9, 0x7

    :try_start_78
    new-array v9, v9, [F

    .line 783
    nop

    .line 784
    nop

    .line 785
    nop

    .line 786
    nop

    .line 787
    nop

    .line 788
    nop

    .line 789
    const-wide/16 v16, 0x0

    move-wide/from16 v10, v16

    move-wide/from16 v18, v10

    move-wide/from16 v23, v18

    move-wide/from16 v25, v23

    move-wide/from16 v27, v25

    move-wide/from16 v29, v27

    move-wide/from16 v31, v29

    const/4 v13, -0x1

    const/4 v14, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    .line 791
    :goto_96
    iget-boolean v12, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    if-eqz v12, :cond_425

    iget v12, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    const/16 v33, 0x4

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$100()I

    move-result v6

    if-ne v12, v6, :cond_425

    .line 792
    # getter for: Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$200()Z

    move-result v6
    :try_end_a8
    .catchall {:try_start_78 .. :try_end_a8} :catchall_42b

    move-object v12, v4

    const-wide/16 v3, 0x28

    if-nez v6, :cond_c3

    .line 793
    :try_start_ad
    invoke-direct {v1, v3, v4}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V
    :try_end_b0
    .catchall {:try_start_ad .. :try_end_b0} :catchall_1e5

    .line 794
    move/from16 v22, v0

    move-object/from16 v47, v5

    move-object/from16 v34, v7

    move-object/from16 v43, v9

    move-object v5, v15

    const/4 v0, 0x0

    const/16 v39, -0x1

    const/16 v40, 0x4

    const/16 v50, 0x0

    move-object v15, v12

    goto/16 :goto_415

    .line 796
    :cond_c3
    :try_start_c3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v35

    .line 797
    invoke-static {}, Lwq/facemask/MaskPose;->version()I

    move-result v6

    .line 798
    invoke-static {}, Lwq/facemask/MaskPose;->published()I

    move-result v37
    :try_end_cf
    .catchall {:try_start_c3 .. :try_end_cf} :catchall_422

    const/16 v38, 0x1

    if-lez v37, :cond_d7

    .line 799
    :try_start_d3
    # setter for: Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z
    invoke-static/range {v38 .. v38}, Lwq/facemask/EncoderMaskOverlay;->access$302(Z)Z
    :try_end_d6
    .catchall {:try_start_d3 .. :try_end_d6} :catchall_1e5

    nop

    .line 805
    :cond_d7
    :try_start_d7
    # getter for: Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$400()J

    move-result-wide v39
    :try_end_db
    .catchall {:try_start_d7 .. :try_end_db} :catchall_422

    cmp-long v37, v39, v16

    if-eqz v37, :cond_e6

    :try_start_df
    # getter for: Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$400()J

    move-result-wide v39
    :try_end_e3
    .catchall {:try_start_df .. :try_end_e3} :catchall_1e5

    move-wide/from16 v41, v39

    goto :goto_e8

    :cond_e6
    move-wide/from16 v41, v35

    .line 806
    :goto_e8
    :try_start_e8
    iget v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I
    :try_end_ea
    .catchall {:try_start_e8 .. :try_end_ea} :catchall_422

    const/4 v4, 0x2

    if-lez v3, :cond_116

    sub-long v43, v35, v18

    :try_start_ef
    iget v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    sub-int/2addr v3, v4

    move-object/from16 v37, v5

    const/16 v45, 0x2

    int-to-long v4, v3

    cmp-long v3, v43, v4

    if-gez v3, :cond_11a

    .line 807
    iget v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    int-to-long v3, v3

    sub-long v3, v3, v43

    invoke-direct {v1, v3, v4}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 808
    move/from16 v22, v0

    move-object/from16 v34, v7

    move-object/from16 v43, v9

    move-object v5, v15

    move-object/from16 v47, v37

    const/4 v0, 0x0

    const/16 v39, -0x1

    const/16 v40, 0x4

    const/16 v50, 0x0

    move-object v15, v12

    goto/16 :goto_415

    .line 806
    :cond_116
    move-object/from16 v37, v5

    const/16 v45, 0x2

    .line 810
    :cond_11a
    cmp-long v3, v35, v23

    if-ltz v3, :cond_120

    const/4 v3, 0x1

    goto :goto_121

    :cond_120
    const/4 v3, 0x0

    .line 811
    :goto_121
    const-wide/16 v4, 0x1

    if-nez v3, :cond_143

    if-ne v6, v13, :cond_143

    .line 812
    move-object/from16 v43, v9

    sub-long v8, v23, v35

    invoke-static {v4, v5, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    invoke-direct {v1, v4, v5}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 813
    move/from16 v22, v0

    move-object/from16 v34, v7

    move-object v5, v15

    move-object/from16 v47, v37

    const/4 v0, 0x0

    const/16 v39, -0x1

    const/16 v40, 0x4

    const/16 v50, 0x0

    move-object v15, v12

    goto/16 :goto_415

    .line 811
    :cond_143
    move-object/from16 v43, v9

    .line 815
    const/4 v8, 0x0

    const-wide/16 v46, 0x21

    if-nez v6, :cond_183

    if-nez v14, :cond_183

    .line 816
    aget-object v9, v7, v20

    .line 817
    add-int/lit8 v20, v20, 0x1

    rem-int/lit8 v20, v20, 0x4

    .line 818
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v9, v0}, Lwq/facemask/EncoderMaskOverlay;->access$500(Ljava/nio/ByteBuffer;I)V

    .line 819
    iget v13, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$100()I

    move-result v14

    if-ne v13, v14, :cond_16a

    .line 820
    add-int/lit8 v13, v21, 0x1

    const/4 v3, 0x0

    const/4 v14, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v9, v13, v8, v3, v14}, Lwq/facemask/EncoderMaskOverlay;->access$600(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 821
    add-long/2addr v10, v4

    # setter for: Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J
    invoke-static {v10, v11}, Lwq/facemask/EncoderMaskOverlay;->access$702(J)J

    move/from16 v21, v13

    .line 823
    :cond_16a
    nop

    .line 824
    nop

    .line 825
    add-long v4, v35, v46

    .line 826
    move/from16 v22, v0

    move-wide/from16 v23, v4

    move v13, v6

    move-object/from16 v34, v7

    move-object v5, v15

    move-object/from16 v47, v37

    const/4 v0, 0x0

    const/4 v14, 0x1

    const/16 v39, -0x1

    const/16 v40, 0x4

    const/16 v50, 0x0

    move-object v15, v12

    goto/16 :goto_415

    .line 828
    :cond_183
    if-eqz v14, :cond_19d

    if-ne v6, v13, :cond_19d

    .line 829
    const-wide/16 v4, 0x28

    invoke-direct {v1, v4, v5}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V
    :try_end_18c
    .catchall {:try_start_ef .. :try_end_18c} :catchall_1e5

    .line 830
    move/from16 v22, v0

    move-object/from16 v34, v7

    move-object v5, v15

    move-object/from16 v47, v37

    const/4 v0, 0x0

    const/16 v39, -0x1

    const/16 v40, 0x4

    const/16 v50, 0x0

    move-object v15, v12

    goto/16 :goto_415

    .line 832
    :cond_19d
    nop

    .line 833
    add-long v23, v35, v46

    .line 835
    move-wide/from16 v39, v4

    move-wide/from16 v3, v41

    move-object/from16 v9, v43

    :try_start_1a6
    invoke-static {v3, v4, v9}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v3
    :try_end_1aa
    .catchall {:try_start_1a6 .. :try_end_1aa} :catchall_422

    .line 836
    if-nez v3, :cond_1fe

    .line 837
    if-nez v14, :cond_1e9

    .line 838
    :try_start_1ae
    aget-object v3, v7, v20

    .line 839
    add-int/lit8 v20, v20, 0x1

    rem-int/lit8 v20, v20, 0x4

    .line 840
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v3, v0}, Lwq/facemask/EncoderMaskOverlay;->access$500(Ljava/nio/ByteBuffer;I)V

    .line 841
    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$100()I

    move-result v13

    if-ne v4, v13, :cond_1ce

    .line 842
    add-int/lit8 v4, v21, 0x1

    const/4 v5, 0x0

    const/4 v13, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v3, v4, v8, v5, v13}, Lwq/facemask/EncoderMaskOverlay;->access$600(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 843
    add-long v10, v10, v39

    # setter for: Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J
    invoke-static {v10, v11}, Lwq/facemask/EncoderMaskOverlay;->access$702(J)J
    :try_end_1cb
    .catchall {:try_start_1ae .. :try_end_1cb} :catchall_1e5

    move/from16 v21, v4

    goto :goto_1cf

    .line 841
    :cond_1ce
    const/4 v13, 0x0

    .line 845
    :goto_1cf
    nop

    .line 846
    move/from16 v22, v0

    move-object/from16 v34, v7

    move-object/from16 v43, v9

    move-object/from16 v50, v13

    move-object v5, v15

    move-object/from16 v47, v37

    const/4 v0, 0x0

    const/4 v14, 0x1

    const/16 v39, -0x1

    const/16 v40, 0x4

    move v13, v6

    move-object v15, v12

    goto/16 :goto_415

    .line 939
    :catchall_1e5
    move-exception v0

    move-object v3, v12

    goto/16 :goto_434

    .line 837
    :cond_1e9
    const/4 v13, 0x0

    move/from16 v22, v0

    move-object/from16 v34, v7

    move-object/from16 v43, v9

    move-object/from16 v50, v13

    move-object v5, v15

    move-object/from16 v47, v37

    const/4 v0, 0x0

    const/16 v39, -0x1

    const/16 v40, 0x4

    move v13, v6

    move-object v15, v12

    goto/16 :goto_415

    .line 849
    :cond_1fe
    const/4 v13, 0x0

    .line 851
    :try_start_1ff
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v41

    .line 852
    const/high16 v4, -0x1000000

    move-object/from16 v5, v37

    invoke-static {v5, v4}, Ljava/util/Arrays;->fill([II)V

    .line 853
    const/4 v4, -0x1

    invoke-static {v15, v4}, Ljava/util/Arrays;->fill([II)V

    .line 854
    iget v8, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    int-to-float v8, v8

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v14

    int-to-float v14, v14

    div-float v22, v8, v14

    .line 855
    invoke-static {}, Lwq/facemask/MaskPose;->animationTime()F

    move-result v14

    .line 856
    move v8, v6

    iget v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    move-object/from16 v34, v7

    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    const/4 v3, 0x0

    aget v37, v9, v3

    mul-float v37, v37, v22

    aget v43, v9, v38

    mul-float v43, v43, v22

    aget v44, v9, v45

    mul-float v44, v44, v22

    const/16 v46, 0x3

    move-wide/from16 v47, v10

    aget v11, v9, v46
    :try_end_236
    .catchall {:try_start_1ff .. :try_end_236} :catchall_422

    move-object v4, v12

    const/4 v10, -0x1

    :try_start_238
    aget v12, v9, v33

    const/16 v49, 0x5

    move-object/from16 v50, v13

    aget v13, v9, v49

    move/from16 v3, v37

    move/from16 v37, v8

    move v8, v3

    move-object v3, v9

    move/from16 v9, v43

    move/from16 v10, v44

    move-wide/from16 v51, v47

    const/16 v33, 0x0

    move-object/from16 v43, v15

    move-wide/from16 v44, v39

    const/4 v15, 0x2

    const/16 v39, -0x1

    const/16 v40, 0x4

    invoke-virtual/range {v4 .. v14}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    move-object/from16 v47, v5

    .line 859
    iget v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    aget v5, v3, v33

    mul-float v8, v5, v22

    aget v5, v3, v38

    mul-float v9, v5, v22

    aget v5, v3, v15

    mul-float v10, v5, v22

    aget v11, v3, v46

    aget v12, v3, v40

    aget v13, v3, v49

    move-object/from16 v5, v43

    invoke-virtual/range {v4 .. v14}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 863
    aget-object v6, v34, v20

    .line 864
    add-int/lit8 v20, v20, 0x1

    rem-int/lit8 v20, v20, 0x4

    .line 865
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v7

    check-cast v7, Ljava/nio/ByteBuffer;
    :try_end_283
    .catchall {:try_start_238 .. :try_end_283} :catchall_42b

    .line 866
    nop

    .line 867
    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_286
    if-ge v8, v0, :cond_2fb

    .line 868
    :try_start_288
    aget v9, v47, v8

    .line 869
    aget v10, v5, v8

    .line 870
    shr-int/lit8 v11, v10, 0x10

    const/16 v12, 0xff

    and-int/2addr v11, v12

    shr-int/lit8 v13, v9, 0x10

    and-int/2addr v13, v12

    sub-int/2addr v11, v13

    .line 871
    shr-int/lit8 v14, v10, 0x8

    and-int/2addr v14, v12

    shr-int/lit8 v15, v9, 0x8

    and-int/2addr v15, v12

    sub-int/2addr v14, v15

    .line 872
    and-int/2addr v10, v12

    and-int/2addr v9, v12

    sub-int/2addr v10, v9

    .line 873
    if-gez v11, :cond_2a2

    neg-int v11, v11

    .line 874
    :cond_2a2
    if-gez v14, :cond_2a5

    neg-int v14, v14

    .line 875
    :cond_2a5
    if-gez v10, :cond_2a8

    neg-int v10, v10

    .line 876
    :cond_2a8
    if-gt v11, v14, :cond_2ab

    move v11, v14

    .line 877
    :cond_2ab
    if-gt v10, v11, :cond_2ae

    move v10, v11

    .line 878
    :cond_2ae
    rsub-int v10, v10, 0xff

    .line 879
    const/4 v11, 0x2

    if-gt v10, v11, :cond_2c5

    .line 880
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    nop

    .line 881
    goto :goto_2f5

    .line 883
    :cond_2c5
    add-int/lit8 v7, v7, 0x1

    .line 884
    const/16 v11, 0xfa

    if-lt v10, v11, :cond_2cd

    .line 885
    const/16 v10, 0xff

    .line 887
    :cond_2cd
    mul-int/lit16 v13, v13, 0xff

    div-int/2addr v13, v10

    .line 888
    mul-int/lit16 v15, v15, 0xff

    div-int/2addr v15, v10

    .line 889
    mul-int/lit16 v9, v9, 0xff

    div-int/2addr v9, v10

    .line 890
    if-le v13, v12, :cond_2da

    const/16 v13, 0xff

    .line 891
    :cond_2da
    if-le v15, v12, :cond_2de

    const/16 v15, 0xff

    .line 892
    :cond_2de
    if-gt v9, v12, :cond_2e1

    move v12, v9

    .line 893
    :cond_2e1
    int-to-byte v9, v13

    invoke-virtual {v6, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v9

    int-to-byte v11, v15

    invoke-virtual {v9, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v9

    int-to-byte v11, v12

    invoke-virtual {v9, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v9

    int-to-byte v10, v10

    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;
    :try_end_2f4
    .catchall {:try_start_288 .. :try_end_2f4} :catchall_352

    nop

    .line 867
    :goto_2f5
    add-int/lit8 v8, v8, 0x1

    const/4 v15, 0x2

    const/16 v33, 0x0

    goto :goto_286

    .line 895
    :cond_2fb
    :try_start_2fb
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v8

    check-cast v8, Ljava/nio/ByteBuffer;

    .line 899
    div-int/lit16 v8, v0, 0x3e8

    const/16 v9, 0x8

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    if-lt v7, v8, :cond_30d

    const/4 v8, 0x1

    goto :goto_30e

    :cond_30d
    const/4 v8, 0x0

    .line 903
    :goto_30e
    const/16 v33, 0x0

    aget v7, v3, v33

    mul-float v7, v7, v22

    aput v7, v3, v33

    .line 904
    aget v7, v3, v38

    mul-float v7, v7, v22

    aput v7, v3, v38

    .line 905
    const/16 v43, 0x2

    aget v7, v3, v43

    mul-float v7, v7, v22

    aput v7, v3, v43

    .line 906
    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$100()I

    move-result v9

    if-ne v7, v9, :cond_409

    .line 907
    add-int/lit8 v7, v21, 0x1

    const/4 v9, 0x6

    aget v9, v3, v9

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v6, v7, v9, v8, v3}, Lwq/facemask/EncoderMaskOverlay;->access$600(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 908
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    sub-long v9, v9, v41

    long-to-int v6, v9

    # setter for: Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I
    invoke-static {v6}, Lwq/facemask/EncoderMaskOverlay;->access$802(I)I

    nop

    .line 909
    add-long v9, v25, v44

    # setter for: Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->access$902(J)J
    :try_end_344
    .catchall {:try_start_2fb .. :try_end_344} :catchall_42b

    nop

    .line 910
    if-eqz v8, :cond_356

    .line 911
    add-long v29, v29, v44

    :try_start_349
    # setter for: Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J
    invoke-static/range {v29 .. v30}, Lwq/facemask/EncoderMaskOverlay;->access$1002(J)J
    :try_end_34c
    .catchall {:try_start_349 .. :try_end_34c} :catchall_352

    nop

    .line 912
    move-wide/from16 v27, v16

    move-wide/from16 v11, v29

    goto :goto_35a

    .line 939
    :catchall_352
    move-exception v0

    move-object v3, v4

    goto/16 :goto_434

    .line 914
    :cond_356
    add-long v27, v27, v44

    move-wide/from16 v11, v29

    .line 916
    :goto_35a
    nop

    .line 921
    :try_start_35b
    # getter for: Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$800()I

    move-result v6

    .line 922
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    .line 923
    sub-long v18, v13, v31

    const-wide/16 v21, 0x7d0

    cmp-long v8, v18, v21

    if-lez v8, :cond_3b0

    .line 924
    nop

    .line 925
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "overlay: pose "

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v15, " visible="

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v15, " empty="

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8
    :try_end_38b
    .catchall {:try_start_35b .. :try_end_38b} :catchall_42b

    move-object/from16 v43, v3

    move-object v15, v4

    move-wide/from16 v3, v51

    :try_start_390
    invoke-virtual {v8, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    move/from16 v22, v0

    const-string v0, " render="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "ms"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    move-wide/from16 v31, v13

    goto :goto_3b7

    .line 923
    :cond_3b0
    move/from16 v22, v0

    move-object/from16 v43, v3

    move-object v15, v4

    move-wide/from16 v3, v51

    .line 932
    :goto_3b7
    const-wide/16 v13, 0x18

    cmp-long v0, v27, v13

    if-ltz v0, :cond_3fb

    # getter for: Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$1100()J

    move-result-wide v13

    cmp-long v0, v13, v16

    if-nez v0, :cond_3fb

    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$100()I

    move-result v6

    if-ne v0, v6, :cond_3fb

    .line 933
    const-string v0, "mask rendered no visible pixels"

    # setter for: Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->access$1202(Ljava/lang/String;)Ljava/lang/String;

    nop

    .line 934
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    # getter for: Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$1200()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " -> post-processing"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 935
    const/4 v0, 0x0

    # setter for: Lwq/facemask/EncoderMaskOverlay;->enabled:Z
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->access$1302(Z)Z

    nop

    .line 936
    iput-boolean v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z
    :try_end_3f8
    .catchall {:try_start_390 .. :try_end_3f8} :catchall_3f9

    goto :goto_3fc

    .line 939
    :catchall_3f9
    move-exception v0

    goto :goto_42d

    .line 932
    :cond_3fb
    const/4 v0, 0x0

    .line 938
    :goto_3fc
    move/from16 v21, v7

    move-wide/from16 v25, v9

    move-wide/from16 v29, v11

    move-wide/from16 v18, v35

    move/from16 v13, v37

    const/4 v14, 0x0

    move-wide v10, v3

    goto :goto_415

    .line 906
    :cond_409
    move/from16 v22, v0

    move-object/from16 v43, v3

    move-object v15, v4

    move-wide/from16 v3, v51

    const/4 v0, 0x0

    move-wide v10, v3

    move/from16 v13, v37

    const/4 v14, 0x0

    .line 791
    :goto_415
    move-object v4, v15

    move/from16 v0, v22

    move-object/from16 v7, v34

    move-object/from16 v9, v43

    const/4 v6, 0x4

    move-object v15, v5

    move-object/from16 v5, v47

    goto/16 :goto_96

    .line 939
    :catchall_422
    move-exception v0

    move-object v15, v12

    goto :goto_42d

    .line 791
    :cond_425
    move-object v15, v4

    .line 945
    nop

    .line 947
    :try_start_427
    invoke-virtual {v15}, Lwq/facemask/MaskEngine;->close()V
    :try_end_42a
    .catchall {:try_start_427 .. :try_end_42a} :catchall_471

    goto :goto_472

    .line 939
    :catchall_42b
    move-exception v0

    move-object v15, v4

    :goto_42d
    move-object v3, v15

    goto :goto_434

    :catchall_42f
    move-exception v0

    const/16 v50, 0x0

    move-object/from16 v3, v50

    .line 940
    :goto_434
    :try_start_434
    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$100()I

    move-result v5

    if-ne v4, v5, :cond_46b

    .line 941
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "worker "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # setter for: Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->access$1202(Ljava/lang/String;)Ljava/lang/String;

    nop

    .line 942
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    # getter for: Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$1200()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_46b
    .catchall {:try_start_434 .. :try_end_46b} :catchall_474

    .line 945
    :cond_46b
    if-eqz v3, :cond_473

    .line 947
    :try_start_46d
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_470
    .catchall {:try_start_46d .. :try_end_470} :catchall_471

    goto :goto_472

    .line 948
    :catchall_471
    move-exception v0

    .line 949
    :goto_472
    nop

    .line 952
    :cond_473
    return-void

    .line 945
    :catchall_474
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_47d

    .line 947
    :try_start_478
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_47b
    .catchall {:try_start_478 .. :try_end_47b} :catchall_47c

    .line 949
    goto :goto_47d

    .line 948
    :catchall_47c
    move-exception v0

    .line 951
    :cond_47d
    :goto_47d
    throw v2
.end method
