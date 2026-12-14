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
.field private static final DEFAULT_INTERVAL_MS:I = 0x21

.field private static final DEFAULT_SIZE:I = 0x140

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
    .registers 12

    .line 65
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 459
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    sput-object v1, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    .line 460
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    sput-object v2, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    .line 461
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    sput-object v3, Lwq/facemask/LivePreview;->HAND_DOT_PAINT:Landroid/graphics/Paint;

    .line 462
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    sput-object v4, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    .line 464
    const/16 v5, 0x15

    new-array v5, v5, [[I

    .line 465
    const/4 v6, 0x2

    new-array v7, v6, [I

    aput v0, v7, v0

    const/4 v8, 0x0

    aput-object v7, v5, v8

    filled-new-array {v0, v6}, [I

    move-result-object v7

    aput-object v7, v5, v0

    const/4 v7, 0x3

    filled-new-array {v6, v7}, [I

    move-result-object v9

    aput-object v9, v5, v6

    const/4 v9, 0x4

    filled-new-array {v7, v9}, [I

    move-result-object v10

    aput-object v10, v5, v7

    .line 466
    new-array v7, v6, [I

    const/4 v10, 0x5

    aput v10, v7, v0

    aput-object v7, v5, v9

    const/4 v7, 0x6

    filled-new-array {v10, v7}, [I

    move-result-object v9

    aput-object v9, v5, v10

    const/4 v9, 0x7

    filled-new-array {v7, v9}, [I

    move-result-object v11

    aput-object v11, v5, v7

    const/16 v7, 0x8

    filled-new-array {v9, v7}, [I

    move-result-object v11

    aput-object v11, v5, v9

    .line 467
    const/16 v9, 0x9

    filled-new-array {v10, v9}, [I

    move-result-object v10

    aput-object v10, v5, v7

    const/16 v7, 0xa

    filled-new-array {v9, v7}, [I

    move-result-object v10

    aput-object v10, v5, v9

    const/16 v10, 0xb

    filled-new-array {v7, v10}, [I

    move-result-object v11

    aput-object v11, v5, v7

    const/16 v7, 0xc

    filled-new-array {v10, v7}, [I

    move-result-object v11

    aput-object v11, v5, v10

    .line 468
    const/16 v10, 0xd

    filled-new-array {v9, v10}, [I

    move-result-object v9

    aput-object v9, v5, v7

    const/16 v7, 0xe

    filled-new-array {v10, v7}, [I

    move-result-object v9

    aput-object v9, v5, v10

    const/16 v9, 0xf

    filled-new-array {v7, v9}, [I

    move-result-object v11

    aput-object v11, v5, v7

    const/16 v7, 0x10

    filled-new-array {v9, v7}, [I

    move-result-object v11

    aput-object v11, v5, v9

    .line 469
    const/16 v9, 0x11

    filled-new-array {v10, v9}, [I

    move-result-object v10

    aput-object v10, v5, v7

    const/16 v7, 0x12

    filled-new-array {v9, v7}, [I

    move-result-object v10

    aput-object v10, v5, v9

    const/16 v10, 0x13

    filled-new-array {v7, v10}, [I

    move-result-object v11

    aput-object v11, v5, v7

    const/16 v7, 0x14

    filled-new-array {v10, v7}, [I

    move-result-object v11

    aput-object v11, v5, v10

    .line 470
    new-array v6, v6, [I

    aput v9, v6, v0

    aput-object v6, v5, v7

    .line 464
    sput-object v5, Lwq/facemask/LivePreview;->HAND_EDGES:[[I

    .line 473
    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 474
    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 475
    const v5, -0xff1a01

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 476
    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 477
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 478
    const v1, -0xe8bc

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 479
    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 480
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 481
    const v1, -0xff0078

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 482
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 483
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 484
    const/high16 v0, 0x40000000    # 2.0f

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 485
    const v0, -0x33ff0078    # -3.3816096E7f

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 486
    return-void
.end method

.method private constructor <init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;II)V
    .registers 12

    .line 117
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

    .line 84
    nop

    .line 85
    new-instance v2, Lwq/facemask/LivePreview$1;

    invoke-direct {v2, p0}, Lwq/facemask/LivePreview$1;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v2, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    .line 95
    new-instance v3, Lwq/facemask/LivePreview$2;

    invoke-direct {v3, p0}, Lwq/facemask/LivePreview$2;-><init>(Lwq/facemask/LivePreview;)V

    iput-object v3, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    .line 104
    iput-boolean v1, p0, Lwq/facemask/LivePreview;->running:Z

    .line 113
    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 119
    iput-object p1, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    .line 120
    iput-object p3, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 121
    iput v1, p0, Lwq/facemask/LivePreview;->configVersion:I

    .line 122
    iput p4, p0, Lwq/facemask/LivePreview;->size:I

    .line 123
    iput p5, p0, Lwq/facemask/LivePreview;->intervalMs:I

    .line 124
    invoke-static {p4, p3}, Lwq/facemask/MaskPose;->configure(ILjava/lang/String;)V

    .line 125
    nop

    .line 126
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    instance-of p3, p3, Landroid/view/ViewGroup;

    const/4 p5, 0x0

    if-eqz p3, :cond_4e

    .line 127
    invoke-virtual {p1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_4f

    .line 126
    :cond_4e
    move-object p1, p5

    .line 129
    :goto_4f
    if-eqz p1, :cond_52

    move-object p2, p1

    :cond_52
    iput-object p2, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    .line 130
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p4, p4, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 p3, 0x0

    aput-object p1, v0, p3

    .line 131
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p4, p4, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    aput-object p1, v0, v1

    .line 133
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {p1, p4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    .line 134
    sget-object p4, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 135
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 136
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setFocusable(Z)V

    .line 137
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 138
    sget-boolean p4, Lwq/facemask/LivePreview;->cameraAllowed:Z

    if-eqz p4, :cond_84

    const/4 p4, 0x0

    goto :goto_85

    :cond_84
    const/4 p4, 0x4

    :goto_85
    invoke-virtual {p1, p4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 139
    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    .line 140
    const/4 v0, -0x1

    invoke-direct {p4, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 139
    invoke-virtual {p2, p1, p4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    invoke-virtual {p1}, Landroid/widget/ImageView;->bringToFront()V

    .line 145
    new-instance p1, Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {p1, p4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    .line 146
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 147
    const/4 p4, 0x0

    invoke-virtual {p1, p4}, Landroid/view/View;->setAlpha(F)V

    .line 148
    invoke-virtual {p1, p3}, Landroid/view/View;->setClickable(Z)V

    .line 149
    invoke-virtual {p1, p3}, Landroid/view/View;->setFocusable(Z)V

    .line 150
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 151
    invoke-direct {v3, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 150
    invoke-virtual {p2, p1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    new-instance p1, Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    .line 153
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 154
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 155
    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, -0x1000000

    const/high16 v5, 0x40400000    # 3.0f

    invoke-virtual {p1, v5, p4, v3, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 156
    const/high16 p4, 0x73000000

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 157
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

    .line 158
    invoke-virtual {p1, p4, p4, p4, p4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 159
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 160
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 161
    const/16 p3, 0x8

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 162
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    .line 163
    nop

    .line 164
    const p4, 0x800033

    const/4 v3, -0x2

    invoke-direct {p3, v0, v3, p4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 162
    invoke-virtual {p2, p1, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    invoke-virtual {p1}, Landroid/widget/TextView;->bringToFront()V

    .line 171
    invoke-virtual {p2, v2}, Landroid/view/ViewGroup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 172
    invoke-direct {p0}, Lwq/facemask/LivePreview;->layoutSquare()V

    .line 174
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lwq/facemask/LivePreview$Worker;

    invoke-direct {p2, p0, p5}, Lwq/facemask/LivePreview$Worker;-><init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Worker;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    .line 175
    const-string p2, "facemask-preview"

    invoke-virtual {p1, p2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 176
    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 177
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 178
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 181
    invoke-direct {p0}, Lwq/facemask/LivePreview;->layoutSquare()V

    return-void
.end method

.method static synthetic access$1(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 347
    invoke-direct {p0}, Lwq/facemask/LivePreview;->detach()V

    return-void
.end method

.method static synthetic access$10()Z
    .registers 1

    .line 65
    sget-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    return v0
.end method

.method static synthetic access$11(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 105
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->busy:Z

    return-void
.end method

.method static synthetic access$12(Lwq/facemask/LivePreview;)Landroid/view/ViewGroup;
    .registers 1

    .line 68
    iget-object p0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$13(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 493
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->drawTrace(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$14(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 2

    .line 520
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview;->drawHandDots(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$15(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 108
    iget-wide v0, p0, Lwq/facemask/LivePreview;->processed:J

    return-wide v0
.end method

.method static synthetic access$16(Lwq/facemask/LivePreview;J)V
    .registers 3

    .line 108
    iput-wide p1, p0, Lwq/facemask/LivePreview;->processed:J

    return-void
.end method

.method static synthetic access$17(Lwq/facemask/LivePreview;)J
    .registers 3

    .line 109
    iget-wide v0, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-wide v0
.end method

.method static synthetic access$18(Lwq/facemask/LivePreview;J)V
    .registers 3

    .line 109
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastStatsMs:J

    return-void
.end method

.method static synthetic access$19(Lwq/facemask/LivePreview;Z)V
    .registers 2

    .line 104
    iput-boolean p1, p0, Lwq/facemask/LivePreview;->running:Z

    return-void
.end method

.method static synthetic access$2(Lwq/facemask/LivePreview;)I
    .registers 1

    .line 77
    iget p0, p0, Lwq/facemask/LivePreview;->size:I

    return p0
.end method

.method static synthetic access$20(Lwq/facemask/LivePreview;)Ljava/lang/Runnable;
    .registers 1

    .line 95
    iget-object p0, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$21(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;
    .registers 1

    .line 69
    iget-object p0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$22(Lwq/facemask/LivePreview;)Landroid/widget/TextView;
    .registers 1

    .line 70
    iget-object p0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$23(Lwq/facemask/LivePreview;)Landroid/view/View;
    .registers 1

    .line 71
    iget-object p0, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$24(Lwq/facemask/LivePreview;)V
    .registers 1

    .line 303
    invoke-direct {p0}, Lwq/facemask/LivePreview;->applyGate()V

    return-void
.end method

.method static synthetic access$3(Lwq/facemask/LivePreview;Lwq/facemask/MaskEngine;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    return-void
.end method

.method static synthetic access$4(Lwq/facemask/LivePreview;)[Landroid/graphics/Bitmap;
    .registers 1

    .line 80
    iget-object p0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$5(Lwq/facemask/LivePreview;)Landroid/os/Handler;
    .registers 1

    .line 72
    iget-object p0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$6(Lwq/facemask/LivePreview;)Ljava/lang/String;
    .registers 1

    .line 75
    iget-object p0, p0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$7(Lwq/facemask/LivePreview;)I
    .registers 1

    .line 76
    iget p0, p0, Lwq/facemask/LivePreview;->configVersion:I

    return p0
.end method

.method static synthetic access$8(Lwq/facemask/LivePreview;)Z
    .registers 1

    .line 104
    iget-boolean p0, p0, Lwq/facemask/LivePreview;->running:Z

    return p0
.end method

.method static synthetic access$9(Lwq/facemask/LivePreview;)Ljava/util/concurrent/ArrayBlockingQueue;
    .registers 1

    .line 73
    iget-object p0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    return-object p0
.end method

.method private applyGate()V
    .registers 3

    .line 304
    sget-boolean v0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    if-eqz v0, :cond_b

    .line 305
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 306
    goto :goto_24

    .line 307
    :cond_b
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 308
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 309
    iget-object v0, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 310
    iget-object v0, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 312
    :goto_24
    return-void
.end method

.method private detach()V
    .registers 4

    .line 348
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->detached:Z

    if-eqz v0, :cond_5

    .line 349
    return-void

    .line 351
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->detached:Z

    .line 352
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lwq/facemask/LivePreview;->layoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 353
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 354
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 355
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 356
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lwq/facemask/LivePreview;->flash:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 357
    iget-object v0, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_33

    .line 358
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 359
    iput-object v1, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 361
    :cond_33
    return-void
.end method

.method private drawHandDots(Landroid/graphics/Bitmap;)V
    .registers 15

    .line 521
    invoke-static {}, Lwq/facemask/TrackSignals;->hudEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    .line 522
    return-void

    .line 524
    :cond_7
    invoke-static {}, Lwq/facemask/TrackSignals;->handLandmarks()[F

    move-result-object v0

    .line 525
    if-eqz v0, :cond_98

    array-length v1, v0

    const/16 v2, 0x2a

    if-ge v1, v2, :cond_14

    goto/16 :goto_98

    .line 528
    :cond_14
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 529
    iget p1, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float p1, p1

    const/high16 v2, 0x42b40000    # 90.0f

    div-float/2addr p1, v2

    const/high16 v2, 0x40200000    # 2.5f

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 530
    sget-object v2, Lwq/facemask/LivePreview;->HAND_EDGES:[[I

    array-length v9, v2

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_2a
    const/4 v3, 0x1

    if-lt v11, v9, :cond_66

    .line 537
    nop

    :goto_2e
    const/16 v2, 0x15

    if-lt v10, v2, :cond_33

    .line 545
    return-void

    .line 538
    :cond_33
    mul-int/lit8 v2, v10, 0x2

    aget v4, v0, v2

    iget v5, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v6, v5

    mul-float v4, v4, v6

    .line 539
    add-int/2addr v2, v3

    aget v2, v0, v2

    int-to-float v6, v5

    mul-float v2, v2, v6

    .line 540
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

    .line 541
    goto :goto_63

    .line 543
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

    .line 537
    :cond_63
    :goto_63
    add-int/lit8 v10, v10, 0x1

    goto :goto_2e

    .line 530
    :cond_66
    aget-object v4, v2, v11

    .line 531
    aget v5, v4, v10

    mul-int/lit8 v6, v5, 0x2

    aget v6, v0, v6

    iget v7, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v8, v7

    mul-float v6, v6, v8

    .line 532
    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v3

    aget v5, v0, v5

    int-to-float v8, v7

    mul-float v5, v5, v8

    .line 533
    aget v4, v4, v3

    mul-int/lit8 v8, v4, 0x2

    aget v8, v0, v8

    int-to-float v12, v7

    mul-float v8, v8, v12

    .line 534
    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v3

    aget v3, v0, v4

    int-to-float v4, v7

    mul-float v7, v3, v4

    .line 535
    sget-object v12, Lwq/facemask/LivePreview;->HAND_LINE_PAINT:Landroid/graphics/Paint;

    move-object v3, v1

    move v4, v6

    move v6, v8

    move-object v8, v12

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 530
    add-int/lit8 v11, v11, 0x1

    goto :goto_2a

    .line 526
    :cond_98
    :goto_98
    return-void
.end method

.method private drawTrace(Landroid/graphics/Bitmap;)V
    .registers 11

    .line 494
    invoke-static {}, Lwq/facemask/LandmarkTrace;->snapshot()[F

    move-result-object v0

    .line 495
    if-eqz v0, :cond_5c

    array-length v1, v0

    if-nez v1, :cond_a

    goto :goto_5c

    .line 498
    :cond_a
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 499
    iget p1, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float p1, p1

    const/high16 v2, 0x43000000    # 128.0f

    div-float/2addr p1, v2

    const/high16 v2, 0x3fa00000    # 1.25f

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 500
    const/4 v2, 0x0

    :goto_1c
    add-int/lit8 v3, v2, 0x1

    array-length v4, v0

    if-lt v3, v4, :cond_22

    .line 510
    return-void

    .line 501
    :cond_22
    div-int/lit8 v4, v2, 0x2

    .line 502
    aget v5, v0, v2

    iget v6, p0, Lwq/facemask/LivePreview;->size:I

    int-to-float v7, v6

    mul-float v5, v5, v7

    .line 503
    aget v3, v0, v3

    int-to-float v7, v6

    mul-float v3, v3, v7

    .line 504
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

    .line 505
    goto :goto_59

    .line 507
    :cond_44
    const/16 v6, 0x1d4

    if-lt v4, v6, :cond_4e

    const v7, 0x3fe66666    # 1.8f

    mul-float v7, v7, p1

    goto :goto_4f

    :cond_4e
    move v7, p1

    .line 508
    :goto_4f
    if-lt v4, v6, :cond_54

    sget-object v4, Lwq/facemask/LivePreview;->TRACE_IRIS_PAINT:Landroid/graphics/Paint;

    goto :goto_56

    :cond_54
    sget-object v4, Lwq/facemask/LivePreview;->TRACE_PAINT:Landroid/graphics/Paint;

    .line 507
    :goto_56
    invoke-virtual {v1, v5, v3, v7, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 500
    :cond_59
    :goto_59
    add-int/lit8 v2, v2, 0x2

    goto :goto_1c

    .line 496
    :cond_5c
    :goto_5c
    return-void
.end method

.method private static filterPaint()Landroid/graphics/Paint;
    .registers 2

    .line 453
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 454
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 455
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 456
    return-object v0
.end method

.method private frameStamp(J)J
    .registers 11

    .line 561
    const-wide/16 v0, 0x0

    :try_start_2
    iget-object v2, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v2}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v2

    .line 562
    if-eqz v2, :cond_4d

    .line 563
    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v2

    .line 564
    cmp-long v4, v2, v0

    if-lez v4, :cond_4d

    .line 565
    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    .line 566
    sub-long v2, p1, v2

    .line 567
    cmp-long v4, v2, v0

    if-ltz v4, :cond_4d

    const-wide/16 v4, 0x190

    cmp-long v6, v2, v4

    if-gtz v6, :cond_4d

    .line 568
    iget-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v6, v4, v0

    if-gez v6, :cond_2b

    .line 569
    iput-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 570
    goto :goto_32

    .line 571
    :cond_2b
    sub-long/2addr v2, v4

    const-wide/16 v6, 0x8

    div-long/2addr v2, v6

    add-long/2addr v4, v2

    iput-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J

    .line 573
    :goto_32
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v4, v2, v0

    if-gez v4, :cond_3b

    .line 574
    iput-wide v0, p0, Lwq/facemask/LivePreview;->latencyMs:J

    goto :goto_44

    .line 575
    :cond_3b
    const-wide/16 v4, 0x12c

    cmp-long v6, v2, v4

    if-lez v6, :cond_44

    .line 576
    iput-wide v4, p0, Lwq/facemask/LivePreview;->latencyMs:J
    :try_end_43
    .catchall {:try_start_2 .. :try_end_43} :catchall_45

    .line 581
    goto :goto_4d

    .line 575
    :cond_44
    :goto_44
    goto :goto_4d

    .line 581
    :catchall_45
    move-exception v2

    .line 582
    const-string v3, "facemask-preview"

    const-string v4, "timestamp"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 584
    :cond_4d
    :goto_4d
    iget-wide v2, p0, Lwq/facemask/LivePreview;->latencyMs:J

    cmp-long v4, v2, v0

    if-lez v4, :cond_54

    sub-long/2addr p1, v2

    .line 585
    :cond_54
    iget-wide v0, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    cmp-long v2, p1, v0

    if-gtz v2, :cond_5d

    .line 586
    const-wide/16 p1, 0x1

    add-long/2addr p1, v0

    .line 588
    :cond_5d
    iput-wide p1, p0, Lwq/facemask/LivePreview;->lastFrameStamp:J

    .line 589
    return-wide p1
.end method

.method public static declared-synchronized isRunning()Z
    .registers 2

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 320
    :try_start_3
    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 321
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

    .line 319
    :catchall_11
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private layoutSquare()V
    .registers 5

    .line 182
    iget-object v0, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    .line 183
    iget-object v1, p0, Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v1

    .line 184
    if-lez v0, :cond_3c

    if-gtz v1, :cond_11

    goto :goto_3c

    .line 187
    :cond_11
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 188
    iget-object v1, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 189
    instance-of v2, v1, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_3b

    .line 190
    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 191
    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/16 v3, 0x11

    if-ne v2, v0, :cond_30

    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v2, v0, :cond_30

    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v2, v3, :cond_30

    .line 192
    return-void

    .line 194
    :cond_30
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 195
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 196
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 197
    iget-object v0, p0, Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    :cond_3b
    return-void

    .line 185
    :cond_3c
    :goto_3c
    return-void
.end method

.method public static setCameraAllowed(Z)V
    .registers 3

    .line 258
    sput-boolean p0, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 259
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 260
    if-nez v0, :cond_7

    .line 261
    return-void

    .line 263
    :cond_7
    if-nez p0, :cond_c

    .line 264
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 266
    :cond_c
    iget-object p0, v0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    new-instance v1, Lwq/facemask/LivePreview$3;

    invoke-direct {v1, v0}, Lwq/facemask/LivePreview$3;-><init>(Lwq/facemask/LivePreview;)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 272
    return-void
.end method

.method public static setConfig(Ljava/lang/String;)V
    .registers 3

    .line 288
    if-eqz p0, :cond_2a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_2a

    .line 291
    :cond_9
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 292
    if-eqz v0, :cond_29

    iget-boolean v1, v0, Lwq/facemask/LivePreview;->running:Z

    if-nez v1, :cond_12

    goto :goto_29

    .line 295
    :cond_12
    iget-object v1, v0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 296
    return-void

    .line 298
    :cond_1b
    iput-object p0, v0, Lwq/facemask/LivePreview;->config:Ljava/lang/String;

    .line 299
    iget p0, v0, Lwq/facemask/LivePreview;->configVersion:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v0, Lwq/facemask/LivePreview;->configVersion:I

    .line 300
    const-string p0, "preview: config updated"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 301
    return-void

    .line 293
    :cond_29
    :goto_29
    return-void

    .line 289
    :cond_2a
    :goto_2a
    return-void
.end method

.method public static setTrace(Z)V
    .registers 1

    .line 276
    invoke-static {p0}, Lwq/facemask/LandmarkTrace;->setEnabled(Z)V

    .line 277
    return-void
.end method

.method private shutdown()V
    .registers 3

    .line 336
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    .line 337
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 338
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 339
    iget-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 340
    iget-object v0, p0, Lwq/facemask/LivePreview;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 344
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lwq/facemask/LivePreview;->detachRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 345
    return-void
.end method

.method public static declared-synchronized start(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 210
    :try_start_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_11

    .line 211
    const-string p0, "preview must be started on the UI thread"
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_b8

    monitor-exit v0

    return-object p0

    .line 213
    :cond_11
    :try_start_11
    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    if-eqz v1, :cond_23

    iget-boolean v1, v1, Lwq/facemask/LivePreview;->running:Z

    if-eqz v1, :cond_23

    sget-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    iget-object v1, v1, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    if-ne v1, p0, :cond_23

    .line 214
    const-string p0, ""
    :try_end_21
    .catchall {:try_start_11 .. :try_end_21} :catchall_b8

    monitor-exit v0

    return-object p0

    .line 216
    :cond_23
    :try_start_23
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_b8

    .line 217
    if-eqz p0, :cond_b4

    if-nez p1, :cond_2c

    goto/16 :goto_b4

    .line 220
    :cond_2c
    nop

    .line 221
    nop

    .line 223
    const/16 v1, 0x21

    const/16 v2, 0x140

    if-eqz p3, :cond_7a

    .line 224
    :try_start_34
    const-string v3, ","

    invoke-virtual {p3, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 225
    array-length v4, v3

    if-lez v4, :cond_49

    .line 226
    const/4 v4, 0x0

    aget-object v4, v3, v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_4b

    .line 225
    :cond_49
    const/16 v4, 0x140

    .line 228
    :goto_4b
    array-length v5, v3

    const/4 v6, 0x1

    if-le v5, v6, :cond_5b

    .line 229
    aget-object v3, v3, v6

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_59
    .catchall {:try_start_34 .. :try_end_59} :catchall_5d

    .line 235
    move v2, v4

    goto :goto_7a

    .line 228
    :cond_5b
    move v2, v4

    goto :goto_7a

    .line 235
    :catchall_5d
    move-exception v3

    .line 236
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

    .line 237
    nop

    .line 238
    nop

    .line 240
    :cond_7a
    :goto_7a
    const/16 p3, 0x180

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 v2, 0xa0

    invoke-static {v2, p3}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 241
    const/16 p3, 0x64

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 v1, 0x1c

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result v8
    :try_end_92
    .catchall {:try_start_5e .. :try_end_92} :catchall_b8

    .line 243
    :try_start_92
    new-instance p3, Lwq/facemask/LivePreview;

    move-object v3, p3

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v3 .. v8}, Lwq/facemask/LivePreview;-><init>(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;II)V

    .line 244
    sput-object p3, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 245
    iget-object p0, p3, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    invoke-virtual {p0, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_a2
    .catchall {:try_start_92 .. :try_end_a2} :catchall_a6

    .line 246
    :try_start_a2
    const-string p0, ""
    :try_end_a4
    .catchall {:try_start_a2 .. :try_end_a4} :catchall_b8

    monitor-exit v0

    return-object p0

    .line 247
    :catchall_a6
    move-exception p0

    .line 248
    :try_start_a7
    const-string p1, "facemask-preview"

    const-string p2, "start"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 249
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_b2
    .catchall {:try_start_a7 .. :try_end_b2} :catchall_b8

    monitor-exit v0

    return-object p0

    .line 218
    :cond_b4
    :goto_b4
    :try_start_b4
    const-string p0, "camera texture is not ready"
    :try_end_b6
    .catchall {:try_start_b4 .. :try_end_b6} :catchall_b8

    monitor-exit v0

    return-object p0

    .line 209
    :catchall_b8
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized stop()V
    .registers 2

    const-class v0, Lwq/facemask/LivePreview;

    monitor-enter v0

    .line 315
    :try_start_3
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 316
    monitor-exit v0

    return-void

    .line 314
    :catchall_8
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static stopLocked()V
    .registers 2

    .line 325
    sget-object v0, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 326
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/LivePreview;->current:Lwq/facemask/LivePreview;

    .line 329
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/LivePreview;->cameraAllowed:Z

    .line 330
    if-eqz v0, :cond_d

    .line 331
    invoke-direct {v0}, Lwq/facemask/LivePreview;->shutdown()V

    .line 333
    :cond_d
    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .line 365
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->running:Z

    if-nez v0, :cond_5

    .line 366
    return-void

    .line 368
    :cond_5
    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAttachedToWindow()Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_14c

    iget-object v0, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_19

    goto/16 :goto_14c

    .line 388
    :cond_19
    iget-wide v3, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_26

    .line 389
    iput-wide v1, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    .line 390
    const-string v0, "preview: camera texture ready again"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 392
    :cond_26
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->logged:Z

    const-string v1, "facemask-preview"

    const/4 v2, 0x1

    if-nez v0, :cond_aa

    .line 393
    iput-boolean v2, p0, Lwq/facemask/LivePreview;->logged:Z

    .line 394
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

    .line 395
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

    .line 396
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

    .line 397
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

    .line 394
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 398
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 401
    :cond_aa
    iget-boolean v0, p0, Lwq/facemask/LivePreview;->busy:Z

    if-nez v0, :cond_143

    iget-object v0, p0, Lwq/facemask/LivePreview;->engine:Lwq/facemask/MaskEngine;

    if-eqz v0, :cond_143

    .line 402
    iget-object v0, p0, Lwq/facemask/LivePreview;->buffers:[Landroid/graphics/Bitmap;

    iget v3, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    aget-object v5, v0, v3

    .line 403
    xor-int/lit8 v0, v3, 0x1

    iput v0, p0, Lwq/facemask/LivePreview;->bufferIndex:I

    .line 404
    nop

    .line 411
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    .line 412
    invoke-direct {p0, v8, v9}, Lwq/facemask/LivePreview;->frameStamp(J)J

    move-result-wide v6

    .line 414
    const/4 v0, 0x0

    :try_start_c6
    iget-object v3, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v3}, Landroid/view/TextureView;->getWidth()I

    move-result v3

    .line 415
    iget-object v4, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    invoke-virtual {v4}, Landroid/view/TextureView;->getHeight()I

    move-result v4

    .line 416
    if-lez v3, :cond_131

    if-lez v4, :cond_131

    .line 417
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_e8

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    if-ne v10, v3, :cond_e8

    .line 418
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    if-eq v10, v4, :cond_f7

    .line 419
    :cond_e8
    iget-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_ef

    .line 420
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 422
    :cond_ef
    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    iput-object v10, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 424
    :cond_f7
    iget-object v10, p0, Lwq/facemask/LivePreview;->texture:Landroid/view/TextureView;

    iget-object v11, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    invoke-virtual {v10, v11}, Landroid/view/TextureView;->getBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v10

    if-eqz v10, :cond_131

    .line 430
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 431
    sub-int/2addr v3, v10

    div-int/lit8 v3, v3, 0x2

    .line 432
    sub-int/2addr v4, v10

    div-int/lit8 v4, v4, 0x2

    .line 433
    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 434
    iget-object v12, p0, Lwq/facemask/LivePreview;->fullBuffer:Landroid/graphics/Bitmap;

    .line 435
    new-instance v13, Landroid/graphics/Rect;

    add-int v14, v3, v10

    add-int/2addr v10, v4

    invoke-direct {v13, v3, v4, v14, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 436
    new-instance v3, Landroid/graphics/Rect;

    iget v4, p0, Lwq/facemask/LivePreview;->size:I

    invoke-direct {v3, v0, v0, v4, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-static {}, Lwq/facemask/LivePreview;->filterPaint()Landroid/graphics/Paint;

    move-result-object v4

    .line 434
    invoke-virtual {v11, v12, v13, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
    :try_end_128
    .catchall {:try_start_c6 .. :try_end_128} :catchall_12b

    .line 437
    nop

    .line 440
    const/4 v0, 0x1

    goto :goto_131

    :catchall_12b
    move-exception v3

    .line 441
    const-string v4, "sample"

    invoke-static {v1, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 443
    :cond_131
    :goto_131
    if-eqz v0, :cond_143

    .line 444
    iget-object v0, p0, Lwq/facemask/LivePreview;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v1, Lwq/facemask/LivePreview$Frame;

    move-object v4, v1

    invoke-direct/range {v4 .. v9}, Lwq/facemask/LivePreview$Frame;-><init>(Landroid/graphics/Bitmap;JJ)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_143

    .line 445
    iput-boolean v2, p0, Lwq/facemask/LivePreview;->busy:Z

    .line 449
    :cond_143
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v1, p0, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 450
    return-void

    .line 375
    :cond_14c
    :goto_14c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 376
    iget-wide v5, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    cmp-long v0, v5, v1

    if-nez v0, :cond_15e

    .line 377
    iput-wide v3, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    .line 378
    const-string v0, "preview: camera texture unavailable, waiting"

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    goto :goto_185

    .line 379
    :cond_15e
    sub-long v0, v3, v5

    const-wide/16 v5, 0x1770

    cmp-long v2, v0, v5

    if-lez v2, :cond_185

    .line 380
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "preview: camera texture gone for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lwq/facemask/LivePreview;->surfaceLostAt:J

    sub-long/2addr v3, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 381
    const-string v1, "ms, stopping"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 380
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 382
    invoke-static {}, Lwq/facemask/LivePreview;->stopLocked()V

    .line 383
    return-void

    .line 379
    :cond_185
    :goto_185
    nop

    .line 385
    iget-object v0, p0, Lwq/facemask/LivePreview;->ui:Landroid/os/Handler;

    iget v1, p0, Lwq/facemask/LivePreview;->intervalMs:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 386
    return-void
.end method
