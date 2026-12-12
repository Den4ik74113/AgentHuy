.class final Lwq/facemask/LivePreview$Worker;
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
    name = "Worker"
.end annotation


# instance fields
.field final synthetic this$0:Lwq/facemask/LivePreview;


# direct methods
.method private constructor <init>(Lwq/facemask/LivePreview;)V
    .registers 2

    .line 147
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V
    .registers 3

    .line 147
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    .line 150
    const-string v0, "close"

    const-string v1, "facemask-preview"

    const/16 v2, 0xa

    invoke-static {v2}, Landroid/os/Process;->setThreadPriority(I)V

    .line 151
    nop

    .line 153
    const/4 v2, 0x0

    :try_start_b
    invoke-static {}, Lwq/facemask/Entry;->ensureLoader()V

    .line 154
    iget-object v3, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->config:Ljava/lang/String;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$1(Lwq/facemask/LivePreview;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v3

    .line 155
    const-string v4, "mediapipe_cpu_live"

    iput-object v4, v3, Lwq/facemask/Config;->detector:Ljava/lang/String;

    .line 156
    const/4 v4, 0x2

    iput v4, v3, Lwq/facemask/Config;->cascadeEvery:I

    .line 157
    const/4 v4, 0x1

    iput v4, v3, Lwq/facemask/Config;->aa:I

    .line 158
    new-instance v4, Lwq/facemask/MaskEngine;

    invoke-direct {v4, v3}, Lwq/facemask/MaskEngine;-><init>(Lwq/facemask/Config;)V
    :try_end_27
    .catchall {:try_start_b .. :try_end_27} :catchall_c8

    .line 159
    :try_start_27
    iget-object v3, v4, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    if-eqz v3, :cond_3c

    iget-object v3, v4, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_34

    goto :goto_3c

    .line 160
    :cond_34
    new-instance v3, Ljava/lang/IllegalStateException;

    iget-object v5, v4, Lwq/facemask/MaskEngine;->lastError:Ljava/lang/String;

    invoke-direct {v3, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 162
    :cond_3c
    :goto_3c
    iget-object v3, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v4}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 163
    const v3, 0xc400

    new-array v3, v3, [I

    .line 164
    nop

    :goto_47
    iget-object v5, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Z

    move-result v5
    :try_end_4d
    .catchall {:try_start_27 .. :try_end_4d} :catchall_c6

    if-nez v5, :cond_51

    .line 187
    goto/16 :goto_bc

    .line 167
    :cond_51
    :try_start_51
    iget-object v5, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v5

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v7, 0xc8

    invoke-virtual {v5, v7, v8, v6}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v5

    move-object v13, v5

    check-cast v13, Landroid/graphics/Bitmap;
    :try_end_62
    .catch Ljava/lang/InterruptedException; {:try_start_51 .. :try_end_62} :catch_ba
    .catchall {:try_start_51 .. :try_end_62} :catchall_c6

    .line 168
    nop

    .line 171
    if-nez v13, :cond_66

    .line 172
    goto :goto_47

    .line 174
    :cond_66
    :try_start_66
    iget-object v5, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Z

    move-result v5
    :try_end_6c
    .catchall {:try_start_66 .. :try_end_6c} :catchall_c6

    if-nez v5, :cond_6f

    .line 175
    goto :goto_bc

    .line 178
    :cond_6f
    const/4 v7, 0x0

    const/16 v8, 0xe0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0xe0

    const/16 v12, 0xe0

    move-object v5, v13

    move-object v6, v3

    :try_start_7a
    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 179
    const/high16 v5, 0x3f800000    # 1.0f

    const/16 v6, 0xe0

    invoke-virtual {v4, v3, v6, v6, v5}, Lwq/facemask/MaskEngine;->process([IIIF)Lwq/facemask/FaceTracker$Pose;

    .line 180
    const/4 v7, 0x0

    const/16 v8, 0xe0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0xe0

    const/16 v12, 0xe0

    move-object v5, v13

    move-object v6, v3

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 181
    iget-object v5, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v5

    new-instance v6, Lwq/facemask/LivePreview$Show;

    iget-object v7, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v6, v7, v13}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_a2
    .catchall {:try_start_7a .. :try_end_a2} :catchall_a3

    .line 182
    goto :goto_47

    :catchall_a3
    move-exception v5

    .line 183
    :try_start_a4
    const-string v6, "process"

    invoke-static {v1, v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 184
    iget-object v5, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v5}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v5

    new-instance v6, Lwq/facemask/LivePreview$Show;

    iget-object v7, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v6, v7, v2}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_b9
    .catchall {:try_start_a4 .. :try_end_b9} :catchall_c6

    goto :goto_47

    .line 168
    :catch_ba
    move-exception v3

    .line 169
    nop

    .line 191
    :goto_bc
    iget-object v3, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v2}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 192
    nop

    .line 194
    :try_start_c2
    invoke-virtual {v4}, Lwq/facemask/MaskEngine;->close()V
    :try_end_c5
    .catchall {:try_start_c2 .. :try_end_c5} :catchall_ea

    goto :goto_e9

    .line 187
    :catchall_c6
    move-exception v3

    goto :goto_ca

    :catchall_c8
    move-exception v3

    move-object v4, v2

    .line 188
    :goto_ca
    :try_start_ca
    const-string v5, "init"

    invoke-static {v1, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 189
    iget-object v3, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;
    invoke-static {v3}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Landroid/os/Handler;

    move-result-object v3

    new-instance v5, Lwq/facemask/LivePreview$Show;

    iget-object v6, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {v5, v6, v2}, Lwq/facemask/LivePreview$Show;-><init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_df
    .catchall {:try_start_ca .. :try_end_df} :catchall_ef

    .line 191
    iget-object v3, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v2}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 192
    if-eqz v4, :cond_ee

    .line 194
    :try_start_e6
    invoke-virtual {v4}, Lwq/facemask/MaskEngine;->close()V
    :try_end_e9
    .catchall {:try_start_e6 .. :try_end_e9} :catchall_ea

    .line 195
    :goto_e9
    goto :goto_ee

    :catchall_ea
    move-exception v2

    .line 196
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 200
    :cond_ee
    :goto_ee
    return-void

    .line 190
    :catchall_ef
    move-exception v3

    .line 191
    iget-object v5, p0, Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v5, v2}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V

    .line 192
    if-eqz v4, :cond_ff

    .line 194
    :try_start_f7
    invoke-virtual {v4}, Lwq/facemask/MaskEngine;->close()V
    :try_end_fa
    .catchall {:try_start_f7 .. :try_end_fa} :catchall_fb

    .line 195
    goto :goto_ff

    :catchall_fb
    move-exception v2

    .line 196
    invoke-static {v1, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 199
    :cond_ff
    :goto_ff
    throw v3
.end method
