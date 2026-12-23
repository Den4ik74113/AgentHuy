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

    .line 967
    iput-object p1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$GestureWorker;)V
    .registers 3

    .line 967
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$GestureWorker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method

.method private releaseGestures()V
    .registers 3

    .line 973
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    .line 975
    :try_start_5
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->close()V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_b

    goto :goto_c

    .line 976
    :catchall_b
    move-exception v0

    :goto_c
    nop

    .line 978
    iput-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    .line 980
    :cond_f
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_25

    .line 982
    :try_start_13
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_23

    .line 983
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_20
    .catchall {:try_start_13 .. :try_end_20} :catchall_21

    goto :goto_22

    .line 985
    :catchall_21
    move-exception v0

    :goto_22
    nop

    .line 987
    :cond_23
    iput-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    .line 989
    :cond_25
    return-void
.end method

.method private returnFrame([I)V
    .registers 4

    .line 993
    iget-object v0, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 994
    :try_start_7
    iget-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureScratch:[I
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$32(Lwq/facemask/LivePreview;)[I

    move-result-object v1

    if-nez v1, :cond_1c

    .line 995
    iget-object v1, p0, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v1, p1}, Lwq/facemask/LivePreview;->access$33(Lwq/facemask/LivePreview;[I)V

    .line 993
    :cond_1c
    monitor-exit v0

    .line 998
    return-void

    .line 993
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

    .line 1002
    move-object/from16 v1, p0

    const/4 v0, -0x4

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 1003
    nop

    .line 1004
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1005
    :try_start_e
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    iget-object v3, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v3

    iget-object v4, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v4}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v4

    mul-int v3, v3, v4

    new-array v3, v3, [I

    invoke-static {v0, v3}, Lwq/facemask/LivePreview;->access$33(Lwq/facemask/LivePreview;[I)V

    .line 1004
    monitor-exit v2
    :try_end_24
    .catchall {:try_start_e .. :try_end_24} :catchall_204

    const-wide/16 v2, 0x0

    move-wide v4, v2

    .line 1008
    :cond_27
    :goto_27
    const/4 v6, 0x0

    :try_start_28
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_31

    .line 1096
    goto :goto_69

    .line 1011
    :cond_31
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_38
    .catchall {:try_start_28 .. :try_end_38} :catchall_1c3

    .line 1012
    :try_start_38
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_5f

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gesturePending:[I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$35(Lwq/facemask/LivePreview;)[I

    move-result-object v0
    :try_end_46
    .catchall {:try_start_38 .. :try_end_46} :catchall_1c0

    if-nez v0, :cond_5f

    .line 1014
    :try_start_48
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    const-wide/16 v8, 0x64

    invoke-virtual {v0, v8, v9}, Ljava/lang/Object;->wait(J)V
    :try_end_53
    .catch Ljava/lang/InterruptedException; {:try_start_48 .. :try_end_53} :catch_54
    .catchall {:try_start_48 .. :try_end_53} :catchall_1c0

    .line 1015
    goto :goto_5f

    :catch_54
    move-exception v0

    .line 1016
    :try_start_55
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_5f

    .line 1017
    monitor-exit v7

    goto :goto_69

    .line 1011
    :cond_5f
    :goto_5f
    monitor-exit v7
    :try_end_60
    .catchall {:try_start_55 .. :try_end_60} :catchall_1c0

    .line 1022
    :try_start_60
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0
    :try_end_66
    .catchall {:try_start_60 .. :try_end_66} :catchall_1c3

    if-nez v0, :cond_86

    .line 1023
    nop

    .line 1099
    :goto_69
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1100
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1101
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7

    .line 1102
    :try_start_76
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$33(Lwq/facemask/LivePreview;[I)V

    .line 1103
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$34(Lwq/facemask/LivePreview;[I)V

    .line 1101
    monitor-exit v7

    goto/16 :goto_1e3

    :catchall_83
    move-exception v0

    monitor-exit v7
    :try_end_85
    .catchall {:try_start_76 .. :try_end_85} :catchall_83

    throw v0

    .line 1025
    :cond_86
    :try_start_86
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 1026
    invoke-static {}, Lwq/facemask/TrackSignals;->gesturesEnabled()Z

    move-result v0

    const-wide/16 v9, 0x7d0

    if-nez v0, :cond_9f

    .line 1027
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1028
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1029
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1030
    nop

    .line 1031
    move-wide v4, v2

    goto/16 :goto_122

    :cond_9f
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    if-eqz v0, :cond_bc

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->isFailed()Z

    move-result v0

    if-eqz v0, :cond_bc

    .line 1032
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1033
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1034
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1035
    add-long v4, v7, v9

    .line 1036
    const-string v0, "preview: gesture failed, retry in 2s"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1037
    :cond_bb
    goto :goto_122

    :cond_bc
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    if-nez v0, :cond_bb

    cmp-long v0, v7, v4

    if-ltz v0, :cond_bb

    .line 1038
    invoke-static {}, Lwq/facemask/TrackSignals;->gestureModelPath()Ljava/lang/String;

    move-result-object v0

    .line 1039
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v11

    const-wide/16 v12, 0x1388

    if-nez v11, :cond_d8

    .line 1040
    const-string v0, "\u043c\u043e\u0434\u0435\u043b\u044c \u0436\u0435\u0441\u0442\u043e\u0432 \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430"

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V
    :try_end_d5
    .catchall {:try_start_86 .. :try_end_d5} :catchall_1c3

    .line 1041
    add-long v4, v7, v12

    .line 1042
    goto :goto_122

    .line 1044
    :cond_d8
    :try_start_d8
    new-instance v11, Lwq/facemask/GestureTracker;

    iget-object v14, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;
    invoke-static {v14}, Lwq/facemask/LivePreview;->access$36(Lwq/facemask/LivePreview;)Landroid/view/ViewGroup;

    move-result-object v14

    invoke-virtual {v14}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v11, v14, v0}, Lwq/facemask/GestureTracker;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    .line 1045
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v11}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v11

    .line 1046
    sget-object v14, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 1045
    invoke-static {v0, v11, v14}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    .line 1047
    const-string v0, "preview: gesture recognizer ready"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_102
    .catchall {:try_start_d8 .. :try_end_102} :catchall_103

    .line 1048
    goto :goto_122

    :catchall_103
    move-exception v0

    .line 1049
    :try_start_104
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1050
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 1051
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "preview: gesture "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 1052
    add-long v4, v7, v12

    .line 1058
    :goto_122
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_129
    .catchall {:try_start_104 .. :try_end_129} :catchall_1c3

    .line 1059
    :try_start_129
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gesturePending:[I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$35(Lwq/facemask/LivePreview;)[I

    move-result-object v12

    .line 1060
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gesturePendingStampMs:J
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$37(Lwq/facemask/LivePreview;)J

    move-result-wide v13

    .line 1061
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$34(Lwq/facemask/LivePreview;[I)V

    .line 1058
    monitor-exit v7
    :try_end_13b
    .catchall {:try_start_129 .. :try_end_13b} :catchall_1bd

    .line 1063
    if-nez v12, :cond_13f

    .line 1064
    goto/16 :goto_27

    .line 1066
    :cond_13f
    :try_start_13f
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    if-eqz v0, :cond_1b8

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;
    :try_end_145
    .catchall {:try_start_13f .. :try_end_145} :catchall_1c3

    if-nez v0, :cond_148

    goto :goto_1b8

    .line 1071
    :cond_148
    :try_start_148
    iget-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v0

    iget-object v7, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v17

    iget-object v7, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->size:I
    invoke-static {v7}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)I

    move-result v18

    move-wide v7, v13

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move v14, v0

    invoke-virtual/range {v11 .. v18}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_165
    .catchall {:try_start_148 .. :try_end_165} :catchall_1ab

    .line 1072
    nop

    .line 1080
    :try_start_166
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V
    :try_end_169
    .catchall {:try_start_166 .. :try_end_169} :catchall_1c3

    .line 1082
    :try_start_169
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    iget-object v11, v1, Lwq/facemask/LivePreview$GestureWorker;->gestureBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v11, v7, v8}, Lwq/facemask/GestureTracker;->detect(Landroid/graphics/Bitmap;J)Ljava/lang/String;
    :try_end_170
    .catchall {:try_start_169 .. :try_end_170} :catchall_171

    .line 1083
    goto :goto_18e

    :catchall_171
    move-exception v0

    .line 1084
    :try_start_172
    const-string v7, "facemask-preview"

    const-string v8, "gesture"

    invoke-static {v7, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1085
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "gesture "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/TrackSignals;->setGestureError(Ljava/lang/String;)V

    .line 1086
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1088
    :goto_18e
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->gestures:Lwq/facemask/GestureTracker;

    invoke-virtual {v0}, Lwq/facemask/GestureTracker;->isFailed()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1089
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1090
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 1091
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1092
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    add-long/2addr v4, v9

    .line 1093
    const-string v0, "preview: gesture failed, retry in 2s"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    goto/16 :goto_27

    .line 1072
    :catchall_1ab
    move-exception v0

    .line 1073
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V

    .line 1074
    const-string v7, "facemask-preview"

    const-string v8, "gesture bitmap"

    invoke-static {v7, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1075
    goto/16 :goto_27

    .line 1067
    :cond_1b8
    :goto_1b8
    invoke-direct {v1, v12}, Lwq/facemask/LivePreview$GestureWorker;->returnFrame([I)V
    :try_end_1bb
    .catchall {:try_start_172 .. :try_end_1bb} :catchall_1c3

    .line 1068
    goto/16 :goto_27

    .line 1058
    :catchall_1bd
    move-exception v0

    :try_start_1be
    monitor-exit v7
    :try_end_1bf
    .catchall {:try_start_1be .. :try_end_1bf} :catchall_1bd

    :try_start_1bf
    throw v0
    :try_end_1c0
    .catchall {:try_start_1bf .. :try_end_1c0} :catchall_1c3

    .line 1011
    :catchall_1c0
    move-exception v0

    :try_start_1c1
    monitor-exit v7
    :try_end_1c2
    .catchall {:try_start_1c1 .. :try_end_1c2} :catchall_1c0

    :try_start_1c2
    throw v0
    :try_end_1c3
    .catchall {:try_start_1c2 .. :try_end_1c3} :catchall_1c3

    .line 1096
    :catchall_1c3
    move-exception v0

    .line 1097
    :try_start_1c4
    const-string v2, "facemask-preview"

    const-string v3, "gesture init"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1cb
    .catchall {:try_start_1c4 .. :try_end_1cb} :catchall_1e7

    .line 1099
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1100
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1101
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 1102
    :try_start_1d8
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$33(Lwq/facemask/LivePreview;[I)V

    .line 1103
    iget-object v0, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v6}, Lwq/facemask/LivePreview;->access$34(Lwq/facemask/LivePreview;[I)V

    .line 1101
    monitor-exit v2

    .line 1106
    :goto_1e3
    return-void

    .line 1101
    :catchall_1e4
    move-exception v0

    monitor-exit v2
    :try_end_1e6
    .catchall {:try_start_1d8 .. :try_end_1e6} :catchall_1e4

    throw v0

    .line 1098
    :catchall_1e7
    move-exception v0

    .line 1099
    invoke-direct {v1}, Lwq/facemask/LivePreview$GestureWorker;->releaseGestures()V

    .line 1100
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 1101
    iget-object v2, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 1102
    :try_start_1f5
    iget-object v2, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v2, v6}, Lwq/facemask/LivePreview;->access$33(Lwq/facemask/LivePreview;[I)V

    .line 1103
    iget-object v2, v1, Lwq/facemask/LivePreview$GestureWorker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v2, v6}, Lwq/facemask/LivePreview;->access$34(Lwq/facemask/LivePreview;[I)V

    .line 1101
    monitor-exit v3
    :try_end_200
    .catchall {:try_start_1f5 .. :try_end_200} :catchall_201

    .line 1105
    throw v0

    .line 1101
    :catchall_201
    move-exception v0

    :try_start_202
    monitor-exit v3
    :try_end_203
    .catchall {:try_start_202 .. :try_end_203} :catchall_201

    throw v0

    .line 1004
    :catchall_204
    move-exception v0

    :try_start_205
    monitor-exit v2
    :try_end_206
    .catchall {:try_start_205 .. :try_end_206} :catchall_204

    throw v0
.end method
