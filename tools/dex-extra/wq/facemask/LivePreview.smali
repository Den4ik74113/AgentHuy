.class public final Lwq/facemask/LivePreview;
.super Ljava/lang/Object;
.source "LivePreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwq/facemask/LivePreview$Detach;,
        Lwq/facemask/LivePreview$Show;,
        Lwq/facemask/LivePreview$Worker;
    }
.end annotation


# static fields
.field private static final INTERVAL_MS:I = 0x78

.field private static final SIZE:I = 0xe0

.field private static final TAG:Ljava/lang/String; = "facemask-preview"

.field private static current:Lwq/facemask/LivePreview;


# instance fields
.field private volatile busy:Z

.field private final config:Ljava/lang/String;

.field private volatile engine:Lwq/facemask/MaskEngine;

.field private final parent:Landroid/view/ViewGroup;

.field private final queue:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "Landroid/graphics/Bitmap;",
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
    .registers 6

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    .line 35
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 40
    iput-boolean v1, p0, Lwq/facemask/LivePreview;->running:Z

    .line 44
    iput-object p1, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    .line 45
    iput-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    .line 46
    iput-object p3, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 47
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p1, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    .line 48
    sget-object p3, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 49
    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 50
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 51
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 52
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    .line 53
    const/4 v0, -0x1

    invoke-direct {p3, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 52
    invoke-virtual {p2, p1, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lwq/facemask/LivePreview$Worker;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    .line 55
    const-string p2, "facemask-preview"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 56
    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 57
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 58
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V
    .registers 2

    .line 39
    iput-object p1, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    return-void
.end method

.method static synthetic access$1(Lwq/facemask/LivePreview;)Ljava/lang/String;
    .registers 1

    .line 36
    iget-object p0, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 40
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->running:Z

    return p0
.end method

.method static synthetic access$3(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;
    .registers 1

    .line 35
    iget-object p0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    return-object p0
.end method

.method static synthetic access$4(Lwq/facemask/LivePreview;)Landroid/os/Handler;
    .registers 1

    .line 34
    iget-object p0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$5(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 41
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->busy:Z

    return-void
.end method

.method static synthetic access$6(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;
    .registers 1

    .line 33
    iget-object p0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$7(Lwq/facemask/LivePreview;)Landroid/view/ViewGroup;
    .registers 1

    .line 32
    iget-object p0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    return-object p0
.end method

.method private shutdown()V
    .registers 4

    .line 96
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    .line 97
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 98
    iget-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 99
    iget-object v0, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 100
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_24

    .line 101
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 102
    goto :goto_2f

    .line 103
    :cond_24
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    new-instance v1, Lwq/facemask/LivePreview$Detach;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lwq/facemask/LivePreview$Detach;-><init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Detach;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 105
    :goto_2f
    return-void
.end method

.method public static declared-synchronized start(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 62
    :try_start_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_11

    .line 63
    const-string p0, "\u0420\u0457\u0421\u0402\u0420\u00b5\u0420\u0491\u0420\u0457\u0421\u0402\u0420\u0455\u0421\u0403\u0420\u0458\u0420\u0455\u0421\u201a\u0421\u0402 \u0420\u0405\u0421\u0453\u0420\u00b6\u0420\u0405\u0420\u0455 \u0420\u00b7\u0420\u00b0\u0420\u0457\u0421\u0453\u0421\u0403\u0420\u0454\u0420\u00b0\u0421\u201a\u0421\u040a \u0420\u0451\u0420\u00b7 UI-\u0420\u0457\u0420\u0455\u0421\u201a\u0420\u0455\u0420\u0454\u0420\u00b0"
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_4d

    monitor-exit v0

    return-object p0

    .line 65
    :cond_11
    :try_start_11
    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    if-eqz v1, :cond_23

    iget-boolean v1, v1, Lwq/facemask/LivePreview;->running:Z

    if-eqz v1, :cond_23

    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    iget-object v1, v1, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    if-ne v1, p1, :cond_23

    .line 66
    const-string p0, ""
    :try_end_21
    .catchall {:try_start_11 .. :try_end_21} :catchall_4d

    monitor-exit v0

    return-object p0

    .line 68
    :cond_23
    :try_start_23
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_4d

    .line 69
    if-eqz p0, :cond_49

    if-nez p1, :cond_2b

    goto :goto_49

    .line 73
    :cond_2b
    :try_start_2b
    new-instance v1, Lwq/facemask/LivePreview;

    invoke-direct {v1, p0, p1, p2}, Lwq/facemask/LivePreview;-><init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;)V

    .line 74
    sput-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 75
    iget-object p0, v1, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_37
    .catchall {:try_start_2b .. :try_end_37} :catchall_3b

    .line 76
    :try_start_37
    const-string p0, ""
    :try_end_39
    .catchall {:try_start_37 .. :try_end_39} :catchall_4d

    monitor-exit v0

    return-object p0

    .line 77
    :catchall_3b
    move-exception p0

    .line 78
    :try_start_3c
    const-string p1, "facemask-preview"

    const-string p2, "start"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 79
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_47
    .catchall {:try_start_3c .. :try_end_47} :catchall_4d

    monitor-exit v0

    return-object p0

    .line 70
    :cond_49
    :goto_49
    :try_start_49
    const-string p0, "\u0420\u0454\u0420\u00b0\u0420\u0458\u0420\u00b5\u0421\u0402\u0420\u00b0 \u0420\u00b5\u0421\u2030\u0421\u2018 \u0420\u0405\u0420\u00b5 \u0420\u0456\u0420\u0455\u0421\u201a\u0420\u0455\u0420\u0406\u0420\u00b0"
    :try_end_4b
    .catchall {:try_start_49 .. :try_end_4b} :catchall_4d

    monitor-exit v0

    return-object p0

    .line 61
    :catchall_4d
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized stop()V
    .registers 2

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 84
    :try_start_3
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 85
    monitor-exit v0

    return-void

    .line 83
    :catchall_8
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static stopLocked()V
    .registers 2

    .line 88
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 89
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 90
    if-eqz v0, :cond_a

    .line 91
    invoke-direct {v0}, Lwq/facemask/LivePreview;->shutdown()V

    .line 93
    :cond_a
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 109
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    if-nez v0, :cond_5

    .line 110
    return-void

    .line 112
    :cond_5
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_6f

    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_6f

    .line 116
    :cond_16
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->busy:Z

    if-nez v0, :cond_67

    iget-object v0, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    if-eqz v0, :cond_67

    .line 119
    :try_start_1e
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x1

    const/16 v3, 0xe0

    if-lt v0, v1, :cond_2e

    .line 120
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0, v3, v3}, Landroid/view/TextureView;->getBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 121
    goto :goto_43

    .line 122
    :cond_2e
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 123
    if-nez v0, :cond_39

    .line 124
    nop

    .line 125
    const/4 v0, 0x0

    goto :goto_43

    .line 126
    :cond_39
    invoke-static {v0, v3, v3, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 127
    if-eq v1, v0, :cond_42

    .line 128
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 132
    :cond_42
    move-object v0, v1

    :goto_43
    if-eqz v0, :cond_67

    .line 133
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v3

    if-nez v3, :cond_4d

    const/4 v1, 0x1

    .line 134
    :cond_4d
    if-nez v1, :cond_5b

    iget-object v1, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_58

    goto :goto_5b

    .line 137
    :cond_58
    iput-boolean v2, p0, Lwq/facemask/LivePreview;->busy:Z

    .line 140
    goto :goto_67

    .line 135
    :cond_5b
    :goto_5b
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_5e
    .catchall {:try_start_1e .. :try_end_5e} :catchall_5f

    .line 136
    goto :goto_67

    .line 140
    :catchall_5f
    move-exception v0

    .line 141
    const-string v1, "facemask-preview"

    const-string v2, "frame"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 144
    :cond_67
    :goto_67
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    const-wide/16 v1, 0x78

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 145
    return-void

    .line 113
    :cond_6f
    :goto_6f
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V

    .line 114
    return-void
.end method
