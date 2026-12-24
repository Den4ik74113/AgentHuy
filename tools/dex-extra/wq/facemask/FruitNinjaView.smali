.class public final Lwq/facemask/FruitNinjaView;
.super Landroid/view/View;
.source "FruitNinjaView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwq/facemask/FruitNinjaView$Fruit;,
        Lwq/facemask/FruitNinjaView$Particle;
    }
.end annotation


# static fields
.field private static final FINGERTIPS:[I

.field private static final FRUIT_COLORS:[I

.field private static final HAND_TTL_MS:J = 0x2bcL

.field private static final TICK_MS:J = 0x21L

.field private static final TRAIL_MS:J = 0x140L

.field private static final TRAIL_POINTS:I = 0x6


# instance fields
.field private active:Z

.field private attached:Z

.field private final bladePaint:Landroid/graphics/Paint;

.field private final detailPaint:Landroid/graphics/Paint;

.field private final fruitPaint:Landroid/graphics/Paint;

.field private final fruits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lwq/facemask/FruitNinjaView$Fruit;",
            ">;"
        }
    .end annotation
.end field

.field private final hasPrev:[Z

.field private lastHandSeenMs:J

.field private lastTickMs:J

.field private looping:Z

.field private final particlePaint:Landroid/graphics/Paint;

.field private final particles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lwq/facemask/FruitNinjaView$Particle;",
            ">;"
        }
    .end annotation
.end field

.field private final prevX:[F

.field private final prevY:[F

.field private final random:Ljava/util/Random;

.field private score:I

.field private final shadowPaint:Landroid/graphics/Paint;

.field private spawnCooldown:F

.field private final textPaint:Landroid/graphics/Paint;

.field private final tickRunnable:Ljava/lang/Runnable;

.field private final trailCount:[I

.field private final trailT:[J

.field private final trailX:[F

.field private final trailY:[F


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 28
    const/16 v0, 0x10

    const/16 v1, 0x14

    const/4 v2, 0x4

    const/16 v3, 0x8

    const/16 v4, 0xc

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lwq/facemask/FruitNinjaView;->FINGERTIPS:[I

    .line 29
    nop

    .line 30
    const v0, -0x227cb

    const v1, -0x71db56

    const v2, -0x1ac6cb

    const/16 v3, -0x6800

    const v4, -0xbc5fb9

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    .line 29
    sput-object v0, Lwq/facemask/FruitNinjaView;->FRUIT_COLORS:[I

    .line 31
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 68
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 33
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->fruitPaint:Landroid/graphics/Paint;

    .line 34
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->detailPaint:Landroid/graphics/Paint;

    .line 35
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    .line 36
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    .line 37
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    .line 38
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->particlePaint:Landroid/graphics/Paint;

    .line 39
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    .line 41
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    .line 42
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    .line 44
    sget-object p1, Lwq/facemask/FruitNinjaView;->FINGERTIPS:[I

    array-length p1, p1

    mul-int/lit8 p1, p1, 0x6

    new-array p1, p1, [F

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->trailX:[F

    .line 45
    sget-object p1, Lwq/facemask/FruitNinjaView;->FINGERTIPS:[I

    array-length p1, p1

    mul-int/lit8 p1, p1, 0x6

    new-array p1, p1, [F

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->trailY:[F

    .line 46
    sget-object p1, Lwq/facemask/FruitNinjaView;->FINGERTIPS:[I

    array-length p1, p1

    mul-int/lit8 p1, p1, 0x6

    new-array p1, p1, [J

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    .line 47
    sget-object p1, Lwq/facemask/FruitNinjaView;->FINGERTIPS:[I

    array-length p1, p1

    new-array p1, p1, [I

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->trailCount:[I

    .line 48
    sget-object p1, Lwq/facemask/FruitNinjaView;->FINGERTIPS:[I

    array-length p1, p1

    new-array p1, p1, [F

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->prevX:[F

    .line 49
    sget-object p1, Lwq/facemask/FruitNinjaView;->FINGERTIPS:[I

    array-length p1, p1

    new-array p1, p1, [F

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->prevY:[F

    .line 50
    sget-object p1, Lwq/facemask/FruitNinjaView;->FINGERTIPS:[I

    array-length p1, p1

    new-array p1, p1, [Z

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->hasPrev:[Z

    .line 52
    new-instance p1, Lwq/facemask/FruitNinjaView$1;

    invoke-direct {p1, p0}, Lwq/facemask/FruitNinjaView$1;-><init>(Lwq/facemask/FruitNinjaView;)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->tickRunnable:Ljava/lang/Runnable;

    .line 69
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lwq/facemask/FruitNinjaView;->setClickable(Z)V

    .line 70
    invoke-virtual {p0, p1}, Lwq/facemask/FruitNinjaView;->setFocusable(Z)V

    .line 71
    invoke-virtual {p0, p1}, Lwq/facemask/FruitNinjaView;->setBackgroundColor(I)V

    .line 72
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 73
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 74
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 75
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->detailPaint:Landroid/graphics/Paint;

    const v1, 0x66ffffff

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 76
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x56000000

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 77
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 78
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 79
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->particlePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 80
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/FruitNinjaView;)V
    .registers 1

    .line 149
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->tick()V

    return-void
.end method

.method private addTrailPoint(IFFJ)V
    .registers 13

    .line 224
    mul-int/lit8 v0, p1, 0x6

    .line 225
    const/4 v1, 0x5

    :goto_3
    if-gtz v1, :cond_21

    .line 230
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->trailX:[F

    aput p2, v1, v0

    .line 231
    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->trailY:[F

    aput p3, p2, v0

    .line 232
    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    aput-wide p4, p2, v0

    .line 233
    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->trailCount:[I

    aget p2, p2, p1

    const/4 p3, 0x6

    if-ge p2, p3, :cond_20

    .line 234
    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->trailCount:[I

    aget p3, p2, p1

    add-int/lit8 p3, p3, 0x1

    aput p3, p2, p1

    .line 236
    :cond_20
    return-void

    .line 226
    :cond_21
    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->trailX:[F

    add-int v3, v0, v1

    iget-object v4, p0, Lwq/facemask/FruitNinjaView;->trailX:[F

    add-int/lit8 v5, v3, -0x1

    aget v4, v4, v5

    aput v4, v2, v3

    .line 227
    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->trailY:[F

    iget-object v4, p0, Lwq/facemask/FruitNinjaView;->trailY:[F

    aget v4, v4, v5

    aput v4, v2, v3

    .line 228
    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    iget-object v4, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    aget-wide v5, v4, v5

    aput-wide v5, v2, v3

    .line 225
    add-int/lit8 v1, v1, -0x1

    goto :goto_3
.end method

.method private pruneTrails(J)V
    .registers 14

    .line 239
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    sget-object v2, Lwq/facemask/FruitNinjaView;->FINGERTIPS:[I

    array-length v2, v2

    if-lt v1, v2, :cond_8

    .line 258
    return-void

    .line 240
    :cond_8
    mul-int/lit8 v2, v1, 0x6

    .line 241
    nop

    .line 242
    const/4 v3, 0x0

    :goto_c
    iget-object v4, p0, Lwq/facemask/FruitNinjaView;->trailCount:[I

    aget v4, v4, v1

    if-lt v3, v4, :cond_13

    goto :goto_22

    .line 243
    :cond_13
    iget-object v4, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    add-int v5, v2, v3

    aget-wide v5, v4, v5

    sub-long v5, p1, v5

    const-wide/16 v7, 0x140

    cmp-long v4, v5, v7

    if-gtz v4, :cond_53

    .line 244
    nop

    .line 248
    :goto_22
    if-lez v3, :cond_50

    .line 249
    iget-object v4, p0, Lwq/facemask/FruitNinjaView;->trailCount:[I

    aget v4, v4, v1

    sub-int/2addr v4, v3

    .line 250
    const/4 v5, 0x0

    :goto_2a
    if-lt v5, v4, :cond_31

    .line 255
    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->trailCount:[I

    aput v4, v2, v1

    goto :goto_50

    .line 251
    :cond_31
    iget-object v6, p0, Lwq/facemask/FruitNinjaView;->trailX:[F

    add-int v7, v2, v5

    iget-object v8, p0, Lwq/facemask/FruitNinjaView;->trailX:[F

    add-int v9, v7, v3

    aget v8, v8, v9

    aput v8, v6, v7

    .line 252
    iget-object v6, p0, Lwq/facemask/FruitNinjaView;->trailY:[F

    iget-object v8, p0, Lwq/facemask/FruitNinjaView;->trailY:[F

    aget v8, v8, v9

    aput v8, v6, v7

    .line 253
    iget-object v6, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    iget-object v8, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    aget-wide v9, v8, v9

    aput-wide v9, v6, v7

    .line 250
    add-int/lit8 v5, v5, 0x1

    goto :goto_2a

    .line 239
    :cond_50
    :goto_50
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 246
    :cond_53
    add-int/lit8 v3, v3, 0x1

    goto :goto_c
.end method

.method private readHands(J)V
    .registers 11

    .line 200
    invoke-static {}, Lwq/facemask/TrackSignals;->handLandmarks()[F

    move-result-object v0

    .line 201
    invoke-static {}, Lwq/facemask/TrackSignals;->handStampMs()J

    move-result-wide v1

    .line 202
    if-eqz v0, :cond_5c

    array-length v3, v0

    const/16 v4, 0x2a

    if-lt v3, v4, :cond_5c

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_5c

    .line 203
    sub-long v1, p1, v1

    const-wide/16 v3, 0x2bc

    cmp-long v5, v1, v3

    if-lez v5, :cond_1e

    goto :goto_5c

    .line 207
    :cond_1e
    iput-wide p1, p0, Lwq/facemask/FruitNinjaView;->lastHandSeenMs:J

    .line 208
    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_22
    sget-object v1, Lwq/facemask/FruitNinjaView;->FINGERTIPS:[I

    array-length v1, v1

    if-lt v3, v1, :cond_2b

    .line 220
    invoke-direct {p0, p1, p2}, Lwq/facemask/FruitNinjaView;->pruneTrails(J)V

    .line 221
    return-void

    .line 209
    :cond_2b
    sget-object v1, Lwq/facemask/FruitNinjaView;->FINGERTIPS:[I

    aget v1, v1, v3

    mul-int/lit8 v1, v1, 0x2

    .line 210
    aget v4, v0, v1

    .line 211
    const/4 v2, 0x1

    add-int/2addr v1, v2

    aget v5, v0, v1

    .line 212
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->hasPrev:[Z

    aget-boolean v1, v1, v3

    if-eqz v1, :cond_48

    .line 213
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->prevX:[F

    aget v1, v1, v3

    iget-object v6, p0, Lwq/facemask/FruitNinjaView;->prevY:[F

    aget v6, v6, v3

    invoke-direct {p0, v1, v6, v4, v5}, Lwq/facemask/FruitNinjaView;->sliceAlong(FFFF)V

    .line 215
    :cond_48
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->hasPrev:[Z

    aput-boolean v2, v1, v3

    .line 216
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->prevX:[F

    aput v4, v1, v3

    .line 217
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->prevY:[F

    aput v5, v1, v3

    .line 218
    move-object v2, p0

    move-wide v6, p1

    invoke-direct/range {v2 .. v7}, Lwq/facemask/FruitNinjaView;->addTrailPoint(IFFJ)V

    .line 208
    add-int/lit8 v3, v3, 0x1

    goto :goto_22

    .line 204
    :cond_5c
    :goto_5c
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->resetHand()V

    .line 205
    return-void
.end method

.method private resetGame()V
    .registers 3

    .line 119
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 120
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 121
    const/4 v0, 0x0

    iput v0, p0, Lwq/facemask/FruitNinjaView;->score:I

    .line 122
    const/high16 v0, 0x3e800000    # 0.25f

    iput v0, p0, Lwq/facemask/FruitNinjaView;->spawnCooldown:F

    .line 123
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lwq/facemask/FruitNinjaView;->lastHandSeenMs:J

    .line 124
    iput-wide v0, p0, Lwq/facemask/FruitNinjaView;->lastTickMs:J

    .line 125
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->resetHand()V

    .line 126
    return-void
.end method

.method private resetHand()V
    .registers 4

    .line 129
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    sget-object v2, Lwq/facemask/FruitNinjaView;->FINGERTIPS:[I

    array-length v2, v2

    if-lt v1, v2, :cond_8

    .line 133
    return-void

    .line 130
    :cond_8
    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->hasPrev:[Z

    aput-boolean v0, v2, v1

    .line 131
    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->trailCount:[I

    aput v0, v2, v1

    .line 129
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private static segmentHitsCircle(FFFFFFF)Z
    .registers 11

    .line 275
    sub-float/2addr p2, p0

    .line 276
    sub-float/2addr p3, p1

    .line 277
    mul-float v0, p2, p2

    mul-float v1, p3, p3

    add-float/2addr v0, v1

    .line 278
    nop

    .line 279
    const v1, 0x33d6bf95    # 1.0E-7f

    const/4 v2, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_28

    .line 280
    sub-float v1, p4, p0

    mul-float v1, v1, p2

    sub-float v3, p5, p1

    mul-float v3, v3, p3

    add-float/2addr v1, v3

    div-float/2addr v1, v0

    .line 281
    cmpg-float v0, v1, v2

    if-gez v0, :cond_20

    .line 282
    nop

    .line 283
    goto :goto_28

    :cond_20
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v1, v2

    if-lez v0, :cond_27

    .line 284
    goto :goto_28

    .line 283
    :cond_27
    move v2, v1

    .line 287
    :cond_28
    :goto_28
    mul-float p2, p2, v2

    add-float/2addr p0, p2

    sub-float/2addr p0, p4

    .line 288
    mul-float p3, p3, v2

    add-float/2addr p1, p3

    sub-float/2addr p1, p5

    .line 289
    mul-float p0, p0, p0

    mul-float p1, p1, p1

    add-float/2addr p0, p1

    mul-float p6, p6, p6

    cmpg-float p0, p0, p6

    if-gtz p0, :cond_3d

    const/4 p0, 0x1

    return p0

    :cond_3d
    const/4 p0, 0x0

    return p0
.end method

.method private sliceAlong(FFFF)V
    .registers 14

    .line 261
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-gez v0, :cond_b

    .line 270
    return-void

    .line 262
    :cond_b
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lwq/facemask/FruitNinjaView$Fruit;

    .line 263
    iget v6, v1, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    iget v7, v1, Lwq/facemask/FruitNinjaView$Fruit;->y:F

    .line 264
    iget v2, v1, Lwq/facemask/FruitNinjaView$Fruit;->r:F

    const v3, 0x3c449ba6    # 0.012f

    add-float v8, v2, v3

    .line 263
    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-static/range {v2 .. v8}, Lwq/facemask/FruitNinjaView;->segmentHitsCircle(FFFFFFF)Z

    move-result p1

    .line 264
    if-eqz p1, :cond_36

    .line 265
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 266
    iget p1, p0, Lwq/facemask/FruitNinjaView;->score:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lwq/facemask/FruitNinjaView;->score:I

    .line 267
    invoke-direct {p0, v1}, Lwq/facemask/FruitNinjaView;->spawnJuice(Lwq/facemask/FruitNinjaView$Fruit;)V

    .line 261
    :cond_36
    add-int/lit8 v0, v0, -0x1

    move p1, v2

    move p2, v3

    move p3, v4

    move p4, v5

    goto :goto_8
.end method

.method private spawnFruit()V
    .registers 5

    .line 293
    new-instance v0, Lwq/facemask/FruitNinjaView$Fruit;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lwq/facemask/FruitNinjaView$Fruit;-><init>(Lwq/facemask/FruitNinjaView$Fruit;)V

    .line 294
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const v2, 0x3cb43958    # 0.022f

    mul-float v1, v1, v2

    const v2, 0x3d6147ae    # 0.055f

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->r:F

    .line 295
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const v2, 0x3f23d70a    # 0.64f

    mul-float v1, v1, v2

    const v2, 0x3e3851ec    # 0.18f

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    .line 296
    const v1, 0x3f8a3d71    # 1.08f

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->y:F

    .line 297
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    sub-float/2addr v1, v2

    const v2, 0x3e8f5c29    # 0.28f

    mul-float v1, v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vx:F

    .line 298
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    const v2, 0x3eb33333    # 0.35f

    mul-float v1, v1, v2

    const v2, 0x3f733333    # 0.95f

    add-float/2addr v1, v2

    neg-float v1, v1

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vy:F

    .line 299
    sget-object v1, Lwq/facemask/FruitNinjaView;->FRUIT_COLORS:[I

    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    sget-object v3, Lwq/facemask/FruitNinjaView;->FRUIT_COLORS:[I

    array-length v3, v3

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    aget v1, v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->color:I

    .line 300
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 301
    return-void
.end method

.method private spawnJuice(Lwq/facemask/FruitNinjaView$Fruit;)V
    .registers 10

    .line 304
    nop

    .line 305
    const/4 v0, 0x0

    :goto_2
    const/16 v1, 0xa

    if-lt v0, v1, :cond_7

    .line 319
    return-void

    .line 306
    :cond_7
    new-instance v1, Lwq/facemask/FruitNinjaView$Particle;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lwq/facemask/FruitNinjaView$Particle;-><init>(Lwq/facemask/FruitNinjaView$Particle;)V

    .line 307
    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const v3, 0x40c90fdb

    mul-float v2, v2, v3

    float-to-double v2, v2

    .line 308
    iget-object v4, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    invoke-virtual {v4}, Ljava/util/Random;->nextFloat()F

    move-result v4

    const v5, 0x3f19999a    # 0.6f

    mul-float v4, v4, v5

    const/high16 v5, 0x3e800000    # 0.25f

    add-float/2addr v4, v5

    .line 309
    iget v6, p1, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    iput v6, v1, Lwq/facemask/FruitNinjaView$Particle;->x:F

    .line 310
    iget v6, p1, Lwq/facemask/FruitNinjaView$Fruit;->y:F

    iput v6, v1, Lwq/facemask/FruitNinjaView$Particle;->y:F

    .line 311
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float v6, v6, v4

    iput v6, v1, Lwq/facemask/FruitNinjaView$Particle;->vx:F

    .line 312
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float v2, v2, v4

    sub-float/2addr v2, v5

    iput v2, v1, Lwq/facemask/FruitNinjaView$Particle;->vy:F

    .line 313
    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const v3, 0x3eb33333    # 0.35f

    mul-float v2, v2, v3

    const v3, 0x3e99999a    # 0.3f

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FruitNinjaView$Particle;->life:F

    .line 314
    iget v2, v1, Lwq/facemask/FruitNinjaView$Particle;->life:F

    iput v2, v1, Lwq/facemask/FruitNinjaView$Particle;->maxLife:F

    .line 315
    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const v3, 0x3c449ba6    # 0.012f

    mul-float v2, v2, v3

    const v3, 0x3c03126f    # 0.008f

    add-float/2addr v2, v3

    iput v2, v1, Lwq/facemask/FruitNinjaView$Particle;->radius:F

    .line 316
    iget v2, p1, Lwq/facemask/FruitNinjaView$Fruit;->color:I

    iput v2, v1, Lwq/facemask/FruitNinjaView$Particle;->color:I

    .line 317
    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 305
    add-int/lit8 v0, v0, 0x1

    goto :goto_2
.end method

.method private startLoop()V
    .registers 4

    .line 136
    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->attached:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->active:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->looping:Z

    if-eqz v0, :cond_d

    goto :goto_1e

    .line 139
    :cond_d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/FruitNinjaView;->looping:Z

    .line 140
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lwq/facemask/FruitNinjaView;->lastTickMs:J

    .line 141
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->tickRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x21

    invoke-virtual {p0, v0, v1, v2}, Lwq/facemask/FruitNinjaView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 142
    return-void

    .line 137
    :cond_1e
    :goto_1e
    return-void
.end method

.method private stopLoop()V
    .registers 2

    .line 145
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/FruitNinjaView;->looping:Z

    .line 146
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->tickRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lwq/facemask/FruitNinjaView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 147
    return-void
.end method

.method private tick()V
    .registers 10

    .line 150
    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->active:Z

    if-eqz v0, :cond_3d

    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->attached:Z

    if-nez v0, :cond_9

    goto :goto_3d

    .line 154
    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 155
    iget-wide v2, p0, Lwq/facemask/FruitNinjaView;->lastTickMs:J

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x21

    cmp-long v8, v2, v4

    if-nez v8, :cond_19

    move-wide v2, v6

    goto :goto_1d

    :cond_19
    iget-wide v2, p0, Lwq/facemask/FruitNinjaView;->lastTickMs:J

    sub-long v2, v0, v2

    .line 156
    :goto_1d
    iput-wide v0, p0, Lwq/facemask/FruitNinjaView;->lastTickMs:J

    .line 157
    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    const v3, 0x3d75c28f    # 0.06f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3a83126f    # 0.001f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 158
    invoke-direct {p0, v2, v0, v1}, Lwq/facemask/FruitNinjaView;->update(FJ)V

    .line 159
    invoke-virtual {p0}, Lwq/facemask/FruitNinjaView;->invalidate()V

    .line 160
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->tickRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0, v6, v7}, Lwq/facemask/FruitNinjaView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 161
    return-void

    .line 151
    :cond_3d
    :goto_3d
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/FruitNinjaView;->looping:Z

    .line 152
    return-void
.end method

.method private update(FJ)V
    .registers 8

    .line 164
    invoke-direct {p0, p2, p3}, Lwq/facemask/FruitNinjaView;->readHands(J)V

    .line 165
    iget p2, p0, Lwq/facemask/FruitNinjaView;->spawnCooldown:F

    sub-float/2addr p2, p1

    iput p2, p0, Lwq/facemask/FruitNinjaView;->spawnCooldown:F

    .line 166
    iget p2, p0, Lwq/facemask/FruitNinjaView;->spawnCooldown:F

    const/4 p3, 0x0

    cmpg-float p2, p2, p3

    if-gtz p2, :cond_2c

    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    const/4 v0, 0x5

    if-ge p2, v0, :cond_2c

    .line 167
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->spawnFruit()V

    .line 168
    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    invoke-virtual {p2}, Ljava/util/Random;->nextFloat()F

    move-result p2

    const v0, 0x3f0ccccd    # 0.55f

    mul-float p2, p2, v0

    const v0, 0x3f266666    # 0.65f

    add-float/2addr p2, v0

    iput p2, p0, Lwq/facemask/FruitNinjaView;->spawnCooldown:F

    .line 170
    :cond_2c
    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_34
    if-gez p2, :cond_79

    .line 186
    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_3e
    if-gez p2, :cond_41

    .line 197
    return-void

    .line 187
    :cond_41
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwq/facemask/FruitNinjaView$Particle;

    .line 188
    iget v1, v0, Lwq/facemask/FruitNinjaView$Particle;->life:F

    sub-float/2addr v1, p1

    iput v1, v0, Lwq/facemask/FruitNinjaView$Particle;->life:F

    .line 189
    iget v1, v0, Lwq/facemask/FruitNinjaView$Particle;->life:F

    cmpg-float v1, v1, p3

    if-gtz v1, :cond_5a

    .line 190
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 191
    goto :goto_76

    .line 193
    :cond_5a
    iget v1, v0, Lwq/facemask/FruitNinjaView$Particle;->vy:F

    const v2, 0x3fcccccd    # 1.6f

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Particle;->vy:F

    .line 194
    iget v1, v0, Lwq/facemask/FruitNinjaView$Particle;->x:F

    iget v2, v0, Lwq/facemask/FruitNinjaView$Particle;->vx:F

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Particle;->x:F

    .line 195
    iget v1, v0, Lwq/facemask/FruitNinjaView$Particle;->y:F

    iget v2, v0, Lwq/facemask/FruitNinjaView$Particle;->vy:F

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Particle;->y:F

    .line 186
    :goto_76
    add-int/lit8 p2, p2, -0x1

    goto :goto_3e

    .line 171
    :cond_79
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwq/facemask/FruitNinjaView$Fruit;

    .line 172
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vy:F

    const v2, 0x3f933333    # 1.15f

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vy:F

    .line 173
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    iget v2, v0, Lwq/facemask/FruitNinjaView$Fruit;->vx:F

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    .line 174
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->y:F

    iget v2, v0, Lwq/facemask/FruitNinjaView$Fruit;->vy:F

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->y:F

    .line 175
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    iget v2, v0, Lwq/facemask/FruitNinjaView$Fruit;->r:F

    cmpg-float v1, v1, v2

    if-gez v1, :cond_b2

    .line 176
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->r:F

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    .line 177
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vx:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vx:F

    goto :goto_cd

    .line 178
    :cond_b2
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    iget v2, v0, Lwq/facemask/FruitNinjaView$Fruit;->r:F

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v2, v3, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_cd

    .line 179
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->r:F

    sub-float/2addr v3, v1

    iput v3, v0, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    .line 180
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vx:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    neg-float v1, v1

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vx:F

    goto :goto_ce

    .line 178
    :cond_cd
    :goto_cd
    nop

    .line 182
    :goto_ce
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->y:F

    const/high16 v2, 0x3fa00000    # 1.25f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_e1

    iget v0, v0, Lwq/facemask/FruitNinjaView$Fruit;->vy:F

    cmpl-float v0, v0, p3

    if-lez v0, :cond_e1

    .line 183
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 170
    :cond_e1
    add-int/lit8 p2, p2, -0x1

    goto/16 :goto_34
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 2

    .line 104
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 105
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/FruitNinjaView;->attached:Z

    .line 106
    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->active:Z

    if-eqz v0, :cond_d

    .line 107
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->startLoop()V

    .line 109
    :cond_d
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 113
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/FruitNinjaView;->attached:Z

    .line 114
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->stopLoop()V

    .line 115
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 116
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 22

    .line 323
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lwq/facemask/FruitNinjaView;->getWidth()I

    move-result v2

    .line 324
    invoke-virtual {v0}, Lwq/facemask/FruitNinjaView;->getHeight()I

    move-result v3

    .line 325
    if-lez v2, :cond_21c

    if-gtz v3, :cond_12

    goto/16 :goto_21c

    .line 328
    :cond_12
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v7, v4

    .line 329
    int-to-float v2, v2

    sub-float/2addr v2, v7

    const/high16 v4, 0x40000000    # 2.0f

    div-float v8, v2, v4

    .line 330
    int-to-float v2, v3

    sub-float/2addr v2, v7

    div-float v9, v2, v4

    .line 331
    invoke-virtual {v0}, Lwq/facemask/FruitNinjaView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 332
    const/4 v3, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_35

    .line 333
    const/high16 v11, 0x3f800000    # 1.0f

    goto :goto_36

    .line 332
    :cond_35
    move v11, v2

    .line 336
    :goto_36
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    const/high16 v3, 0x40400000    # 3.0f

    mul-float v3, v3, v11

    const v4, 0x3c449ba6    # 0.012f

    mul-float v4, v4, v7

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 337
    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_4a
    sget-object v2, Lwq/facemask/FruitNinjaView;->FINGERTIPS:[I

    array-length v2, v2

    const v14, 0xffffff

    const/16 v15, 0x18

    if-lt v13, v2, :cond_1bb

    .line 357
    const/4 v2, 0x0

    :goto_55
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_17d

    .line 370
    nop

    :goto_5e
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v12, v2, :cond_11f

    .line 385
    const/high16 v2, 0x41400000    # 12.0f

    mul-float v2, v2, v11

    const v3, 0x3d449ba6    # 0.048f

    mul-float v3, v3, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 386
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 387
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 388
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 389
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 390
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 391
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u0447\u0451\u0442: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, Lwq/facemask/FruitNinjaView;->score:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 392
    const v3, 0x3f733333    # 0.95f

    mul-float v3, v3, v7

    add-float/2addr v3, v8

    .line 393
    const v4, 0x3db851ec    # 0.09f

    mul-float v4, v4, v7

    add-float/2addr v4, v9

    .line 394
    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float v5, v5, v11

    add-float v6, v3, v5

    .line 395
    add-float v10, v4, v5

    iget-object v12, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    .line 394
    invoke-virtual {v1, v2, v6, v10, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 396
    iget-object v6, v0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 398
    iget-wide v2, v0, Lwq/facemask/FruitNinjaView;->lastHandSeenMs:J

    const-wide/16 v12, 0x0

    cmp-long v4, v2, v12

    if-nez v4, :cond_11e

    .line 399
    nop

    .line 400
    invoke-static {}, Lwq/facemask/TrackSignals;->gestureError()Ljava/lang/String;

    move-result-object v2

    .line 401
    if-eqz v2, :cond_e1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_e1

    .line 402
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x22

    if-gt v3, v4, :cond_de

    goto :goto_e3

    :cond_de
    const-string v2, "\u0422\u0440\u0435\u043a\u0435\u0440 \u0440\u0443\u043a \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    goto :goto_e3

    .line 404
    :cond_e1
    const-string v2, "\u0420\u0435\u0436\u044c\u0442\u0435 \u0444\u0440\u0443\u043a\u0442\u044b \u043f\u0430\u043b\u044c\u0446\u0430\u043c\u0438"

    :goto_e3
    const/high16 v3, 0x41200000    # 10.0f

    mul-float v11, v11, v3

    const v3, 0x3d0b4396    # 0.034f

    mul-float v3, v3, v7

    invoke-static {v11, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 405
    iget-object v4, v0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 406
    iget-object v4, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 407
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 408
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 409
    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v3, v3, v7

    add-float/2addr v8, v3

    .line 410
    const v3, 0x3f70a3d7    # 0.94f

    mul-float v7, v7, v3

    add-float/2addr v9, v7

    .line 411
    add-float/2addr v5, v9

    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v5, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 412
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v9, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 414
    :cond_11e
    return-void

    .line 371
    :cond_11f
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lwq/facemask/FruitNinjaView$Fruit;

    .line 372
    iget v3, v2, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    mul-float v3, v3, v7

    add-float/2addr v3, v8

    .line 373
    iget v4, v2, Lwq/facemask/FruitNinjaView$Fruit;->y:F

    mul-float v4, v4, v7

    add-float/2addr v4, v9

    .line 374
    iget v5, v2, Lwq/facemask/FruitNinjaView$Fruit;->r:F

    mul-float v5, v5, v7

    .line 375
    iget-object v6, v0, Lwq/facemask/FruitNinjaView;->fruitPaint:Landroid/graphics/Paint;

    iget v2, v2, Lwq/facemask/FruitNinjaView$Fruit;->color:I

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 376
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->fruitPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 377
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->detailPaint:Landroid/graphics/Paint;

    const v6, 0x55555555

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 378
    const v2, 0x3eb33333    # 0.35f

    mul-float v2, v2, v5

    add-float v6, v3, v2

    add-float/2addr v2, v4

    .line 379
    const v10, 0x3ee66666    # 0.45f

    mul-float v10, v10, v5

    iget-object v13, v0, Lwq/facemask/FruitNinjaView;->detailPaint:Landroid/graphics/Paint;

    .line 378
    invoke-virtual {v1, v6, v2, v10, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 380
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->detailPaint:Landroid/graphics/Paint;

    const v6, 0x66ffffff

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 381
    const v2, 0x3ea3d70a    # 0.32f

    mul-float v2, v2, v5

    sub-float/2addr v3, v2

    const v2, 0x3eae147b    # 0.34f

    mul-float v2, v2, v5

    sub-float/2addr v4, v2

    .line 382
    const v2, 0x3e851eb8    # 0.26f

    mul-float v5, v5, v2

    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->detailPaint:Landroid/graphics/Paint;

    .line 381
    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 370
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_5e

    .line 358
    :cond_17d
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lwq/facemask/FruitNinjaView$Particle;

    .line 359
    iget v4, v3, Lwq/facemask/FruitNinjaView$Particle;->life:F

    iget v5, v3, Lwq/facemask/FruitNinjaView$Particle;->maxLife:F

    div-float/2addr v4, v5

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float v4, v4, v5

    float-to-int v4, v4

    .line 360
    if-gez v4, :cond_194

    .line 361
    nop

    .line 362
    const/4 v4, 0x0

    goto :goto_19a

    :cond_194
    const/16 v5, 0xff

    if-le v4, v5, :cond_19a

    .line 363
    const/16 v4, 0xff

    .line 365
    :cond_19a
    :goto_19a
    iget-object v5, v0, Lwq/facemask/FruitNinjaView;->particlePaint:Landroid/graphics/Paint;

    shl-int/2addr v4, v15

    iget v6, v3, Lwq/facemask/FruitNinjaView$Particle;->color:I

    and-int/2addr v6, v14

    or-int/2addr v4, v6

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 366
    iget v4, v3, Lwq/facemask/FruitNinjaView$Particle;->x:F

    mul-float v4, v4, v7

    add-float/2addr v4, v8

    iget v5, v3, Lwq/facemask/FruitNinjaView$Particle;->y:F

    mul-float v5, v5, v7

    add-float/2addr v5, v9

    .line 367
    iget v3, v3, Lwq/facemask/FruitNinjaView$Particle;->radius:F

    mul-float v3, v3, v7

    iget-object v6, v0, Lwq/facemask/FruitNinjaView;->particlePaint:Landroid/graphics/Paint;

    .line 366
    invoke-virtual {v1, v4, v5, v3, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 357
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_55

    .line 338
    :cond_1bb
    mul-int/lit8 v16, v13, 0x6

    .line 339
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->trailCount:[I

    aget v2, v2, v13

    .line 340
    add-int/lit8 v2, v2, -0x2

    move/from16 v17, v2

    :goto_1c5
    if-gez v17, :cond_1cb

    .line 337
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_4a

    .line 341
    :cond_1cb
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-object v4, v0, Lwq/facemask/FruitNinjaView;->trailT:[J

    add-int v5, v16, v17

    add-int/lit8 v6, v5, 0x1

    aget-wide v18, v4, v6

    sub-long v2, v2, v18

    .line 342
    const-wide/16 v18, 0x140

    cmp-long v4, v2, v18

    if-lez v4, :cond_1e0

    .line 343
    goto :goto_217

    .line 345
    :cond_1e0
    long-to-float v2, v2

    const/high16 v3, 0x43a00000    # 320.0f

    div-float/2addr v2, v3

    sub-float v2, v10, v2

    const/high16 v3, 0x43610000    # 225.0f

    mul-float v2, v2, v3

    float-to-int v2, v2

    .line 346
    if-ge v2, v15, :cond_1ef

    .line 347
    const/16 v2, 0x18

    .line 349
    :cond_1ef
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    shl-int/2addr v2, v15

    or-int/2addr v2, v14

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 350
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->trailX:[F

    aget v2, v2, v6

    mul-float v2, v2, v7

    add-float/2addr v2, v8

    .line 351
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->trailY:[F

    aget v3, v3, v6

    mul-float v3, v3, v7

    add-float/2addr v3, v9

    .line 352
    iget-object v4, v0, Lwq/facemask/FruitNinjaView;->trailX:[F

    aget v4, v4, v5

    mul-float v4, v4, v7

    add-float/2addr v4, v8

    .line 353
    iget-object v6, v0, Lwq/facemask/FruitNinjaView;->trailY:[F

    aget v5, v6, v5

    mul-float v5, v5, v7

    add-float/2addr v5, v9

    iget-object v6, v0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    .line 350
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 340
    :goto_217
    add-int/lit8 v17, v17, -0x1

    move-object/from16 v1, p1

    goto :goto_1c5

    .line 326
    :cond_21c
    :goto_21c
    return-void
.end method

.method public setActive(Z)V
    .registers 3

    .line 84
    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->active:Z

    if-ne v0, p1, :cond_e

    .line 85
    if-eqz p1, :cond_d

    iget-boolean p1, p0, Lwq/facemask/FruitNinjaView;->attached:Z

    if-eqz p1, :cond_d

    .line 86
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->startLoop()V

    .line 88
    :cond_d
    return-void

    .line 90
    :cond_e
    iput-boolean p1, p0, Lwq/facemask/FruitNinjaView;->active:Z

    .line 91
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->stopLoop()V

    .line 92
    if-eqz p1, :cond_20

    .line 93
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->resetGame()V

    .line 94
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lwq/facemask/FruitNinjaView;->setVisibility(I)V

    .line 95
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->startLoop()V

    .line 96
    goto :goto_28

    .line 97
    :cond_20
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->resetHand()V

    .line 98
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lwq/facemask/FruitNinjaView;->setVisibility(I)V

    .line 100
    :goto_28
    return-void
.end method
