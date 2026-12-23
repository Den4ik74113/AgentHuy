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

.field private static final SURFACE_GRACE_MS:J = 0x1770L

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

.field private final texture:Landroid/view/TextureView;

.field private final ui:Landroid/os/Handler;

.field private final view:Landroid/widget/ImageView;

.field private final worker:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 65
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 713
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    .line 714
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    .line 715
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    .line 716
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    .line 717
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    .line 719
    nop

    .line 720
    const/4 v1, 0x2

    new-array v2, v1, [I

    aput v0, v2, v0

    .line 721
    new-array v3, v1, [I

    const/4 v4, 0x5

    aput v4, v3, v0

    .line 722
    nop

    .line 723
    nop

    .line 724
    nop

    .line 725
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

    .line 719
    sput-object v7, Lwq/facemask/LivePreview;->HAND_EDGES:[[I

    .line 728
    sget-object v1, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 729
    sget-object v1, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setDither(Z)V

    .line 730
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 731
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 732
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    const v2, -0xff1a01

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 733
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 734
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 735
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    const v2, -0xe8bc

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 736
    sget-object v1, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 737
    sget-object v1, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 738
    sget-object v1, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    const v2, -0xff0078

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 739
    sget-object v1, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 740
    sget-object v0, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 741
    sget-object v0, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 742
    sget-object v0, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    const v1, -0x33ff0078    # -3.3816096E7f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 743
    return-void
.end method

.method private constructor <init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;IIZ)V
    .registers 11

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    .line 73
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 78
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;

    .line 86
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    .line 90
    const/4 v0, 0x2

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    .line 98
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    .line 104
    nop

    .line 105
    new-instance v0, Lwq/facemask/LivePreview$1;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$1;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    .line 115
    new-instance v0, Lwq/facemask/LivePreview$2;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$2;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    .line 126
    new-instance v0, Lwq/facemask/LivePreview$3;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$3;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->showRunnable:Ljava/lang/Runnable;

    .line 148
    new-instance v0, Lwq/facemask/LivePreview$4;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$4;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->gateRunnable:Ljava/lang/Runnable;

    .line 158
    iput-boolean v1, p0, Lwq/facemask/LivePreview;->showLayer:Z

    .line 159
    iput-boolean v1, p0, Lwq/facemask/LivePreview;->running:Z

    .line 178
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 184
    iput-object p1, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    .line 185
    iput-object p3, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 186
    iput v1, p0, Lwq/facemask/LivePreview;->configVersion:I

    .line 187
    iput-boolean p6, p0, Lwq/facemask/LivePreview;->showLayer:Z

    .line 188
    iput p4, p0, Lwq/facemask/LivePreview;->size:I

    .line 189
    iput p5, p0, Lwq/facemask/LivePreview;->intervalMs:I

    .line 190
    nop

    .line 191
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    instance-of p3, p3, Landroid/view/ViewGroup;

    const/4 p4, 0x0

    if-eqz p3, :cond_72

    .line 192
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_73

    .line 191
    :cond_72
    move-object p1, p4

    .line 194
    :goto_73
    if-eqz p1, :cond_76

    move-object p2, p1

    :cond_76
    iput-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    .line 195
    iget-object p1, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    iget p2, p0, Lwq/facemask/LivePreview;->size:I

    iget p3, p0, Lwq/facemask/LivePreview;->size:I

    sget-object p5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, p5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    const/4 p3, 0x0

    aput-object p2, p1, p3

    .line 196
    iget-object p1, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    iget p2, p0, Lwq/facemask/LivePreview;->size:I

    iget p5, p0, Lwq/facemask/LivePreview;->size:I

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p5, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    aput-object p2, p1, v1

    .line 198
    new-instance p1, Landroid/widget/ImageView;

    iget-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    .line 199
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 200
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 201
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 202
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 203
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    if-eqz p6, :cond_c2

    sget-boolean p2, Lwq/facemask/LivePreview;->cameraAllowed:Z

    if-eqz p2, :cond_c2

    .line 204
    const/4 p2, 0x0

    goto :goto_c3

    :cond_c2
    const/4 p2, 0x4

    .line 203
    :goto_c3
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 205
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p2, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    new-instance p5, Landroid/widget/FrameLayout$LayoutParams;

    .line 206
    const/4 p6, -0x1

    invoke-direct {p5, p6, p6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 205
    invoke-virtual {p1, p2, p5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->bringToFront()V

    .line 211
    new-instance p1, Landroid/view/View;

    iget-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    .line 212
    iget-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {p1, p6}, Landroid/view/View;->setBackgroundColor(I)V

    .line 213
    iget-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 214
    iget-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/View;->setClickable(Z)V

    .line 215
    iget-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/View;->setFocusable(Z)V

    .line 216
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p5, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 217
    invoke-direct {v0, p6, p6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 216
    invoke-virtual {p1, p5, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    new-instance p1, Landroid/widget/TextView;

    iget-object p5, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p5}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p5

    invoke-direct {p1, p5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    .line 219
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/high16 p5, 0x41400000    # 12.0f

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 220
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p1, p6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 221
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/high16 p5, 0x3f800000    # 1.0f

    const/high16 v0, -0x1000000

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual {p1, v2, p2, p5, v0}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 222
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/high16 p2, 0x73000000

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 223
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

    .line 224
    iget-object p2, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p2, p1, p1, p1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 225
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 226
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 227
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 228
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p2, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    .line 229
    nop

    .line 230
    const p5, 0x800033

    const/4 v0, -0x2

    invoke-direct {p3, p6, v0, p5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 228
    invoke-virtual {p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->bringToFront()V

    .line 237
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p2, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 238
    invoke-direct {p0}, Lwq/facemask/LivePreview;->layoutSquare()V

    .line 240
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lwq/facemask/LivePreview$GestureWorker;

    invoke-direct {p2, p0, p4}, Lwq/facemask/LivePreview$GestureWorker;-><init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$GestureWorker;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->gestureWorker:Ljava/lang/Thread;

    .line 241
    iget-object p1, p0, Lwq/facemask/LivePreview;->gestureWorker:Ljava/lang/Thread;

    const-string p2, "facemask-gesture"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 242
    iget-object p1, p0, Lwq/facemask/LivePreview;->gestureWorker:Ljava/lang/Thread;

    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 243
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lwq/facemask/LivePreview$Worker;

    invoke-direct {p2, p0, p4}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    .line 244
    iget-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    const-string p2, "facemask-preview"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 245
    iget-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 246
    iget-object p1, p0, Lwq/facemask/LivePreview;->gestureWorker:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 247
    iget-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 248
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 251
    invoke-direct {p0}, Lwq/facemask/LivePreview;->layoutSquare()V

    return-void
.end method

.method static synthetic access$1(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 489
    invoke-direct {p0}, Lwq/facemask/LivePreview;->detach()V

    return-void
.end method

.method static synthetic access$10()Z
    .registers 1

    .line 65
    sget-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    return v0
.end method

.method static synthetic access$11(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;
    .registers 1

    .line 69
    iget-object p0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$12(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 101
    iput-object p1, p0, Lwq/facemask/LivePreview;->displayedFrame:Landroid/graphics/Bitmap;

    return-void
.end method

.method static synthetic access$13(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 434
    invoke-direct {p0}, Lwq/facemask/LivePreview;->applyGate()V

    return-void
.end method

.method static synthetic access$14(Lwq/facemask/LivePreview;)I
    .registers 1

    .line 81
    iget p0, p0, Lwq/facemask/LivePreview;->size:I

    return p0
.end method

.method static synthetic access$15(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V
    .registers 2

    .line 156
    iput-object p1, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    return-void
.end method

.method static synthetic access$16(Lwq/facemask/LivePreview;)Ljava/lang/Object;
    .registers 1

    .line 86
    iget-object p0, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$17(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;
    .registers 1

    .line 90
    iget-object p0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$18(Lwq/facemask/LivePreview;)Landroid/os/Handler;
    .registers 1

    .line 72
    iget-object p0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$19(Lwq/facemask/LivePreview;)Ljava/lang/Object;
    .registers 1

    .line 78
    iget-object p0, p0, Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$2(Lwq/facemask/LivePreview;)Ljava/lang/Object;
    .registers 1

    .line 98
    iget-object p0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$20(Lwq/facemask/LivePreview;)I
    .registers 1

    .line 76
    iget p0, p0, Lwq/facemask/LivePreview;->configVersion:I

    return p0
.end method

.method static synthetic access$21(Lwq/facemask/LivePreview;)Ljava/lang/String;
    .registers 1

    .line 75
    iget-object p0, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$22(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 80
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->configFailed:Z

    return-void
.end method

.method static synthetic access$23(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;
    .registers 1

    .line 73
    iget-object p0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    return-object p0
.end method

.method static synthetic access$24(Lwq/facemask/LivePreview;[IJ)Z
    .registers 4

    .line 516
    invoke-direct {p0, p1, p2, p3}, Lwq/facemask/LivePreview;->offerGestureFrame([IJ)Z

    move-result p0

    return p0
.end method

.method static synthetic access$25(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 750
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$26(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 777
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->drawHandDots(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$27(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 542
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$28(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 170
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->busy:Z

    return-void
.end method

.method static synthetic access$29(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 173
    iget-wide v0, p0, Lwq/facemask/LivePreview;->processed:J

    return-wide v0
.end method

.method static synthetic access$3(Lwq/facemask/LivePreview;)Landroid/graphics/Bitmap;
    .registers 1

    .line 99
    iget-object p0, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$30(Lwq/facemask/LivePreview;J)V
    .registers 3

    .line 173
    iput-wide p1, p0, Lwq/facemask/LivePreview;->processed:J

    return-void
.end method

.method static synthetic access$31(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 174
    iget-wide v0, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-wide v0
.end method

.method static synthetic access$32(Lwq/facemask/LivePreview;J)V
    .registers 3

    .line 174
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-void
.end method

.method static synthetic access$33(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 159
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->running:Z

    return-void
.end method

.method static synthetic access$34(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;
    .registers 1

    .line 115
    iget-object p0, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$35(Lwq/facemask/LivePreview;)[I
    .registers 1

    .line 87
    iget-object p0, p0, Lwq/facemask/LivePreview;->gestureScratch:[I

    return-object p0
.end method

.method static synthetic access$36(Lwq/facemask/LivePreview;[I)V
    .registers 2

    .line 87
    iput-object p1, p0, Lwq/facemask/LivePreview;->gestureScratch:[I

    return-void
.end method

.method static synthetic access$37(Lwq/facemask/LivePreview;[I)V
    .registers 2

    .line 88
    iput-object p1, p0, Lwq/facemask/LivePreview;->gesturePending:[I

    return-void
.end method

.method static synthetic access$38(Lwq/facemask/LivePreview;)[I
    .registers 1

    .line 88
    iget-object p0, p0, Lwq/facemask/LivePreview;->gesturePending:[I

    return-object p0
.end method

.method static synthetic access$39(Lwq/facemask/LivePreview;)Landroid/view/ViewGroup;
    .registers 1

    .line 68
    iget-object p0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$4(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 99
    iput-object p1, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    return-void
.end method

.method static synthetic access$40(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 89
    iget-wide v0, p0, Lwq/facemask/LivePreview;->gesturePendingStampMs:J

    return-wide v0
.end method

.method static synthetic access$5(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 102
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    return-void
.end method

.method static synthetic access$6(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 159
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->running:Z

    return p0
.end method

.method static synthetic access$7(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 169
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->suspended:Z

    return p0
.end method

.method static synthetic access$8(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 581
    invoke-direct {p0}, Lwq/facemask/LivePreview;->updateOverlays()V

    return-void
.end method

.method static synthetic access$9(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 158
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->showLayer:Z

    return p0
.end method

.method private acquireBuffer()Landroid/graphics/Bitmap;
    .registers 6

    .line 559
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    array-length v1, v1

    if-lt v0, v1, :cond_8

    .line 573
    const/4 v0, 0x0

    return-object v0

    .line 560
    :cond_8
    iget v1, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    add-int/2addr v1, v0

    iget-object v2, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    array-length v2, v2

    rem-int/2addr v1, v2

    .line 561
    iget-object v2, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    aget-object v2, v2, v1

    .line 562
    if-eqz v2, :cond_36

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_36

    iget-object v3, p0, Lwq/facemask/LivePreview;->displayedFrame:Landroid/graphics/Bitmap;

    if-ne v2, v3, :cond_20

    .line 563
    goto :goto_36

    .line 565
    :cond_20
    iget-object v3, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    monitor-enter v3

    .line 566
    :try_start_23
    iget-object v4, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    if-ne v2, v4, :cond_29

    .line 567
    monitor-exit v3

    goto :goto_36

    .line 565
    :cond_29
    monitor-exit v3
    :try_end_2a
    .catchall {:try_start_23 .. :try_end_2a} :catchall_33

    .line 570
    add-int/lit8 v1, v1, 0x1

    iget-object v0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    array-length v0, v0

    rem-int/2addr v1, v0

    iput v1, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    .line 571
    return-object v2

    .line 565
    :catchall_33
    move-exception v0

    :try_start_34
    monitor-exit v3
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    throw v0

    .line 559
    :cond_36
    :goto_36
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method private applyGate()V
    .registers 3

    .line 435
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->showLayer:Z

    if-eqz v0, :cond_13

    sget-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    if-eqz v0, :cond_13

    iget-boolean v0, p0, Lwq/facemask/LivePreview;->suspended:Z

    if-nez v0, :cond_13

    .line 436
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 437
    goto :goto_1f

    .line 438
    :cond_13
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 439
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 441
    :goto_1f
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->suspended:Z

    if-eqz v0, :cond_31

    .line 442
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 443
    iget-object v0, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 444
    goto :goto_34

    .line 448
    :cond_31
    invoke-direct {p0}, Lwq/facemask/LivePreview;->updateOverlays()V

    .line 450
    :goto_34
    return-void
.end method

.method private detach()V
    .registers 4

    .line 490
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->detached:Z

    if-eqz v0, :cond_5

    .line 491
    return-void

    .line 493
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->detached:Z

    .line 494
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 495
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 496
    iput-object v1, p0, Lwq/facemask/LivePreview;->displayedFrame:Landroid/graphics/Bitmap;

    .line 497
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 498
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 499
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 500
    iget-object v0, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_37

    .line 501
    iget-object v0, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 502
    iput-object v1, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 504
    :cond_37
    iget-object v0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    monitor-enter v0

    .line 505
    :try_start_3a
    iput-object v1, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    .line 506
    const/4 v1, 0x0

    iput-boolean v1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    .line 504
    monitor-exit v0

    .line 508
    return-void

    .line 504
    :catchall_41
    move-exception v1

    monitor-exit v0
    :try_end_43
    .catchall {:try_start_3a .. :try_end_43} :catchall_41

    throw v1
.end method

.method private drawHandDots(Landroid/graphics/Bitmap;)V
    .registers 14

    .line 778
    invoke-static {}, Lwq/facemask/TrackSignals;->hudEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    .line 779
    return-void

    .line 781
    :cond_7
    invoke-static {}, Lwq/facemask/TrackSignals;->handLandmarks()[F

    move-result-object v0

    .line 782
    if-eqz v0, :cond_a8

    array-length v1, v0

    const/16 v2, 0x2a

    if-ge v1, v2, :cond_14

    goto/16 :goto_a8

    .line 785
    :cond_14
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 786
    iget p1, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float p1, p1

    const/high16 v1, 0x42b40000    # 90.0f

    div-float/2addr p1, v1

    const/high16 v1, 0x40200000    # 2.5f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 787
    sget-object v1, Lwq/facemask/LivePreview;->HAND_EDGES:[[I

    array-length v2, v1

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_2a
    const/4 v4, 0x1

    if-lt v10, v2, :cond_6c

    .line 794
    nop

    :goto_2e
    const/16 v1, 0x15

    if-lt v9, v1, :cond_33

    .line 802
    return-void

    .line 795
    :cond_33
    mul-int/lit8 v1, v9, 0x2

    aget v2, v0, v1

    iget v5, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v5, v5

    mul-float v2, v2, v5

    .line 796
    add-int/2addr v1, v4

    aget v1, v0, v1

    iget v5, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v5, v5

    mul-float v1, v1, v5

    .line 797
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

    .line 798
    goto :goto_69

    .line 800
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

    .line 794
    :cond_69
    :goto_69
    add-int/lit8 v9, v9, 0x1

    goto :goto_2e

    .line 787
    :cond_6c
    aget-object v5, v1, v10

    .line 788
    aget v6, v5, v9

    mul-int/lit8 v6, v6, 0x2

    aget v6, v0, v6

    iget v7, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v7, v7

    mul-float v6, v6, v7

    .line 789
    aget v7, v5, v9

    mul-int/lit8 v7, v7, 0x2

    add-int/2addr v7, v4

    aget v7, v0, v7

    iget v8, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v8, v8

    mul-float v7, v7, v8

    .line 790
    aget v8, v5, v4

    mul-int/lit8 v8, v8, 0x2

    aget v8, v0, v8

    iget v11, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v11, v11

    mul-float v8, v8, v11

    .line 791
    aget v5, v5, v4

    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v4

    aget v4, v0, v5

    iget v5, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v5, v5

    mul-float v4, v4, v5

    .line 792
    move v5, v7

    move v7, v4

    move v4, v6

    move v6, v8

    sget-object v8, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 787
    add-int/lit8 v10, v10, 0x1

    goto :goto_2a

    .line 783
    :cond_a8
    :goto_a8
    return-void
.end method

.method private drawTrace(Landroid/graphics/Bitmap;)V
    .registers 10

    .line 751
    invoke-static {}, Lwq/facemask/LandmarkTrace;->snapshot()[F

    move-result-object v0

    .line 752
    if-eqz v0, :cond_62

    array-length v1, v0

    if-nez v1, :cond_a

    goto :goto_62

    .line 755
    :cond_a
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 756
    iget p1, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float p1, p1

    const/high16 v2, 0x43000000    # 128.0f

    div-float/2addr p1, v2

    const/high16 v2, 0x3fa00000    # 1.25f

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 757
    const/4 v2, 0x0

    :goto_1c
    add-int/lit8 v3, v2, 0x1

    array-length v4, v0

    if-lt v3, v4, :cond_22

    .line 767
    return-void

    .line 758
    :cond_22
    div-int/lit8 v4, v2, 0x2

    .line 759
    aget v5, v0, v2

    iget v6, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v6, v6

    mul-float v5, v5, v6

    .line 760
    aget v3, v0, v3

    iget v6, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v6, v6

    mul-float v3, v3, v6

    .line 761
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

    .line 762
    goto :goto_5f

    .line 764
    :cond_4a
    const/16 v6, 0x1d4

    if-lt v4, v6, :cond_54

    const v7, 0x3fe66666    # 1.8f

    mul-float v7, v7, p1

    goto :goto_55

    :cond_54
    move v7, p1

    .line 765
    :goto_55
    if-lt v4, v6, :cond_5a

    sget-object v4, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    goto :goto_5c

    :cond_5a
    sget-object v4, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    .line 764
    :goto_5c
    invoke-virtual {v1, v5, v3, v7, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 757
    :cond_5f
    :goto_5f
    add-int/lit8 v2, v2, 0x2

    goto :goto_1c

    .line 753
    :cond_62
    :goto_62
    return-void
.end method

.method private frameStamp(J)J
    .registers 11

    .line 818
    const-wide/16 v0, 0x0

    :try_start_2
    iget-object v2, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v2}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v2

    .line 819
    if-eqz v2, :cond_53

    .line 820
    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v2

    .line 821
    cmp-long v4, v2, v0

    if-lez v4, :cond_53

    .line 822
    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    .line 823
    sub-long v2, p1, v2

    .line 824
    cmp-long v4, v2, v0

    if-ltz v4, :cond_53

    const-wide/16 v4, 0x190

    cmp-long v6, v2, v4

    if-gtz v6, :cond_53

    .line 825
    iget-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v6, v4, v0

    if-gez v6, :cond_2b

    .line 826
    iput-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 827
    goto :goto_36

    .line 828
    :cond_2b
    iget-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    iget-wide v6, p0, Lwq/facemask/LivePreview;->latencyMs:J

    sub-long/2addr v2, v6

    const-wide/16 v6, 0x8

    div-long/2addr v2, v6

    add-long/2addr v4, v2

    iput-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 830
    :goto_36
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v4, v2, v0

    if-gez v4, :cond_3f

    .line 831
    iput-wide v0, p0, Lwq/facemask/LivePreview;->latencyMs:J

    goto :goto_4a

    .line 832
    :cond_3f
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    const-wide/16 v4, 0x12c

    cmp-long v6, v2, v4

    if-lez v6, :cond_4a

    .line 833
    iput-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J
    :try_end_49
    .catchall {:try_start_2 .. :try_end_49} :catchall_4b

    .line 838
    goto :goto_53

    .line 832
    :cond_4a
    :goto_4a
    goto :goto_53

    .line 838
    :catchall_4b
    move-exception v2

    .line 839
    const-string v3, "facemask-preview"

    const-string v4, "timestamp"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 841
    :cond_53
    :goto_53
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_5c

    iget-wide v0, p0, Lwq/facemask/LivePreview;->latencyMs:J

    sub-long/2addr p1, v0

    .line 842
    :cond_5c
    iget-wide v0, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    cmp-long v2, p1, v0

    if-gtz v2, :cond_67

    .line 843
    iget-wide p1, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    .line 845
    :cond_67
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    .line 846
    return-wide p1
.end method

.method public static declared-synchronized isRunning()Z
    .registers 2

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 458
    :try_start_3
    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 459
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

    .line 457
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

    .line 252
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    .line 253
    iget-object v1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    .line 254
    if-lez v0, :cond_3c

    if-gtz v1, :cond_11

    goto :goto_3c

    .line 257
    :cond_11
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 258
    iget-object v1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 259
    instance-of v2, v1, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_3b

    .line 260
    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 261
    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/16 v3, 0x11

    if-ne v2, v0, :cond_30

    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v2, v0, :cond_30

    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v2, v3, :cond_30

    .line 262
    return-void

    .line 264
    :cond_30
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 265
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 266
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 267
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    :cond_3b
    return-void

    .line 255
    :cond_3c
    :goto_3c
    return-void
.end method

.method private offerGestureFrame([IJ)Z
    .registers 8

    .line 517
    const/4 v0, 0x0

    if-eqz p1, :cond_4f

    array-length v1, p1

    iget v2, p0, Lwq/facemask/LivePreview;->size:I

    iget v3, p0, Lwq/facemask/LivePreview;->size:I

    mul-int v2, v2, v3

    if-ge v1, v2, :cond_d

    goto :goto_4f

    .line 521
    :cond_d
    iget-object v1, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    monitor-enter v1

    .line 522
    :try_start_10
    iget-boolean v2, p0, Lwq/facemask/LivePreview;->running:Z

    if-eqz v2, :cond_4a

    invoke-static {}, Lwq/facemask/TrackSignals;->gesturesEnabled()Z

    move-result v2

    if-eqz v2, :cond_4a

    iget-object v2, p0, Lwq/facemask/LivePreview;->gestureScratch:[I

    if-eqz v2, :cond_4a

    .line 523
    iget-object v2, p0, Lwq/facemask/LivePreview;->gesturePending:[I

    if-eqz v2, :cond_23

    goto :goto_4a

    .line 526
    :cond_23
    iget-object v2, p0, Lwq/facemask/LivePreview;->gestureScratch:[I

    .line 527
    const/4 v3, 0x0

    iput-object v3, p0, Lwq/facemask/LivePreview;->gestureScratch:[I

    .line 521
    monitor-exit v1
    :try_end_29
    .catchall {:try_start_10 .. :try_end_29} :catchall_4c

    .line 529
    iget v1, p0, Lwq/facemask/LivePreview;->size:I

    iget v3, p0, Lwq/facemask/LivePreview;->size:I

    mul-int v1, v1, v3

    invoke-static {p1, v0, v2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 530
    iget-object p1, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    monitor-enter p1

    .line 531
    :try_start_35
    iget-boolean v1, p0, Lwq/facemask/LivePreview;->running:Z

    if-nez v1, :cond_3b

    .line 532
    monitor-exit p1

    return v0

    .line 534
    :cond_3b
    iput-object v2, p0, Lwq/facemask/LivePreview;->gesturePending:[I

    .line 535
    iput-wide p2, p0, Lwq/facemask/LivePreview;->gesturePendingStampMs:J

    .line 536
    iget-object p2, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/Object;->notifyAll()V

    .line 530
    monitor-exit p1

    .line 538
    const/4 p1, 0x1

    return p1

    .line 530
    :catchall_47
    move-exception p2

    monitor-exit p1
    :try_end_49
    .catchall {:try_start_35 .. :try_end_49} :catchall_47

    throw p2

    .line 524
    :cond_4a
    :goto_4a
    :try_start_4a
    monitor-exit v1

    return v0

    .line 521
    :catchall_4c
    move-exception p1

    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_4a .. :try_end_4e} :catchall_4c

    throw p1

    .line 518
    :cond_4f
    :goto_4f
    return v0
.end method

.method private postShow(Landroid/graphics/Bitmap;)V
    .registers 3

    .line 543
    iget-object v0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    monitor-enter v0

    .line 544
    :try_start_3
    iput-object p1, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    .line 545
    iget-boolean p1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    if-eqz p1, :cond_b

    .line 546
    monitor-exit v0

    return-void

    .line 548
    :cond_b
    const/4 p1, 0x1

    iput-boolean p1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    .line 543
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_17

    .line 550
    iget-object p1, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lwq/facemask/LivePreview;->showRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 551
    return-void

    .line 543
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

    .line 342
    sput-boolean p0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 343
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 344
    if-nez v0, :cond_7

    .line 345
    return-void

    .line 347
    :cond_7
    if-nez p0, :cond_c

    .line 348
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 350
    :cond_c
    iget-object p0, v0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v0, v0, Lwq/facemask/LivePreview;->gateRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 351
    return-void
.end method

.method public static declared-synchronized setConfig(Ljava/lang/String;)Z
    .registers 5

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 393
    const/4 v1, 0x0

    if-eqz p0, :cond_29

    :try_start_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_d

    goto :goto_29

    .line 396
    :cond_d
    sget-object v2, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 397
    if-eqz v2, :cond_24

    iget-boolean v3, v2, Lwq/facemask/LivePreview;->running:Z

    if-nez v3, :cond_16

    goto :goto_24

    .line 400
    :cond_16
    invoke-direct {v2, p0}, Lwq/facemask/LivePreview;->updateConfig(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_21

    .line 401
    const-string p0, "preview: config updated"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_21
    .catchall {:try_start_6 .. :try_end_21} :catchall_26

    .line 403
    :cond_21
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 398
    :cond_24
    :goto_24
    monitor-exit v0

    return v1

    .line 392
    :catchall_26
    move-exception p0

    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0

    .line 394
    :cond_29
    :goto_29
    monitor-exit v0

    return v1
.end method

.method public static setSuspended(Z)V
    .registers 2

    .line 365
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 366
    if-nez v0, :cond_5

    .line 367
    return-void

    .line 369
    :cond_5
    iput-boolean p0, v0, Lwq/facemask/LivePreview;->suspended:Z

    .line 370
    if-nez p0, :cond_c

    .line 373
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 375
    :cond_c
    iget-object p0, v0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v0, v0, Lwq/facemask/LivePreview;->gateRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 376
    return-void
.end method

.method public static setTrace(Z)V
    .registers 1

    .line 380
    invoke-static {p0}, Lwq/facemask/LandmarkTrace;->setEnabled(Z)V

    .line 381
    return-void
.end method

.method private shutdown()V
    .registers 3

    .line 474
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    .line 475
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 476
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 477
    iget-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 478
    iget-object v0, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 479
    iget-object v0, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    monitor-enter v0

    .line 480
    :try_start_18
    iget-object v1, p0, Lwq/facemask/LivePreview;->gestureLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 479
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_18 .. :try_end_1e} :catchall_2b

    .line 482
    iget-object v0, p0, Lwq/facemask/LivePreview;->gestureWorker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 486
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 487
    return-void

    .line 479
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

    .line 282
    :try_start_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v0, v2, :cond_11

    .line 283
    const-string p0, "preview must be started on the UI thread"
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_ed

    monitor-exit v1

    return-object p0

    .line 285
    :cond_11
    nop

    .line 286
    nop

    .line 287
    nop

    .line 289
    const/16 v2, 0x28

    const/16 v3, 0x100

    const/4 v4, 0x1

    if-eqz p3, :cond_7b

    .line 290
    :try_start_1b
    const-string v0, ","

    invoke-virtual {p3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 291
    array-length v5, v0

    const/4 v6, 0x0

    if-lez v5, :cond_30

    .line 292
    aget-object v5, v0, v6

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_32

    .line 291
    :cond_30
    const/16 v5, 0x100

    .line 294
    :goto_32
    array-length v7, v0

    if-le v7, v4, :cond_40

    .line 295
    aget-object v7, v0, v4

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    goto :goto_42

    .line 294
    :cond_40
    const/16 v7, 0x28

    .line 297
    :goto_42
    array-length v8, v0

    const/4 v9, 0x2

    if-le v8, v9, :cond_58

    .line 298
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

    .line 301
    :goto_54
    move v10, v4

    move v3, v5

    move v2, v7

    goto :goto_7c

    .line 297
    :cond_58
    move v3, v5

    move v2, v7

    const/4 v10, 0x1

    goto :goto_7c

    .line 301
    :catchall_5c
    move-exception v0

    .line 302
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

    .line 303
    nop

    .line 304
    nop

    .line 305
    const/4 v10, 0x1

    goto :goto_7c

    .line 289
    :cond_7b
    const/4 v10, 0x1

    .line 307
    :goto_7c
    const/16 p3, 0x180

    invoke-static {p3, v3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 v0, 0xa0

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 308
    const/16 p3, 0x64

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 v0, 0x1c

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 309
    sget-object p3, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    if-eqz p3, :cond_be

    sget-object p3, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    iget-boolean p3, p3, Lwq/facemask/LivePreview;->running:Z

    if-eqz p3, :cond_be

    sget-object p3, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    iget-object p3, p3, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    if-ne p3, p0, :cond_be

    .line 313
    sget-object p0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 314
    iput-boolean v10, p0, Lwq/facemask/LivePreview;->showLayer:Z

    .line 315
    if-eqz p2, :cond_b3

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_b3

    .line 316
    invoke-direct {p0, p2}, Lwq/facemask/LivePreview;->updateConfig(Ljava/lang/String;)Z

    .line 318
    :cond_b3
    iget-object p1, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object p0, p0, Lwq/facemask/LivePreview;->gateRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 319
    const-string p0, ""
    :try_end_bc
    .catchall {:try_start_5d .. :try_end_bc} :catchall_ed

    monitor-exit v1

    return-object p0

    .line 321
    :cond_be
    :try_start_be
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_c1
    .catchall {:try_start_be .. :try_end_c1} :catchall_ed

    .line 322
    if-eqz p0, :cond_e9

    if-nez p1, :cond_c6

    goto :goto_e9

    .line 326
    :cond_c6
    :try_start_c6
    new-instance v4, Lwq/facemask/LivePreview;

    .line 327
    nop

    .line 326
    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    invoke-direct/range {v4 .. v10}, Lwq/facemask/LivePreview;-><init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;IIZ)V

    .line 328
    sput-object v4, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 329
    iget-object p0, v4, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {p0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_d6
    .catchall {:try_start_c6 .. :try_end_d6} :catchall_da

    .line 330
    :try_start_d6
    const-string p0, ""
    :try_end_d8
    .catchall {:try_start_d6 .. :try_end_d8} :catchall_ed

    monitor-exit v1

    return-object p0

    .line 331
    :catchall_da
    move-exception v0

    move-object p0, v0

    .line 332
    :try_start_dc
    const-string p1, "facemask-preview"

    const-string p2, "start"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 333
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_e7
    .catchall {:try_start_dc .. :try_end_e7} :catchall_ed

    monitor-exit v1

    return-object p0

    .line 323
    :cond_e9
    :goto_e9
    :try_start_e9
    const-string p0, "camera texture is not ready"
    :try_end_eb
    .catchall {:try_start_e9 .. :try_end_eb} :catchall_ed

    monitor-exit v1

    return-object p0

    .line 281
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

    .line 453
    :try_start_3
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 454
    monitor-exit v0

    return-void

    .line 452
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

    .line 463
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 464
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 467
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 468
    if-eqz v0, :cond_d

    .line 469
    invoke-direct {v0}, Lwq/facemask/LivePreview;->shutdown()V

    .line 471
    :cond_d
    return-void
.end method

.method private updateConfig(Ljava/lang/String;)Z
    .registers 5

    .line 412
    const/4 v0, 0x0

    if-eqz p1, :cond_2d

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_2d

    .line 415
    :cond_a
    iget-object v1, p0, Lwq/facemask/LivePreview;->configLock:Ljava/lang/Object;

    monitor-enter v1

    .line 416
    :try_start_d
    iget-object v2, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    iget-boolean v2, p0, Lwq/facemask/LivePreview;->configFailed:Z

    if-nez v2, :cond_1b

    .line 417
    monitor-exit v1

    return v0

    .line 419
    :cond_1b
    iput-object p1, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 420
    iget p1, p0, Lwq/facemask/LivePreview;->configVersion:I

    const/4 v2, 0x1

    add-int/2addr p1, v2

    iput p1, p0, Lwq/facemask/LivePreview;->configVersion:I

    .line 421
    iput-boolean v0, p0, Lwq/facemask/LivePreview;->configFailed:Z

    .line 415
    monitor-exit v1
    :try_end_26
    .catchall {:try_start_d .. :try_end_26} :catchall_2a

    .line 423
    invoke-direct {p0}, Lwq/facemask/LivePreview;->wakeWorker()V

    .line 424
    return v2

    .line 415
    :catchall_2a
    move-exception p1

    :try_start_2b
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw p1

    .line 413
    :cond_2d
    :goto_2d
    return v0
.end method

.method private updateOverlays()V
    .registers 4

    .line 582
    invoke-static {}, Lwq/facemask/TrackSignals;->hudEnabled()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_d

    invoke-static {}, Lwq/facemask/TrackSignals;->hudText()Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_d
    move-object v0, v1

    .line 583
    :goto_e
    if-nez v0, :cond_11

    .line 584
    goto :goto_12

    .line 583
    :cond_11
    move-object v1, v0

    .line 586
    :goto_12
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_28

    .line 587
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_4b

    .line 588
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 590
    goto :goto_4b

    .line 591
    :cond_28
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 592
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 594
    :cond_3d
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_4b

    .line 595
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 598
    :cond_4b
    :goto_4b
    invoke-static {}, Lwq/facemask/TrackSignals;->flashAlpha()F

    move-result v0

    .line 599
    iget-object v1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v1

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_66

    .line 600
    iget-object v1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 602
    :cond_66
    return-void
.end method

.method private wakeWorker()V
    .registers 2

    .line 429
    iget-object v0, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    if-eqz v0, :cond_9

    .line 430
    iget-object v0, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 432
    :cond_9
    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .line 606
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    if-nez v0, :cond_5

    .line 607
    return-void

    .line 609
    :cond_5
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->suspended:Z

    if-eqz v0, :cond_1e

    .line 613
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_15

    .line 614
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V

    .line 615
    return-void

    .line 617
    :cond_15
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v1, p0, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 618
    return-void

    .line 620
    :cond_1e
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAttachedToWindow()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_171

    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_32

    goto/16 :goto_171

    .line 639
    :cond_32
    iget-wide v3, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_3f

    .line 640
    iput-wide v1, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    .line 641
    const-string v0, "preview: camera texture ready again"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 643
    :cond_3f
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->logged:Z

    const-string v1, "facemask-preview"

    const/4 v2, 0x1

    if-nez v0, :cond_c3

    .line 644
    iput-boolean v2, p0, Lwq/facemask/LivePreview;->logged:Z

    .line 645
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "preview: parent="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 646
    const-string v3, " parentSize="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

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

    .line 647
    const-string v4, " textureSize="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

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

    .line 648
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

    .line 645
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 649
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 650
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 652
    :cond_c3
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->busy:Z

    if-nez v0, :cond_168

    iget-object v0, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    if-eqz v0, :cond_168

    .line 653
    invoke-direct {p0}, Lwq/facemask/LivePreview;->acquireBuffer()Landroid/graphics/Bitmap;

    move-result-object v4

    .line 656
    if-eqz v4, :cond_168

    .line 657
    nop

    .line 663
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 664
    invoke-direct {p0, v7, v8}, Lwq/facemask/LivePreview;->frameStamp(J)J

    move-result-wide v5

    .line 666
    const/4 v3, 0x0

    :try_start_db
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    .line 667
    iget-object v9, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v9}, Landroid/view/TextureView;->getHeight()I

    move-result v9

    .line 668
    if-lez v0, :cond_157

    if-lez v9, :cond_157

    .line 669
    if-ne v0, v9, :cond_f8

    .line 673
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0, v4}, Landroid/view/TextureView;->getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_157

    .line 674
    nop

    .line 676
    const/4 v3, 0x1

    goto :goto_157

    .line 680
    :cond_f8
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_10c

    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    if-ne v10, v0, :cond_10c

    .line 681
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    if-eq v10, v9, :cond_11d

    .line 682
    :cond_10c
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_115

    .line 683
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 685
    :cond_115
    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v9, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    iput-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 687
    :cond_11d
    iget-object v10, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    iget-object v11, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10, v11}, Landroid/view/TextureView;->getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v10

    if-eqz v10, :cond_157

    .line 688
    invoke-static {v0, v9}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 689
    sub-int/2addr v0, v10

    div-int/lit8 v0, v0, 0x2

    .line 690
    sub-int/2addr v9, v10

    div-int/lit8 v9, v9, 0x2

    .line 691
    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 692
    iget-object v12, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 693
    new-instance v13, Landroid/graphics/Rect;

    add-int v14, v0, v10

    add-int/2addr v10, v9

    invoke-direct {v13, v0, v9, v14, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 694
    new-instance v0, Landroid/graphics/Rect;

    iget v9, p0, Lwq/facemask/LivePreview;->size:I

    iget v10, p0, Lwq/facemask/LivePreview;->size:I

    invoke-direct {v0, v3, v3, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    sget-object v9, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    .line 692
    invoke-virtual {v11, v12, v13, v0, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_14e
    .catchall {:try_start_db .. :try_end_14e} :catchall_151

    .line 695
    nop

    .line 699
    const/4 v3, 0x1

    goto :goto_157

    :catchall_151
    move-exception v0

    .line 700
    const-string v9, "sample"

    invoke-static {v1, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 702
    :cond_157
    :goto_157
    if-eqz v3, :cond_168

    .line 703
    iget-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v3, Lwq/facemask/LivePreview$Frame;

    invoke-direct/range {v3 .. v8}, Lwq/facemask/LivePreview$Frame;-><init>(Landroid/graphics/Bitmap;JJ)V

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_168

    .line 704
    iput-boolean v2, p0, Lwq/facemask/LivePreview;->busy:Z

    .line 709
    :cond_168
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v1, p0, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 710
    return-void

    .line 626
    :cond_171
    :goto_171
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 627
    iget-wide v5, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    cmp-long v0, v5, v1

    if-nez v0, :cond_183

    .line 628
    iput-wide v3, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    .line 629
    const-string v0, "preview: camera texture unavailable, waiting"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    goto :goto_1ac

    .line 630
    :cond_183
    iget-wide v0, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    sub-long v0, v3, v0

    const-wide/16 v5, 0x1770

    cmp-long v2, v0, v5

    if-lez v2, :cond_1ac

    .line 631
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "preview: camera texture gone for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    sub-long/2addr v3, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 632
    const-string v1, "ms, stopping"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 631
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 633
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V

    .line 634
    return-void

    .line 630
    :cond_1ac
    :goto_1ac
    nop

    .line 636
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v1, p0, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 637
    return-void
.end method
