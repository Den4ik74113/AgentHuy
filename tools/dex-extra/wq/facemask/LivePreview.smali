.class public final Lwq/facemask/LivePreview;
.super Ljava/lang/Object;
.source "LivePreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwq/facemask/LivePreview$Worker;,
        Lwq/facemask/LivePreview$Frame;,
        Lwq/facemask/LivePreview$Show;
    }
.end annotation


# static fields
.field private static final DEFAULT_INTERVAL_MS:I = 0x32

.field private static final DEFAULT_SIZE:I = 0xc0

.field private static final MAX_INTERVAL_MS:I = 0x64

.field private static final MAX_SIZE:I = 0x180

.field private static final MIN_INTERVAL_MS:I = 0x1c

.field private static final MIN_SIZE:I = 0xa0

.field private static final SURFACE_GRACE_MS:J = 0x1770L

.field private static final TAG:Ljava/lang/String; = "facemask-preview"

.field private static final TRACE_IRIS_PAINT:Landroid/graphics/Paint;

.field private static final TRACE_PAINT:Landroid/graphics/Paint;

.field private static volatile cameraAllowed:Z

.field private static current:Lwq/facemask/LivePreview;


# instance fields
.field private bufferIndex:I

.field private final buffers:[Landroid/graphics/Bitmap;

.field private volatile busy:Z

.field private final config:Ljava/lang/String;

.field private final detachRunnable:Ljava/lang/Runnable;

.field private detached:Z

.field private volatile engine:Lwq/facemask/MaskEngine;

.field private fullBuffer:Landroid/graphics/Bitmap;

.field private final intervalMs:I

.field private lastFrameStamp:J

.field private lastStatsMs:J

.field private latencyMs:J

.field private final layoutListener:Landroid/view/View$OnLayoutChangeListener;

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

.field private final size:I

.field private surfaceLostAt:J

.field private final texture:Landroid/view/TextureView;

.field private final ui:Landroid/os/Handler;

.field private final view:Landroid/widget/ImageView;

.field private final worker:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 58
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 395
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    .line 396
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    .line 398
    sget-object v0, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 399
    sget-object v0, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 400
    sget-object v0, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    const v2, -0xff1a01

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 401
    sget-object v0, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 402
    sget-object v0, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 403
    sget-object v0, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    const v1, -0xe8bc

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 404
    return-void
.end method

.method private constructor <init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;II)V
    .registers 10

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    .line 64
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 69
    const/4 v0, 0x2

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    .line 73
    new-instance v0, Lwq/facemask/LivePreview$1;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$1;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    .line 84
    new-instance v0, Lwq/facemask/LivePreview$2;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$2;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    .line 93
    iput-boolean v1, p0, Lwq/facemask/LivePreview;->running:Z

    .line 102
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 108
    iput-object p1, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    .line 109
    iput-object p3, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 110
    iput p4, p0, Lwq/facemask/LivePreview;->size:I

    .line 111
    iput p5, p0, Lwq/facemask/LivePreview;->intervalMs:I

    .line 112
    iget p4, p0, Lwq/facemask/LivePreview;->size:I

    invoke-static {p4, p3}, Lwq/facemask/MaskPose;->configure(ILjava/lang/String;)V

    .line 113
    nop

    .line 114
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    instance-of p3, p3, Landroid/view/ViewGroup;

    const/4 p4, 0x0

    if-eqz p3, :cond_4d

    .line 115
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_4e

    .line 114
    :cond_4d
    move-object p1, p4

    .line 117
    :goto_4e
    if-eqz p1, :cond_51

    move-object p2, p1

    :cond_51
    iput-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    .line 118
    iget-object p1, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    iget p2, p0, Lwq/facemask/LivePreview;->size:I

    iget p3, p0, Lwq/facemask/LivePreview;->size:I

    sget-object p5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, p5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    const/4 p3, 0x0

    aput-object p2, p1, p3

    .line 119
    iget-object p1, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    iget p2, p0, Lwq/facemask/LivePreview;->size:I

    iget p5, p0, Lwq/facemask/LivePreview;->size:I

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p5, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    aput-object p2, p1, v1

    .line 121
    new-instance p1, Landroid/widget/ImageView;

    iget-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    .line 122
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 123
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 124
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 125
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 126
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    sget-boolean p2, Lwq/facemask/LivePreview;->cameraAllowed:Z

    if-nez p2, :cond_9a

    const/4 p3, 0x4

    :cond_9a
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 127
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p2, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p5, -0x1

    invoke-direct {p3, p5, p5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->bringToFront()V

    .line 135
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p2, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 136
    invoke-direct {p0}, Lwq/facemask/LivePreview;->layoutSquare()V

    .line 138
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lwq/facemask/LivePreview$Worker;

    invoke-direct {p2, p0, p4}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$1;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    .line 139
    iget-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    const-string p2, "facemask-preview"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 140
    iget-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 141
    iget-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 142
    return-void
.end method

.method static synthetic access$000(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 34
    invoke-direct {p0}, Lwq/facemask/LivePreview;->layoutSquare()V

    return-void
.end method

.method static synthetic access$100(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 34
    invoke-direct {p0}, Lwq/facemask/LivePreview;->detach()V

    return-void
.end method

.method static synthetic access$1002(Lwq/facemask/LivePreview;Z)Z
    .registers 2

    .line 34
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->busy:Z

    return p1
.end method

.method static synthetic access$1100(Lwq/facemask/LivePreview;)Landroid/os/Handler;
    .registers 1

    .line 34
    iget-object p0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1200(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 34
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$1300(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 34
    iget-wide v0, p0, Lwq/facemask/LivePreview;->processed:J

    return-wide v0
.end method

.method static synthetic access$1308(Lwq/facemask/LivePreview;)J
    .registers 5

    .line 34
    iget-wide v0, p0, Lwq/facemask/LivePreview;->processed:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lwq/facemask/LivePreview;->processed:J

    return-wide v0
.end method

.method static synthetic access$1400(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 34
    iget-wide v0, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-wide v0
.end method

.method static synthetic access$1402(Lwq/facemask/LivePreview;J)J
    .registers 3

    .line 34
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-wide p1
.end method

.method static synthetic access$1500(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;
    .registers 1

    .line 34
    iget-object p0, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1600(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;
    .registers 1

    .line 34
    iget-object p0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$1700(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;
    .registers 1

    .line 34
    iget-object p0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$300(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 34
    invoke-direct {p0}, Lwq/facemask/LivePreview;->applyGate()V

    return-void
.end method

.method static synthetic access$400(Lwq/facemask/LivePreview;)I
    .registers 1

    .line 34
    iget p0, p0, Lwq/facemask/LivePreview;->size:I

    return p0
.end method

.method static synthetic access$500(Lwq/facemask/LivePreview;)Ljava/lang/String;
    .registers 1

    .line 34
    iget-object p0, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$602(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)Lwq/facemask/MaskEngine;
    .registers 2

    .line 34
    iput-object p1, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    return-object p1
.end method

.method static synthetic access$700(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 34
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->running:Z

    return p0
.end method

.method static synthetic access$702(Lwq/facemask/LivePreview;Z)Z
    .registers 2

    .line 34
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->running:Z

    return p1
.end method

.method static synthetic access$800(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;
    .registers 1

    .line 34
    iget-object p0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    return-object p0
.end method

.method static synthetic access$900()Z
    .registers 1

    .line 34
    sget-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    return v0
.end method

.method private applyGate()V
    .registers 3

    .line 244
    sget-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    if-eqz v0, :cond_b

    .line 245
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_17

    .line 247
    :cond_b
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 248
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 250
    :goto_17
    return-void
.end method

.method private detach()V
    .registers 4

    .line 286
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->detached:Z

    if-eqz v0, :cond_5

    .line 287
    return-void

    .line 289
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->detached:Z

    .line 290
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 291
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 292
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 293
    iget-object v0, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_27

    .line 294
    iget-object v0, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 295
    iput-object v1, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 297
    :cond_27
    return-void
.end method

.method private drawTrace(Landroid/graphics/Bitmap;)V
    .registers 11

    .line 412
    invoke-static {}, Lwq/facemask/LandmarkTrace;->snapshot()[F

    move-result-object v0

    .line 413
    if-eqz v0, :cond_60

    array-length v1, v0

    if-eqz v1, :cond_60

    .line 416
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 417
    iget p1, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float p1, p1

    const/high16 v3, 0x43000000    # 128.0f

    div-float/2addr p1, v3

    const/high16 v3, 0x3fa00000    # 1.25f

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 418
    const/4 v3, 0x0

    :goto_1b
    add-int/lit8 v4, v3, 0x1

    if-ge v4, v1, :cond_5f

    .line 419
    div-int/lit8 v5, v3, 0x2

    .line 420
    aget v6, v0, v3

    iget v7, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v7, v7

    mul-float v6, v6, v7

    .line 421
    aget v4, v0, v4

    iget v7, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v7, v7

    mul-float v4, v4, v7

    .line 422
    const/4 v7, 0x0

    cmpg-float v8, v6, v7

    if-ltz v8, :cond_5c

    cmpg-float v7, v4, v7

    if-ltz v7, :cond_5c

    iget v7, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v7, v7

    cmpl-float v7, v6, v7

    if-gez v7, :cond_5c

    iget v7, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v7, v7

    cmpl-float v7, v4, v7

    if-ltz v7, :cond_47

    .line 423
    goto :goto_5c

    .line 425
    :cond_47
    const/16 v7, 0x1d4

    if-lt v5, v7, :cond_51

    const v8, 0x3fe66666    # 1.8f

    mul-float v8, v8, p1

    goto :goto_52

    :cond_51
    move v8, p1

    .line 426
    :goto_52
    if-lt v5, v7, :cond_57

    sget-object v5, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    goto :goto_59

    :cond_57
    sget-object v5, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    .line 425
    :goto_59
    invoke-virtual {v2, v6, v4, v8, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 418
    :cond_5c
    :goto_5c
    add-int/lit8 v3, v3, 0x2

    goto :goto_1b

    .line 428
    :cond_5f
    return-void

    .line 414
    :cond_60
    return-void
.end method

.method private static filterPaint()Landroid/graphics/Paint;
    .registers 2

    .line 389
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 390
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 391
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 392
    return-object v0
.end method

.method private frameStamp(J)J
    .registers 11

    .line 444
    const-wide/16 v0, 0x0

    :try_start_2
    iget-object v2, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v2}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v2

    .line 445
    if-eqz v2, :cond_49

    .line 446
    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v2

    .line 447
    cmp-long v4, v2, v0

    if-lez v4, :cond_49

    .line 448
    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    .line 449
    sub-long v2, p1, v2

    .line 450
    cmp-long v4, v2, v0

    if-ltz v4, :cond_49

    const-wide/16 v4, 0x190

    cmp-long v6, v2, v4

    if-gtz v6, :cond_49

    .line 451
    iget-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v6, v4, v0

    if-gez v6, :cond_2b

    .line 452
    iput-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    goto :goto_36

    .line 454
    :cond_2b
    iget-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    iget-wide v6, p0, Lwq/facemask/LivePreview;->latencyMs:J

    sub-long/2addr v2, v6

    const-wide/16 v6, 0x8

    div-long/2addr v2, v6

    add-long/2addr v4, v2

    iput-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 456
    :goto_36
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v4, v2, v0

    if-gez v4, :cond_3f

    .line 457
    iput-wide v0, p0, Lwq/facemask/LivePreview;->latencyMs:J

    goto :goto_49

    .line 458
    :cond_3f
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    const-wide/16 v4, 0x12c

    cmp-long v6, v2, v4

    if-lez v6, :cond_49

    .line 459
    iput-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J
    :try_end_49
    .catchall {:try_start_2 .. :try_end_49} :catchall_4a

    .line 466
    :cond_49
    :goto_49
    goto :goto_53

    .line 464
    :catchall_4a
    move-exception v2

    .line 465
    const-string v3, "facemask-preview"

    const-string v4, "timestamp"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    nop

    .line 467
    :goto_53
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_5c

    iget-wide v0, p0, Lwq/facemask/LivePreview;->latencyMs:J

    sub-long/2addr p1, v0

    .line 468
    :cond_5c
    iget-wide v0, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    cmp-long v2, p1, v0

    if-gtz v2, :cond_67

    .line 469
    iget-wide p1, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    .line 471
    :cond_67
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    .line 472
    return-wide p1
.end method

.method public static declared-synchronized isRunning()Z
    .registers 2

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 258
    :try_start_3
    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 259
    if-eqz v1, :cond_d

    iget-boolean v1, v1, Lwq/facemask/LivePreview;->running:Z
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_12

    if-eqz v1, :cond_d

    const/4 v1, 0x1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    monitor-exit v0

    return v1

    .line 257
    :goto_10
    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_12

    throw v1

    :catchall_12
    move-exception v1

    goto :goto_10
.end method

.method private layoutSquare()V
    .registers 5

    .line 146
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    .line 147
    iget-object v1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    .line 148
    if-lez v0, :cond_3b

    if-lez v1, :cond_3b

    .line 151
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 152
    iget-object v1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 153
    instance-of v2, v1, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_3a

    .line 154
    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 155
    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/16 v3, 0x11

    if-ne v2, v0, :cond_2f

    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v2, v0, :cond_2f

    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v2, v3, :cond_2f

    .line 156
    return-void

    .line 158
    :cond_2f
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 159
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 160
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 161
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    :cond_3a
    return-void

    .line 149
    :cond_3b
    return-void
.end method

.method public static setCameraAllowed(Z)V
    .registers 3

    .line 222
    sput-boolean p0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 223
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 224
    if-nez v0, :cond_7

    .line 225
    return-void

    .line 227
    :cond_7
    if-nez p0, :cond_c

    .line 228
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 230
    :cond_c
    iget-object p0, v0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    new-instance v1, Lwq/facemask/LivePreview$3;

    invoke-direct {v1, v0}, Lwq/facemask/LivePreview$3;-><init>(Lwq/facemask/LivePreview;)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    nop

    .line 236
    return-void
.end method

.method public static setTrace(Z)V
    .registers 1

    .line 240
    invoke-static {p0}, Lwq/facemask/LandmarkTrace;->setEnabled(Z)V

    .line 241
    return-void
.end method

.method private shutdown()V
    .registers 3

    .line 274
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    .line 275
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 276
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 277
    iget-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 278
    iget-object v0, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 282
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    nop

    .line 283
    return-void
.end method

.method public static declared-synchronized start(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    const-class v1, Lwq/facemask/LivePreview;

    monitor-enter v1

    .line 174
    :try_start_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v0, v2, :cond_11

    .line 175
    const-string p0, "preview must be started on the UI thread"
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_c2

    monitor-exit v1

    return-object p0

    .line 177
    :cond_11
    :try_start_11
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    if-eqz v0, :cond_25

    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    iget-boolean v0, v0, Lwq/facemask/LivePreview;->running:Z

    if-eqz v0, :cond_25

    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    iget-object v0, v0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    if-ne v0, p0, :cond_25

    .line 178
    const-string p0, ""
    :try_end_23
    .catchall {:try_start_11 .. :try_end_23} :catchall_c2

    monitor-exit v1

    return-object p0

    .line 180
    :cond_25
    :try_start_25
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_c2

    .line 181
    if-eqz p0, :cond_bc

    if-eqz p1, :cond_bc

    .line 184
    nop

    .line 185
    nop

    .line 187
    const/16 v2, 0x32

    const/16 v3, 0xc0

    if-eqz p3, :cond_7f

    .line 188
    :try_start_34
    const-string v0, ","

    invoke-virtual {p3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 189
    array-length v4, v0

    if-lez v4, :cond_49

    .line 190
    const/4 v4, 0x0

    aget-object v4, v0, v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_4b

    .line 189
    :cond_49
    const/16 v4, 0xc0

    .line 192
    :goto_4b
    array-length v5, v0

    const/4 v6, 0x1

    if-le v5, v6, :cond_5b

    .line 193
    aget-object v0, v0, v6

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_59
    .catchall {:try_start_34 .. :try_end_59} :catchall_5d

    move v3, v4

    goto :goto_7f

    .line 192
    :cond_5b
    move v3, v4

    goto :goto_7f

    .line 199
    :catchall_5d
    move-exception v0

    .line 200
    :try_start_5e
    const-string v4, "facemask-preview"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "bad preview quality \'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v5, "\', using defaults"

    invoke-virtual {p3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v4, p3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    nop

    .line 201
    nop

    .line 202
    goto :goto_80

    .line 203
    :cond_7f
    :goto_7f
    nop

    .line 204
    :goto_80
    const/16 p3, 0x180

    invoke-static {p3, v3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 v0, 0xa0

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 205
    const/16 p3, 0x64

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 v0, 0x1c

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result v8
    :try_end_98
    .catchall {:try_start_5e .. :try_end_98} :catchall_c2

    .line 207
    :try_start_98
    new-instance v3, Lwq/facemask/LivePreview;

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v3 .. v8}, Lwq/facemask/LivePreview;-><init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;II)V

    .line 208
    sput-object v3, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 209
    iget-object p0, v3, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {p0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    nop

    .line 210
    const-string p0, ""
    :try_end_aa
    .catchall {:try_start_98 .. :try_end_aa} :catchall_ac

    monitor-exit v1

    return-object p0

    .line 211
    :catchall_ac
    move-exception v0

    move-object p0, v0

    .line 212
    :try_start_ae
    const-string p1, "facemask-preview"

    const-string p2, "start"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    nop

    .line 213
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_ba
    .catchall {:try_start_ae .. :try_end_ba} :catchall_c2

    monitor-exit v1

    return-object p0

    .line 182
    :cond_bc
    :try_start_bc
    const-string p0, "camera texture is not ready"
    :try_end_be
    .catchall {:try_start_bc .. :try_end_be} :catchall_c2

    monitor-exit v1

    return-object p0

    .line 173
    :goto_c0
    :try_start_c0
    monitor-exit v1
    :try_end_c1
    .catchall {:try_start_c0 .. :try_end_c1} :catchall_c2

    throw p0

    :catchall_c2
    move-exception v0

    move-object p0, v0

    goto :goto_c0
.end method

.method public static declared-synchronized stop()V
    .registers 2

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 253
    :try_start_3
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_a

    .line 254
    monitor-exit v0

    return-void

    .line 252
    :goto_8
    :try_start_8
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_a

    throw v1

    :catchall_a
    move-exception v1

    goto :goto_8
.end method

.method private static stopLocked()V
    .registers 2

    .line 263
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 264
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 267
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 268
    if-eqz v0, :cond_d

    .line 269
    invoke-direct {v0}, Lwq/facemask/LivePreview;->shutdown()V

    .line 271
    :cond_d
    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .line 301
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    if-nez v0, :cond_5

    .line 302
    return-void

    .line 304
    :cond_5
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAttachedToWindow()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_156

    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_156

    .line 324
    iget-wide v3, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_24

    .line 325
    iput-wide v1, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    .line 326
    const-string v0, "preview: camera texture ready again"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 328
    :cond_24
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->logged:Z

    const-string v1, "facemask-preview"

    const/4 v2, 0x1

    if-nez v0, :cond_ad

    .line 329
    iput-boolean v2, p0, Lwq/facemask/LivePreview;->logged:Z

    .line 330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "preview: parent="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " parentSize="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    .line 331
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getWidth()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "x"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getHeight()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " textureSize="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    .line 332
    invoke-virtual {v4}, Landroid/view/TextureView;->getWidth()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v3}, Landroid/view/TextureView;->getHeight()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " sample="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lwq/facemask/LivePreview;->size:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " interval="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lwq/facemask/LivePreview;->intervalMs:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "ms"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 334
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    nop

    .line 335
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 337
    :cond_ad
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->busy:Z

    if-nez v0, :cond_14c

    iget-object v0, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    if-eqz v0, :cond_14c

    .line 338
    iget-object v0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    iget v3, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    aget-object v4, v0, v3

    .line 339
    iget v0, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    xor-int/2addr v0, v2

    iput v0, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    .line 340
    nop

    .line 347
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 348
    invoke-direct {p0, v7, v8}, Lwq/facemask/LivePreview;->frameStamp(J)J

    move-result-wide v5

    .line 350
    const/4 v3, 0x0

    :try_start_ca
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    .line 351
    iget-object v9, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v9}, Landroid/view/TextureView;->getHeight()I

    move-result v9

    .line 352
    if-lez v0, :cond_133

    if-lez v9, :cond_133

    .line 353
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_ee

    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    if-ne v10, v0, :cond_ee

    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 354
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    if-eq v10, v9, :cond_ff

    .line 355
    :cond_ee
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_f7

    .line 356
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 358
    :cond_f7
    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v9, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    iput-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 360
    :cond_ff
    iget-object v10, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    iget-object v11, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10, v11}, Landroid/view/TextureView;->getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v10

    if-eqz v10, :cond_133

    .line 366
    invoke-static {v0, v9}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 367
    sub-int/2addr v0, v10

    div-int/lit8 v0, v0, 0x2

    .line 368
    sub-int/2addr v9, v10

    div-int/lit8 v9, v9, 0x2

    .line 369
    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 370
    iget-object v12, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    new-instance v13, Landroid/graphics/Rect;

    add-int v14, v0, v10

    add-int/2addr v10, v9

    invoke-direct {v13, v0, v9, v14, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v0, Landroid/graphics/Rect;

    iget v9, p0, Lwq/facemask/LivePreview;->size:I

    iget v10, p0, Lwq/facemask/LivePreview;->size:I

    invoke-direct {v0, v3, v3, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 372
    invoke-static {}, Lwq/facemask/LivePreview;->filterPaint()Landroid/graphics/Paint;

    move-result-object v9

    .line 370
    invoke-virtual {v11, v12, v13, v0, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_132
    .catchall {:try_start_ca .. :try_end_132} :catchall_134

    .line 373
    const/4 v3, 0x1

    .line 378
    :cond_133
    goto :goto_13b

    .line 376
    :catchall_134
    move-exception v0

    .line 377
    const-string v9, "sample"

    invoke-static {v1, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    nop

    .line 379
    :goto_13b
    if-eqz v3, :cond_14c

    .line 380
    iget-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v3, Lwq/facemask/LivePreview$Frame;

    invoke-direct/range {v3 .. v8}, Lwq/facemask/LivePreview$Frame;-><init>(Landroid/graphics/Bitmap;JJ)V

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14c

    .line 381
    iput-boolean v2, p0, Lwq/facemask/LivePreview;->busy:Z

    .line 385
    :cond_14c
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v1, p0, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    nop

    .line 386
    return-void

    .line 311
    :cond_156
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 312
    iget-wide v5, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    cmp-long v0, v5, v1

    if-nez v0, :cond_168

    .line 313
    iput-wide v3, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    .line 314
    const-string v0, "preview: camera texture unavailable, waiting"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    goto :goto_195

    .line 315
    :cond_168
    iget-wide v0, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    sub-long v0, v3, v0

    const-wide/16 v5, 0x1770

    cmp-long v2, v0, v5

    if-lez v2, :cond_195

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "preview: camera texture gone for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    sub-long/2addr v3, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms, stopping"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 318
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V

    .line 319
    return-void

    .line 321
    :cond_195
    :goto_195
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v1, p0, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    nop

    .line 322
    return-void
.end method
