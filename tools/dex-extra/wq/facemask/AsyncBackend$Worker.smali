.class final Lwq/facemask/AsyncBackend$Worker;
.super Ljava/lang/Object;
.source "AsyncBackend.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/AsyncBackend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Worker"
.end annotation


# instance fields
.field final synthetic this$0:Lwq/facemask/AsyncBackend;


# direct methods
.method private constructor <init>(Lwq/facemask/AsyncBackend;)V
    .registers 2

    .line 43
    iput-object p1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/AsyncBackend;Lwq/facemask/AsyncBackend$Worker;)V
    .registers 3

    .line 43
    invoke-direct {p0, p1}, Lwq/facemask/AsyncBackend$Worker;-><init>(Lwq/facemask/AsyncBackend;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 52
    nop

    :goto_1
    iget-object v0, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->lock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/AsyncBackend;->access$0(Lwq/facemask/AsyncBackend;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 53
    nop

    :goto_9
    :try_start_9
    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->hasPending:Z
    invoke-static {v1}, Lwq/facemask/AsyncBackend;->access$1(Lwq/facemask/AsyncBackend;)Z

    move-result v1

    if-nez v1, :cond_27

    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->closed:Z
    invoke-static {v1}, Lwq/facemask/AsyncBackend;->access$2(Lwq/facemask/AsyncBackend;)Z

    move-result v1
    :try_end_17
    .catchall {:try_start_9 .. :try_end_17} :catchall_ae

    if-eqz v1, :cond_1a

    goto :goto_27

    .line 55
    :cond_1a
    :try_start_1a
    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->lock:Ljava/lang/Object;
    invoke-static {v1}, Lwq/facemask/AsyncBackend;->access$0(Lwq/facemask/AsyncBackend;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_23
    .catch Ljava/lang/InterruptedException; {:try_start_1a .. :try_end_23} :catch_24
    .catchall {:try_start_1a .. :try_end_23} :catchall_ae

    .line 56
    goto :goto_9

    :catch_24
    move-exception v1

    .line 57
    :try_start_25
    monitor-exit v0

    return-void

    .line 60
    :cond_27
    :goto_27
    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->closed:Z
    invoke-static {v1}, Lwq/facemask/AsyncBackend;->access$2(Lwq/facemask/AsyncBackend;)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 61
    monitor-exit v0

    return-void

    .line 63
    :cond_31
    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->pendingBuffer:Ljava/nio/ByteBuffer;
    invoke-static {v1}, Lwq/facemask/AsyncBackend;->access$3(Lwq/facemask/AsyncBackend;)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 64
    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->pendingW:I
    invoke-static {v1}, Lwq/facemask/AsyncBackend;->access$4(Lwq/facemask/AsyncBackend;)I

    move-result v4

    .line 65
    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->pendingH:I
    invoke-static {v1}, Lwq/facemask/AsyncBackend;->access$5(Lwq/facemask/AsyncBackend;)I

    move-result v5

    .line 66
    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->pendingRotation:I
    invoke-static {v1}, Lwq/facemask/AsyncBackend;->access$6(Lwq/facemask/AsyncBackend;)I

    move-result v6

    .line 67
    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->pendingTimestamp:F
    invoke-static {v1}, Lwq/facemask/AsyncBackend;->access$7(Lwq/facemask/AsyncBackend;)F

    move-result v7

    .line 68
    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    const/4 v8, 0x0

    invoke-static {v1, v8}, Lwq/facemask/AsyncBackend;->access$8(Lwq/facemask/AsyncBackend;Z)V

    .line 69
    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lwq/facemask/AsyncBackend;->access$9(Lwq/facemask/AsyncBackend;Z)V

    .line 52
    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_25 .. :try_end_5c} :catchall_ae

    .line 72
    nop

    .line 73
    nop

    .line 75
    const/4 v0, 0x0

    :try_start_5f
    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->innerLock:Ljava/lang/Object;
    invoke-static {v1}, Lwq/facemask/AsyncBackend;->access$10(Lwq/facemask/AsyncBackend;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1
    :try_end_66
    .catchall {:try_start_5f .. :try_end_66} :catchall_7b

    .line 76
    :try_start_66
    iget-object v2, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->inner:Lwq/facemask/FaceBackend;
    invoke-static {v2}, Lwq/facemask/AsyncBackend;->access$11(Lwq/facemask/AsyncBackend;)Lwq/facemask/FaceBackend;

    move-result-object v2

    invoke-interface/range {v2 .. v7}, Lwq/facemask/FaceBackend;->detectBuffer(Ljava/nio/ByteBuffer;IIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object v2
    :try_end_70
    .catchall {:try_start_66 .. :try_end_70} :catchall_73

    .line 75
    :try_start_70
    monitor-exit v1

    move-object v1, v0

    goto :goto_81

    :catchall_73
    move-exception v3

    move-object v2, v0

    :goto_75
    monitor-exit v1
    :try_end_76
    .catchall {:try_start_70 .. :try_end_76} :catchall_79

    :try_start_76
    throw v3
    :try_end_77
    .catchall {:try_start_76 .. :try_end_77} :catchall_77

    .line 78
    :catchall_77
    move-exception v1

    goto :goto_7d

    .line 75
    :catchall_79
    move-exception v3

    goto :goto_75

    .line 78
    :catchall_7b
    move-exception v1

    move-object v2, v0

    .line 79
    :goto_7d
    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    .line 82
    :goto_81
    iget-object v3, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->lock:Ljava/lang/Object;
    invoke-static {v3}, Lwq/facemask/AsyncBackend;->access$0(Lwq/facemask/AsyncBackend;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 83
    if-nez v1, :cond_95

    .line 84
    :try_start_8a
    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    invoke-static {v1, v2}, Lwq/facemask/AsyncBackend;->access$12(Lwq/facemask/AsyncBackend;Lwq/facemask/FaceBackend$Result;)V

    .line 85
    iget-object v1, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    invoke-static {v1, v0}, Lwq/facemask/AsyncBackend;->access$13(Lwq/facemask/AsyncBackend;Ljava/lang/String;)V

    .line 86
    goto :goto_9a

    .line 87
    :cond_95
    iget-object v0, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    invoke-static {v0, v1}, Lwq/facemask/AsyncBackend;->access$13(Lwq/facemask/AsyncBackend;Ljava/lang/String;)V

    .line 89
    :goto_9a
    iget-object v0, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    invoke-static {v0, v8}, Lwq/facemask/AsyncBackend;->access$9(Lwq/facemask/AsyncBackend;Z)V

    .line 90
    iget-object v0, p0, Lwq/facemask/AsyncBackend$Worker;->this$0:Lwq/facemask/AsyncBackend;

    # getter for: Lwq/facemask/AsyncBackend;->lock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/AsyncBackend;->access$0(Lwq/facemask/AsyncBackend;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 82
    monitor-exit v3

    goto/16 :goto_1

    :catchall_ab
    move-exception v0

    monitor-exit v3
    :try_end_ad
    .catchall {:try_start_8a .. :try_end_ad} :catchall_ab

    throw v0

    .line 52
    :catchall_ae
    move-exception v1

    :try_start_af
    monitor-exit v0
    :try_end_b0
    .catchall {:try_start_af .. :try_end_b0} :catchall_ae

    throw v1
.end method
