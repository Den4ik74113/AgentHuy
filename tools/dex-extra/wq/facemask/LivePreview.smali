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
    .registers 13

    .line 65
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 585
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    .line 586
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    sput-object v2, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    .line 587
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    sput-object v3, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    .line 588
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    sput-object v4, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    .line 589
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    sput-object v5, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    .line 591
    const/16 v6, 0x15

    new-array v6, v6, [[I

    .line 592
    const/4 v7, 0x2

    new-array v8, v7, [I

    aput v0, v8, v0

    const/4 v9, 0x0

    aput-object v8, v6, v9

    filled-new-array {v0, v7}, [I

    move-result-object v8

    aput-object v8, v6, v0

    const/4 v8, 0x3

    filled-new-array {v7, v8}, [I

    move-result-object v10

    aput-object v10, v6, v7

    const/4 v10, 0x4

    filled-new-array {v8, v10}, [I

    move-result-object v11

    aput-object v11, v6, v8

    .line 593
    new-array v8, v7, [I

    const/4 v11, 0x5

    aput v11, v8, v0

    aput-object v8, v6, v10

    const/4 v8, 0x6

    filled-new-array {v11, v8}, [I

    move-result-object v10

    aput-object v10, v6, v11

    const/4 v10, 0x7

    filled-new-array {v8, v10}, [I

    move-result-object v12

    aput-object v12, v6, v8

    const/16 v8, 0x8

    filled-new-array {v10, v8}, [I

    move-result-object v12

    aput-object v12, v6, v10

    .line 594
    const/16 v10, 0x9

    filled-new-array {v11, v10}, [I

    move-result-object v11

    aput-object v11, v6, v8

    const/16 v8, 0xa

    filled-new-array {v10, v8}, [I

    move-result-object v11

    aput-object v11, v6, v10

    const/16 v11, 0xb

    filled-new-array {v8, v11}, [I

    move-result-object v12

    aput-object v12, v6, v8

    const/16 v8, 0xc

    filled-new-array {v11, v8}, [I

    move-result-object v12

    aput-object v12, v6, v11

    .line 595
    const/16 v11, 0xd

    filled-new-array {v10, v11}, [I

    move-result-object v10

    aput-object v10, v6, v8

    const/16 v8, 0xe

    filled-new-array {v11, v8}, [I

    move-result-object v10

    aput-object v10, v6, v11

    const/16 v10, 0xf

    filled-new-array {v8, v10}, [I

    move-result-object v12

    aput-object v12, v6, v8

    const/16 v8, 0x10

    filled-new-array {v10, v8}, [I

    move-result-object v12

    aput-object v12, v6, v10

    .line 596
    const/16 v10, 0x11

    filled-new-array {v11, v10}, [I

    move-result-object v11

    aput-object v11, v6, v8

    const/16 v8, 0x12

    filled-new-array {v10, v8}, [I

    move-result-object v11

    aput-object v11, v6, v10

    const/16 v11, 0x13

    filled-new-array {v8, v11}, [I

    move-result-object v12

    aput-object v12, v6, v8

    const/16 v8, 0x14

    filled-new-array {v11, v8}, [I

    move-result-object v12

    aput-object v12, v6, v11

    .line 597
    new-array v7, v7, [I

    aput v10, v7, v0

    aput-object v7, v6, v8

    .line 591
    sput-object v6, Lwq/facemask/LivePreview;->HAND_EDGES:[[I

    .line 600
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 601
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setDither(Z)V

    .line 602
    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 603
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 604
    const v1, -0xff1a01

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 605
    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 606
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 607
    const v1, -0xe8bc

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 608
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 609
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 610
    const v1, -0xff0078

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 611
    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 612
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 613
    const/high16 v0, 0x40000000    # 2.0f

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 614
    const v0, -0x33ff0078    # -3.3816096E7f

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 615
    return-void
.end method

.method private constructor <init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;II)V
    .registers 12

    .line 159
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
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    .line 92
    nop

    .line 93
    new-instance v2, Lwq/facemask/LivePreview$1;

    invoke-direct {v2, p0}, Lwq/facemask/LivePreview$1;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v2, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    .line 103
    new-instance v3, Lwq/facemask/LivePreview$2;

    invoke-direct {v3, p0}, Lwq/facemask/LivePreview$2;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v3, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    .line 114
    new-instance v3, Lwq/facemask/LivePreview$3;

    invoke-direct {v3, p0}, Lwq/facemask/LivePreview$3;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v3, p0, Lwq/facemask/LivePreview;->showRunnable:Ljava/lang/Runnable;

    .line 137
    iput-boolean v1, p0, Lwq/facemask/LivePreview;->running:Z

    .line 155
    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 161
    iput-object p1, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    .line 162
    iput-object p3, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 163
    iput v1, p0, Lwq/facemask/LivePreview;->configVersion:I

    .line 164
    iput p4, p0, Lwq/facemask/LivePreview;->size:I

    .line 165
    iput p5, p0, Lwq/facemask/LivePreview;->intervalMs:I

    .line 166
    nop

    .line 167
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    instance-of p3, p3, Landroid/view/ViewGroup;

    const/4 p5, 0x0

    if-eqz p3, :cond_59

    .line 168
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_5a

    .line 167
    :cond_59
    move-object p1, p5

    .line 170
    :goto_5a
    if-eqz p1, :cond_5d

    move-object p2, p1

    :cond_5d
    iput-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    .line 171
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p4, p4, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 p3, 0x0

    aput-object p1, v0, p3

    .line 172
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p4, p4, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    aput-object p1, v0, v1

    .line 174
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {p1, p4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    .line 175
    sget-object p4, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 176
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 177
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 178
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 179
    sget-boolean p4, Lwq/facemask/LivePreview;->cameraAllowed:Z

    if-eqz p4, :cond_8f

    const/4 p4, 0x0

    goto :goto_90

    :cond_8f
    const/4 p4, 0x4

    :goto_90
    invoke-virtual {p1, p4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 180
    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    .line 181
    const/4 v0, -0x1

    invoke-direct {p4, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 180
    invoke-virtual {p2, p1, p4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    invoke-virtual {p1}, Landroid/widget/ImageView;->bringToFront()V

    .line 186
    new-instance p1, Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {p1, p4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    .line 187
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 188
    const/4 p4, 0x0

    invoke-virtual {p1, p4}, Landroid/view/View;->setAlpha(F)V

    .line 189
    invoke-virtual {p1, p3}, Landroid/view/View;->setClickable(Z)V

    .line 190
    invoke-virtual {p1, p3}, Landroid/view/View;->setFocusable(Z)V

    .line 191
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 192
    invoke-direct {v3, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 191
    invoke-virtual {p2, p1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    new-instance p1, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    .line 194
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 195
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 196
    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, -0x1000000

    const/high16 v5, 0x40400000    # 3.0f

    invoke-virtual {p1, v5, p4, v3, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 197
    const/high16 p4, 0x73000000

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 198
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p4

    iget p4, p4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x40a00000    # 5.0f

    mul-float p4, p4, v3

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr p4, v3

    float-to-int p4, p4

    .line 199
    invoke-virtual {p1, p4, p4, p4, p4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 200
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 201
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 202
    const/16 p3, 0x8

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 203
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    .line 204
    nop

    .line 205
    const p4, 0x800033

    const/4 v3, -0x2

    invoke-direct {p3, v0, v3, p4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 203
    invoke-virtual {p2, p1, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    invoke-virtual {p1}, Landroid/widget/TextView;->bringToFront()V

    .line 212
    invoke-virtual {p2, v2}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 213
    invoke-direct {p0}, Lwq/facemask/LivePreview;->layoutSquare()V

    .line 215
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lwq/facemask/LivePreview$Worker;

    invoke-direct {p2, p0, p5}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    .line 216
    const-string p2, "facemask-preview"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 217
    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 218
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 219
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 222
    invoke-direct {p0}, Lwq/facemask/LivePreview;->layoutSquare()V

    return-void
.end method

.method static synthetic access$1(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 417
    invoke-direct {p0}, Lwq/facemask/LivePreview;->detach()V

    return-void
.end method

.method static synthetic access$10(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;
    .registers 1

    .line 69
    iget-object p0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$11(Lwq/facemask/LivePreview;)I
    .registers 1

    .line 77
    iget p0, p0, Lwq/facemask/LivePreview;->size:I

    return p0
.end method

.method static synthetic access$12(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V
    .registers 2

    .line 136
    iput-object p1, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    return-void
.end method

.method static synthetic access$13(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;
    .registers 1

    .line 80
    iget-object p0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$14(Lwq/facemask/LivePreview;)Landroid/os/Handler;
    .registers 1

    .line 72
    iget-object p0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$15(Lwq/facemask/LivePreview;)Ljava/lang/String;
    .registers 1

    .line 75
    iget-object p0, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$16(Lwq/facemask/LivePreview;)I
    .registers 1

    .line 76
    iget p0, p0, Lwq/facemask/LivePreview;->configVersion:I

    return p0
.end method

.method static synthetic access$17(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;
    .registers 1

    .line 73
    iget-object p0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    return-object p0
.end method

.method static synthetic access$18(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 147
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->busy:Z

    return-void
.end method

.method static synthetic access$19(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 438
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->postShow(Landroid/graphics/Bitmap;)V

    return-void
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

    .line 622
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$22(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 649
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->drawHandDots(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$23(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 150
    iget-wide v0, p0, Lwq/facemask/LivePreview;->processed:J

    return-wide v0
.end method

.method static synthetic access$24(Lwq/facemask/LivePreview;J)V
    .registers 3

    .line 150
    iput-wide p1, p0, Lwq/facemask/LivePreview;->processed:J

    return-void
.end method

.method static synthetic access$25(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 151
    iget-wide v0, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-wide v0
.end method

.method static synthetic access$26(Lwq/facemask/LivePreview;J)V
    .registers 3

    .line 151
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-void
.end method

.method static synthetic access$27(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 137
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->running:Z

    return-void
.end method

.method static synthetic access$28(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;
    .registers 1

    .line 103
    iget-object p0, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$29(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 373
    invoke-direct {p0}, Lwq/facemask/LivePreview;->applyGate()V

    return-void
.end method

.method static synthetic access$3(Lwq/facemask/LivePreview;)Landroid/graphics/Bitmap;
    .registers 1

    .line 89
    iget-object p0, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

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

    .line 137
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->running:Z

    return p0
.end method

.method static synthetic access$7(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 146
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->suspended:Z

    return p0
.end method

.method static synthetic access$8(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 454
    invoke-direct {p0}, Lwq/facemask/LivePreview;->updateOverlays()V

    return-void
.end method

.method static synthetic access$9()Z
    .registers 1

    .line 65
    sget-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    return v0
.end method

.method private applyGate()V
    .registers 3

    .line 374
    sget-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lwq/facemask/LivePreview;->suspended:Z

    if-nez v0, :cond_f

    .line 375
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 376
    goto :goto_28

    .line 377
    :cond_f
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 378
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 379
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 380
    iget-object v0, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 382
    :goto_28
    return-void
.end method

.method private detach()V
    .registers 4

    .line 418
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->detached:Z

    if-eqz v0, :cond_5

    .line 419
    return-void

    .line 421
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->detached:Z

    .line 422
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 423
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 424
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 425
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 426
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 427
    iget-object v0, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_33

    .line 428
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 429
    iput-object v1, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 431
    :cond_33
    iget-object v0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    monitor-enter v0

    .line 432
    :try_start_36
    iput-object v1, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    .line 433
    const/4 v1, 0x0

    iput-boolean v1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    .line 431
    monitor-exit v0

    .line 435
    return-void

    .line 431
    :catchall_3d
    move-exception v1

    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_36 .. :try_end_3f} :catchall_3d

    throw v1
.end method

.method private drawHandDots(Landroid/graphics/Bitmap;)V
    .registers 15

    .line 650
    invoke-static {}, Lwq/facemask/TrackSignals;->hudEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    .line 651
    return-void

    .line 653
    :cond_7
    invoke-static {}, Lwq/facemask/TrackSignals;->handLandmarks()[F

    move-result-object v0

    .line 654
    if-eqz v0, :cond_98

    array-length v1, v0

    const/16 v2, 0x2a

    if-ge v1, v2, :cond_14

    goto/16 :goto_98

    .line 657
    :cond_14
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 658
    iget p1, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float p1, p1

    const/high16 v2, 0x42b40000    # 90.0f

    div-float/2addr p1, v2

    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 659
    sget-object v2, Lwq/facemask/LivePreview;->HAND_EDGES:[[I

    array-length v9, v2

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_2a
    const/4 v3, 0x1

    if-lt v11, v9, :cond_66

    .line 666
    nop

    :goto_2e
    const/16 v2, 0x15

    if-lt v10, v2, :cond_33

    .line 674
    return-void

    .line 667
    :cond_33
    mul-int/lit8 v2, v10, 0x2

    aget v4, v0, v2

    iget v5, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v6, v5

    mul-float v4, v4, v6

    .line 668
    add-int/2addr v2, v3

    aget v2, v0, v2

    int-to-float v6, v5

    mul-float v2, v2, v6

    .line 669
    const/4 v6, 0x0

    cmpg-float v7, v4, v6

    if-ltz v7, :cond_63

    cmpg-float v6, v2, v6

    if-ltz v6, :cond_63

    int-to-float v6, v5

    cmpl-float v6, v4, v6

    if-gez v6, :cond_63

    int-to-float v5, v5

    cmpl-float v5, v2, v5

    if-ltz v5, :cond_56

    .line 670
    goto :goto_63

    .line 672
    :cond_56
    if-nez v10, :cond_5d

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float v5, v5, p1

    goto :goto_5e

    :cond_5d
    move v5, p1

    :goto_5e
    sget-object v6, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v2, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 666
    :cond_63
    :goto_63
    add-int/lit8 v10, v10, 0x1

    goto :goto_2e

    .line 659
    :cond_66
    aget-object v4, v2, v11

    .line 660
    aget v5, v4, v10

    mul-int/lit8 v6, v5, 0x2

    aget v6, v0, v6

    iget v7, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v8, v7

    mul-float v6, v6, v8

    .line 661
    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v3

    aget v5, v0, v5

    int-to-float v8, v7

    mul-float v5, v5, v8

    .line 662
    aget v4, v4, v3

    mul-int/lit8 v8, v4, 0x2

    aget v8, v0, v8

    int-to-float v12, v7

    mul-float v8, v8, v12

    .line 663
    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v3

    aget v3, v0, v4

    int-to-float v4, v7

    mul-float v7, v3, v4

    .line 664
    sget-object v12, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    move-object v3, v1

    move v4, v6

    move v6, v8

    move-object v8, v12

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 659
    add-int/lit8 v11, v11, 0x1

    goto :goto_2a

    .line 655
    :cond_98
    :goto_98
    return-void
.end method

.method private drawTrace(Landroid/graphics/Bitmap;)V
    .registers 11

    .line 623
    invoke-static {}, Lwq/facemask/LandmarkTrace;->snapshot()[F

    move-result-object v0

    .line 624
    if-eqz v0, :cond_5c

    array-length v1, v0

    if-nez v1, :cond_a

    goto :goto_5c

    .line 627
    :cond_a
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 628
    iget p1, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float p1, p1

    const/high16 v2, 0x43000000    # 128.0f

    div-float/2addr p1, v2

    const/high16 v2, 0x3fa00000    # 1.25f

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 629
    const/4 v2, 0x0

    :goto_1c
    add-int/lit8 v3, v2, 0x1

    array-length v4, v0

    if-lt v3, v4, :cond_22

    .line 639
    return-void

    .line 630
    :cond_22
    div-int/lit8 v4, v2, 0x2

    .line 631
    aget v5, v0, v2

    iget v6, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v7, v6

    mul-float v5, v5, v7

    .line 632
    aget v3, v0, v3

    int-to-float v7, v6

    mul-float v3, v3, v7

    .line 633
    const/4 v7, 0x0

    cmpg-float v8, v5, v7

    if-ltz v8, :cond_59

    cmpg-float v7, v3, v7

    if-ltz v7, :cond_59

    int-to-float v7, v6

    cmpl-float v7, v5, v7

    if-gez v7, :cond_59

    int-to-float v6, v6

    cmpl-float v6, v3, v6

    if-ltz v6, :cond_44

    .line 634
    goto :goto_59

    .line 636
    :cond_44
    const/16 v6, 0x1d4

    if-lt v4, v6, :cond_4e

    const v7, 0x3fe66666    # 1.8f

    mul-float v7, v7, p1

    goto :goto_4f

    :cond_4e
    move v7, p1

    .line 637
    :goto_4f
    if-lt v4, v6, :cond_54

    sget-object v4, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    goto :goto_56

    :cond_54
    sget-object v4, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    .line 636
    :goto_56
    invoke-virtual {v1, v5, v3, v7, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 629
    :cond_59
    :goto_59
    add-int/lit8 v2, v2, 0x2

    goto :goto_1c

    .line 625
    :cond_5c
    :goto_5c
    return-void
.end method

.method private frameStamp(J)J
    .registers 11

    .line 690
    const-wide/16 v0, 0x0

    :try_start_2
    iget-object v2, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v2}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v2

    .line 691
    if-eqz v2, :cond_4d

    .line 692
    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v2

    .line 693
    cmp-long v4, v2, v0

    if-lez v4, :cond_4d

    .line 694
    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    .line 695
    sub-long v2, p1, v2

    .line 696
    cmp-long v4, v2, v0

    if-ltz v4, :cond_4d

    const-wide/16 v4, 0x190

    cmp-long v6, v2, v4

    if-gtz v6, :cond_4d

    .line 697
    iget-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v6, v4, v0

    if-gez v6, :cond_2b

    .line 698
    iput-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 699
    goto :goto_32

    .line 700
    :cond_2b
    sub-long/2addr v2, v4

    const-wide/16 v6, 0x8

    div-long/2addr v2, v6

    add-long/2addr v4, v2

    iput-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 702
    :goto_32
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v4, v2, v0

    if-gez v4, :cond_3b

    .line 703
    iput-wide v0, p0, Lwq/facemask/LivePreview;->latencyMs:J

    goto :goto_44

    .line 704
    :cond_3b
    const-wide/16 v4, 0x12c

    cmp-long v6, v2, v4

    if-lez v6, :cond_44

    .line 705
    iput-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J
    :try_end_43
    .catchall {:try_start_2 .. :try_end_43} :catchall_45

    .line 710
    goto :goto_4d

    .line 704
    :cond_44
    :goto_44
    goto :goto_4d

    .line 710
    :catchall_45
    move-exception v2

    .line 711
    const-string v3, "facemask-preview"

    const-string v4, "timestamp"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 713
    :cond_4d
    :goto_4d
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_54

    sub-long/2addr p1, v2

    .line 714
    :cond_54
    iget-wide v0, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    cmp-long v2, p1, v0

    if-gtz v2, :cond_5d

    .line 715
    const-wide/16 p1, 0x1

    add-long/2addr p1, v0

    .line 717
    :cond_5d
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    .line 718
    return-wide p1
.end method

.method public static declared-synchronized isRunning()Z
    .registers 2

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 390
    :try_start_3
    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 391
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

    .line 389
    :catchall_11
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private layoutSquare()V
    .registers 5

    .line 223
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    .line 224
    iget-object v1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    .line 225
    if-lez v0, :cond_3c

    if-gtz v1, :cond_11

    goto :goto_3c

    .line 228
    :cond_11
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 229
    iget-object v1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 230
    instance-of v2, v1, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_3b

    .line 231
    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 232
    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/16 v3, 0x11

    if-ne v2, v0, :cond_30

    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v2, v0, :cond_30

    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v2, v3, :cond_30

    .line 233
    return-void

    .line 235
    :cond_30
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 236
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 237
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 238
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    :cond_3b
    return-void

    .line 226
    :cond_3c
    :goto_3c
    return-void
.end method

.method private postShow(Landroid/graphics/Bitmap;)V
    .registers 3

    .line 439
    iget-object v0, p0, Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;

    monitor-enter v0

    .line 440
    :try_start_3
    iput-object p1, p0, Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;

    .line 441
    iget-boolean p1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    if-eqz p1, :cond_b

    .line 442
    monitor-exit v0

    return-void

    .line 444
    :cond_b
    const/4 p1, 0x1

    iput-boolean p1, p0, Lwq/facemask/LivePreview;->showPosted:Z

    .line 439
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_17

    .line 446
    iget-object p1, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lwq/facemask/LivePreview;->showRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 447
    return-void

    .line 439
    :catchall_17
    move-exception p1

    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw p1
.end method

.method public static setCameraAllowed(Z)V
    .registers 3

    .line 299
    sput-boolean p0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 300
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 301
    if-nez v0, :cond_7

    .line 302
    return-void

    .line 304
    :cond_7
    if-nez p0, :cond_c

    .line 305
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 307
    :cond_c
    iget-object p0, v0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    new-instance v1, Lwq/facemask/LivePreview$4;

    invoke-direct {v1, v0}, Lwq/facemask/LivePreview$4;-><init>(Lwq/facemask/LivePreview;)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 313
    return-void
.end method

.method public static setConfig(Ljava/lang/String;)V
    .registers 3

    .line 358
    if-eqz p0, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_2a

    .line 361
    :cond_9
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 362
    if-eqz v0, :cond_29

    iget-boolean v1, v0, Lwq/facemask/LivePreview;->running:Z

    if-nez v1, :cond_12

    goto :goto_29

    .line 365
    :cond_12
    iget-object v1, v0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 366
    return-void

    .line 368
    :cond_1b
    iput-object p0, v0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 369
    iget p0, v0, Lwq/facemask/LivePreview;->configVersion:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v0, Lwq/facemask/LivePreview;->configVersion:I

    .line 370
    const-string p0, "preview: config updated"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 371
    return-void

    .line 363
    :cond_29
    :goto_29
    return-void

    .line 359
    :cond_2a
    :goto_2a
    return-void
.end method

.method public static setSuspended(Z)V
    .registers 3

    .line 326
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 327
    if-nez v0, :cond_5

    .line 328
    return-void

    .line 330
    :cond_5
    iput-boolean p0, v0, Lwq/facemask/LivePreview;->suspended:Z

    .line 331
    if-nez p0, :cond_c

    .line 334
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 336
    :cond_c
    iget-object p0, v0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    new-instance v1, Lwq/facemask/LivePreview$5;

    invoke-direct {v1, v0}, Lwq/facemask/LivePreview$5;-><init>(Lwq/facemask/LivePreview;)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 342
    return-void
.end method

.method public static setTrace(Z)V
    .registers 1

    .line 346
    invoke-static {p0}, Lwq/facemask/LandmarkTrace;->setEnabled(Z)V

    .line 347
    return-void
.end method

.method private shutdown()V
    .registers 3

    .line 406
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    .line 407
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 408
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 409
    iget-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 410
    iget-object v0, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 414
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 415
    return-void
.end method

.method public static declared-synchronized start(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 251
    :try_start_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_11

    .line 252
    const-string p0, "preview must be started on the UI thread"
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_b8

    monitor-exit v0

    return-object p0

    .line 254
    :cond_11
    :try_start_11
    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    if-eqz v1, :cond_23

    iget-boolean v1, v1, Lwq/facemask/LivePreview;->running:Z

    if-eqz v1, :cond_23

    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    iget-object v1, v1, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    if-ne v1, p0, :cond_23

    .line 255
    const-string p0, ""
    :try_end_21
    .catchall {:try_start_11 .. :try_end_21} :catchall_b8

    monitor-exit v0

    return-object p0

    .line 257
    :cond_23
    :try_start_23
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_b8

    .line 258
    if-eqz p0, :cond_b4

    if-nez p1, :cond_2c

    goto/16 :goto_b4

    .line 261
    :cond_2c
    nop

    .line 262
    nop

    .line 264
    const/16 v1, 0x28

    const/16 v2, 0x100

    if-eqz p3, :cond_7a

    .line 265
    :try_start_34
    const-string v3, ","

    invoke-virtual {p3, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 266
    array-length v4, v3

    if-lez v4, :cond_49

    .line 267
    const/4 v4, 0x0

    aget-object v4, v3, v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_4b

    .line 266
    :cond_49
    const/16 v4, 0x100

    .line 269
    :goto_4b
    array-length v5, v3

    const/4 v6, 0x1

    if-le v5, v6, :cond_5b

    .line 270
    aget-object v3, v3, v6

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_59
    .catchall {:try_start_34 .. :try_end_59} :catchall_5d

    .line 276
    move v2, v4

    goto :goto_7a

    .line 269
    :cond_5b
    move v2, v4

    goto :goto_7a

    .line 276
    :catchall_5d
    move-exception v3

    .line 277
    :try_start_5e
    const-string v4, "facemask-preview"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "bad preview quality \'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v5, "\', using defaults"

    invoke-virtual {p3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v4, p3, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 278
    nop

    .line 279
    nop

    .line 281
    :cond_7a
    :goto_7a
    const/16 p3, 0x180

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 v2, 0xa0

    invoke-static {v2, p3}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 282
    const/16 p3, 0x64

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 v1, 0x1c

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result v8
    :try_end_92
    .catchall {:try_start_5e .. :try_end_92} :catchall_b8

    .line 284
    :try_start_92
    new-instance p3, Lwq/facemask/LivePreview;

    move-object v3, p3

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v3 .. v8}, Lwq/facemask/LivePreview;-><init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;II)V

    .line 285
    sput-object p3, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 286
    iget-object p0, p3, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {p0, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_a2
    .catchall {:try_start_92 .. :try_end_a2} :catchall_a6

    .line 287
    :try_start_a2
    const-string p0, ""
    :try_end_a4
    .catchall {:try_start_a2 .. :try_end_a4} :catchall_b8

    monitor-exit v0

    return-object p0

    .line 288
    :catchall_a6
    move-exception p0

    .line 289
    :try_start_a7
    const-string p1, "facemask-preview"

    const-string p2, "start"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 290
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_b2
    .catchall {:try_start_a7 .. :try_end_b2} :catchall_b8

    monitor-exit v0

    return-object p0

    .line 259
    :cond_b4
    :goto_b4
    :try_start_b4
    const-string p0, "camera texture is not ready"
    :try_end_b6
    .catchall {:try_start_b4 .. :try_end_b6} :catchall_b8

    monitor-exit v0

    return-object p0

    .line 250
    :catchall_b8
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized stop()V
    .registers 2

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 385
    :try_start_3
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 386
    monitor-exit v0

    return-void

    .line 384
    :catchall_8
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static stopLocked()V
    .registers 2

    .line 395
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 396
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 399
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 400
    if-eqz v0, :cond_d

    .line 401
    invoke-direct {v0}, Lwq/facemask/LivePreview;->shutdown()V

    .line 403
    :cond_d
    return-void
.end method

.method private updateOverlays()V
    .registers 4

    .line 455
    invoke-static {}, Lwq/facemask/TrackSignals;->hudEnabled()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_d

    invoke-static {}, Lwq/facemask/TrackSignals;->hudText()Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_d
    move-object v0, v1

    .line 456
    :goto_e
    if-nez v0, :cond_11

    .line 457
    goto :goto_12

    .line 456
    :cond_11
    move-object v1, v0

    .line 459
    :goto_12
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_28

    .line 460
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_4b

    .line 461
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 463
    goto :goto_4b

    .line 464
    :cond_28
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 465
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 467
    :cond_3d
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_4b

    .line 468
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 471
    :cond_4b
    :goto_4b
    invoke-static {}, Lwq/facemask/TrackSignals;->flashAlpha()F

    move-result v0

    .line 472
    iget-object v1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v1

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_66

    .line 473
    iget-object v1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 475
    :cond_66
    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .line 479
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    if-nez v0, :cond_5

    .line 480
    return-void

    .line 482
    :cond_5
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->suspended:Z

    if-eqz v0, :cond_1e

    .line 486
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_15

    .line 487
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V

    .line 488
    return-void

    .line 490
    :cond_15
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v1, p0, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 491
    return-void

    .line 493
    :cond_1e
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAttachedToWindow()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_170

    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_32

    goto/16 :goto_170

    .line 513
    :cond_32
    iget-wide v3, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_3f

    .line 514
    iput-wide v1, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    .line 515
    const-string v0, "preview: camera texture ready again"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 517
    :cond_3f
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->logged:Z

    const-string v1, "facemask-preview"

    const/4 v2, 0x1

    if-nez v0, :cond_c3

    .line 518
    iput-boolean v2, p0, Lwq/facemask/LivePreview;->logged:Z

    .line 519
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

    .line 520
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

    .line 521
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

    .line 522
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

    .line 519
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 523
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 526
    :cond_c3
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->busy:Z

    if-nez v0, :cond_167

    iget-object v0, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    if-eqz v0, :cond_167

    .line 527
    iget-object v0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    iget v3, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    aget-object v5, v0, v3

    .line 528
    xor-int/lit8 v0, v3, 0x1

    iput v0, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    .line 529
    nop

    .line 536
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 537
    invoke-direct {p0, v8, v9}, Lwq/facemask/LivePreview;->frameStamp(J)J

    move-result-wide v6

    .line 539
    const/4 v0, 0x0

    :try_start_df
    iget-object v3, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v3}, Landroid/view/TextureView;->getWidth()I

    move-result v3

    .line 540
    iget-object v4, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v4}, Landroid/view/TextureView;->getHeight()I

    move-result v4

    .line 541
    if-lez v3, :cond_155

    if-lez v4, :cond_155

    .line 542
    if-ne v3, v4, :cond_fc

    .line 546
    iget-object v3, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v3, v5}, Landroid/view/TextureView;->getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_155

    .line 547
    nop

    .line 549
    const/4 v0, 0x1

    goto :goto_155

    .line 553
    :cond_fc
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_10e

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    if-ne v10, v3, :cond_10e

    .line 554
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    if-eq v10, v4, :cond_11d

    .line 555
    :cond_10e
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_115

    .line 556
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 558
    :cond_115
    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    iput-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 560
    :cond_11d
    iget-object v10, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    iget-object v11, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10, v11}, Landroid/view/TextureView;->getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v10

    if-eqz v10, :cond_155

    .line 561
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 562
    sub-int/2addr v3, v10

    div-int/lit8 v3, v3, 0x2

    .line 563
    sub-int/2addr v4, v10

    div-int/lit8 v4, v4, 0x2

    .line 564
    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 565
    iget-object v12, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 566
    new-instance v13, Landroid/graphics/Rect;

    add-int v14, v3, v10

    add-int/2addr v10, v4

    invoke-direct {v13, v3, v4, v14, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 567
    new-instance v3, Landroid/graphics/Rect;

    iget v4, p0, Lwq/facemask/LivePreview;->size:I

    invoke-direct {v3, v0, v0, v4, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    sget-object v4, Lwq/facemask/LivePreview;->FILTER_PAINT:Landroid/graphics/Paint;

    .line 565
    invoke-virtual {v11, v12, v13, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_14c
    .catchall {:try_start_df .. :try_end_14c} :catchall_14f

    .line 568
    nop

    .line 572
    const/4 v0, 0x1

    goto :goto_155

    :catchall_14f
    move-exception v3

    .line 573
    const-string v4, "sample"

    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 575
    :cond_155
    :goto_155
    if-eqz v0, :cond_167

    .line 576
    iget-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v1, Lwq/facemask/LivePreview$Frame;

    move-object v4, v1

    invoke-direct/range {v4 .. v9}, Lwq/facemask/LivePreview$Frame;-><init>(Landroid/graphics/Bitmap;JJ)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_167

    .line 577
    iput-boolean v2, p0, Lwq/facemask/LivePreview;->busy:Z

    .line 581
    :cond_167
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v1, p0, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 582
    return-void

    .line 500
    :cond_170
    :goto_170
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 501
    iget-wide v5, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    cmp-long v0, v5, v1

    if-nez v0, :cond_182

    .line 502
    iput-wide v3, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    .line 503
    const-string v0, "preview: camera texture unavailable, waiting"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    goto :goto_1a9

    .line 504
    :cond_182
    sub-long v0, v3, v5

    const-wide/16 v5, 0x1770

    cmp-long v2, v0, v5

    if-lez v2, :cond_1a9

    .line 505
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "preview: camera texture gone for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    sub-long/2addr v3, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 506
    const-string v1, "ms, stopping"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 505
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 507
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V

    .line 508
    return-void

    .line 504
    :cond_1a9
    :goto_1a9
    nop

    .line 510
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v1, p0, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 511
    return-void
.end method
