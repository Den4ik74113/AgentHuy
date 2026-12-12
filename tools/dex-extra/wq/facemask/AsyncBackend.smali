.class final Lwq/facemask/AsyncBackend;
.super Ljava/lang/Object;
.source "AsyncBackend.java"

# interfaces
.implements Lwq/facemask/FaceBackend;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwq/facemask/AsyncBackend$Worker;
    }
.end annotation


# instance fields
.field private busy:Z

.field private closed:Z

.field private error:Ljava/lang/String;

.field private first:Z

.field private hasPending:Z

.field private final inner:Lwq/facemask/FaceBackend;

.field private final innerLock:Ljava/lang/Object;

.field private last:Lwq/facemask/FaceBackend$Result;

.field private final lock:Ljava/lang/Object;

.field private pendingBuffer:Ljava/nio/ByteBuffer;

.field private pendingH:I

.field private pendingRotation:I

.field private pendingTimestamp:F

.field private pendingW:I

.field private final worker:Ljava/lang/Thread;


# direct methods
.method constructor <init>(Lwq/facemask/FaceBackend;)V
    .registers 5

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/AsyncBackend;->lock:Ljava/lang/Object;

    .line 20
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/AsyncBackend;->innerLock:Ljava/lang/Object;

    .line 30
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/AsyncBackend;->first:Z

    .line 36
    iput-object p1, p0, Lwq/facemask/AsyncBackend;->inner:Lwq/facemask/FaceBackend;

    .line 37
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lwq/facemask/AsyncBackend$Worker;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lwq/facemask/AsyncBackend$Worker;-><init>(Lwq/facemask/AsyncBackend;Lwq/facemask/AsyncBackend$Worker;)V

    invoke-direct {p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lwq/facemask/AsyncBackend;->worker:Ljava/lang/Thread;

    .line 38
    const-string v1, "facemask-mp-async"

    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 39
    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 40
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 41
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/AsyncBackend;)Ljava/lang/Object;
    .registers 1

    .line 19
    iget-object p0, p0, Lwq/facemask/AsyncBackend;->lock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1(Lwq/facemask/AsyncBackend;)Z
    .registers 1

    .line 28
    iget-boolean p0, p0, Lwq/facemask/AsyncBackend;->hasPending:Z

    return p0
.end method

.method static synthetic access$10(Lwq/facemask/AsyncBackend;)Ljava/lang/Object;
    .registers 1

    .line 20
    iget-object p0, p0, Lwq/facemask/AsyncBackend;->innerLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$11(Lwq/facemask/AsyncBackend;)Lwq/facemask/FaceBackend;
    .registers 1

    .line 18
    iget-object p0, p0, Lwq/facemask/AsyncBackend;->inner:Lwq/facemask/FaceBackend;

    return-object p0
.end method

.method static synthetic access$12(Lwq/facemask/AsyncBackend;Lwq/facemask/FaceBackend$Result;)V
    .registers 2

    .line 32
    iput-object p1, p0, Lwq/facemask/AsyncBackend;->last:Lwq/facemask/FaceBackend$Result;

    return-void
.end method

.method static synthetic access$13(Lwq/facemask/AsyncBackend;Ljava/lang/String;)V
    .registers 2

    .line 33
    iput-object p1, p0, Lwq/facemask/AsyncBackend;->error:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$2(Lwq/facemask/AsyncBackend;)Z
    .registers 1

    .line 31
    iget-boolean p0, p0, Lwq/facemask/AsyncBackend;->closed:Z

    return p0
.end method

.method static synthetic access$3(Lwq/facemask/AsyncBackend;)Ljava/nio/ByteBuffer;
    .registers 1

    .line 23
    iget-object p0, p0, Lwq/facemask/AsyncBackend;->pendingBuffer:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static synthetic access$4(Lwq/facemask/AsyncBackend;)I
    .registers 1

    .line 24
    iget p0, p0, Lwq/facemask/AsyncBackend;->pendingW:I

    return p0
.end method

.method static synthetic access$5(Lwq/facemask/AsyncBackend;)I
    .registers 1

    .line 25
    iget p0, p0, Lwq/facemask/AsyncBackend;->pendingH:I

    return p0
.end method

.method static synthetic access$6(Lwq/facemask/AsyncBackend;)I
    .registers 1

    .line 26
    iget p0, p0, Lwq/facemask/AsyncBackend;->pendingRotation:I

    return p0
.end method

.method static synthetic access$7(Lwq/facemask/AsyncBackend;)F
    .registers 1

    .line 27
    iget p0, p0, Lwq/facemask/AsyncBackend;->pendingTimestamp:F

    return p0
.end method

.method static synthetic access$8(Lwq/facemask/AsyncBackend;Z)V
    .registers 2

    .line 28
    iput-boolean p1, p0, Lwq/facemask/AsyncBackend;->hasPending:Z

    return-void
.end method

.method static synthetic access$9(Lwq/facemask/AsyncBackend;Z)V
    .registers 2

    .line 29
    iput-boolean p1, p0, Lwq/facemask/AsyncBackend;->busy:Z

    return-void
.end method


# virtual methods
.method public close()V
    .registers 6

    .line 156
    iget-object v0, p0, Lwq/facemask/AsyncBackend;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 157
    const/4 v1, 0x1

    :try_start_4
    iput-boolean v1, p0, Lwq/facemask/AsyncBackend;->closed:Z

    .line 158
    const/4 v2, 0x0

    iput-boolean v2, p0, Lwq/facemask/AsyncBackend;->hasPending:Z

    .line 159
    iget-object v3, p0, Lwq/facemask/AsyncBackend;->lock:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notifyAll()V

    .line 156
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_46

    .line 161
    nop

    .line 162
    nop

    :cond_11
    iget-object v0, p0, Lwq/facemask/AsyncBackend;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_2b

    .line 164
    :cond_1a
    :try_start_1a
    iget-object v0, p0, Lwq/facemask/AsyncBackend;->worker:Ljava/lang/Thread;

    const-wide/16 v3, 0xfa

    invoke-virtual {v0, v3, v4}, Ljava/lang/Thread;->join(J)V
    :try_end_21
    .catch Ljava/lang/InterruptedException; {:try_start_1a .. :try_end_21} :catch_2d

    .line 165
    nop

    .line 169
    iget-object v0, p0, Lwq/facemask/AsyncBackend;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_11

    .line 170
    nop

    .line 173
    :goto_2b
    const/4 v1, 0x0

    goto :goto_30

    .line 165
    :catch_2d
    move-exception v0

    .line 166
    nop

    .line 167
    nop

    .line 173
    :goto_30
    iget-object v2, p0, Lwq/facemask/AsyncBackend;->innerLock:Ljava/lang/Object;

    monitor-enter v2

    .line 174
    :try_start_33
    iget-object v0, p0, Lwq/facemask/AsyncBackend;->inner:Lwq/facemask/FaceBackend;

    invoke-interface {v0}, Lwq/facemask/FaceBackend;->close()V

    .line 173
    monitor-exit v2
    :try_end_39
    .catchall {:try_start_33 .. :try_end_39} :catchall_43

    .line 176
    if-eqz v1, :cond_42

    .line 177
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 179
    :cond_42
    return-void

    .line 173
    :catchall_43
    move-exception v0

    :try_start_44
    monitor-exit v2
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_43

    throw v0

    .line 156
    :catchall_46
    move-exception v1

    :try_start_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_46

    throw v1
.end method

.method public detect([IIIIF)Lwq/facemask/FaceBackend$Result;
    .registers 13

    .line 139
    iget-object v0, p0, Lwq/facemask/AsyncBackend;->innerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 140
    :try_start_3
    iget-object v1, p0, Lwq/facemask/AsyncBackend;->inner:Lwq/facemask/FaceBackend;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-interface/range {v1 .. v6}, Lwq/facemask/FaceBackend;->detect([IIIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object p1

    monitor-exit v0

    return-object p1

    .line 139
    :catchall_10
    move-exception p1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw p1
.end method

.method public detectBuffer(Ljava/nio/ByteBuffer;IIIF)Lwq/facemask/FaceBackend$Result;
    .registers 13

    .line 98
    iget-boolean v0, p0, Lwq/facemask/AsyncBackend;->first:Z

    if-eqz v0, :cond_23

    .line 99
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/AsyncBackend;->first:Z

    .line 101
    iget-object v0, p0, Lwq/facemask/AsyncBackend;->innerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 102
    :try_start_a
    iget-object v1, p0, Lwq/facemask/AsyncBackend;->inner:Lwq/facemask/FaceBackend;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-interface/range {v1 .. v6}, Lwq/facemask/FaceBackend;->detectBuffer(Ljava/nio/ByteBuffer;IIIF)Lwq/facemask/FaceBackend$Result;

    move-result-object p1

    .line 101
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_a .. :try_end_16} :catchall_20

    .line 104
    iget-object p2, p0, Lwq/facemask/AsyncBackend;->lock:Ljava/lang/Object;

    monitor-enter p2

    .line 105
    :try_start_19
    iput-object p1, p0, Lwq/facemask/AsyncBackend;->last:Lwq/facemask/FaceBackend$Result;

    .line 104
    monitor-exit p2

    .line 107
    return-object p1

    .line 104
    :catchall_1d
    move-exception p1

    monitor-exit p2
    :try_end_1f
    .catchall {:try_start_19 .. :try_end_1f} :catchall_1d

    throw p1

    .line 101
    :catchall_20
    move-exception p1

    :try_start_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_20

    throw p1

    .line 110
    :cond_23
    iget-object v0, p0, Lwq/facemask/AsyncBackend;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 111
    :try_start_26
    iget-boolean v1, p0, Lwq/facemask/AsyncBackend;->closed:Z

    if-eqz v1, :cond_2e

    .line 112
    iget-object p1, p0, Lwq/facemask/AsyncBackend;->last:Lwq/facemask/FaceBackend$Result;

    monitor-exit v0

    return-object p1

    .line 114
    :cond_2e
    iget-object v1, p0, Lwq/facemask/AsyncBackend;->error:Ljava/lang/String;

    if-nez v1, :cond_74

    .line 117
    iget-boolean v1, p0, Lwq/facemask/AsyncBackend;->busy:Z

    if-nez v1, :cond_70

    iget-boolean v1, p0, Lwq/facemask/AsyncBackend;->hasPending:Z

    if-nez v1, :cond_70

    .line 118
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    .line 119
    iget-object v2, p0, Lwq/facemask/AsyncBackend;->pendingBuffer:Ljava/nio/ByteBuffer;

    if-eqz v2, :cond_48

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    if-ge v2, v1, :cond_4e

    .line 120
    :cond_48
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lwq/facemask/AsyncBackend;->pendingBuffer:Ljava/nio/ByteBuffer;

    .line 122
    :cond_4e
    iget-object v1, p0, Lwq/facemask/AsyncBackend;->pendingBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 123
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 124
    iget-object v1, p0, Lwq/facemask/AsyncBackend;->pendingBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 125
    iget-object p1, p0, Lwq/facemask/AsyncBackend;->pendingBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 126
    iput p2, p0, Lwq/facemask/AsyncBackend;->pendingW:I

    .line 127
    iput p3, p0, Lwq/facemask/AsyncBackend;->pendingH:I

    .line 128
    iput p4, p0, Lwq/facemask/AsyncBackend;->pendingRotation:I

    .line 129
    iput p5, p0, Lwq/facemask/AsyncBackend;->pendingTimestamp:F

    .line 130
    const/4 p1, 0x1

    iput-boolean p1, p0, Lwq/facemask/AsyncBackend;->hasPending:Z

    .line 131
    iget-object p1, p0, Lwq/facemask/AsyncBackend;->lock:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 133
    :cond_70
    iget-object p1, p0, Lwq/facemask/AsyncBackend;->last:Lwq/facemask/FaceBackend$Result;

    monitor-exit v0

    return-object p1

    .line 115
    :cond_74
    new-instance p1, Ljava/lang/IllegalStateException;

    iget-object p2, p0, Lwq/facemask/AsyncBackend;->error:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 110
    :catchall_7c
    move-exception p1

    monitor-exit v0
    :try_end_7e
    .catchall {:try_start_26 .. :try_end_7e} :catchall_7c

    throw p1
.end method

.method public name()Ljava/lang/String;
    .registers 3

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lwq/facemask/AsyncBackend;->inner:Lwq/facemask/FaceBackend;

    invoke-interface {v1}, Lwq/facemask/FaceBackend;->name()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " async"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public supportsDirectBuffer()Z
    .registers 2

    .line 146
    iget-object v0, p0, Lwq/facemask/AsyncBackend;->inner:Lwq/facemask/FaceBackend;

    invoke-interface {v0}, Lwq/facemask/FaceBackend;->supportsDirectBuffer()Z

    move-result v0

    return v0
.end method
