.class public final Lwq/facemask/LivePreview;
.super Ljava/lang/Object;
.source "LivePreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwq/facemask/LivePreview$Frame;,
        Lwq/facemask/LivePreview$Show;,
        Lwq/facemask/LivePreview$Worker;
    }
.end annotation


# static fields
.field private static final INTERVAL_MS:I = 0x32

.field private static final SIZE:I = 0xc0

.field private static final TAG:Ljava/lang/String; = "facemask-preview"

.field private static current:Lwq/facemask/LivePreview;


# instance fields
.field private bufferIndex:I

.field private final buffers:[Landroid/graphics/Bitmap;

.field private volatile busy:Z

.field private final config:Ljava/lang/String;

.field private volatile engine:Lwq/facemask/MaskEngine;

.field private lastStampMs:J

.field private lastStatsMs:J

.field private logged:Z

.field private final parent:Landroid/view/ViewGroup;

.field private processed:J

.field private final queue:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "Lwq/facemask/LivePreview$Frame;",
            ">;"
        }
    .end annotation
.end field

.field private volatile running:Z

.field private final texture:Landroid/view/TextureView;

.field private final ui:Landroid/os/Handler;

.field private final view:Landroid/widget/ImageView;

.field private final worker:Ljava/lang/Thread;


# direct methods
.method private constructor <init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;)V
    .registers 8

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    .line 45
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 48
    const/4 v0, 0x2

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    .line 51
    iput-boolean v1, p0, Lwq/facemask/LivePreview;->running:Z

    .line 60
    iput-object p1, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    .line 61
    iput-object p3, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 62
    const/16 v2, 0xc0

    invoke-static {v2, p3}, Lwq/facemask/MaskPose;->configure(ILjava/lang/String;)V

    .line 63
    nop

    .line 64
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    instance-of p3, p3, Landroid/view/ViewGroup;

    const/4 v3, 0x0

    if-eqz p3, :cond_37

    .line 65
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_38

    .line 64
    :cond_37
    move-object p1, v3

    .line 67
    :goto_38
    if-eqz p1, :cond_3b

    move-object p2, p1

    :cond_3b
    iput-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    .line 68
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v2, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 p3, 0x0

    aput-object p1, v0, p3

    .line 69
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v2, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    aput-object p1, v0, v1

    .line 71
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    .line 72
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 73
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 74
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 75
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 76
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    .line 77
    const/4 v0, -0x1

    invoke-direct {p3, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 76
    invoke-virtual {p2, p1, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    invoke-virtual {p1}, Landroid/widget/ImageView;->bringToFront()V

    .line 80
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lwq/facemask/LivePreview$Worker;

    invoke-direct {p2, p0, v3}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    .line 81
    const-string p2, "facemask-preview"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 82
    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 83
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 84
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V
    .registers 2

    .line 50
    iput-object p1, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    return-void
.end method

.method static synthetic access$1(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;
    .registers 1

    .line 48
    iget-object p0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$10(Lwq/facemask/LivePreview;J)V
    .registers 3

    .line 56
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-void
.end method

.method static synthetic access$11(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 51
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->running:Z

    return-void
.end method

.method static synthetic access$12(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 139
    invoke-direct {p0}, Lwq/facemask/LivePreview;->detach()V

    return-void
.end method

.method static synthetic access$13(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 52
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->busy:Z

    return-void
.end method

.method static synthetic access$14(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;
    .registers 1

    .line 43
    iget-object p0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$2(Lwq/facemask/LivePreview;)Landroid/os/Handler;
    .registers 1

    .line 44
    iget-object p0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$3(Lwq/facemask/LivePreview;)Ljava/lang/String;
    .registers 1

    .line 46
    iget-object p0, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 51
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->running:Z

    return p0
.end method

.method static synthetic access$5(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;
    .registers 1

    .line 45
    iget-object p0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    return-object p0
.end method

.method static synthetic access$6(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 55
    iget-wide v0, p0, Lwq/facemask/LivePreview;->processed:J

    return-wide v0
.end method

.method static synthetic access$7(Lwq/facemask/LivePreview;J)V
    .registers 3

    .line 55
    iput-wide p1, p0, Lwq/facemask/LivePreview;->processed:J

    return-void
.end method

.method static synthetic access$8(Lwq/facemask/LivePreview;J)V
    .registers 3

    .line 57
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastStampMs:J

    return-void
.end method

.method static synthetic access$9(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 56
    iget-wide v0, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-wide v0
.end method

.method private detach()V
    .registers 3

    .line 140
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 141
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 142
    return-void
.end method

.method private static filterPaint()Landroid/graphics/Paint;
    .registers 2

    .line 192
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 193
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 194
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 195
    return-object v0
.end method

.method private shutdown()V
    .registers 3

    .line 122
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    .line 123
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 124
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 125
    iget-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 126
    iget-object v0, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 127
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_23

    .line 128
    invoke-direct {p0}, Lwq/facemask/LivePreview;->detach()V

    .line 129
    goto :goto_2d

    .line 130
    :cond_23
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    new-instance v1, Lwq/facemask/LivePreview$1;

    invoke-direct {v1, p0}, Lwq/facemask/LivePreview$1;-><init>(Lwq/facemask/LivePreview;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 137
    :goto_2d
    return-void
.end method

.method public static declared-synchronized start(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 88
    :try_start_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_11

    .line 89
    const-string p0, "preview must be started on the UI thread"
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_4d

    monitor-exit v0

    return-object p0

    .line 91
    :cond_11
    :try_start_11
    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    if-eqz v1, :cond_23

    iget-boolean v1, v1, Lwq/facemask/LivePreview;->running:Z

    if-eqz v1, :cond_23

    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    iget-object v1, v1, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    if-ne v1, p0, :cond_23

    .line 92
    const-string p0, ""
    :try_end_21
    .catchall {:try_start_11 .. :try_end_21} :catchall_4d

    monitor-exit v0

    return-object p0

    .line 94
    :cond_23
    :try_start_23
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_4d

    .line 95
    if-eqz p0, :cond_49

    if-nez p1, :cond_2b

    goto :goto_49

    .line 99
    :cond_2b
    :try_start_2b
    new-instance v1, Lwq/facemask/LivePreview;

    invoke-direct {v1, p0, p1, p2}, Lwq/facemask/LivePreview;-><init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;)V

    .line 100
    sput-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 101
    iget-object p0, v1, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_37
    .catchall {:try_start_2b .. :try_end_37} :catchall_3b

    .line 102
    :try_start_37
    const-string p0, ""
    :try_end_39
    .catchall {:try_start_37 .. :try_end_39} :catchall_4d

    monitor-exit v0

    return-object p0

    .line 103
    :catchall_3b
    move-exception p0

    .line 104
    :try_start_3c
    const-string p1, "facemask-preview"

    const-string p2, "start"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 105
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_47
    .catchall {:try_start_3c .. :try_end_47} :catchall_4d

    monitor-exit v0

    return-object p0

    .line 96
    :cond_49
    :goto_49
    :try_start_49
    const-string p0, "camera texture is not ready"
    :try_end_4b
    .catchall {:try_start_49 .. :try_end_4b} :catchall_4d

    monitor-exit v0

    return-object p0

    .line 87
    :catchall_4d
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized stop()V
    .registers 2

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 110
    :try_start_3
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 111
    monitor-exit v0

    return-void

    .line 109
    :catchall_8
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static stopLocked()V
    .registers 2

    .line 114
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 115
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 116
    if-eqz v0, :cond_a

    .line 117
    invoke-direct {v0}, Lwq/facemask/LivePreview;->shutdown()V

    .line 119
    :cond_a
    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 146
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    if-nez v0, :cond_5

    .line 147
    return-void

    .line 149
    :cond_5
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_101

    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_17

    goto/16 :goto_101

    .line 153
    :cond_17
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->logged:Z

    const-string v1, "facemask-preview"

    const/16 v2, 0xc0

    const/4 v3, 0x1

    if-nez v0, :cond_9b

    .line 154
    iput-boolean v3, p0, Lwq/facemask/LivePreview;->logged:Z

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "preview: parent="

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 156
    const-string v4, " parentSize="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getWidth()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "x"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getHeight()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 157
    const-string v5, " textureSize="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v5}, Landroid/view/TextureView;->getWidth()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v4}, Landroid/view/TextureView;->getHeight()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 158
    const-string v4, " sample="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " interval="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v4, 0x32

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "ms"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 155
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 159
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 162
    :cond_9b
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->busy:Z

    if-nez v0, :cond_f9

    iget-object v0, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    if-eqz v0, :cond_f9

    .line 163
    iget-object v0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    iget v4, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    aget-object v0, v0, v4

    .line 164
    xor-int/2addr v4, v3

    iput v4, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    .line 165
    nop

    .line 167
    const/4 v4, 0x0

    :try_start_ae
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x18

    if-lt v5, v6, :cond_be

    .line 168
    iget-object v2, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v2, v0}, Landroid/view/TextureView;->getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_bd

    const/4 v4, 0x1

    .line 169
    :cond_bd
    goto :goto_e4

    .line 170
    :cond_be
    iget-object v5, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v5}, Landroid/view/TextureView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v5

    .line 171
    if-eqz v5, :cond_e4

    .line 172
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 173
    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7, v4, v4, v2, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 174
    invoke-static {}, Lwq/facemask/LivePreview;->filterPaint()Landroid/graphics/Paint;

    move-result-object v2

    .line 173
    const/4 v8, 0x0

    invoke-virtual {v6, v5, v8, v7, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 175
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_db
    .catchall {:try_start_ae .. :try_end_db} :catchall_de

    .line 176
    nop

    .line 179
    const/4 v4, 0x1

    goto :goto_e4

    :catchall_de
    move-exception v2

    .line 180
    const-string v5, "sample"

    invoke-static {v1, v5, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 182
    :cond_e4
    :goto_e4
    if-eqz v4, :cond_f9

    .line 183
    iget-object v1, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v2, Lwq/facemask/LivePreview$Frame;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    invoke-direct {v2, v0, v4, v5}, Lwq/facemask/LivePreview$Frame;-><init>(Landroid/graphics/Bitmap;J)V

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f9

    .line 184
    iput-boolean v3, p0, Lwq/facemask/LivePreview;->busy:Z

    .line 188
    :cond_f9
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    const-wide/16 v1, 0x32

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 189
    return-void

    .line 150
    :cond_101
    :goto_101
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V

    .line 151
    return-void
.end method
