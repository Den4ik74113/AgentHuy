.class Lwq/facemask/PauseGestureProbe$Session$1;
.super Ljava/lang/Object;
.source "PauseGestureProbe.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lwq/facemask/PauseGestureProbe$Session;->stop(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lwq/facemask/PauseGestureProbe$Session;


# direct methods
.method constructor <init>(Lwq/facemask/PauseGestureProbe$Session;)V
    .registers 2

    .line 173
    iput-object p1, p0, Lwq/facemask/PauseGestureProbe$Session$1;->this$1:Lwq/facemask/PauseGestureProbe$Session;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 177
    :try_start_0
    iget-object v0, p0, Lwq/facemask/PauseGestureProbe$Session$1;->this$1:Lwq/facemask/PauseGestureProbe$Session;

    # invokes: Lwq/facemask/PauseGestureProbe$Session;->closeNow()V
    invoke-static {v0}, Lwq/facemask/PauseGestureProbe$Session;->access$1(Lwq/facemask/PauseGestureProbe$Session;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_12

    .line 178
    nop

    .line 179
    iget-object v0, p0, Lwq/facemask/PauseGestureProbe$Session$1;->this$1:Lwq/facemask/PauseGestureProbe$Session;

    # getter for: Lwq/facemask/PauseGestureProbe$Session;->done:Ljava/util/concurrent/CountDownLatch;
    invoke-static {v0}, Lwq/facemask/PauseGestureProbe$Session;->access$0(Lwq/facemask/PauseGestureProbe$Session;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    .line 180
    if-eqz v0, :cond_11

    .line 181
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 184
    :cond_11
    return-void

    .line 178
    :catchall_12
    move-exception v0

    .line 179
    iget-object v1, p0, Lwq/facemask/PauseGestureProbe$Session$1;->this$1:Lwq/facemask/PauseGestureProbe$Session;

    # getter for: Lwq/facemask/PauseGestureProbe$Session;->done:Ljava/util/concurrent/CountDownLatch;
    invoke-static {v1}, Lwq/facemask/PauseGestureProbe$Session;->access$0(Lwq/facemask/PauseGestureProbe$Session;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v1

    .line 180
    if-eqz v1, :cond_1e

    .line 181
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 183
    :cond_1e
    throw v0
.end method
