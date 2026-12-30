.class public final Lwq/facemask/LivePreview;
.super Ljava/lang/Object;
.source "LivePreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwq/facemask/LivePreview$Frame;,
        Lwq/facemask/LivePreview$GestureWorker;,
        Lwq/facemask/LivePreview$Worker;
    }
.end annotation


# static fields
.field private static final DEFAULT_INTERVAL_MS:I = 0x28

.field private static final DEFAULT_SIZE:I = 0x100

.field private static final FILTER_PAINT:Landroid/graphics/Paint;

.field private static final HAND_DOT_PAINT:Landroid/graphics/Paint;

.field private static final HAND_EDGES:[[I

.field private static final HAND_LINE_PAINT:Landroid/graphics/Paint;

.field private static final MAX_INTERVAL_MS:I = 0x64

.field private static final MAX_SIZE:I = 0x180

.field private static final MIN_INTERVAL_MS:I = 0x1c

.field private static final MIN_SIZE:I = 0xa0

.field private static final STALE_FRAME_MAX_MS:J = 0x190L

.field private static final SURFACE_GRACE_MS:J = 0x1770L

.field private static final SWITCH_CAMERA2_HIDE_MS:J = 0x384L

.field private static final SWITCH_FAST_HIDE_MS:J = 0x118L

.field private static final SWITCH_MAX_HIDE_MS:J = 0x9c4L

.field private static final SWITCH_NO_TIMESTAMP_MS:J = 0x1f4L

.field private static final SWITCH_SETTLE_MS:J = 0x104L

.field private static final TAG:Ljava/lang/String; = "facemask-preview"

.field private static final TRACE_IRIS_PAINT:Landroid/graphics/Paint;

.field private static final TRACE_PAINT:Landroid/graphics/Paint;

.field private static volatile cameraAllowed:Z

.field private static volatile current:Lwq/facemask/LivePreview;


# instance fields
.field private bufferIndex:I

.field private final buffers:[Landroid/graphics/Bitmap;

.field private volatile busy:Z

.field private volatile config:Ljava/lang/String;

.field private configFailed:Z

.field private final configLock:Ljava/lang/Object;

.field private volatile configVersion:I

.field private final detachRunnable:Ljava/lang/Runnable;

.field private detached:Z

.field private displayedFrame:Landroid/graphics/Bitmap;

.field private volatile engine:Lwq/facemask/MaskEngine;

.field private final flash:Landroid/view/View;

.field private final fruitNinja:Lwq/facemask/FruitNinjaView;

.field private volatile fruitNinjaEnabled:Z

.field private fullBuffer:Landroid/graphics/Bitmap;

.field private final gateRunnable:Ljava/lang/Runnable;

.field private final gestureLock:Ljava/lang/Object;

.field private gesturePending:[I

.field private gesturePendingStampMs:J

.field private gestureScratch:[I

.field private final gestureWorker:Ljava/lang/Thread;

.field private final hud:Landroid/widget/TextView;

.field private final intervalMs:I

.field private lastFrameStamp:J

.field private lastSampleAt:J

.field private lastSampledTimestamp:J

.field private lastStatsMs:J

.field private latencyMs:J

.field private final layoutListener:Landroid/view/View$OnLayoutChangeListener;

.field private logged:Z

.field private final parent:Landroid/view/ViewGroup;

.field private pendingFrame:Landroid/graphics/Bitmap;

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

.field private volatile showLayer:Z

.field private final showLock:Ljava/lang/Object;

.field private showPosted:Z

.field private final showRunnable:Ljava/lang/Runnable;

.field private final size:I

.field private surfaceLostAt:J

.field private volatile suspended:Z

.field private switchBaselineTimestamp:J

.field private volatile switchGeneration:I

.field private final switchHideRunnable:Ljava/lang/Runnable;

.field private switchMinHiddenMs:J

.field private switchReadyAt:J

.field private switchStartedAt:J

.field private volatile switching:Z

.field private final texture:Landroid/view/TextureView;

.field private final ui:Landroid/os/Handler;

.field private final view:Landroid/widget/ImageView;

.field private final worker:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 78
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 900
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    .line 901
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    .line 902
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    .line 903
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    .line 904
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    .line 906
    nop

    .line 907
    const/4 v1, 0x2

    new-array v2, v1, [I

    aput v0, v2, v0

    .line 908
    new-array v3, v1, [I

    const/4 v4, 0x5

    aput v4, v3, v0

    .line 909
    nop

    .line 910
    nop

    .line 911
    nop

    .line 912
    new-array v5, v1, [I

    const/16 v6, 0x11

    aput v6, v5, v0

    const/16 v7, 0x15

    new-array v7, v7, [[I

    const/4 v8, 0x0

    aput-object v2, v7, v8

    filled-new-array {v0, v1}, [I

    move-result-object v2

    aput-object v2, v7, v0

    const/4 v2, 0x3

    filled-new-array {v1, v2}, [I

    move-result-object v9

    aput-object v9, v7, v1

    const/4 v1, 0x4

    filled-new-array {v2, v1}, [I

    move-result-object v9

    aput-object v9, v7, v2

    aput-object v3, v7, v1

    const/4 v1, 0x6

    filled-new-array {v4, v1}, [I

    move-result-object v2

    aput-object v2, v7, v4

    const/4 v2, 0x7

    filled-new-array {v1, v2}, [I

    move-result-object v3

    aput-object v3, v7, v1

    const/16 v1, 0x8

    filled-new-array {v2, v1}, [I

    move-result-object v3

    aput-object v3, v7, v2

    const/16 v2, 0x9

    filled-new-array {v4, v2}, [I

    move-result-object v3

    aput-object v3, v7, v1

    const/16 v1, 0xa

    filled-new-array {v2, v1}, [I

    move-result-object v3

    aput-object v3, v7, v2

    const/16 v3, 0xb

    filled-new-array {v1, v3}, [I

    move-result-object v4

    aput-object v4, v7, v1

    const/16 v1, 0xc

    filled-new-array {v3, v1}, [I

    move-result-object v4

    aput-object v4, v7, v3

    const/16 v3, 0xd

    filled-new-array {v2, v3}, [I

    move-result-object v2

    aput-object v2, v7, v1

    const/16 v1, 0xe

    filled-new-array {v3, v1}, [I

    move-result-object v2

    aput-object v2, v7, v3

    const/16 v2, 0xf

    filled-new-array {v1, v2}, [I

    move-result-object v4

    aput-object v4, v7, v1

    const/16 v1, 0x10

    filled-new-array {v2, v1}, [I

    move-result-object v4

    aput-object v4, v7, v2

    filled-new-array {v3, v6}, [I

    move-result-object v2

    aput-object v2, v7, v1

    const/16 v1, 0x12

    filled-new-array {v6, v1}, [I

    move-result-object v2

    aput-object v2, v7, v6

    const/16 v2, 0x13

    filled-new-array {v1, v2}, [I

    move-result-object v3

    aput-object v3, v7, v1

    const/16 v1, 0x14

    filled-new-array {v2, v1}, [I

    move-result-object v3

    aput-object v3, v7, v2

    aput-object v5, v7, v1

    .line 906
    sput-object v7, Lwq/facemask/LivePreview;->HAND_EDGES:[[I

    .line 915
    sget-object v1, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 916
    sget-object v1, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setDither(Z)V

    .line 917
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 918
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 919
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    const v2, -0xff1a01

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 920
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 921
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 922
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    const v2, -0xe8bc

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 923
    sget-object v1, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 924
    sget-object v1, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 925
    sget-object v1, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    const v2, -0xff0078

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 926
    sget-object v1, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 927
    sget-object v0, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 928
    sget-object v0, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 929
    sget-object v0, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    const v1, -0x33ff0078    # -3.3816096E7f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 930
    return-void
.end method

.method private constructor <init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;IIZ)V
    .registers 11

    .line 217
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    .line 88
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 93
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;

    .line 101
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    .line 105
    const/4 v0, 0x2

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    .line 113
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    .line 119
    nop

    .line 120
    new-instance v0, Lwq/facemask/LivePreview$1;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$1;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    .line 130
    new-instance v0, Lwq/facemask/LivePreview$2;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$2;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    .line 141
    new-instance v0, Lwq/facemask/LivePreview$3;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$3;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->showRunnable:Ljava/lang/Runnable;

    .line 166
    new-instance v0, Lwq/facemask/LivePreview$4;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$4;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->gateRunnable:Ljava/lang/Runnable;

    .line 172
    new-instance v0, Lwq/facemask/LivePreview$5;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$5;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->switchHideRunnable:Ljava/lang/Runnable;

    .line 182
    iput-boolean v1, p0, Lwq/facemask/LivePreview;->showLayer:Z

    .line 183
    iput-boolean v1, p0, Lwq/facemask/LivePreview;->running:Z

    .line 204
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lwq/facemask/LivePreview;->lastSampledTimestamp:J

    .line 213
    iput-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 219
    iput-object p1, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    .line 220
    iput-object p3, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 221
    iput v1, p0, Lwq/facemask/LivePreview;->configVersion:I

    .line 222
    iput-boolean p6, p0, Lwq/facemask/LivePreview;->showLayer:Z

    .line 223
    iput p4, p0, Lwq/facemask/LivePreview;->size:I

    .line 224
    iput p5, p0, Lwq/facemask/LivePreview;->intervalMs:I

    .line 225
    nop

    .line 226
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    instance-of p3, p3, Landroid/view/ViewGroup;

    const/4 p4, 0x0

    if-eqz p3, :cond_7b

    .line 227
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_7c

    .line 226
    :cond_7b
    move-object p1, p4

    .line 229
    :goto_7c
    if-eqz p1, :cond_7f

    move-object p2, p1

    :cond_7f
    iput-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    .line 230
    iget-object p1, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    iget p2, p0, Lwq/facemask/LivePreview;->size:I

    iget p3, p0, Lwq/facemask/LivePreview;->size:I

    sget-object p5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, p5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    const/4 p3, 0x0

    aput-object p2, p1, p3

    .line 231
    iget-object p1, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    iget p2, p0, Lwq/facemask/LivePreview;->size:I

    iget p5, p0, Lwq/facemask/LivePreview;->size:I

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p5, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    aput-object p2, p1, v1

    .line 233
    new-instance p1, Landroid/widget/ImageView;

    iget-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    .line 234
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 235
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 236
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 237
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 238
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    if-eqz p6, :cond_cb

    sget-boolean p2, Lwq/facemask/LivePreview;->cameraAllowed:Z

    if-eqz p2, :cond_cb

    .line 239
    const/4 p2, 0x0

    goto :goto_cc

    :cond_cb
    const/4 p2, 0x4

    .line 238
    :goto_cc
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 240
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p2, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    new-instance p5, Landroid/widget/FrameLayout$LayoutParams;

    .line 241
    const/4 p6, -0x1

    invoke-direct {p5, p6, p6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 240
    invoke-virtual {p1, p2, p5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->bringToFront()V

    .line 246
    new-instance p1, Landroid/view/View;

    iget-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    .line 247
    iget-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {p1, p6}, Landroid/view/View;->setBackgroundColor(I)V

    .line 248
    iget-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 249
    iget-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/View;->setClickable(Z)V

    .line 250
    iget-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/View;->setFocusable(Z)V

    .line 251
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p5, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 252
    invoke-direct {v0, p6, p6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 251
    invoke-virtual {p1, p5, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    new-instance p1, Landroid/widget/TextView;

    iget-object p5, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p5}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p5

    invoke-direct {p1, p5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    .line 254
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/high16 p5, 0x41400000    # 12.0f

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 255
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p1, p6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 256
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/high16 p5, 0x3f800000    # 1.0f

    const/high16 v0, -0x1000000

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual {p1, v2, p2, p5, v0}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 257
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/high16 p2, 0x73000000

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 258
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x40a00000    # 5.0f

    mul-float p1, p1, p2

    const/high16 p2, 0x3f000000    # 0.5f

    add-float/2addr p1, p2

    float-to-int p1, p1

    .line 259
    iget-object p2, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p2, p1, p1, p1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 260
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 261
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 262
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 263
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p3, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    new-instance p5, Landroid/widget/FrameLayout$LayoutParams;

    .line 264
    nop

    .line 265
    const v0, 0x800033

    const/4 v2, -0x2

    invoke-direct {p5, p6, v2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 263
    invoke-virtual {p1, p3, p5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 266
    new-instance p1, Lwq/facemask/FruitNinjaView;

    iget-object p3, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p1, p3}, Lwq/facemask/FruitNinjaView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->fruitNinja:Lwq/facemask/FruitNinjaView;

    .line 267
    iget-object p1, p0, Lwq/facemask/LivePreview;->fruitNinja:Lwq/facemask/FruitNinjaView;

    invoke-virtual {p1, p2}, Lwq/facemask/FruitNinjaView;->setVisibility(I)V

    .line 268
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p2, p0, Lwq/facemask/LivePreview;->fruitNinja:Lwq/facemask/FruitNinjaView;

    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    .line 269
    invoke-direct {p3, p6, p6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 268
    invoke-virtual {p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->bringToFront()V

    .line 276
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p2, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 277
    invoke-direct {p0}, Lwq/facemask/LivePreview;->layoutSquare()V

    .line 279
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lwq/facemask/LivePreview$GestureWorker;

    invoke-direct {p2, p0, p4}, Lwq/facemask/LivePreview$GestureWorker;-><init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$GestureWorker;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->gestureWorker:Ljava/lang/Thread;

    .line 280
    iget-object p1, p0, Lwq/facemask/LivePreview;->gestureWorker:Ljava/lang/Thread;

    const-string p2, "facemask-gesture"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 281
    iget-object p1, p0, Lwq/facemask/LivePreview;->gestureWorker:Ljava/lang/Thread;

    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 282
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lwq/facemask/LivePreview$Worker;

    invoke-direct {p2, p0, p4}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    .line 283
    iget-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    const-string p2, "facemask-preview"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 284
    iget-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 285
    iget-object p1, p0, Lwq/facemask/LivePreview;->gestureWorker:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 286
    iget-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 287
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 290
    invoke-direct {p0}, Lwq/facemask/LivePreview;->layoutSquare()V

    return-void
.end method

.method static synthetic access$1(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 654
    invoke-direct {p0}, Lwq/facemask/LivePreview;->detach()V

    return-void
.end method

.method static synthetic access$10(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 182
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->showLayer:Z

    return p0
.end method

.method static synthetic access$11()Z
    .registers 1

    .line 78
    sget-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    return v0
.end method

.method static synthetic access$12(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;
    .registers 1

    .line 82
    iget-object p0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$13(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 116
    iput-object p1, p0, Lwq/facemask/LivePreview;->displayedFrame:Landroid/graphics/Bitmap;

    return-void
.end method

.method static synthetic access$14(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 595
    invoke-direct {p0}, Lwq/facemask/LivePreview;->applyGate()V

    return-void
.end method

.method static synthetic access$15(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 415
    invoke-direct {p0}, Lwq/facemask/LivePreview;->hideForSwitch()V

    return-void
.end method

.method static synthetic access$16(Lwq/facemask/LivePreview;)I
    .registers 1

    .line 96
    iget p0, p0, Lwq/facemask/LivePreview;->size:I

    return p0
.end method

.method static synthetic access$17(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V
    .registers 2

    .line 180
    iput-object p1, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    return-void
.end method

.method static synthetic access$18(Lwq/facemask/LivePreview;)Ljava/lang/Object;
    .registers 1

    .line 101
    iget-object p0, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$19(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;
    .registers 1

    .line 105
    iget-object p0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$2(Lwq/facemask/LivePreview;)Ljava/lang/Object;
    .registers 1

    .line 113
    iget-object p0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$20(Lwq/facemask/LivePreview;)Landroid/os/Handler;
    .registers 1

    .line 87
    iget-object p0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$21(Lwq/facemask/LivePreview;)Ljava/lang/Object;
    .registers 1

    .line 93
    iget-object p0, p0, Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$22(Lwq/facemask/LivePreview;)I
    .registers 1

    .line 91
    iget p0, p0, Lwq/facemask/LivePreview;->configVersion:I

    return p0
.end method

.method static synthetic access$23(Lwq/facemask/LivePreview;)Ljava/lang/String;
    .registers 1

    .line 90
    iget-object p0, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$24(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 95
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->configFailed:Z

    return-void
.end method

.method static synthetic access$25(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;
    .registers 1

    .line 88
    iget-object p0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    return-object p0
.end method

.method static synthetic access$26(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 194
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->busy:Z

    return-void
.end method

.method static synthetic access$27(Lwq/facemask/LivePreview;)I
    .registers 1

    .line 198
    iget p0, p0, Lwq/facemask/LivePreview;->switchGeneration:I

    return p0
.end method

.method static synthetic access$28(Lwq/facemask/LivePreview;[IJ)Z
    .registers 4

    .line 685
    invoke-direct {p0, p1, p2, p3}, Lwq/facemask/LivePreview;->offerGestureFrame([IJ)Z

    move-result p0

    return p0
.end method

.method static synthetic access$29(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 937
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$3(Lwq/facemask/LivePreview;)Landroid/graphics/Bitmap;
    .registers 1

    .line 114
    iget-object p0, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$30(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 964
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->drawHandDots(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$31(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 712
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$32(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 208
    iget-wide v0, p0, Lwq/facemask/LivePreview;->processed:J

    return-wide v0
.end method

.method static synthetic access$33(Lwq/facemask/LivePreview;J)V
    .registers 3

    .line 208
    iput-wide p1, p0, Lwq/facemask/LivePreview;->processed:J

    return-void
.end method

.method static synthetic access$34(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 209
    iget-wide v0, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-wide v0
.end method

.method static synthetic access$35(Lwq/facemask/LivePreview;J)V
    .registers 3

    .line 209
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-void
.end method

.method static synthetic access$36(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 183
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->running:Z

    return-void
.end method

.method static synthetic access$37(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;
    .registers 1

    .line 130
    iget-object p0, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$38(Lwq/facemask/LivePreview;)[I
    .registers 1

    .line 102
    iget-object p0, p0, Lwq/facemask/LivePreview;->gestureScratch:[I

    return-object p0
.end method

.method static synthetic access$39(Lwq/facemask/LivePreview;[I)V
    .registers 2

    .line 102
    iput-object p1, p0, Lwq/facemask/LivePreview;->gestureScratch:[I

    return-void
.end method

.method static synthetic access$4(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 114
    iput-object p1, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    return-void
.end method

.method static synthetic access$40(Lwq/facemask/LivePreview;[I)V
    .registers 2

    .line 103
    iput-object p1, p0, Lwq/facemask/LivePreview;->gesturePending:[I

    return-void
.end method

.method static synthetic access$41(Lwq/facemask/LivePreview;)[I
    .registers 1

    .line 103
    iget-object p0, p0, Lwq/facemask/LivePreview;->gesturePending:[I

    return-object p0
.end method

.method static synthetic access$42(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 591
    invoke-direct {p0}, Lwq/facemask/LivePreview;->fruitNinjaWanted()Z

    move-result p0

    return p0
.end method

.method static synthetic access$43(Lwq/facemask/LivePreview;)Landroid/view/ViewGroup;
    .registers 1

    .line 81
    iget-object p0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$44(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 104
    iget-wide v0, p0, Lwq/facemask/LivePreview;->gesturePendingStampMs:J

    return-wide v0
.end method

.method static synthetic access$5(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 117
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    return-void
.end method

.method static synthetic access$6(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 183
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->running:Z

    return p0
.end method

.method static synthetic access$7(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 193
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->suspended:Z

    return p0
.end method

.method static synthetic access$8(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 196
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->switching:Z

    return p0
.end method

.method static synthetic access$9(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 751
    invoke-direct {p0}, Lwq/facemask/LivePreview;->updateOverlays()V

    return-void
.end method

.method private acquireBuffer()Landroid/graphics/Bitmap;
    .registers 6

    .line 729
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    array-length v1, v1

    if-lt v0, v1, :cond_8

    .line 743
    const/4 v0, 0x0

    return-object v0

    .line 730
    :cond_8
    iget v1, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    add-int/2addr v1, v0

    iget-object v2, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    array-length v2, v2

    rem-int/2addr v1, v2

    .line 731
    iget-object v2, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v1

    .line 732
    if-eqz v2, :cond_36

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_36

    iget-object v3, p0, Lwq/facemask/LivePreview;->displayedFrame:Landroid/graphics/Bitmap;

    if-ne v2, v3, :cond_20

    .line 733
    goto :goto_36

    .line 735
    :cond_20
    iget-object v3, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    monitor-enter v3

    .line 736
    :try_start_23
    iget-object v4, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    if-ne v2, v4, :cond_29

    .line 737
    monitor-exit v3

    goto :goto_36

    .line 735
    :cond_29
    monitor-exit v3
    :try_end_2a
    .catchall {:try_start_23 .. :try_end_2a} :catchall_33

    .line 740
    add-int/lit8 v1, v1, 0x1

    iget-object v0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    array-length v0, v0

    rem-int/2addr v1, v0

    iput v1, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    .line 741
    return-object v2

    .line 735
    :catchall_33
    move-exception v0

    :try_start_34
    monitor-exit v3
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    throw v0

    .line 729
    :cond_36
    :goto_36
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method private applyGate()V
    .registers 4

    .line 596
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->showLayer:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    sget-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    if-eqz v0, :cond_17

    iget-boolean v0, p0, Lwq/facemask/LivePreview;->suspended:Z

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lwq/facemask/LivePreview;->switching:Z

    if-nez v0, :cond_17

    .line 597
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 598
    goto :goto_23

    .line 599
    :cond_17
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 600
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 602
    :goto_23
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->fruitNinjaEnabled:Z

    if-eqz v0, :cond_2c

    iget-boolean v0, p0, Lwq/facemask/LivePreview;->suspended:Z

    if-nez v0, :cond_2c

    const/4 v1, 0x1

    .line 603
    :cond_2c
    iget-object v0, p0, Lwq/facemask/LivePreview;->fruitNinja:Lwq/facemask/FruitNinjaView;

    if-eqz v0, :cond_35

    .line 604
    iget-object v0, p0, Lwq/facemask/LivePreview;->fruitNinja:Lwq/facemask/FruitNinjaView;

    invoke-virtual {v0, v1}, Lwq/facemask/FruitNinjaView;->setActive(Z)V

    .line 606
    :cond_35
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->suspended:Z

    if-eqz v0, :cond_47

    .line 607
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 608
    iget-object v0, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 609
    goto :goto_4a

    .line 613
    :cond_47
    invoke-direct {p0}, Lwq/facemask/LivePreview;->updateOverlays()V

    .line 615
    :goto_4a
    return-void
.end method

.method public static beginCameraSwitch(Z)V
    .registers 6

    .line 389
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 390
    if-eqz v0, :cond_5e

    iget-boolean v1, v0, Lwq/facemask/LivePreview;->running:Z

    if-eqz v1, :cond_5e

    iget-boolean v1, v0, Lwq/facemask/LivePreview;->suspended:Z

    if-eqz v1, :cond_d

    goto :goto_5e

    .line 393
    :cond_d
    iget v1, v0, Lwq/facemask/LivePreview;->switchGeneration:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v0, Lwq/facemask/LivePreview;->switchGeneration:I

    .line 394
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iput-wide v3, v0, Lwq/facemask/LivePreview;->switchStartedAt:J

    .line 395
    const-wide/16 v3, 0x0

    iput-wide v3, v0, Lwq/facemask/LivePreview;->switchReadyAt:J

    .line 396
    if-eqz p0, :cond_22

    .line 397
    const-wide/16 v3, 0x384

    goto :goto_24

    :cond_22
    const-wide/16 v3, 0x118

    .line 396
    :goto_24
    iput-wide v3, v0, Lwq/facemask/LivePreview;->switchMinHiddenMs:J

    .line 398
    invoke-direct {v0}, Lwq/facemask/LivePreview;->textureTimestamp()J

    move-result-wide v3

    iput-wide v3, v0, Lwq/facemask/LivePreview;->switchBaselineTimestamp:J

    .line 399
    const-wide/16 v3, -0x1

    iput-wide v3, v0, Lwq/facemask/LivePreview;->lastSampledTimestamp:J

    .line 400
    iget-object p0, v0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {p0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 401
    const/4 p0, 0x0

    iput-boolean p0, v0, Lwq/facemask/LivePreview;->busy:Z

    .line 402
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 403
    invoke-static {}, Lwq/facemask/TrackSignals;->clearGesture()V

    .line 404
    invoke-static {}, Lwq/facemask/TrackSignals;->clearHand()V

    .line 405
    iput-boolean v2, v0, Lwq/facemask/LivePreview;->switching:Z

    .line 406
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne p0, v1, :cond_51

    .line 407
    invoke-direct {v0}, Lwq/facemask/LivePreview;->hideForSwitch()V

    .line 408
    goto :goto_58

    .line 409
    :cond_51
    iget-object p0, v0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v0, v0, Lwq/facemask/LivePreview;->switchHideRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 411
    :goto_58
    const-string p0, "preview: camera switch begin"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 412
    return-void

    .line 391
    :cond_5e
    :goto_5e
    return-void
.end method

.method private detach()V
    .registers 5

    .line 655
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->detached:Z

    if-eqz v0, :cond_5

    .line 656
    return-void

    .line 658
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->detached:Z

    .line 659
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 660
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 661
    iput-object v1, p0, Lwq/facemask/LivePreview;->displayedFrame:Landroid/graphics/Bitmap;

    .line 662
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 663
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 664
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 665
    iget-object v0, p0, Lwq/facemask/LivePreview;->fruitNinja:Lwq/facemask/FruitNinjaView;

    const/4 v2, 0x0

    if-eqz v0, :cond_3d

    .line 666
    iget-object v0, p0, Lwq/facemask/LivePreview;->fruitNinja:Lwq/facemask/FruitNinjaView;

    invoke-virtual {v0, v2}, Lwq/facemask/FruitNinjaView;->setActive(Z)V

    .line 667
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v3, p0, Lwq/facemask/LivePreview;->fruitNinja:Lwq/facemask/FruitNinjaView;

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 669
    :cond_3d
    iget-object v0, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_48

    .line 670
    iget-object v0, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 671
    iput-object v1, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 673
    :cond_48
    iget-object v0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    monitor-enter v0

    .line 674
    :try_start_4b
    iput-object v1, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    .line 675
    iput-boolean v2, p0, Lwq/facemask/LivePreview;->showPosted:Z

    .line 673
    monitor-exit v0

    .line 677
    return-void

    .line 673
    :catchall_51
    move-exception v1

    monitor-exit v0
    :try_end_53
    .catchall {:try_start_4b .. :try_end_53} :catchall_51

    throw v1
.end method

.method private drawHandDots(Landroid/graphics/Bitmap;)V
    .registers 14

    .line 965
    invoke-static {}, Lwq/facemask/TrackSignals;->hudEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    .line 966
    return-void

    .line 968
    :cond_7
    invoke-static {}, Lwq/facemask/TrackSignals;->handLandmarks()[F

    move-result-object v0

    .line 969
    if-eqz v0, :cond_a8

    array-length v1, v0

    const/16 v2, 0x2a

    if-ge v1, v2, :cond_14

    goto/16 :goto_a8

    .line 972
    :cond_14
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 973
    iget p1, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float p1, p1

    const/high16 v1, 0x42b40000    # 90.0f

    div-float/2addr p1, v1

    const/high16 v1, 0x40200000    # 2.5f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 974
    sget-object v1, Lwq/facemask/LivePreview;->HAND_EDGES:[[I

    array-length v2, v1

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_2a
    const/4 v4, 0x1

    if-lt v10, v2, :cond_6c

    .line 981
    nop

    :goto_2e
    const/16 v1, 0x15

    if-lt v9, v1, :cond_33

    .line 989
    return-void

    .line 982
    :cond_33
    mul-int/lit8 v1, v9, 0x2

    aget v2, v0, v1

    iget v5, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v5, v5

    mul-float v2, v2, v5

    .line 983
    add-int/2addr v1, v4

    aget v1, v0, v1

    iget v5, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v5, v5

    mul-float v1, v1, v5

    .line 984
    const/4 v5, 0x0

    cmpg-float v6, v2, v5

    if-ltz v6, :cond_69

    cmpg-float v5, v1, v5

    if-ltz v5, :cond_69

    iget v5, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v5, v5

    cmpl-float v5, v2, v5

    if-gez v5, :cond_69

    iget v5, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v5, v5

    cmpl-float v5, v1, v5

    if-ltz v5, :cond_5c

    .line 985
    goto :goto_69

    .line 987
    :cond_5c
    if-nez v9, :cond_63

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float v5, v5, p1

    goto :goto_64

    :cond_63
    move v5, p1

    :goto_64
    sget-object v6, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v3, v2, v1, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 981
    :cond_69
    :goto_69
    add-int/lit8 v9, v9, 0x1

    goto :goto_2e

    .line 974
    :cond_6c
    aget-object v5, v1, v10

    .line 975
    aget v6, v5, v9

    mul-int/lit8 v6, v6, 0x2

    aget v6, v0, v6

    iget v7, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v7, v7

    mul-float v6, v6, v7

    .line 976
    aget v7, v5, v9

    mul-int/lit8 v7, v7, 0x2

    add-int/2addr v7, v4

    aget v7, v0, v7

    iget v8, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v8, v8

    mul-float v7, v7, v8

    .line 977
    aget v8, v5, v4

    mul-int/lit8 v8, v8, 0x2

    aget v8, v0, v8

    iget v11, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v11, v11

    mul-float v8, v8, v11

    .line 978
    aget v5, v5, v4

    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v4

    aget v4, v0, v5

    iget v5, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v5, v5

    mul-float v4, v4, v5

    .line 979
    move v5, v7

    move v7, v4

    move v4, v6

    move v6, v8

    sget-object v8, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 974
    add-int/lit8 v10, v10, 0x1

    goto :goto_2a

    .line 970
    :cond_a8
    :goto_a8
    return-void
.end method

.method private drawTrace(Landroid/graphics/Bitmap;)V
    .registers 10

    .line 938
    invoke-static {}, Lwq/facemask/LandmarkTrace;->snapshot()[F

    move-result-object v0

    .line 939
    if-eqz v0, :cond_62

    array-length v1, v0

    if-nez v1, :cond_a

    goto :goto_62

    .line 942
    :cond_a
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 943
    iget p1, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float p1, p1

    const/high16 v2, 0x43000000    # 128.0f

    div-float/2addr p1, v2

    const/high16 v2, 0x3fa00000    # 1.25f

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 944
    const/4 v2, 0x0

    :goto_1c
    add-int/lit8 v3, v2, 0x1

    array-length v4, v0

    if-lt v3, v4, :cond_22

    .line 954
    return-void

    .line 945
    :cond_22
    div-int/lit8 v4, v2, 0x2

    .line 946
    aget v5, v0, v2

    iget v6, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v6, v6

    mul-float v5, v5, v6

    .line 947
    aget v3, v0, v3

    iget v6, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v6, v6

    mul-float v3, v3, v6

    .line 948
    const/4 v6, 0x0

    cmpg-float v7, v5, v6

    if-ltz v7, :cond_5f

    cmpg-float v6, v3, v6

    if-ltz v6, :cond_5f

    iget v6, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v6, v6

    cmpl-float v6, v5, v6

    if-gez v6, :cond_5f

    iget v6, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v6, v6

    cmpl-float v6, v3, v6

    if-ltz v6, :cond_4a

    .line 949
    goto :goto_5f

    .line 951
    :cond_4a
    const/16 v6, 0x1d4

    if-lt v4, v6, :cond_54

    const v7, 0x3fe66666    # 1.8f

    mul-float v7, v7, p1

    goto :goto_55

    :cond_54
    move v7, p1

    .line 952
    :goto_55
    if-lt v4, v6, :cond_5a

    sget-object v4, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    goto :goto_5c

    :cond_5a
    sget-object v4, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    .line 951
    :goto_5c
    invoke-virtual {v1, v5, v3, v7, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 944
    :cond_5f
    :goto_5f
    add-int/lit8 v2, v2, 0x2

    goto :goto_1c

    .line 940
    :cond_62
    :goto_62
    return-void
.end method

.method private frameStamp(J)J
    .registers 11

    .line 1005
    const-wide/16 v0, 0x0

    :try_start_2
    iget-object v2, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v2}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v2

    .line 1006
    if-eqz v2, :cond_53

    .line 1007
    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v2

    .line 1008
    cmp-long v4, v2, v0

    if-lez v4, :cond_53

    .line 1009
    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    .line 1010
    sub-long v2, p1, v2

    .line 1011
    cmp-long v4, v2, v0

    if-ltz v4, :cond_53

    const-wide/16 v4, 0x190

    cmp-long v6, v2, v4

    if-gtz v6, :cond_53

    .line 1012
    iget-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v6, v4, v0

    if-gez v6, :cond_2b

    .line 1013
    iput-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 1014
    goto :goto_36

    .line 1015
    :cond_2b
    iget-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    iget-wide v6, p0, Lwq/facemask/LivePreview;->latencyMs:J

    sub-long/2addr v2, v6

    const-wide/16 v6, 0x8

    div-long/2addr v2, v6

    add-long/2addr v4, v2

    iput-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 1017
    :goto_36
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v4, v2, v0

    if-gez v4, :cond_3f

    .line 1018
    iput-wide v0, p0, Lwq/facemask/LivePreview;->latencyMs:J

    goto :goto_4a

    .line 1019
    :cond_3f
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    const-wide/16 v4, 0x12c

    cmp-long v6, v2, v4

    if-lez v6, :cond_4a

    .line 1020
    iput-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J
    :try_end_49
    .catchall {:try_start_2 .. :try_end_49} :catchall_4b

    .line 1025
    goto :goto_53

    .line 1019
    :cond_4a
    :goto_4a
    goto :goto_53

    .line 1025
    :catchall_4b
    move-exception v2

    .line 1026
    const-string v3, "facemask-preview"

    const-string v4, "timestamp"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1028
    :cond_53
    :goto_53
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_5c

    iget-wide v0, p0, Lwq/facemask/LivePreview;->latencyMs:J

    sub-long/2addr p1, v0

    .line 1029
    :cond_5c
    iget-wide v0, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    cmp-long v2, p1, v0

    if-gtz v2, :cond_67

    .line 1030
    iget-wide p1, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    .line 1032
    :cond_67
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    .line 1033
    return-wide p1
.end method

.method private fruitNinjaWanted()Z
    .registers 2

    .line 592
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->fruitNinjaEnabled:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lwq/facemask/LivePreview;->suspended:Z

    if-nez v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method private handleSwitchFrame()V
    .registers 15

    .line 444
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 445
    iget-wide v2, p0, Lwq/facemask/LivePreview;->switchStartedAt:J

    sub-long v2, v0, v2

    .line 446
    invoke-direct {p0}, Lwq/facemask/LivePreview;->textureTimestamp()J

    move-result-wide v4

    .line 447
    iget-wide v6, p0, Lwq/facemask/LivePreview;->switchReadyAt:J

    const/4 v8, 0x1

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    cmp-long v12, v6, v10

    if-nez v12, :cond_3b

    .line 448
    cmp-long v6, v4, v10

    if-lez v6, :cond_22

    iget-wide v6, p0, Lwq/facemask/LivePreview;->switchBaselineTimestamp:J

    cmp-long v12, v4, v6

    if-eqz v12, :cond_22

    const/4 v6, 0x1

    goto :goto_23

    :cond_22
    const/4 v6, 0x0

    .line 449
    :goto_23
    if-nez v6, :cond_2b

    const-wide/16 v12, 0x1f4

    cmp-long v7, v2, v12

    if-ltz v7, :cond_3b

    .line 450
    :cond_2b
    iput-wide v0, p0, Lwq/facemask/LivePreview;->switchReadyAt:J

    .line 451
    if-eqz v6, :cond_31

    .line 454
    iput-wide v4, p0, Lwq/facemask/LivePreview;->switchBaselineTimestamp:J

    .line 456
    :cond_31
    if-eqz v6, :cond_36

    .line 457
    const-string v6, "preview: camera switch fresh frame"

    goto :goto_38

    .line 458
    :cond_36
    const-string v6, "preview: camera switch fallback settle"

    .line 456
    :goto_38
    invoke-static {v6}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 461
    :cond_3b
    iget-wide v6, p0, Lwq/facemask/LivePreview;->switchReadyAt:J

    cmp-long v12, v6, v10

    if-eqz v12, :cond_51

    .line 462
    iget-wide v6, p0, Lwq/facemask/LivePreview;->switchReadyAt:J

    sub-long/2addr v0, v6

    const-wide/16 v6, 0x104

    cmp-long v12, v0, v6

    if-ltz v12, :cond_51

    .line 463
    iget-wide v0, p0, Lwq/facemask/LivePreview;->switchMinHiddenMs:J

    .line 461
    cmp-long v6, v2, v0

    if-ltz v6, :cond_51

    goto :goto_52

    :cond_51
    const/4 v8, 0x0

    .line 464
    :goto_52
    const-wide/16 v0, 0x9c4

    cmp-long v6, v2, v0

    if-gez v6, :cond_66

    .line 465
    if-nez v8, :cond_5b

    .line 466
    return-void

    .line 468
    :cond_5b
    cmp-long v0, v4, v10

    if-lez v0, :cond_66

    iget-wide v0, p0, Lwq/facemask/LivePreview;->switchBaselineTimestamp:J

    cmp-long v2, v4, v0

    if-nez v2, :cond_66

    .line 471
    return-void

    .line 474
    :cond_66
    iput-boolean v9, p0, Lwq/facemask/LivePreview;->switching:Z

    .line 475
    invoke-direct {p0}, Lwq/facemask/LivePreview;->applyGate()V

    .line 476
    const-string v0, "preview: camera switch done"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 477
    return-void
.end method

.method private hideForSwitch()V
    .registers 3

    .line 416
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    if-eqz v0, :cond_29

    iget-boolean v0, p0, Lwq/facemask/LivePreview;->switching:Z

    if-nez v0, :cond_9

    goto :goto_29

    .line 419
    :cond_9
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 420
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 421
    iput-object v1, p0, Lwq/facemask/LivePreview;->displayedFrame:Landroid/graphics/Bitmap;

    .line 422
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 423
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 424
    iget-object v0, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 425
    return-void

    .line 417
    :cond_29
    :goto_29
    return-void
.end method

.method public static declared-synchronized isRunning()Z
    .registers 2

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 623
    :try_start_3
    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 624
    if-eqz v1, :cond_e

    iget-boolean v1, v1, Lwq/facemask/LivePreview;->running:Z
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_11

    if-eqz v1, :cond_e

    monitor-exit v0

    const/4 v0, 0x1

    return v0

    :cond_e
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 622
    :catchall_11
    move-exception v1

    :try_start_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_11

    throw v1
.end method

.method private layoutSquare()V
    .registers 5

    .line 291
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    .line 292
    iget-object v1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    .line 293
    if-lez v0, :cond_3c

    if-gtz v1, :cond_11

    goto :goto_3c

    .line 296
    :cond_11
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 297
    iget-object v1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 298
    instance-of v2, v1, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_3b

    .line 299
    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 300
    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/16 v3, 0x11

    if-ne v2, v0, :cond_30

    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v2, v0, :cond_30

    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v2, v3, :cond_30

    .line 301
    return-void

    .line 303
    :cond_30
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 304
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 305
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 306
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    :cond_3b
    return-void

    .line 294
    :cond_3c
    :goto_3c
    return-void
.end method

.method private offerGestureFrame([IJ)Z
    .registers 8

    .line 686
    const/4 v0, 0x0

    if-eqz p1, :cond_62

    array-length v1, p1

    iget v2, p0, Lwq/facemask/LivePreview;->size:I

    iget v3, p0, Lwq/facemask/LivePreview;->size:I

    mul-int v2, v2, v3

    if-ge v1, v2, :cond_d

    goto :goto_62

    .line 690
    :cond_d
    iget-object v1, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    monitor-enter v1

    .line 691
    :try_start_10
    iget-boolean v2, p0, Lwq/facemask/LivePreview;->running:Z

    if-eqz v2, :cond_5d

    iget-boolean v2, p0, Lwq/facemask/LivePreview;->suspended:Z

    if-nez v2, :cond_5d

    iget-boolean v2, p0, Lwq/facemask/LivePreview;->switching:Z

    if-nez v2, :cond_5d

    .line 692
    invoke-static {}, Lwq/facemask/TrackSignals;->gesturesEnabled()Z

    move-result v2

    if-nez v2, :cond_28

    invoke-direct {p0}, Lwq/facemask/LivePreview;->fruitNinjaWanted()Z

    move-result v2

    if-eqz v2, :cond_5d

    .line 693
    :cond_28
    iget-object v2, p0, Lwq/facemask/LivePreview;->gestureScratch:[I

    if-eqz v2, :cond_5d

    iget-object v2, p0, Lwq/facemask/LivePreview;->gesturePending:[I

    if-eqz v2, :cond_31

    goto :goto_5d

    .line 696
    :cond_31
    iget-object v2, p0, Lwq/facemask/LivePreview;->gestureScratch:[I

    .line 697
    const/4 v3, 0x0

    iput-object v3, p0, Lwq/facemask/LivePreview;->gestureScratch:[I

    .line 690
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_10 .. :try_end_37} :catchall_5f

    .line 699
    iget v1, p0, Lwq/facemask/LivePreview;->size:I

    iget v3, p0, Lwq/facemask/LivePreview;->size:I

    mul-int v1, v1, v3

    invoke-static {p1, v0, v2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 700
    iget-object p1, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    monitor-enter p1

    .line 701
    :try_start_43
    iget-boolean v1, p0, Lwq/facemask/LivePreview;->running:Z

    if-eqz v1, :cond_58

    iget-boolean v1, p0, Lwq/facemask/LivePreview;->switching:Z

    if-eqz v1, :cond_4c

    goto :goto_58

    .line 704
    :cond_4c
    iput-object v2, p0, Lwq/facemask/LivePreview;->gesturePending:[I

    .line 705
    iput-wide p2, p0, Lwq/facemask/LivePreview;->gesturePendingStampMs:J

    .line 706
    iget-object p2, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/Object;->notifyAll()V

    .line 700
    monitor-exit p1

    .line 708
    const/4 p1, 0x1

    return p1

    .line 702
    :cond_58
    :goto_58
    monitor-exit p1

    return v0

    .line 700
    :catchall_5a
    move-exception p2

    monitor-exit p1
    :try_end_5c
    .catchall {:try_start_43 .. :try_end_5c} :catchall_5a

    throw p2

    .line 694
    :cond_5d
    :goto_5d
    :try_start_5d
    monitor-exit v1

    return v0

    .line 690
    :catchall_5f
    move-exception p1

    monitor-exit v1
    :try_end_61
    .catchall {:try_start_5d .. :try_end_61} :catchall_5f

    throw p1

    .line 687
    :cond_62
    :goto_62
    return v0
.end method

.method private postShow(Landroid/graphics/Bitmap;)V
    .registers 3

    .line 713
    iget-object v0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    monitor-enter v0

    .line 714
    :try_start_3
    iput-object p1, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    .line 715
    iget-boolean p1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    if-eqz p1, :cond_b

    .line 716
    monitor-exit v0

    return-void

    .line 718
    :cond_b
    const/4 p1, 0x1

    iput-boolean p1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    .line 713
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_17

    .line 720
    iget-object p1, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lwq/facemask/LivePreview;->showRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 721
    return-void

    .line 713
    :catchall_17
    move-exception p1

    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw p1
.end method

.method public static setCameraAllowed(Z)V
    .registers 2

    .line 484
    sput-boolean p0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 485
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 486
    if-nez v0, :cond_7

    .line 487
    return-void

    .line 489
    :cond_7
    if-nez p0, :cond_c

    .line 490
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 492
    :cond_c
    iget-object p0, v0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v0, v0, Lwq/facemask/LivePreview;->gateRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 493
    return-void
.end method

.method public static declared-synchronized setConfig(Ljava/lang/String;)Z
    .registers 5

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 549
    const/4 v1, 0x0

    if-eqz p0, :cond_29

    :try_start_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_d

    goto :goto_29

    .line 552
    :cond_d
    sget-object v2, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 553
    if-eqz v2, :cond_24

    iget-boolean v3, v2, Lwq/facemask/LivePreview;->running:Z

    if-nez v3, :cond_16

    goto :goto_24

    .line 556
    :cond_16
    invoke-direct {v2, p0}, Lwq/facemask/LivePreview;->updateConfig(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_21

    .line 557
    const-string p0, "preview: config updated"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_21
    .catchall {:try_start_6 .. :try_end_21} :catchall_26

    .line 559
    :cond_21
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 554
    :cond_24
    :goto_24
    monitor-exit v0

    return v1

    .line 548
    :catchall_26
    move-exception p0

    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0

    .line 550
    :cond_29
    :goto_29
    monitor-exit v0

    return v1
.end method

.method public static declared-synchronized setFruitNinja(Z)V
    .registers 4

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 531
    :try_start_3
    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 532
    if-eqz v1, :cond_17

    iget-boolean v2, v1, Lwq/facemask/LivePreview;->running:Z

    if-nez v2, :cond_c

    goto :goto_17

    .line 535
    :cond_c
    iput-boolean p0, v1, Lwq/facemask/LivePreview;->fruitNinjaEnabled:Z

    .line 536
    iget-object p0, v1, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v1, v1, Lwq/facemask/LivePreview;->gateRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_19

    .line 537
    monitor-exit v0

    return-void

    .line 533
    :cond_17
    :goto_17
    monitor-exit v0

    return-void

    .line 530
    :catchall_19
    move-exception p0

    :try_start_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_19

    throw p0
.end method

.method public static setSuspended(Z)V
    .registers 2

    .line 507
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 508
    if-nez v0, :cond_5

    .line 509
    return-void

    .line 511
    :cond_5
    iput-boolean p0, v0, Lwq/facemask/LivePreview;->suspended:Z

    .line 512
    if-nez p0, :cond_c

    .line 515
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 517
    :cond_c
    iget-object p0, v0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v0, v0, Lwq/facemask/LivePreview;->gateRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 518
    return-void
.end method

.method public static setTrace(Z)V
    .registers 1

    .line 522
    invoke-static {p0}, Lwq/facemask/LandmarkTrace;->setEnabled(Z)V

    .line 523
    return-void
.end method

.method private shutdown()V
    .registers 3

    .line 639
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    .line 640
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 641
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 642
    iget-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 643
    iget-object v0, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 644
    iget-object v0, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    monitor-enter v0

    .line 645
    :try_start_18
    iget-object v1, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 644
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_18 .. :try_end_1e} :catchall_2b

    .line 647
    iget-object v0, p0, Lwq/facemask/LivePreview;->gestureWorker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 651
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 652
    return-void

    .line 644
    :catchall_2b
    move-exception v1

    :try_start_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    throw v1
.end method

.method public static declared-synchronized start(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 15

    const-class v1, Lwq/facemask/LivePreview;

    monitor-enter v1

    .line 321
    :try_start_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v0, v2, :cond_11

    .line 322
    const-string p0, "preview must be started on the UI thread"
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_ed

    monitor-exit v1

    return-object p0

    .line 324
    :cond_11
    nop

    .line 325
    nop

    .line 326
    nop

    .line 328
    const/16 v2, 0x28

    const/16 v3, 0x100

    const/4 v4, 0x1

    if-eqz p3, :cond_7b

    .line 329
    :try_start_1b
    const-string v0, ","

    invoke-virtual {p3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 330
    array-length v5, v0

    const/4 v6, 0x0

    if-lez v5, :cond_30

    .line 331
    aget-object v5, v0, v6

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_32

    .line 330
    :cond_30
    const/16 v5, 0x100

    .line 333
    :goto_32
    array-length v7, v0

    if-le v7, v4, :cond_40

    .line 334
    aget-object v7, v0, v4

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    goto :goto_42

    .line 333
    :cond_40
    const/16 v7, 0x28

    .line 336
    :goto_42
    array-length v8, v0

    const/4 v9, 0x2

    if-le v8, v9, :cond_58

    .line 337
    aget-object v0, v0, v9

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3
    :try_end_50
    .catchall {:try_start_1b .. :try_end_50} :catchall_5c

    if-eqz p3, :cond_53

    goto :goto_54

    :cond_53
    const/4 v4, 0x0

    .line 340
    :goto_54
    move v10, v4

    move v3, v5

    move v2, v7

    goto :goto_7c

    .line 336
    :cond_58
    move v3, v5

    move v2, v7

    const/4 v10, 0x1

    goto :goto_7c

    .line 340
    :catchall_5c
    move-exception v0

    .line 341
    :try_start_5d
    const-string v5, "facemask-preview"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "bad preview quality \'"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v6, "\', using defaults"

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v5, p3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 342
    nop

    .line 343
    nop

    .line 344
    const/4 v10, 0x1

    goto :goto_7c

    .line 328
    :cond_7b
    const/4 v10, 0x1

    .line 346
    :goto_7c
    const/16 p3, 0x180

    invoke-static {p3, v3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 v0, 0xa0

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 347
    const/16 p3, 0x64

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 v0, 0x1c

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 348
    sget-object p3, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    if-eqz p3, :cond_be

    sget-object p3, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    iget-boolean p3, p3, Lwq/facemask/LivePreview;->running:Z

    if-eqz p3, :cond_be

    sget-object p3, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    iget-object p3, p3, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    if-ne p3, p0, :cond_be

    .line 352
    sget-object p0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 353
    iput-boolean v10, p0, Lwq/facemask/LivePreview;->showLayer:Z

    .line 354
    if-eqz p2, :cond_b3

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_b3

    .line 355
    invoke-direct {p0, p2}, Lwq/facemask/LivePreview;->updateConfig(Ljava/lang/String;)Z

    .line 357
    :cond_b3
    iget-object p1, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object p0, p0, Lwq/facemask/LivePreview;->gateRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 358
    const-string p0, ""
    :try_end_bc
    .catchall {:try_start_5d .. :try_end_bc} :catchall_ed

    monitor-exit v1

    return-object p0

    .line 360
    :cond_be
    :try_start_be
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_c1
    .catchall {:try_start_be .. :try_end_c1} :catchall_ed

    .line 361
    if-eqz p0, :cond_e9

    if-nez p1, :cond_c6

    goto :goto_e9

    .line 365
    :cond_c6
    :try_start_c6
    new-instance v4, Lwq/facemask/LivePreview;

    .line 366
    nop

    .line 365
    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    invoke-direct/range {v4 .. v10}, Lwq/facemask/LivePreview;-><init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;IIZ)V

    .line 367
    sput-object v4, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 368
    iget-object p0, v4, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {p0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_d6
    .catchall {:try_start_c6 .. :try_end_d6} :catchall_da

    .line 369
    :try_start_d6
    const-string p0, ""
    :try_end_d8
    .catchall {:try_start_d6 .. :try_end_d8} :catchall_ed

    monitor-exit v1

    return-object p0

    .line 370
    :catchall_da
    move-exception v0

    move-object p0, v0

    .line 371
    :try_start_dc
    const-string p1, "facemask-preview"

    const-string p2, "start"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 372
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_e7
    .catchall {:try_start_dc .. :try_end_e7} :catchall_ed

    monitor-exit v1

    return-object p0

    .line 362
    :cond_e9
    :goto_e9
    :try_start_e9
    const-string p0, "camera texture is not ready"
    :try_end_eb
    .catchall {:try_start_e9 .. :try_end_eb} :catchall_ed

    monitor-exit v1

    return-object p0

    .line 320
    :catchall_ed
    move-exception v0

    move-object p0, v0

    :try_start_ef
    monitor-exit v1
    :try_end_f0
    .catchall {:try_start_ef .. :try_end_f0} :catchall_ed

    throw p0
.end method

.method public static declared-synchronized stop()V
    .registers 2

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 618
    :try_start_3
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 619
    monitor-exit v0

    return-void

    .line 617
    :catchall_8
    move-exception v1

    :try_start_9
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw v1
.end method

.method private static stopLocked()V
    .registers 2

    .line 628
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 629
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 632
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 633
    if-eqz v0, :cond_d

    .line 634
    invoke-direct {v0}, Lwq/facemask/LivePreview;->shutdown()V

    .line 636
    :cond_d
    return-void
.end method

.method private textureTimestamp()J
    .registers 6

    .line 429
    const-wide/16 v0, 0x0

    :try_start_2
    iget-object v2, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v2}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v2

    .line 430
    if-eqz v2, :cond_1b

    .line 431
    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0
    :try_end_12
    .catchall {:try_start_2 .. :try_end_12} :catchall_13

    return-wide v0

    .line 433
    :catchall_13
    move-exception v2

    .line 434
    const-string v3, "facemask-preview"

    const-string v4, "timestamp"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 436
    :cond_1b
    return-wide v0
.end method

.method private updateConfig(Ljava/lang/String;)Z
    .registers 5

    .line 568
    const/4 v0, 0x0

    if-eqz p1, :cond_2d

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_2d

    .line 571
    :cond_a
    iget-object v1, p0, Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;

    monitor-enter v1

    .line 572
    :try_start_d
    iget-object v2, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    iget-boolean v2, p0, Lwq/facemask/LivePreview;->configFailed:Z

    if-nez v2, :cond_1b

    .line 573
    monitor-exit v1

    return v0

    .line 575
    :cond_1b
    iput-object p1, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 576
    iget p1, p0, Lwq/facemask/LivePreview;->configVersion:I

    const/4 v2, 0x1

    add-int/2addr p1, v2

    iput p1, p0, Lwq/facemask/LivePreview;->configVersion:I

    .line 577
    iput-boolean v0, p0, Lwq/facemask/LivePreview;->configFailed:Z

    .line 571
    monitor-exit v1
    :try_end_26
    .catchall {:try_start_d .. :try_end_26} :catchall_2a

    .line 579
    invoke-direct {p0}, Lwq/facemask/LivePreview;->wakeWorker()V

    .line 580
    return v2

    .line 571
    :catchall_2a
    move-exception p1

    :try_start_2b
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw p1

    .line 569
    :cond_2d
    :goto_2d
    return v0
.end method

.method private updateOverlays()V
    .registers 4

    .line 752
    invoke-static {}, Lwq/facemask/TrackSignals;->hudEnabled()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_d

    invoke-static {}, Lwq/facemask/TrackSignals;->hudText()Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_d
    move-object v0, v1

    .line 753
    :goto_e
    if-nez v0, :cond_11

    .line 754
    goto :goto_12

    .line 753
    :cond_11
    move-object v1, v0

    .line 756
    :goto_12
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_28

    .line 757
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_4b

    .line 758
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 760
    goto :goto_4b

    .line 761
    :cond_28
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 762
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 764
    :cond_3d
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_4b

    .line 765
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 768
    :cond_4b
    :goto_4b
    invoke-static {}, Lwq/facemask/TrackSignals;->flashAlpha()F

    move-result v0

    .line 769
    iget-object v1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v1

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_66

    .line 770
    iget-object v1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 772
    :cond_66
    return-void
.end method

.method private wakeWorker()V
    .registers 2

    .line 585
    iget-object v0, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    if-eqz v0, :cond_9

    .line 586
    iget-object v0, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 588
    :cond_9
    return-void
.end method


# virtual methods
.method public run()V
    .registers 19

    .line 776
    move-object/from16 v1, p0

    iget-boolean v0, v1, Lwq/facemask/LivePreview;->running:Z

    if-nez v0, :cond_7

    .line 777
    return-void

    .line 779
    :cond_7
    iget-boolean v0, v1, Lwq/facemask/LivePreview;->suspended:Z

    if-eqz v0, :cond_20

    .line 783
    iget-object v0, v1, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_17

    .line 784
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V

    .line 785
    return-void

    .line 787
    :cond_17
    iget-object v0, v1, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v2, v1, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 788
    return-void

    .line 790
    :cond_20
    iget-object v0, v1, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAttachedToWindow()Z

    move-result v0

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_1c8

    iget-object v0, v1, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_34

    goto/16 :goto_1c8

    .line 809
    :cond_34
    iget-wide v4, v1, Lwq/facemask/LivePreview;->surfaceLostAt:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_41

    .line 810
    iput-wide v2, v1, Lwq/facemask/LivePreview;->surfaceLostAt:J

    .line 811
    const-string v0, "preview: camera texture ready again"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 813
    :cond_41
    iget-boolean v0, v1, Lwq/facemask/LivePreview;->switching:Z

    if-eqz v0, :cond_51

    .line 814
    invoke-direct {v1}, Lwq/facemask/LivePreview;->handleSwitchFrame()V

    .line 815
    iget-object v0, v1, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v2, v1, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 816
    return-void

    .line 818
    :cond_51
    iget-boolean v0, v1, Lwq/facemask/LivePreview;->logged:Z

    const-string v4, "facemask-preview"

    const/4 v5, 0x1

    if-nez v0, :cond_d5

    .line 819
    iput-boolean v5, v1, Lwq/facemask/LivePreview;->logged:Z

    .line 820
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "preview: parent="

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 821
    const-string v6, " parentSize="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, v1, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getWidth()I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "x"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v7, v1, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getHeight()I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 822
    const-string v7, " textureSize="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v7, v1, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v7}, Landroid/view/TextureView;->getWidth()I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, v1, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v6}, Landroid/view/TextureView;->getHeight()I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 823
    const-string v6, " sample="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v6, v1, Lwq/facemask/LivePreview;->size:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " interval="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v6, v1, Lwq/facemask/LivePreview;->intervalMs:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "ms"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 820
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 824
    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 825
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 827
    :cond_d5
    iget-boolean v0, v1, Lwq/facemask/LivePreview;->busy:Z

    if-nez v0, :cond_1bf

    iget-object v0, v1, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    if-eqz v0, :cond_1bf

    .line 828
    invoke-direct {v1}, Lwq/facemask/LivePreview;->acquireBuffer()Landroid/graphics/Bitmap;

    move-result-object v7

    .line 831
    if-eqz v7, :cond_1bf

    .line 836
    invoke-direct {v1}, Lwq/facemask/LivePreview;->textureTimestamp()J

    move-result-wide v8

    .line 837
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    .line 838
    cmp-long v0, v8, v2

    if-lez v0, :cond_101

    iget-wide v2, v1, Lwq/facemask/LivePreview;->lastSampledTimestamp:J

    cmp-long v0, v8, v2

    if-nez v0, :cond_101

    .line 839
    iget-wide v2, v1, Lwq/facemask/LivePreview;->lastSampleAt:J

    sub-long v2, v10, v2

    .line 838
    const-wide/16 v12, 0x190

    cmp-long v0, v2, v12

    if-gez v0, :cond_101

    const/4 v0, 0x1

    goto :goto_102

    :cond_101
    const/4 v0, 0x0

    .line 840
    :goto_102
    if-nez v0, :cond_1bf

    .line 841
    nop

    .line 847
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 848
    invoke-direct {v1, v2, v3}, Lwq/facemask/LivePreview;->frameStamp(J)J

    move-result-wide v12

    .line 850
    :try_start_10d
    iget-object v0, v1, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    .line 851
    iget-object v14, v1, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v14}, Landroid/view/TextureView;->getHeight()I

    move-result v14

    .line 852
    if-lez v0, :cond_196

    if-lez v14, :cond_196

    .line 853
    if-ne v0, v14, :cond_132

    .line 857
    iget-object v0, v1, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0, v7}, Landroid/view/TextureView;->getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_12d

    .line 858
    nop

    .line 860
    move-wide/from16 v16, v2

    const/4 v6, 0x1

    goto/16 :goto_1a4

    .line 857
    :cond_12d
    move-wide/from16 v16, v2

    const/4 v14, 0x0

    goto/16 :goto_1a3

    .line 864
    :cond_132
    iget-object v15, v1, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v15, :cond_146

    iget-object v15, v1, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    if-ne v15, v0, :cond_146

    .line 865
    iget-object v15, v1, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    if-eq v15, v14, :cond_157

    .line 866
    :cond_146
    iget-object v15, v1, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v15, :cond_14f

    .line 867
    iget-object v15, v1, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->recycle()V

    .line 869
    :cond_14f
    sget-object v15, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v14, v15}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v15

    iput-object v15, v1, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 871
    :cond_157
    iget-object v15, v1, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    iget-object v5, v1, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v15, v5}, Landroid/view/TextureView;->getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-eqz v5, :cond_192

    .line 872
    invoke-static {v0, v14}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 873
    sub-int/2addr v0, v5

    div-int/lit8 v0, v0, 0x2

    .line 874
    sub-int/2addr v14, v5

    div-int/lit8 v14, v14, 0x2

    .line 875
    new-instance v15, Landroid/graphics/Canvas;

    invoke-direct {v15, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 876
    iget-object v6, v1, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;
    :try_end_172
    .catchall {:try_start_10d .. :try_end_172} :catchall_19a

    .line 877
    move-wide/from16 v16, v2

    :try_start_174
    new-instance v2, Landroid/graphics/Rect;

    add-int v3, v0, v5

    add-int/2addr v5, v14

    invoke-direct {v2, v0, v14, v3, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 878
    new-instance v0, Landroid/graphics/Rect;

    iget v3, v1, Lwq/facemask/LivePreview;->size:I

    iget v5, v1, Lwq/facemask/LivePreview;->size:I
    :try_end_182
    .catchall {:try_start_174 .. :try_end_182} :catchall_190

    const/4 v14, 0x0

    :try_start_183
    invoke-direct {v0, v14, v14, v3, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    sget-object v3, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    .line 876
    invoke-virtual {v15, v6, v2, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_18b
    .catchall {:try_start_183 .. :try_end_18b} :catchall_18e

    .line 879
    nop

    .line 883
    const/4 v6, 0x1

    goto :goto_1a4

    :catchall_18e
    move-exception v0

    goto :goto_19e

    :catchall_190
    move-exception v0

    goto :goto_19d

    .line 871
    :cond_192
    move-wide/from16 v16, v2

    const/4 v14, 0x0

    goto :goto_1a3

    .line 852
    :cond_196
    move-wide/from16 v16, v2

    const/4 v14, 0x0

    goto :goto_1a3

    .line 883
    :catchall_19a
    move-exception v0

    move-wide/from16 v16, v2

    :goto_19d
    const/4 v14, 0x0

    .line 884
    :goto_19e
    const-string v2, "sample"

    invoke-static {v4, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 886
    :goto_1a3
    const/4 v6, 0x0

    :goto_1a4
    if-eqz v6, :cond_1bf

    .line 887
    iput-wide v8, v1, Lwq/facemask/LivePreview;->lastSampledTimestamp:J

    .line 888
    iput-wide v10, v1, Lwq/facemask/LivePreview;->lastSampleAt:J

    .line 889
    iget-object v0, v1, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v6, Lwq/facemask/LivePreview$Frame;

    move-wide v8, v12

    iget v12, v1, Lwq/facemask/LivePreview;->switchGeneration:I

    move-wide/from16 v10, v16

    invoke-direct/range {v6 .. v12}, Lwq/facemask/LivePreview$Frame;-><init>(Landroid/graphics/Bitmap;JJI)V

    invoke-virtual {v0, v6}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1bf

    .line 890
    const/4 v2, 0x1

    iput-boolean v2, v1, Lwq/facemask/LivePreview;->busy:Z

    .line 896
    :cond_1bf
    iget-object v0, v1, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v2, v1, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 897
    return-void

    .line 796
    :cond_1c8
    :goto_1c8
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 797
    iget-wide v6, v1, Lwq/facemask/LivePreview;->surfaceLostAt:J

    cmp-long v0, v6, v2

    if-nez v0, :cond_1da

    .line 798
    iput-wide v4, v1, Lwq/facemask/LivePreview;->surfaceLostAt:J

    .line 799
    const-string v0, "preview: camera texture unavailable, waiting"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    goto :goto_203

    .line 800
    :cond_1da
    iget-wide v2, v1, Lwq/facemask/LivePreview;->surfaceLostAt:J

    sub-long v2, v4, v2

    const-wide/16 v6, 0x1770

    cmp-long v0, v2, v6

    if-lez v0, :cond_203

    .line 801
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "preview: camera texture gone for "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, v1, Lwq/facemask/LivePreview;->surfaceLostAt:J

    sub-long/2addr v4, v2

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 802
    const-string v2, "ms, stopping"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 801
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 803
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V

    .line 804
    return-void

    .line 800
    :cond_203
    :goto_203
    nop

    .line 806
    iget-object v0, v1, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v2, v1, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 807
    return-void
.end method
