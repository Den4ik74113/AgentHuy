.class public final Lwq/facemask/LivePreview;
.super Ljava/lang/Object;
.source "LivePreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwq/facemask/LivePreview$Frame;,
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

.field private static current:Lwq/facemask/LivePreview;


# instance fields
.field private bufferIndex:I

.field private final buffers:[Landroid/graphics/Bitmap;

.field private volatile busy:Z

.field private volatile config:Ljava/lang/String;

.field private volatile configVersion:I

.field private final detachRunnable:Ljava/lang/Runnable;

.field private detached:Z

.field private volatile engine:Lwq/facemask/MaskEngine;

.field private final flash:Landroid/view/View;

.field private fullBuffer:Landroid/graphics/Bitmap;

.field private final gateRunnable:Ljava/lang/Runnable;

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

    .line 608
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    .line 609
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    .line 610
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    .line 611
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    .line 612
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    .line 614
    nop

    .line 615
    const/4 v1, 0x2

    new-array v2, v1, [I

    aput v0, v2, v0

    .line 616
    new-array v3, v1, [I

    const/4 v4, 0x5

    aput v4, v3, v0

    .line 617
    nop

    .line 618
    nop

    .line 619
    nop

    .line 620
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

    .line 614
    sput-object v7, Lwq/facemask/LivePreview;->HAND_EDGES:[[I

    .line 623
    sget-object v1, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 624
    sget-object v1, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setDither(Z)V

    .line 625
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 626
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 627
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    const v2, -0xff1a01

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 628
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 629
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 630
    sget-object v1, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    const v2, -0xe8bc

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 631
    sget-object v1, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 632
    sget-object v1, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 633
    sget-object v1, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    const v2, -0xff0078

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 634
    sget-object v1, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 635
    sget-object v0, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 636
    sget-object v0, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 637
    sget-object v0, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    const v1, -0x33ff0078    # -3.3816096E7f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 638
    return-void
.end method

.method private constructor <init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;IIZ)V
    .registers 11

    .line 168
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

    .line 80
    const/4 v0, 0x2

    new-array v0, v0, [Landroid/graphics/Bitmap;

    iput-object v0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    .line 88
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    .line 92
    nop

    .line 93
    new-instance v0, Lwq/facemask/LivePreview$1;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$1;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    .line 103
    new-instance v0, Lwq/facemask/LivePreview$2;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$2;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    .line 114
    new-instance v0, Lwq/facemask/LivePreview$3;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$3;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->showRunnable:Ljava/lang/Runnable;

    .line 134
    new-instance v0, Lwq/facemask/LivePreview$4;

    invoke-direct {v0, p0}, Lwq/facemask/LivePreview$4;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v0, p0, Lwq/facemask/LivePreview;->gateRunnable:Ljava/lang/Runnable;

    .line 144
    iput-boolean v1, p0, Lwq/facemask/LivePreview;->showLayer:Z

    .line 145
    iput-boolean v1, p0, Lwq/facemask/LivePreview;->running:Z

    .line 164
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 170
    iput-object p1, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    .line 171
    iput-object p3, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 172
    iput v1, p0, Lwq/facemask/LivePreview;->configVersion:I

    .line 173
    iput-boolean p6, p0, Lwq/facemask/LivePreview;->showLayer:Z

    .line 174
    iput p4, p0, Lwq/facemask/LivePreview;->size:I

    .line 175
    iput p5, p0, Lwq/facemask/LivePreview;->intervalMs:I

    .line 176
    nop

    .line 177
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    instance-of p3, p3, Landroid/view/ViewGroup;

    const/4 p4, 0x0

    if-eqz p3, :cond_64

    .line 178
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_65

    .line 177
    :cond_64
    move-object p1, p4

    .line 180
    :goto_65
    if-eqz p1, :cond_68

    move-object p2, p1

    :cond_68
    iput-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    .line 181
    iget-object p1, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    iget p2, p0, Lwq/facemask/LivePreview;->size:I

    iget p3, p0, Lwq/facemask/LivePreview;->size:I

    sget-object p5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, p5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    const/4 p3, 0x0

    aput-object p2, p1, p3

    .line 182
    iget-object p1, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    iget p2, p0, Lwq/facemask/LivePreview;->size:I

    iget p5, p0, Lwq/facemask/LivePreview;->size:I

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p5, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    aput-object p2, p1, v1

    .line 184
    new-instance p1, Landroid/widget/ImageView;

    iget-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    .line 185
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 186
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 187
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 188
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 189
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    if-eqz p6, :cond_b4

    sget-boolean p2, Lwq/facemask/LivePreview;->cameraAllowed:Z

    if-eqz p2, :cond_b4

    .line 190
    const/4 p2, 0x0

    goto :goto_b5

    :cond_b4
    const/4 p2, 0x4

    .line 189
    :goto_b5
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 191
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p2, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    new-instance p5, Landroid/widget/FrameLayout$LayoutParams;

    .line 192
    const/4 p6, -0x1

    invoke-direct {p5, p6, p6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 191
    invoke-virtual {p1, p2, p5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    iget-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->bringToFront()V

    .line 197
    new-instance p1, Landroid/view/View;

    iget-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    .line 198
    iget-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {p1, p6}, Landroid/view/View;->setBackgroundColor(I)V

    .line 199
    iget-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 200
    iget-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/View;->setClickable(Z)V

    .line 201
    iget-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/View;->setFocusable(Z)V

    .line 202
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p5, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 203
    invoke-direct {v0, p6, p6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 202
    invoke-virtual {p1, p5, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    new-instance p1, Landroid/widget/TextView;

    iget-object p5, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {p5}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p5

    invoke-direct {p1, p5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    .line 205
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/high16 p5, 0x41400000    # 12.0f

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 206
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p1, p6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 207
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/high16 p5, 0x3f800000    # 1.0f

    const/high16 v0, -0x1000000

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual {p1, v2, p2, p5, v0}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 208
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/high16 p2, 0x73000000

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 209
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

    .line 210
    iget-object p2, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p2, p1, p1, p1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 211
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 212
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 213
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 214
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p2, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    .line 215
    nop

    .line 216
    const p5, 0x800033

    const/4 v0, -0x2

    invoke-direct {p3, p6, v0, p5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 214
    invoke-virtual {p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    iget-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->bringToFront()V

    .line 223
    iget-object p1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object p2, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 224
    invoke-direct {p0}, Lwq/facemask/LivePreview;->layoutSquare()V

    .line 226
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lwq/facemask/LivePreview$Worker;

    invoke-direct {p2, p0, p4}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    .line 227
    iget-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    const-string p2, "facemask-preview"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 228
    iget-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 229
    iget-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 230
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 233
    invoke-direct {p0}, Lwq/facemask/LivePreview;->layoutSquare()V

    return-void
.end method

.method static synthetic access$1(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 442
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

.method static synthetic access$12(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 391
    invoke-direct {p0}, Lwq/facemask/LivePreview;->applyGate()V

    return-void
.end method

.method static synthetic access$13(Lwq/facemask/LivePreview;)I
    .registers 1

    .line 77
    iget p0, p0, Lwq/facemask/LivePreview;->size:I

    return p0
.end method

.method static synthetic access$14(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V
    .registers 2

    .line 142
    iput-object p1, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    return-void
.end method

.method static synthetic access$15(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;
    .registers 1

    .line 80
    iget-object p0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$16(Lwq/facemask/LivePreview;)Landroid/os/Handler;
    .registers 1

    .line 72
    iget-object p0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$17(Lwq/facemask/LivePreview;)I
    .registers 1

    .line 76
    iget p0, p0, Lwq/facemask/LivePreview;->configVersion:I

    return p0
.end method

.method static synthetic access$18(Lwq/facemask/LivePreview;)Ljava/lang/String;
    .registers 1

    .line 75
    iget-object p0, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$19(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;
    .registers 1

    .line 73
    iget-object p0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    return-object p0
.end method

.method static synthetic access$2(Lwq/facemask/LivePreview;)Ljava/lang/Object;
    .registers 1

    .line 88
    iget-object p0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$20(Lwq/facemask/LivePreview;)Landroid/view/ViewGroup;
    .registers 1

    .line 68
    iget-object p0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$21(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 645
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$22(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 672
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->drawHandDots(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$23(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 156
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->busy:Z

    return-void
.end method

.method static synthetic access$24(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 463
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$25(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 159
    iget-wide v0, p0, Lwq/facemask/LivePreview;->processed:J

    return-wide v0
.end method

.method static synthetic access$26(Lwq/facemask/LivePreview;J)V
    .registers 3

    .line 159
    iput-wide p1, p0, Lwq/facemask/LivePreview;->processed:J

    return-void
.end method

.method static synthetic access$27(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 160
    iget-wide v0, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-wide v0
.end method

.method static synthetic access$28(Lwq/facemask/LivePreview;J)V
    .registers 3

    .line 160
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-void
.end method

.method static synthetic access$29(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 145
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->running:Z

    return-void
.end method

.method static synthetic access$3(Lwq/facemask/LivePreview;)Landroid/graphics/Bitmap;
    .registers 1

    .line 89
    iget-object p0, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$30(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;
    .registers 1

    .line 103
    iget-object p0, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$4(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 89
    iput-object p1, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    return-void
.end method

.method static synthetic access$5(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 90
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    return-void
.end method

.method static synthetic access$6(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 145
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->running:Z

    return p0
.end method

.method static synthetic access$7(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 155
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->suspended:Z

    return p0
.end method

.method static synthetic access$8(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 479
    invoke-direct {p0}, Lwq/facemask/LivePreview;->updateOverlays()V

    return-void
.end method

.method static synthetic access$9(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 144
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->showLayer:Z

    return p0
.end method

.method private applyGate()V
    .registers 3

    .line 392
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->showLayer:Z

    if-eqz v0, :cond_13

    sget-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    if-eqz v0, :cond_13

    iget-boolean v0, p0, Lwq/facemask/LivePreview;->suspended:Z

    if-nez v0, :cond_13

    .line 393
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 394
    goto :goto_1f

    .line 395
    :cond_13
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 396
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 398
    :goto_1f
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->suspended:Z

    if-eqz v0, :cond_31

    .line 399
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 400
    iget-object v0, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 401
    goto :goto_34

    .line 405
    :cond_31
    invoke-direct {p0}, Lwq/facemask/LivePreview;->updateOverlays()V

    .line 407
    :goto_34
    return-void
.end method

.method private detach()V
    .registers 4

    .line 443
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->detached:Z

    if-eqz v0, :cond_5

    .line 444
    return-void

    .line 446
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->detached:Z

    .line 447
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 448
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 449
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 450
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 451
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 452
    iget-object v0, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_35

    .line 453
    iget-object v0, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 454
    iput-object v1, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 456
    :cond_35
    iget-object v0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    monitor-enter v0

    .line 457
    :try_start_38
    iput-object v1, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    .line 458
    const/4 v1, 0x0

    iput-boolean v1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    .line 456
    monitor-exit v0

    .line 460
    return-void

    .line 456
    :catchall_3f
    move-exception v1

    monitor-exit v0
    :try_end_41
    .catchall {:try_start_38 .. :try_end_41} :catchall_3f

    throw v1
.end method

.method private drawHandDots(Landroid/graphics/Bitmap;)V
    .registers 14

    .line 673
    invoke-static {}, Lwq/facemask/TrackSignals;->hudEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    .line 674
    return-void

    .line 676
    :cond_7
    invoke-static {}, Lwq/facemask/TrackSignals;->handLandmarks()[F

    move-result-object v0

    .line 677
    if-eqz v0, :cond_a8

    array-length v1, v0

    const/16 v2, 0x2a

    if-ge v1, v2, :cond_14

    goto/16 :goto_a8

    .line 680
    :cond_14
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 681
    iget p1, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float p1, p1

    const/high16 v1, 0x42b40000    # 90.0f

    div-float/2addr p1, v1

    const/high16 v1, 0x40200000    # 2.5f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 682
    sget-object v1, Lwq/facemask/LivePreview;->HAND_EDGES:[[I

    array-length v2, v1

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_2a
    const/4 v4, 0x1

    if-lt v10, v2, :cond_6c

    .line 689
    nop

    :goto_2e
    const/16 v1, 0x15

    if-lt v9, v1, :cond_33

    .line 697
    return-void

    .line 690
    :cond_33
    mul-int/lit8 v1, v9, 0x2

    aget v2, v0, v1

    iget v5, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v5, v5

    mul-float v2, v2, v5

    .line 691
    add-int/2addr v1, v4

    aget v1, v0, v1

    iget v5, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v5, v5

    mul-float v1, v1, v5

    .line 692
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

    .line 693
    goto :goto_69

    .line 695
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

    .line 689
    :cond_69
    :goto_69
    add-int/lit8 v9, v9, 0x1

    goto :goto_2e

    .line 682
    :cond_6c
    aget-object v5, v1, v10

    .line 683
    aget v6, v5, v9

    mul-int/lit8 v6, v6, 0x2

    aget v6, v0, v6

    iget v7, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v7, v7

    mul-float v6, v6, v7

    .line 684
    aget v7, v5, v9

    mul-int/lit8 v7, v7, 0x2

    add-int/2addr v7, v4

    aget v7, v0, v7

    iget v8, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v8, v8

    mul-float v7, v7, v8

    .line 685
    aget v8, v5, v4

    mul-int/lit8 v8, v8, 0x2

    aget v8, v0, v8

    iget v11, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v11, v11

    mul-float v8, v8, v11

    .line 686
    aget v5, v5, v4

    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v4

    aget v4, v0, v5

    iget v5, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v5, v5

    mul-float v4, v4, v5

    .line 687
    move v5, v7

    move v7, v4

    move v4, v6

    move v6, v8

    sget-object v8, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 682
    add-int/lit8 v10, v10, 0x1

    goto :goto_2a

    .line 678
    :cond_a8
    :goto_a8
    return-void
.end method

.method private drawTrace(Landroid/graphics/Bitmap;)V
    .registers 10

    .line 646
    invoke-static {}, Lwq/facemask/LandmarkTrace;->snapshot()[F

    move-result-object v0

    .line 647
    if-eqz v0, :cond_62

    array-length v1, v0

    if-nez v1, :cond_a

    goto :goto_62

    .line 650
    :cond_a
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 651
    iget p1, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float p1, p1

    const/high16 v2, 0x43000000    # 128.0f

    div-float/2addr p1, v2

    const/high16 v2, 0x3fa00000    # 1.25f

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 652
    const/4 v2, 0x0

    :goto_1c
    add-int/lit8 v3, v2, 0x1

    array-length v4, v0

    if-lt v3, v4, :cond_22

    .line 662
    return-void

    .line 653
    :cond_22
    div-int/lit8 v4, v2, 0x2

    .line 654
    aget v5, v0, v2

    iget v6, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v6, v6

    mul-float v5, v5, v6

    .line 655
    aget v3, v0, v3

    iget v6, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v6, v6

    mul-float v3, v3, v6

    .line 656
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

    .line 657
    goto :goto_5f

    .line 659
    :cond_4a
    const/16 v6, 0x1d4

    if-lt v4, v6, :cond_54

    const v7, 0x3fe66666    # 1.8f

    mul-float v7, v7, p1

    goto :goto_55

    :cond_54
    move v7, p1

    .line 660
    :goto_55
    if-lt v4, v6, :cond_5a

    sget-object v4, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    goto :goto_5c

    :cond_5a
    sget-object v4, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    .line 659
    :goto_5c
    invoke-virtual {v1, v5, v3, v7, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 652
    :cond_5f
    :goto_5f
    add-int/lit8 v2, v2, 0x2

    goto :goto_1c

    .line 648
    :cond_62
    :goto_62
    return-void
.end method

.method private frameStamp(J)J
    .registers 11

    .line 713
    const-wide/16 v0, 0x0

    :try_start_2
    iget-object v2, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v2}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v2

    .line 714
    if-eqz v2, :cond_53

    .line 715
    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v2

    .line 716
    cmp-long v4, v2, v0

    if-lez v4, :cond_53

    .line 717
    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    .line 718
    sub-long v2, p1, v2

    .line 719
    cmp-long v4, v2, v0

    if-ltz v4, :cond_53

    const-wide/16 v4, 0x190

    cmp-long v6, v2, v4

    if-gtz v6, :cond_53

    .line 720
    iget-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v6, v4, v0

    if-gez v6, :cond_2b

    .line 721
    iput-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 722
    goto :goto_36

    .line 723
    :cond_2b
    iget-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    iget-wide v6, p0, Lwq/facemask/LivePreview;->latencyMs:J

    sub-long/2addr v2, v6

    const-wide/16 v6, 0x8

    div-long/2addr v2, v6

    add-long/2addr v4, v2

    iput-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 725
    :goto_36
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v4, v2, v0

    if-gez v4, :cond_3f

    .line 726
    iput-wide v0, p0, Lwq/facemask/LivePreview;->latencyMs:J

    goto :goto_4a

    .line 727
    :cond_3f
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    const-wide/16 v4, 0x12c

    cmp-long v6, v2, v4

    if-lez v6, :cond_4a

    .line 728
    iput-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J
    :try_end_49
    .catchall {:try_start_2 .. :try_end_49} :catchall_4b

    .line 733
    goto :goto_53

    .line 727
    :cond_4a
    :goto_4a
    goto :goto_53

    .line 733
    :catchall_4b
    move-exception v2

    .line 734
    const-string v3, "facemask-preview"

    const-string v4, "timestamp"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 736
    :cond_53
    :goto_53
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_5c

    iget-wide v0, p0, Lwq/facemask/LivePreview;->latencyMs:J

    sub-long/2addr p1, v0

    .line 737
    :cond_5c
    iget-wide v0, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    cmp-long v2, p1, v0

    if-gtz v2, :cond_67

    .line 738
    iget-wide p1, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    .line 740
    :cond_67
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    .line 741
    return-wide p1
.end method

.method public static declared-synchronized isRunning()Z
    .registers 2

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 415
    :try_start_3
    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 416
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

    .line 414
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

    .line 234
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    .line 235
    iget-object v1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    .line 236
    if-lez v0, :cond_3c

    if-gtz v1, :cond_11

    goto :goto_3c

    .line 239
    :cond_11
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 240
    iget-object v1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 241
    instance-of v2, v1, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_3b

    .line 242
    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 243
    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/16 v3, 0x11

    if-ne v2, v0, :cond_30

    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v2, v0, :cond_30

    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v2, v3, :cond_30

    .line 244
    return-void

    .line 246
    :cond_30
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 247
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 248
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 249
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    :cond_3b
    return-void

    .line 237
    :cond_3c
    :goto_3c
    return-void
.end method

.method private postShow(Landroid/graphics/Bitmap;)V
    .registers 3

    .line 464
    iget-object v0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    monitor-enter v0

    .line 465
    :try_start_3
    iput-object p1, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    .line 466
    iget-boolean p1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    if-eqz p1, :cond_b

    .line 467
    monitor-exit v0

    return-void

    .line 469
    :cond_b
    const/4 p1, 0x1

    iput-boolean p1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    .line 464
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_17

    .line 471
    iget-object p1, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lwq/facemask/LivePreview;->showRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 472
    return-void

    .line 464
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

    .line 325
    sput-boolean p0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 326
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 327
    if-nez v0, :cond_7

    .line 328
    return-void

    .line 330
    :cond_7
    if-nez p0, :cond_c

    .line 331
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 333
    :cond_c
    iget-object p0, v0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v0, v0, Lwq/facemask/LivePreview;->gateRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 334
    return-void
.end method

.method public static setConfig(Ljava/lang/String;)V
    .registers 3

    .line 376
    if-eqz p0, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_2a

    .line 379
    :cond_9
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 380
    if-eqz v0, :cond_29

    iget-boolean v1, v0, Lwq/facemask/LivePreview;->running:Z

    if-nez v1, :cond_12

    goto :goto_29

    .line 383
    :cond_12
    iget-object v1, v0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 384
    return-void

    .line 386
    :cond_1b
    iput-object p0, v0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 387
    iget p0, v0, Lwq/facemask/LivePreview;->configVersion:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v0, Lwq/facemask/LivePreview;->configVersion:I

    .line 388
    const-string p0, "preview: config updated"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 389
    return-void

    .line 381
    :cond_29
    :goto_29
    return-void

    .line 377
    :cond_2a
    :goto_2a
    return-void
.end method

.method public static setSuspended(Z)V
    .registers 2

    .line 348
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 349
    if-nez v0, :cond_5

    .line 350
    return-void

    .line 352
    :cond_5
    iput-boolean p0, v0, Lwq/facemask/LivePreview;->suspended:Z

    .line 353
    if-nez p0, :cond_c

    .line 356
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 358
    :cond_c
    iget-object p0, v0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v0, v0, Lwq/facemask/LivePreview;->gateRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 359
    return-void
.end method

.method public static setTrace(Z)V
    .registers 1

    .line 363
    invoke-static {p0}, Lwq/facemask/LandmarkTrace;->setEnabled(Z)V

    .line 364
    return-void
.end method

.method private shutdown()V
    .registers 3

    .line 431
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    .line 432
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 433
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 434
    iget-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 435
    iget-object v0, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 439
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 440
    return-void
.end method

.method public static declared-synchronized start(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 16

    const-class v1, Lwq/facemask/LivePreview;

    monitor-enter v1

    .line 264
    :try_start_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v0, v2, :cond_11

    .line 265
    const-string p0, "preview must be started on the UI thread"
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_f8

    monitor-exit v1

    return-object p0

    .line 267
    :cond_11
    nop

    .line 268
    nop

    .line 269
    nop

    .line 271
    const/16 v2, 0x28

    const/16 v3, 0x100

    const/4 v4, 0x1

    if-eqz p3, :cond_7a

    .line 272
    :try_start_1b
    const-string v0, ","

    invoke-virtual {p3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 273
    array-length v5, v0

    const/4 v6, 0x0

    if-lez v5, :cond_30

    .line 274
    aget-object v5, v0, v6

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_32

    .line 273
    :cond_30
    const/16 v5, 0x100

    .line 276
    :goto_32
    array-length v7, v0

    if-le v7, v4, :cond_40

    .line 277
    aget-object v7, v0, v4

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    goto :goto_42

    .line 276
    :cond_40
    const/16 v7, 0x28

    .line 279
    :goto_42
    array-length v8, v0

    const/4 v9, 0x2

    if-le v8, v9, :cond_57

    .line 280
    aget-object v0, v0, v9

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3
    :try_end_50
    .catchall {:try_start_1b .. :try_end_50} :catchall_5b

    if-eqz p3, :cond_53

    const/4 v6, 0x1

    .line 283
    :cond_53
    move v3, v5

    move v11, v6

    move v2, v7

    goto :goto_7b

    .line 279
    :cond_57
    move v3, v5

    move v2, v7

    const/4 v11, 0x1

    goto :goto_7b

    .line 283
    :catchall_5b
    move-exception v0

    .line 284
    :try_start_5c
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

    .line 285
    nop

    .line 286
    nop

    .line 287
    const/4 v11, 0x1

    goto :goto_7b

    .line 271
    :cond_7a
    const/4 v11, 0x1

    .line 289
    :goto_7b
    const/16 p3, 0x180

    invoke-static {p3, v3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 v0, 0xa0

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 290
    const/16 p3, 0x64

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 v0, 0x1c

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 291
    sget-object p3, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    if-eqz p3, :cond_c9

    sget-object p3, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    iget-boolean p3, p3, Lwq/facemask/LivePreview;->running:Z

    if-eqz p3, :cond_c9

    sget-object p3, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    iget-object p3, p3, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    if-ne p3, p0, :cond_c9

    .line 295
    sget-object p0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 296
    iput-boolean v11, p0, Lwq/facemask/LivePreview;->showLayer:Z

    .line 297
    if-eqz p2, :cond_be

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_be

    iget-object p1, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_be

    .line 298
    iput-object p2, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 299
    iget p1, p0, Lwq/facemask/LivePreview;->configVersion:I

    add-int/2addr p1, v4

    iput p1, p0, Lwq/facemask/LivePreview;->configVersion:I

    .line 301
    :cond_be
    iget-object p1, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object p0, p0, Lwq/facemask/LivePreview;->gateRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 302
    const-string p0, ""
    :try_end_c7
    .catchall {:try_start_5c .. :try_end_c7} :catchall_f8

    monitor-exit v1

    return-object p0

    .line 304
    :cond_c9
    :try_start_c9
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_cc
    .catchall {:try_start_c9 .. :try_end_cc} :catchall_f8

    .line 305
    if-eqz p0, :cond_f4

    if-nez p1, :cond_d1

    goto :goto_f4

    .line 309
    :cond_d1
    :try_start_d1
    new-instance v5, Lwq/facemask/LivePreview;

    .line 310
    nop

    .line 309
    move-object v6, p0

    move-object v7, p1

    move-object v8, p2

    invoke-direct/range {v5 .. v11}, Lwq/facemask/LivePreview;-><init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;IIZ)V

    .line 311
    sput-object v5, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 312
    iget-object p0, v5, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {p0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_e1
    .catchall {:try_start_d1 .. :try_end_e1} :catchall_e5

    .line 313
    :try_start_e1
    const-string p0, ""
    :try_end_e3
    .catchall {:try_start_e1 .. :try_end_e3} :catchall_f8

    monitor-exit v1

    return-object p0

    .line 314
    :catchall_e5
    move-exception v0

    move-object p0, v0

    .line 315
    :try_start_e7
    const-string p1, "facemask-preview"

    const-string p2, "start"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 316
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_f2
    .catchall {:try_start_e7 .. :try_end_f2} :catchall_f8

    monitor-exit v1

    return-object p0

    .line 306
    :cond_f4
    :goto_f4
    :try_start_f4
    const-string p0, "camera texture is not ready"
    :try_end_f6
    .catchall {:try_start_f4 .. :try_end_f6} :catchall_f8

    monitor-exit v1

    return-object p0

    .line 263
    :catchall_f8
    move-exception v0

    move-object p0, v0

    :try_start_fa
    monitor-exit v1
    :try_end_fb
    .catchall {:try_start_fa .. :try_end_fb} :catchall_f8

    throw p0
.end method

.method public static declared-synchronized stop()V
    .registers 2

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 410
    :try_start_3
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 411
    monitor-exit v0

    return-void

    .line 409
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

    .line 420
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 421
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 424
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 425
    if-eqz v0, :cond_d

    .line 426
    invoke-direct {v0}, Lwq/facemask/LivePreview;->shutdown()V

    .line 428
    :cond_d
    return-void
.end method

.method private updateOverlays()V
    .registers 4

    .line 480
    invoke-static {}, Lwq/facemask/TrackSignals;->hudEnabled()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_d

    invoke-static {}, Lwq/facemask/TrackSignals;->hudText()Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_d
    move-object v0, v1

    .line 481
    :goto_e
    if-nez v0, :cond_11

    .line 482
    goto :goto_12

    .line 481
    :cond_11
    move-object v1, v0

    .line 484
    :goto_12
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_28

    .line 485
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_4b

    .line 486
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 488
    goto :goto_4b

    .line 489
    :cond_28
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 490
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 492
    :cond_3d
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_4b

    .line 493
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 496
    :cond_4b
    :goto_4b
    invoke-static {}, Lwq/facemask/TrackSignals;->flashAlpha()F

    move-result v0

    .line 497
    iget-object v1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v1

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_66

    .line 498
    iget-object v1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 500
    :cond_66
    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .line 504
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    if-nez v0, :cond_5

    .line 505
    return-void

    .line 507
    :cond_5
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->suspended:Z

    if-eqz v0, :cond_1e

    .line 511
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_15

    .line 512
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V

    .line 513
    return-void

    .line 515
    :cond_15
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v1, p0, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 516
    return-void

    .line 518
    :cond_1e
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAttachedToWindow()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_176

    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_32

    goto/16 :goto_176

    .line 537
    :cond_32
    iget-wide v3, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_3f

    .line 538
    iput-wide v1, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    .line 539
    const-string v0, "preview: camera texture ready again"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 541
    :cond_3f
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->logged:Z

    const-string v1, "facemask-preview"

    const/4 v2, 0x1

    if-nez v0, :cond_c3

    .line 542
    iput-boolean v2, p0, Lwq/facemask/LivePreview;->logged:Z

    .line 543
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

    .line 544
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

    .line 545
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

    .line 546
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

    .line 543
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 547
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 548
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 550
    :cond_c3
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->busy:Z

    if-nez v0, :cond_16d

    iget-object v0, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    if-eqz v0, :cond_16d

    .line 551
    iget-object v0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    iget v3, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    aget-object v5, v0, v3

    .line 552
    iget v0, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    xor-int/2addr v0, v2

    iput v0, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    .line 553
    nop

    .line 559
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 560
    invoke-direct {p0, v8, v9}, Lwq/facemask/LivePreview;->frameStamp(J)J

    move-result-wide v6

    .line 562
    const/4 v3, 0x0

    :try_start_e0
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    .line 563
    iget-object v4, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v4}, Landroid/view/TextureView;->getHeight()I

    move-result v4

    .line 564
    if-lez v0, :cond_15c

    if-lez v4, :cond_15c

    .line 565
    if-ne v0, v4, :cond_fd

    .line 569
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0, v5}, Landroid/view/TextureView;->getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_15c

    .line 570
    nop

    .line 572
    const/4 v3, 0x1

    goto :goto_15c

    .line 576
    :cond_fd
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_111

    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    if-ne v10, v0, :cond_111

    .line 577
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    if-eq v10, v4, :cond_122

    .line 578
    :cond_111
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_11a

    .line 579
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 581
    :cond_11a
    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v4, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    iput-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 583
    :cond_122
    iget-object v10, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    iget-object v11, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10, v11}, Landroid/view/TextureView;->getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v10

    if-eqz v10, :cond_15c

    .line 584
    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 585
    sub-int/2addr v0, v10

    div-int/lit8 v0, v0, 0x2

    .line 586
    sub-int/2addr v4, v10

    div-int/lit8 v4, v4, 0x2

    .line 587
    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 588
    iget-object v12, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 589
    new-instance v13, Landroid/graphics/Rect;

    add-int v14, v0, v10

    add-int/2addr v10, v4

    invoke-direct {v13, v0, v4, v14, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 590
    new-instance v0, Landroid/graphics/Rect;

    iget v4, p0, Lwq/facemask/LivePreview;->size:I

    iget v10, p0, Lwq/facemask/LivePreview;->size:I

    invoke-direct {v0, v3, v3, v4, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    sget-object v4, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    .line 588
    invoke-virtual {v11, v12, v13, v0, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_153
    .catchall {:try_start_e0 .. :try_end_153} :catchall_156

    .line 591
    nop

    .line 595
    const/4 v3, 0x1

    goto :goto_15c

    :catchall_156
    move-exception v0

    .line 596
    const-string v4, "sample"

    invoke-static {v1, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 598
    :cond_15c
    :goto_15c
    if-eqz v3, :cond_16d

    .line 599
    iget-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v4, Lwq/facemask/LivePreview$Frame;

    invoke-direct/range {v4 .. v9}, Lwq/facemask/LivePreview$Frame;-><init>(Landroid/graphics/Bitmap;JJ)V

    invoke-virtual {v0, v4}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16d

    .line 600
    iput-boolean v2, p0, Lwq/facemask/LivePreview;->busy:Z

    .line 604
    :cond_16d
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v1, p0, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 605
    return-void

    .line 524
    :cond_176
    :goto_176
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 525
    iget-wide v5, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    cmp-long v0, v5, v1

    if-nez v0, :cond_188

    .line 526
    iput-wide v3, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    .line 527
    const-string v0, "preview: camera texture unavailable, waiting"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    goto :goto_1b1

    .line 528
    :cond_188
    iget-wide v0, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    sub-long v0, v3, v0

    const-wide/16 v5, 0x1770

    cmp-long v2, v0, v5

    if-lez v2, :cond_1b1

    .line 529
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "preview: camera texture gone for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    sub-long/2addr v3, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 530
    const-string v1, "ms, stopping"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 529
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 531
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V

    .line 532
    return-void

    .line 528
    :cond_1b1
    :goto_1b1
    nop

    .line 534
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v1, p0, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 535
    return-void
.end method
