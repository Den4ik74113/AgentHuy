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

    .line 663
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 661
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 664
    iput-object p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    .line 665
    iput p2, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 666
    iput p3, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    .line 667
    iput p4, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    .line 668
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V
    .registers 2

    .line 661
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    return-void
.end method

.method private waitBrief(J)V
    .registers 7

    .line 868
    # getter for: Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$15()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 870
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

    .line 871
    goto :goto_1f

    .line 868
    :catchall_19
    move-exception p1

    goto :goto_21

    .line 871
    :catch_1b
    move-exception p1

    .line 872
    const/4 p1, 0x0

    :try_start_1d
    iput-boolean p1, p0, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    .line 868
    :goto_1f
    monitor-exit v0

    .line 875
    return-void

    .line 868
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_19

    throw p1
.end method


# virtual methods
.method public run()V
    .registers 59

    .line 672
    move-object/from16 v1, p0

    const-string v2, "overlay: "

    .line 674
    :try_start_4
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 675
    iget-object v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->config:Ljava/lang/String;

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 676
    new-instance v15, Lwq/facemask/MaskEngine;

    invoke-direct {v15, v0}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_40d

    .line 677
    :try_start_12
    iget-object v0, v15, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v0, :cond_27

    iget-object v0, v15, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_1f

    goto :goto_27

    .line 678
    :cond_1f
    new-instance v0, Ljava/lang/IllegalStateException;

    iget-object v3, v15, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 680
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

    .line 681
    const-string v4, ", preview poses)"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 680
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 683
    iget v0, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    mul-int v0, v0, v4

    .line 684
    new-array v14, v0, [I

    .line 685
    new-array v13, v0, [I

    .line 686
    const/4 v12, 0x4

    new-array v11, v12, [Ljava/nio/ByteBuffer;

    .line 687
    const/4 v4, 0x0

    :goto_5b
    if-lt v4, v12, :cond_3df

    .line 690
    nop

    .line 691
    invoke-static {}, Lwq/facemask/MaskPose;->version()I

    move-result v9

    .line 692
    nop

    .line 693
    nop

    .line 694
    nop

    .line 695
    const/4 v4, 0x7

    new-array v8, v4, [F

    .line 696
    nop

    .line 697
    nop

    .line 698
    nop

    .line 699
    nop

    .line 700
    nop

    .line 701
    nop

    .line 702
    nop

    .line 704
    const-wide/16 v16, 0x0

    move-object/from16 v23, v8

    move-wide/from16 v4, v16

    move-wide v7, v4

    move-wide/from16 v18, v7

    move-wide/from16 v25, v18

    move-wide/from16 v27, v25

    move-wide/from16 v29, v27

    move-wide/from16 v31, v29

    const/4 v6, -0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    :goto_87
    iget-boolean v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    if-eqz v3, :cond_3d6

    iget v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v10

    if-eq v3, v10, :cond_95

    .line 852
    goto/16 :goto_3d6

    .line 705
    :cond_95
    # getter for: Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$1()Z

    move-result v3

    move-object/from16 v35, v13

    const-wide/16 v12, 0x28

    if-nez v3, :cond_a6

    .line 706
    invoke-direct {v1, v12, v13}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 707
    move/from16 v44, v9

    goto/16 :goto_139

    .line 709
    :cond_a6
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v37

    .line 710
    invoke-static {}, Lwq/facemask/MaskPose;->version()I

    move-result v3

    .line 711
    const/16 v39, 0x1

    if-eq v3, v9, :cond_b5

    .line 712
    invoke-static/range {v39 .. v39}, Lwq/facemask/EncoderMaskOverlay;->access$2(Z)V

    .line 718
    :cond_b5
    # getter for: Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$3()J

    move-result-wide v40

    cmp-long v10, v40, v16

    if-eqz v10, :cond_c4

    # getter for: Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$3()J

    move-result-wide v40

    move-wide/from16 v42, v40

    goto :goto_c6

    :cond_c4
    move-wide/from16 v42, v37

    .line 719
    :goto_c6
    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    const/4 v12, 0x2

    if-lez v10, :cond_e0

    sub-long v44, v37, v18

    iget v10, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    sub-int/2addr v10, v12

    int-to-long v12, v10

    cmp-long v10, v44, v12

    if-gez v10, :cond_e0

    .line 720
    iget v3, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I

    int-to-long v12, v3

    sub-long v12, v12, v44

    invoke-direct {v1, v12, v13}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 721
    move/from16 v44, v9

    goto :goto_139

    .line 723
    :cond_e0
    cmp-long v10, v37, v4

    if-ltz v10, :cond_e6

    const/4 v10, 0x1

    goto :goto_e7

    :cond_e6
    const/4 v10, 0x0

    .line 724
    :goto_e7
    const-wide/16 v12, 0x1

    if-nez v10, :cond_f9

    if-ne v3, v6, :cond_f9

    .line 725
    move/from16 v44, v9

    sub-long v9, v4, v37

    invoke-static {v12, v13, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    invoke-direct {v1, v9, v10}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 726
    goto :goto_139

    .line 724
    :cond_f9
    move/from16 v44, v9

    .line 728
    const/4 v9, 0x0

    const-wide/16 v47, 0x21

    if-nez v3, :cond_12f

    if-nez v20, :cond_12f

    .line 729
    aget-object v4, v11, v21

    .line 730
    add-int/lit8 v21, v21, 0x1

    const/4 v5, 0x4

    rem-int/lit8 v21, v21, 0x4

    .line 731
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v4, v0}, Lwq/facemask/EncoderMaskOverlay;->access$4(Ljava/nio/ByteBuffer;I)V

    .line 732
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v6

    if-ne v5, v6, :cond_121

    .line 733
    add-int/lit8 v5, v22, 0x1

    const/4 v6, 0x0

    const/4 v10, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v4, v5, v9, v6, v10}, Lwq/facemask/EncoderMaskOverlay;->access$5(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 734
    add-long/2addr v7, v12

    invoke-static {v7, v8}, Lwq/facemask/EncoderMaskOverlay;->access$6(J)V

    move/from16 v22, v5

    .line 736
    :cond_121
    nop

    .line 737
    nop

    .line 738
    add-long v4, v37, v47

    .line 739
    move v6, v3

    move-object/from16 v13, v35

    move/from16 v9, v44

    const/4 v12, 0x4

    const/16 v20, 0x1

    goto/16 :goto_87

    .line 741
    :cond_12f
    if-eqz v20, :cond_140

    if-ne v3, v6, :cond_140

    .line 742
    const-wide/16 v9, 0x28

    invoke-direct {v1, v9, v10}, Lwq/facemask/EncoderMaskOverlay$Worker;->waitBrief(J)V

    .line 743
    nop

    .line 704
    :goto_139
    move-object/from16 v13, v35

    move/from16 v9, v44

    const/4 v12, 0x4

    goto/16 :goto_87

    .line 745
    :cond_140
    nop

    .line 746
    add-long v40, v37, v47

    .line 748
    move-object/from16 v10, v23

    move-wide/from16 v4, v42

    invoke-static {v4, v5, v10}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v4

    .line 749
    if-nez v4, :cond_18f

    .line 750
    if-nez v20, :cond_182

    .line 751
    aget-object v4, v11, v21

    .line 752
    add-int/lit8 v21, v21, 0x1

    const/4 v5, 0x4

    rem-int/lit8 v21, v21, 0x4

    .line 753
    # invokes: Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V
    invoke-static {v4, v0}, Lwq/facemask/EncoderMaskOverlay;->access$4(Ljava/nio/ByteBuffer;I)V

    .line 754
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v6

    if-ne v5, v6, :cond_172

    .line 755
    add-int/lit8 v5, v22, 0x1

    const/4 v6, 0x0

    const/4 v12, 0x0

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v4, v5, v9, v6, v12}, Lwq/facemask/EncoderMaskOverlay;->access$5(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 756
    const-wide/16 v42, 0x1

    add-long v7, v7, v42

    invoke-static {v7, v8}, Lwq/facemask/EncoderMaskOverlay;->access$6(J)V

    move/from16 v22, v5

    goto :goto_173

    .line 754
    :cond_172
    const/4 v12, 0x0

    .line 758
    :goto_173
    nop

    .line 760
    move v6, v3

    move-object/from16 v23, v10

    move-object/from16 v13, v35

    move-wide/from16 v4, v40

    move/from16 v9, v44

    const/4 v12, 0x4

    const/16 v20, 0x1

    goto/16 :goto_87

    .line 750
    :cond_182
    const/4 v12, 0x0

    move v6, v3

    move-object/from16 v23, v10

    move-object/from16 v13, v35

    move-wide/from16 v4, v40

    move/from16 v9, v44

    const/4 v12, 0x4

    goto/16 :goto_87

    .line 762
    :cond_18f
    move-wide/from16 v42, v12

    const/4 v12, 0x0

    .line 764
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v47

    .line 765
    const/high16 v4, -0x1000000

    invoke-static {v14, v4}, Ljava/util/Arrays;->fill([II)V

    .line 766
    move-object/from16 v13, v35

    const/4 v9, -0x1

    invoke-static {v13, v9}, Ljava/util/Arrays;->fill([II)V

    .line 767
    iget v4, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    int-to-float v4, v4

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v5

    int-to-float v5, v5

    div-float v20, v4, v5

    .line 768
    invoke-static {}, Lwq/facemask/MaskPose;->animationTime()F

    move-result v23

    .line 769
    iget v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 770
    const/16 v24, 0x0

    aget v4, v10, v24

    mul-float v33, v4, v20

    aget v4, v10, v39

    mul-float v34, v4, v20

    const/16 v35, 0x2

    aget v4, v10, v35

    mul-float v45, v4, v20

    .line 771
    const/16 v46, 0x3

    aget v49, v10, v46

    const/16 v36, 0x4

    aget v50, v10, v36

    const/16 v51, 0x5

    aget v52, v10, v51
    :try_end_1cf
    .catchall {:try_start_12 .. :try_end_1cf} :catchall_409

    .line 769
    move-object v4, v15

    move/from16 v53, v5

    move-object v5, v14

    move-wide v8, v7

    const/16 v54, -0x1

    move/from16 v7, v53

    move-object/from16 v53, v2

    move/from16 v55, v3

    move-wide v2, v8

    move/from16 v8, v33

    move/from16 v33, v44

    move/from16 v9, v34

    move-wide/from16 v56, v2

    move-object v3, v10

    const/4 v2, 0x0

    move/from16 v10, v45

    move-object/from16 v24, v11

    move/from16 v11, v49

    move-wide/from16 v35, v42

    const/16 v34, 0x4

    move-object/from16 v42, v12

    move/from16 v12, v50

    move-object/from16 v43, v13

    move/from16 v13, v52

    move-object/from16 v44, v14

    move/from16 v14, v23

    :try_start_1fd
    invoke-virtual/range {v4 .. v14}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 772
    iget v6, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    iget v7, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->size:I

    .line 773
    aget v4, v3, v2

    mul-float v8, v4, v20

    aget v4, v3, v39

    mul-float v9, v4, v20

    const/4 v14, 0x2

    aget v4, v3, v14

    mul-float v10, v4, v20

    .line 774
    aget v11, v3, v46

    aget v12, v3, v34

    aget v13, v3, v51

    .line 772
    move-object v4, v15

    move-object/from16 v5, v43

    move/from16 v14, v23

    invoke-virtual/range {v4 .. v14}, Lwq/facemask/MaskEngine;->renderAt([IIIFFFFFFF)V

    .line 776
    aget-object v4, v24, v21

    .line 777
    add-int/lit8 v21, v21, 0x1

    rem-int/lit8 v21, v21, 0x4

    .line 778
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v5

    check-cast v5, Ljava/nio/ByteBuffer;

    .line 779
    nop

    .line 780
    const/4 v5, 0x0

    const/4 v10, 0x0

    :goto_22e
    if-lt v10, v0, :cond_351

    .line 808
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v6

    check-cast v6, Ljava/nio/ByteBuffer;

    .line 812
    div-int/lit16 v6, v0, 0x3e8

    const/16 v7, 0x8

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    if-lt v5, v6, :cond_242

    const/4 v10, 0x1

    goto :goto_243

    :cond_242
    const/4 v10, 0x0

    .line 816
    :goto_243
    aget v5, v3, v2

    mul-float v5, v5, v20

    aput v5, v3, v2

    .line 817
    aget v5, v3, v39

    mul-float v5, v5, v20

    aput v5, v3, v39

    .line 818
    const/4 v6, 0x2

    aget v5, v3, v6

    mul-float v5, v5, v20

    aput v5, v3, v6

    .line 819
    iget v5, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v6

    if-ne v5, v6, :cond_338

    .line 820
    add-int/lit8 v5, v22, 0x1

    const/4 v6, 0x6

    aget v6, v3, v6

    # invokes: Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V
    invoke-static {v4, v5, v6, v10, v3}, Lwq/facemask/EncoderMaskOverlay;->access$5(Ljava/nio/ByteBuffer;IFZ[F)V

    .line 821
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    sub-long v6, v6, v47

    long-to-int v4, v6

    invoke-static {v4}, Lwq/facemask/EncoderMaskOverlay;->access$8(I)V

    .line 822
    add-long v6, v25, v35

    invoke-static {v6, v7}, Lwq/facemask/EncoderMaskOverlay;->access$9(J)V
    :try_end_275
    .catchall {:try_start_1fd .. :try_end_275} :catchall_3d2

    .line 823
    if-eqz v10, :cond_288

    .line 824
    add-long v29, v29, v35

    :try_start_279
    invoke-static/range {v29 .. v30}, Lwq/facemask/EncoderMaskOverlay;->access$10(J)V
    :try_end_27c
    .catchall {:try_start_279 .. :try_end_27c} :catchall_282

    .line 825
    nop

    .line 826
    move-wide/from16 v27, v16

    move-wide/from16 v8, v29

    goto :goto_28c

    .line 852
    :catchall_282
    move-exception v0

    move-object v3, v15

    move-object/from16 v11, v53

    goto/16 :goto_413

    .line 827
    :cond_288
    add-long v27, v27, v35

    move-wide/from16 v8, v29

    .line 829
    :goto_28c
    nop

    .line 834
    :try_start_28d
    # getter for: Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$7()I

    move-result v4

    .line 835
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10
    :try_end_295
    .catchall {:try_start_28d .. :try_end_295} :catchall_3d2

    .line 836
    sub-long v12, v10, v31

    const-wide/16 v18, 0x7d0

    cmp-long v14, v12, v18

    if-lez v14, :cond_2d9

    .line 837
    nop

    .line 838
    :try_start_29e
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

    .line 839
    const-string v13, " empty="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    move-wide/from16 v13, v56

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

    .line 838
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_2d6
    .catchall {:try_start_29e .. :try_end_2d6} :catchall_282

    move-wide/from16 v31, v10

    goto :goto_2db

    .line 836
    :cond_2d9
    move-wide/from16 v13, v56

    .line 845
    :goto_2db
    const-wide/16 v10, 0x18

    cmp-long v2, v27, v10

    if-ltz v2, :cond_319

    :try_start_2e1
    # getter for: Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$11()J

    move-result-wide v10

    cmp-long v2, v10, v16

    if-nez v2, :cond_319

    iget v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v2, v4, :cond_319

    .line 846
    const-string v2, "mask rendered no visible pixels"

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->access$12(Ljava/lang/String;)V

    .line 847
    new-instance v2, Ljava/lang/StringBuilder;
    :try_end_2f8
    .catchall {:try_start_2e1 .. :try_end_2f8} :catchall_3d2

    move-object/from16 v11, v53

    :try_start_2fa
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

    .line 848
    const/4 v2, 0x0

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->access$14(Z)V

    .line 849
    iput-boolean v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z

    goto :goto_31b

    .line 845
    :cond_319
    move-object/from16 v11, v53

    .line 704
    :goto_31b
    move-object/from16 v23, v3

    move/from16 v22, v5

    move-wide/from16 v25, v6

    move-wide/from16 v29, v8

    move-object v2, v11

    move-wide v7, v13

    move-object/from16 v11, v24

    move/from16 v9, v33

    move-wide/from16 v18, v37

    move-wide/from16 v4, v40

    move-object/from16 v13, v43

    move-object/from16 v14, v44

    move/from16 v6, v55

    const/4 v12, 0x4

    const/16 v20, 0x0

    goto/16 :goto_87

    .line 819
    :cond_338
    move-object/from16 v11, v53

    move-wide/from16 v13, v56

    move-object/from16 v23, v3

    move-object v2, v11

    move-wide v7, v13

    move-object/from16 v11, v24

    move/from16 v9, v33

    move-wide/from16 v4, v40

    move-object/from16 v13, v43

    move-object/from16 v14, v44

    move/from16 v6, v55

    const/4 v12, 0x4

    const/16 v20, 0x0

    goto/16 :goto_87

    .line 781
    :cond_351
    move-object/from16 v11, v53

    move-wide/from16 v13, v56

    const/4 v6, 0x2

    aget v2, v44, v10

    .line 782
    aget v7, v43, v10

    .line 783
    shr-int/lit8 v8, v7, 0x10

    const/16 v9, 0xff

    and-int/2addr v8, v9

    shr-int/lit8 v12, v2, 0x10

    and-int/2addr v12, v9

    sub-int/2addr v8, v12

    .line 784
    shr-int/lit8 v6, v7, 0x8

    and-int/2addr v6, v9

    move-object/from16 v45, v3

    shr-int/lit8 v3, v2, 0x8

    and-int/2addr v3, v9

    sub-int/2addr v6, v3

    .line 785
    and-int/2addr v7, v9

    and-int/2addr v2, v9

    sub-int/2addr v7, v2

    .line 786
    if-gez v8, :cond_372

    neg-int v8, v8

    .line 787
    :cond_372
    if-gez v6, :cond_375

    neg-int v6, v6

    .line 788
    :cond_375
    if-gez v7, :cond_378

    neg-int v7, v7

    .line 789
    :cond_378
    if-le v8, v6, :cond_37b

    goto :goto_37c

    :cond_37b
    move v8, v6

    .line 790
    :goto_37c
    if-le v7, v8, :cond_37f

    goto :goto_380

    :cond_37f
    move v7, v8

    .line 791
    :goto_380
    rsub-int v6, v7, 0xff

    .line 792
    const/4 v7, 0x2

    if-gt v6, v7, :cond_396

    .line 793
    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 794
    goto :goto_3c7

    .line 796
    :cond_396
    const/4 v8, 0x0

    add-int/lit8 v5, v5, 0x1

    .line 797
    const/16 v7, 0xfa

    if-lt v6, v7, :cond_39f

    .line 798
    const/16 v6, 0xff

    .line 800
    :cond_39f
    mul-int/lit16 v12, v12, 0xff

    div-int/2addr v12, v6

    .line 801
    mul-int/lit16 v3, v3, 0xff

    div-int/2addr v3, v6

    .line 802
    mul-int/lit16 v2, v2, 0xff

    div-int/2addr v2, v6

    .line 803
    if-le v12, v9, :cond_3ac

    const/16 v12, 0xff

    .line 804
    :cond_3ac
    if-le v3, v9, :cond_3b0

    const/16 v3, 0xff

    .line 805
    :cond_3b0
    if-le v2, v9, :cond_3b3

    goto :goto_3b4

    :cond_3b3
    move v9, v2

    .line 806
    :goto_3b4
    int-to-byte v2, v12

    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    int-to-byte v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    int-to-byte v3, v9

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    int-to-byte v3, v6

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;
    :try_end_3c7
    .catchall {:try_start_2fa .. :try_end_3c7} :catchall_407

    .line 780
    :goto_3c7
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v53, v11

    move-wide/from16 v56, v13

    move-object/from16 v3, v45

    const/4 v2, 0x0

    goto/16 :goto_22e

    .line 852
    :catchall_3d2
    move-exception v0

    move-object/from16 v11, v53

    goto :goto_40b

    .line 858
    :cond_3d6
    :goto_3d6
    nop

    .line 860
    :try_start_3d7
    invoke-virtual {v15}, Lwq/facemask/MaskEngine;->close()V
    :try_end_3da
    .catchall {:try_start_3d7 .. :try_end_3da} :catchall_3dc

    goto/16 :goto_446

    .line 861
    :catchall_3dc
    move-exception v0

    goto/16 :goto_446

    .line 688
    :cond_3df
    move-object/from16 v24, v11

    move-object/from16 v43, v13

    move-object/from16 v44, v14

    const/4 v8, 0x0

    const/16 v34, 0x4

    const/16 v42, 0x0

    move-object v11, v2

    mul-int/lit8 v2, v0, 0x4

    :try_start_3ed
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    aput-object v2, v24, v4
    :try_end_3fb
    .catchall {:try_start_3ed .. :try_end_3fb} :catchall_407

    .line 687
    add-int/lit8 v4, v4, 0x1

    move-object v2, v11

    move-object/from16 v11, v24

    move-object/from16 v13, v43

    move-object/from16 v14, v44

    const/4 v12, 0x4

    goto/16 :goto_5b

    .line 852
    :catchall_407
    move-exception v0

    goto :goto_40b

    :catchall_409
    move-exception v0

    move-object v11, v2

    :goto_40b
    move-object v3, v15

    goto :goto_413

    :catchall_40d
    move-exception v0

    move-object v11, v2

    const/16 v42, 0x0

    move-object/from16 v3, v42

    .line 853
    :goto_413
    :try_start_413
    iget v2, v1, Lwq/facemask/EncoderMaskOverlay$Worker;->gen:I

    # getter for: Lwq/facemask/EncoderMaskOverlay;->generation:I
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->access$0()I

    move-result v4

    if-ne v2, v4, :cond_441

    .line 854
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "worker "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->access$12(Ljava/lang/String;)V

    .line 855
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
    :try_end_441
    .catchall {:try_start_413 .. :try_end_441} :catchall_448

    .line 858
    :cond_441
    if-eqz v3, :cond_447

    .line 860
    :try_start_443
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_446
    .catchall {:try_start_443 .. :try_end_446} :catchall_3dc

    .line 861
    :goto_446
    nop

    .line 865
    :cond_447
    return-void

    .line 857
    :catchall_448
    move-exception v0

    move-object v2, v0

    .line 858
    if-eqz v3, :cond_452

    .line 860
    :try_start_44c
    invoke-virtual {v3}, Lwq/facemask/MaskEngine;->close()V
    :try_end_44f
    .catchall {:try_start_44c .. :try_end_44f} :catchall_450

    .line 861
    :goto_44f
    goto :goto_452

    :catchall_450
    move-exception v0

    goto :goto_44f

    .line 864
    :cond_452
    :goto_452
    throw v2
.end method
