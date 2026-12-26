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
.field private static final FINGERTIP:I = 0x8

.field static final FRUIT_COLORS:[I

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

.field private hasPrev:Z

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

.field private prevX:F

.field private prevY:F

.field private final random:Ljava/util/Random;

.field private score:I

.field private final shadowPaint:Landroid/graphics/Paint;

.field private spawnCooldown:F

.field private final textPaint:Landroid/graphics/Paint;

.field private final tickRunnable:Ljava/lang/Runnable;

.field private trailCount:I

.field private final trailT:[J

.field private final trailX:[F

.field private final trailY:[F


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 31
    nop

    .line 32
    const v0, -0x227cb

    const v1, -0x71db56

    const v2, -0x1ac6cb

    const/16 v3, -0x6800

    const v4, -0xbc5fb9

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    .line 31
    sput-object v0, Lwq/facemask/FruitNinjaView;->FRUIT_COLORS:[I

    .line 33
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 70
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 35
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->fruitPaint:Landroid/graphics/Paint;

    .line 36
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->detailPaint:Landroid/graphics/Paint;

    .line 37
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    .line 38
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    .line 39
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    .line 40
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->particlePaint:Landroid/graphics/Paint;

    .line 41
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    .line 43
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    .line 44
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    .line 46
    const/4 p1, 0x6

    new-array v1, p1, [F

    iput-object v1, p0, Lwq/facemask/FruitNinjaView;->trailX:[F

    .line 47
    new-array v1, p1, [F

    iput-object v1, p0, Lwq/facemask/FruitNinjaView;->trailY:[F

    .line 48
    new-array p1, p1, [J

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    .line 54
    new-instance p1, Lwq/facemask/FruitNinjaView$1;

    invoke-direct {p1, p0}, Lwq/facemask/FruitNinjaView$1;-><init>(Lwq/facemask/FruitNinjaView;)V

    iput-object p1, p0, Lwq/facemask/FruitNinjaView;->tickRunnable:Ljava/lang/Runnable;

    .line 71
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lwq/facemask/FruitNinjaView;->setClickable(Z)V

    .line 72
    invoke-virtual {p0, p1}, Lwq/facemask/FruitNinjaView;->setFocusable(Z)V

    .line 73
    invoke-virtual {p0, p1}, Lwq/facemask/FruitNinjaView;->setBackgroundColor(I)V

    .line 74
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 75
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 76
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 77
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->detailPaint:Landroid/graphics/Paint;

    const v1, 0x66ffffff

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 78
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x56000000

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 79
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 80
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 81
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->particlePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 82
    return-void
.end method

.method static synthetic access$0(Lwq/facemask/FruitNinjaView;)V
    .registers 1

    .line 152
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->tick()V

    return-void
.end method

.method private addTrailPoint(FFJ)V
    .registers 10

    .line 228
    const/4 v0, 0x5

    :goto_1
    if-gtz v0, :cond_1c

    .line 233
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->trailX:[F

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 234
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->trailY:[F

    aput p2, p1, v1

    .line 235
    iget-object p1, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    aput-wide p3, p1, v1

    .line 236
    iget p1, p0, Lwq/facemask/FruitNinjaView;->trailCount:I

    const/4 p2, 0x6

    if-ge p1, p2, :cond_1b

    .line 237
    iget p1, p0, Lwq/facemask/FruitNinjaView;->trailCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lwq/facemask/FruitNinjaView;->trailCount:I

    .line 239
    :cond_1b
    return-void

    .line 229
    :cond_1c
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->trailX:[F

    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->trailX:[F

    add-int/lit8 v3, v0, -0x1

    aget v2, v2, v3

    aput v2, v1, v0

    .line 230
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->trailY:[F

    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->trailY:[F

    aget v2, v2, v3

    aput v2, v1, v0

    .line 231
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    aget-wide v3, v2, v3

    aput-wide v3, v1, v0

    .line 228
    add-int/lit8 v0, v0, -0x1

    goto :goto_1
.end method

.method private buildRecordState(J)Ljava/lang/String;
    .registers 16

    .line 322
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0xa0

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 323
    iget v1, p0, Lwq/facemask/FruitNinjaView;->score:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x3b

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 324
    nop

    .line 325
    iget-wide v3, p0, Lwq/facemask/FruitNinjaView;->lastHandSeenMs:J

    const/4 v1, 0x0

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-nez v7, :cond_2c

    .line 326
    invoke-static {}, Lwq/facemask/TrackSignals;->gestureError()Ljava/lang/String;

    move-result-object v3

    .line 327
    if-eqz v3, :cond_2a

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2a

    const/4 v3, 0x2

    goto :goto_2d

    :cond_2a
    const/4 v3, 0x1

    goto :goto_2d

    .line 325
    :cond_2c
    const/4 v3, 0x0

    .line 329
    :goto_2d
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 330
    iget-object v3, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 331
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 332
    const/4 v4, 0x0

    :goto_3e
    const/high16 v7, 0x447a0000    # 1000.0f

    const/16 v8, 0x2c

    if-lt v4, v3, :cond_10f

    .line 339
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 340
    iget-object v3, p0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v9

    .line 341
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 342
    const/4 v3, 0x0

    :goto_51
    if-lt v3, v9, :cond_a3

    .line 353
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 354
    iget v2, p0, Lwq/facemask/FruitNinjaView;->trailCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 355
    nop

    :goto_5c
    iget v2, p0, Lwq/facemask/FruitNinjaView;->trailCount:I

    if-lt v1, v2, :cond_65

    .line 361
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 356
    :cond_65
    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    aget-wide v3, v2, v1

    sub-long v3, p1, v3

    const-wide/16 v9, 0x2710

    invoke-static {v9, v10, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 357
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v9, p0, Lwq/facemask/FruitNinjaView;->trailX:[F

    aget v9, v9, v1

    mul-float v9, v9, v7

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 358
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v9, p0, Lwq/facemask/FruitNinjaView;->trailY:[F

    aget v9, v9, v1

    mul-float v9, v9, v7

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 359
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 355
    add-int/lit8 v1, v1, 0x1

    goto :goto_5c

    .line 343
    :cond_a3
    iget-object v4, p0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lwq/facemask/FruitNinjaView$Particle;

    .line 344
    iget v10, v4, Lwq/facemask/FruitNinjaView$Particle;->maxLife:F

    const/4 v11, 0x0

    cmpl-float v10, v10, v11

    if-lez v10, :cond_c8

    .line 345
    iget v10, v4, Lwq/facemask/FruitNinjaView$Particle;->life:F

    iget v12, v4, Lwq/facemask/FruitNinjaView$Particle;->maxLife:F

    div-float/2addr v10, v12

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v12, v10}, Ljava/lang/Math;->min(FF)F

    move-result v10

    invoke-static {v11, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    mul-float v10, v10, v7

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    goto :goto_c9

    .line 346
    :cond_c8
    const/4 v10, 0x0

    .line 344
    :goto_c9
    nop

    .line 347
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, v4, Lwq/facemask/FruitNinjaView$Particle;->x:F

    mul-float v12, v12, v7

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 348
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, v4, Lwq/facemask/FruitNinjaView$Particle;->y:F

    mul-float v12, v12, v7

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 349
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v12, v4, Lwq/facemask/FruitNinjaView$Particle;->radius:F

    mul-float v12, v12, v7

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 350
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 351
    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v4, v4, Lwq/facemask/FruitNinjaView$Particle;->color:I

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 342
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_51

    .line 333
    :cond_10f
    iget-object v9, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v9, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lwq/facemask/FruitNinjaView$Fruit;

    .line 334
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v11, v9, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    mul-float v11, v11, v7

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 335
    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v11, v9, Lwq/facemask/FruitNinjaView$Fruit;->y:F

    mul-float v11, v11, v7

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 336
    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    iget v11, v9, Lwq/facemask/FruitNinjaView$Fruit;->r:F

    mul-float v11, v11, v7

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 337
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v8, v9, Lwq/facemask/FruitNinjaView$Fruit;->color:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 332
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_3e
.end method

.method private pruneTrail(J)V
    .registers 10

    .line 242
    nop

    .line 243
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    iget v2, p0, Lwq/facemask/FruitNinjaView;->trailCount:I

    if-lt v1, v2, :cond_8

    goto :goto_15

    .line 244
    :cond_8
    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    aget-wide v3, v2, v1

    sub-long v3, p1, v3

    const-wide/16 v5, 0x140

    cmp-long v2, v3, v5

    if-gtz v2, :cond_3e

    .line 245
    nop

    .line 249
    :goto_15
    if-lez v1, :cond_3d

    .line 250
    iget p1, p0, Lwq/facemask/FruitNinjaView;->trailCount:I

    sub-int/2addr p1, v1

    .line 251
    nop

    :goto_1b
    if-lt v0, p1, :cond_20

    .line 256
    iput p1, p0, Lwq/facemask/FruitNinjaView;->trailCount:I

    goto :goto_3d

    .line 252
    :cond_20
    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->trailX:[F

    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->trailX:[F

    add-int v3, v0, v1

    aget v2, v2, v3

    aput v2, p2, v0

    .line 253
    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->trailY:[F

    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->trailY:[F

    aget v2, v2, v3

    aput v2, p2, v0

    .line 254
    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    iget-object v2, p0, Lwq/facemask/FruitNinjaView;->trailT:[J

    aget-wide v3, v2, v3

    aput-wide v3, p2, v0

    .line 251
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    .line 258
    :cond_3d
    :goto_3d
    return-void

    .line 247
    :cond_3e
    add-int/lit8 v1, v1, 0x1

    goto :goto_3
.end method

.method private readHand(J)V
    .registers 9

    .line 206
    invoke-static {}, Lwq/facemask/TrackSignals;->handLandmarks()[F

    move-result-object v0

    .line 207
    invoke-static {}, Lwq/facemask/TrackSignals;->handStampMs()J

    move-result-wide v1

    .line 208
    if-eqz v0, :cond_42

    array-length v3, v0

    const/16 v4, 0x2a

    if-lt v3, v4, :cond_42

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_42

    .line 209
    sub-long v1, p1, v1

    const-wide/16 v3, 0x2bc

    cmp-long v5, v1, v3

    if-lez v5, :cond_1e

    goto :goto_42

    .line 213
    :cond_1e
    iput-wide p1, p0, Lwq/facemask/FruitNinjaView;->lastHandSeenMs:J

    .line 214
    nop

    .line 215
    const/16 v1, 0x10

    aget v1, v0, v1

    .line 216
    const/16 v2, 0x11

    aget v0, v0, v2

    .line 217
    iget-boolean v2, p0, Lwq/facemask/FruitNinjaView;->hasPrev:Z

    if-eqz v2, :cond_34

    .line 218
    iget v2, p0, Lwq/facemask/FruitNinjaView;->prevX:F

    iget v3, p0, Lwq/facemask/FruitNinjaView;->prevY:F

    invoke-direct {p0, v2, v3, v1, v0}, Lwq/facemask/FruitNinjaView;->sliceAlong(FFFF)V

    .line 220
    :cond_34
    const/4 v2, 0x1

    iput-boolean v2, p0, Lwq/facemask/FruitNinjaView;->hasPrev:Z

    .line 221
    iput v1, p0, Lwq/facemask/FruitNinjaView;->prevX:F

    .line 222
    iput v0, p0, Lwq/facemask/FruitNinjaView;->prevY:F

    .line 223
    invoke-direct {p0, v1, v0, p1, p2}, Lwq/facemask/FruitNinjaView;->addTrailPoint(FFJ)V

    .line 224
    invoke-direct {p0, p1, p2}, Lwq/facemask/FruitNinjaView;->pruneTrail(J)V

    .line 225
    return-void

    .line 210
    :cond_42
    :goto_42
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->resetHand()V

    .line 211
    return-void
.end method

.method private resetGame()V
    .registers 3

    .line 124
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 125
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 126
    const/4 v0, 0x0

    iput v0, p0, Lwq/facemask/FruitNinjaView;->score:I

    .line 127
    const/high16 v0, 0x3e800000    # 0.25f

    iput v0, p0, Lwq/facemask/FruitNinjaView;->spawnCooldown:F

    .line 128
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lwq/facemask/FruitNinjaView;->lastHandSeenMs:J

    .line 129
    iput-wide v0, p0, Lwq/facemask/FruitNinjaView;->lastTickMs:J

    .line 130
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->resetHand()V

    .line 131
    return-void
.end method

.method private resetHand()V
    .registers 2

    .line 134
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/FruitNinjaView;->hasPrev:Z

    .line 135
    iput v0, p0, Lwq/facemask/FruitNinjaView;->trailCount:I

    .line 136
    return-void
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
    .registers 4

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
    iget-object v1, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    sget-object v2, Lwq/facemask/FruitNinjaView;->FRUIT_COLORS:[I

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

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

    .line 139
    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->attached:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->active:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->looping:Z

    if-eqz v0, :cond_d

    goto :goto_1e

    .line 142
    :cond_d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/FruitNinjaView;->looping:Z

    .line 143
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lwq/facemask/FruitNinjaView;->lastTickMs:J

    .line 144
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->tickRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x21

    invoke-virtual {p0, v0, v1, v2}, Lwq/facemask/FruitNinjaView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 145
    return-void

    .line 140
    :cond_1e
    :goto_1e
    return-void
.end method

.method private stopLoop()V
    .registers 2

    .line 148
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/FruitNinjaView;->looping:Z

    .line 149
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->tickRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lwq/facemask/FruitNinjaView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 150
    return-void
.end method

.method private tick()V
    .registers 10

    .line 153
    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->active:Z

    if-eqz v0, :cond_4a

    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->attached:Z

    if-nez v0, :cond_9

    goto :goto_4a

    .line 157
    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 158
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

    .line 159
    :goto_1d
    iput-wide v0, p0, Lwq/facemask/FruitNinjaView;->lastTickMs:J

    .line 160
    long-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    const v3, 0x3d75c28f    # 0.06f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3a83126f    # 0.001f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 161
    invoke-direct {p0, v2, v0, v1}, Lwq/facemask/FruitNinjaView;->update(FJ)V

    .line 162
    invoke-static {}, Lwq/facemask/FruitNinjaOverlay;->isRecording()Z

    move-result v2

    if-eqz v2, :cond_41

    .line 163
    invoke-direct {p0, v0, v1}, Lwq/facemask/FruitNinjaView;->buildRecordState(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/FruitNinjaOverlay;->recordState(Ljava/lang/String;)V

    .line 165
    :cond_41
    invoke-virtual {p0}, Lwq/facemask/FruitNinjaView;->invalidate()V

    .line 166
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->tickRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0, v6, v7}, Lwq/facemask/FruitNinjaView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 167
    return-void

    .line 154
    :cond_4a
    :goto_4a
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/FruitNinjaView;->looping:Z

    .line 155
    return-void
.end method

.method private update(FJ)V
    .registers 8

    .line 170
    invoke-direct {p0, p2, p3}, Lwq/facemask/FruitNinjaView;->readHand(J)V

    .line 171
    iget p2, p0, Lwq/facemask/FruitNinjaView;->spawnCooldown:F

    sub-float/2addr p2, p1

    iput p2, p0, Lwq/facemask/FruitNinjaView;->spawnCooldown:F

    .line 172
    iget p2, p0, Lwq/facemask/FruitNinjaView;->spawnCooldown:F

    const/4 p3, 0x0

    cmpg-float p2, p2, p3

    if-gtz p2, :cond_2c

    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    const/4 v0, 0x5

    if-ge p2, v0, :cond_2c

    .line 173
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->spawnFruit()V

    .line 174
    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->random:Ljava/util/Random;

    invoke-virtual {p2}, Ljava/util/Random;->nextFloat()F

    move-result p2

    const v0, 0x3f0ccccd    # 0.55f

    mul-float p2, p2, v0

    const v0, 0x3f266666    # 0.65f

    add-float/2addr p2, v0

    iput p2, p0, Lwq/facemask/FruitNinjaView;->spawnCooldown:F

    .line 176
    :cond_2c
    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_34
    if-gez p2, :cond_79

    .line 192
    iget-object p2, p0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_3e
    if-gez p2, :cond_41

    .line 203
    return-void

    .line 193
    :cond_41
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwq/facemask/FruitNinjaView$Particle;

    .line 194
    iget v1, v0, Lwq/facemask/FruitNinjaView$Particle;->life:F

    sub-float/2addr v1, p1

    iput v1, v0, Lwq/facemask/FruitNinjaView$Particle;->life:F

    .line 195
    iget v1, v0, Lwq/facemask/FruitNinjaView$Particle;->life:F

    cmpg-float v1, v1, p3

    if-gtz v1, :cond_5a

    .line 196
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 197
    goto :goto_76

    .line 199
    :cond_5a
    iget v1, v0, Lwq/facemask/FruitNinjaView$Particle;->vy:F

    const v2, 0x3fcccccd    # 1.6f

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Particle;->vy:F

    .line 200
    iget v1, v0, Lwq/facemask/FruitNinjaView$Particle;->x:F

    iget v2, v0, Lwq/facemask/FruitNinjaView$Particle;->vx:F

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Particle;->x:F

    .line 201
    iget v1, v0, Lwq/facemask/FruitNinjaView$Particle;->y:F

    iget v2, v0, Lwq/facemask/FruitNinjaView$Particle;->vy:F

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Particle;->y:F

    .line 192
    :goto_76
    add-int/lit8 p2, p2, -0x1

    goto :goto_3e

    .line 177
    :cond_79
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwq/facemask/FruitNinjaView$Fruit;

    .line 178
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vy:F

    const v2, 0x3f933333    # 1.15f

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vy:F

    .line 179
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    iget v2, v0, Lwq/facemask/FruitNinjaView$Fruit;->vx:F

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    .line 180
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->y:F

    iget v2, v0, Lwq/facemask/FruitNinjaView$Fruit;->vy:F

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->y:F

    .line 181
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    iget v2, v0, Lwq/facemask/FruitNinjaView$Fruit;->r:F

    cmpg-float v1, v1, v2

    if-gez v1, :cond_b2

    .line 182
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->r:F

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    .line 183
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vx:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vx:F

    goto :goto_cd

    .line 184
    :cond_b2
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    iget v2, v0, Lwq/facemask/FruitNinjaView$Fruit;->r:F

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v2, v3, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_cd

    .line 185
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->r:F

    sub-float/2addr v3, v1

    iput v3, v0, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    .line 186
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vx:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    neg-float v1, v1

    iput v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->vx:F

    goto :goto_ce

    .line 184
    :cond_cd
    :goto_cd
    nop

    .line 188
    :goto_ce
    iget v1, v0, Lwq/facemask/FruitNinjaView$Fruit;->y:F

    const/high16 v2, 0x3fa00000    # 1.25f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_e1

    iget v0, v0, Lwq/facemask/FruitNinjaView$Fruit;->vy:F

    cmpl-float v0, v0, p3

    if-lez v0, :cond_e1

    .line 189
    iget-object v0, p0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 176
    :cond_e1
    add-int/lit8 p2, p2, -0x1

    goto/16 :goto_34
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 2

    .line 109
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 110
    const/4 v0, 0x1

    iput-boolean v0, p0, Lwq/facemask/FruitNinjaView;->attached:Z

    .line 111
    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->active:Z

    if-eqz v0, :cond_d

    .line 112
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->startLoop()V

    .line 114
    :cond_d
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 118
    const/4 v0, 0x0

    iput-boolean v0, p0, Lwq/facemask/FruitNinjaView;->attached:Z

    .line 119
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->stopLoop()V

    .line 120
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 121
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 21

    .line 366
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lwq/facemask/FruitNinjaView;->getWidth()I

    move-result v2

    .line 367
    invoke-virtual {v0}, Lwq/facemask/FruitNinjaView;->getHeight()I

    move-result v3

    .line 368
    if-lez v2, :cond_219

    if-gtz v3, :cond_12

    goto/16 :goto_219

    .line 371
    :cond_12
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v7, v4

    .line 372
    int-to-float v2, v2

    sub-float/2addr v2, v7

    const/high16 v4, 0x40000000    # 2.0f

    div-float v8, v2, v4

    .line 373
    int-to-float v2, v3

    sub-float/2addr v2, v7

    div-float v9, v2, v4

    .line 374
    invoke-virtual {v0}, Lwq/facemask/FruitNinjaView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 375
    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_33

    .line 376
    const/high16 v11, 0x3f800000    # 1.0f

    goto :goto_34

    .line 375
    :cond_33
    move v11, v2

    .line 378
    :goto_34
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    .line 380
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    const/high16 v3, 0x40400000    # 3.0f

    mul-float v3, v3, v11

    const v4, 0x3c449ba6    # 0.012f

    mul-float v4, v4, v7

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 381
    iget v2, v0, Lwq/facemask/FruitNinjaView;->trailCount:I

    add-int/lit8 v2, v2, -0x2

    move v14, v2

    :goto_4f
    const v2, 0xffffff

    const/16 v3, 0x18

    if-gez v14, :cond_1c6

    .line 397
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_58
    iget-object v6, v0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-lt v5, v6, :cond_184

    .line 411
    nop

    :goto_61
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v4, v2, :cond_122

    .line 426
    const/high16 v2, 0x41400000    # 12.0f

    mul-float v2, v2, v11

    const v3, 0x3d449ba6    # 0.048f

    mul-float v3, v3, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 427
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 428
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 429
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 430
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 431
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 432
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u0447\u0451\u0442: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, Lwq/facemask/FruitNinjaView;->score:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 433
    const v3, 0x3f733333    # 0.95f

    mul-float v3, v3, v7

    add-float/2addr v3, v8

    .line 434
    const v4, 0x3db851ec    # 0.09f

    mul-float v4, v4, v7

    add-float/2addr v4, v9

    .line 435
    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float v5, v5, v11

    add-float v6, v3, v5

    .line 436
    add-float v10, v4, v5

    iget-object v12, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    .line 435
    invoke-virtual {v1, v2, v6, v10, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 437
    iget-object v6, v0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 439
    iget-wide v2, v0, Lwq/facemask/FruitNinjaView;->lastHandSeenMs:J

    const-wide/16 v12, 0x0

    cmp-long v4, v2, v12

    if-nez v4, :cond_121

    .line 440
    nop

    .line 441
    invoke-static {}, Lwq/facemask/TrackSignals;->gestureError()Ljava/lang/String;

    move-result-object v2

    .line 442
    if-eqz v2, :cond_e4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_e4

    .line 443
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x22

    if-gt v3, v4, :cond_e1

    goto :goto_e6

    :cond_e1
    const-string v2, "\u0422\u0440\u0435\u043a\u0435\u0440 \u0440\u0443\u043a \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    goto :goto_e6

    .line 445
    :cond_e4
    const-string v2, "\u0420\u0435\u0436\u044c\u0442\u0435 \u0444\u0440\u0443\u043a\u0442\u044b \u043f\u0430\u043b\u044c\u0446\u0430\u043c\u0438"

    :goto_e6
    const/high16 v3, 0x41200000    # 10.0f

    mul-float v11, v11, v3

    const v3, 0x3d0b4396    # 0.034f

    mul-float v3, v3, v7

    invoke-static {v11, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 446
    iget-object v4, v0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 447
    iget-object v4, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 448
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 449
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 450
    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v3, v3, v7

    add-float/2addr v8, v3

    .line 451
    const v3, 0x3f70a3d7    # 0.94f

    mul-float v7, v7, v3

    add-float/2addr v9, v7

    .line 452
    add-float/2addr v5, v9

    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v5, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 453
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v9, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 455
    :cond_121
    return-void

    .line 412
    :cond_122
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->fruits:Ljava/util/List;

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lwq/facemask/FruitNinjaView$Fruit;

    .line 413
    iget v3, v2, Lwq/facemask/FruitNinjaView$Fruit;->x:F

    mul-float v3, v3, v7

    add-float/2addr v3, v8

    .line 414
    iget v5, v2, Lwq/facemask/FruitNinjaView$Fruit;->y:F

    mul-float v5, v5, v7

    add-float/2addr v5, v9

    .line 415
    iget v6, v2, Lwq/facemask/FruitNinjaView$Fruit;->r:F

    mul-float v6, v6, v7

    .line 416
    iget-object v10, v0, Lwq/facemask/FruitNinjaView;->fruitPaint:Landroid/graphics/Paint;

    sget-object v12, Lwq/facemask/FruitNinjaView;->FRUIT_COLORS:[I

    iget v2, v2, Lwq/facemask/FruitNinjaView$Fruit;->color:I

    aget v2, v12, v2

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 417
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->fruitPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v5, v6, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 418
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->detailPaint:Landroid/graphics/Paint;

    const v10, 0x55555555

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 419
    const v2, 0x3eb33333    # 0.35f

    mul-float v2, v2, v6

    add-float v10, v3, v2

    add-float/2addr v2, v5

    .line 420
    const v12, 0x3ee66666    # 0.45f

    mul-float v12, v12, v6

    iget-object v13, v0, Lwq/facemask/FruitNinjaView;->detailPaint:Landroid/graphics/Paint;

    .line 419
    invoke-virtual {v1, v10, v2, v12, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 421
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->detailPaint:Landroid/graphics/Paint;

    const v10, 0x66ffffff

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 422
    const v2, 0x3ea3d70a    # 0.32f

    mul-float v2, v2, v6

    sub-float/2addr v3, v2

    const v2, 0x3eae147b    # 0.34f

    mul-float v2, v2, v6

    sub-float/2addr v5, v2

    .line 423
    const v2, 0x3e851eb8    # 0.26f

    mul-float v6, v6, v2

    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->detailPaint:Landroid/graphics/Paint;

    .line 422
    invoke-virtual {v1, v3, v5, v6, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 411
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_61

    .line 398
    :cond_184
    iget-object v6, v0, Lwq/facemask/FruitNinjaView;->particles:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lwq/facemask/FruitNinjaView$Particle;

    .line 399
    iget v10, v6, Lwq/facemask/FruitNinjaView$Particle;->life:F

    iget v12, v6, Lwq/facemask/FruitNinjaView$Particle;->maxLife:F

    div-float/2addr v10, v12

    const/high16 v12, 0x437f0000    # 255.0f

    mul-float v10, v10, v12

    float-to-int v10, v10

    .line 400
    if-gez v10, :cond_19b

    .line 401
    nop

    .line 402
    const/4 v10, 0x0

    goto :goto_1a1

    :cond_19b
    const/16 v12, 0xff

    if-le v10, v12, :cond_1a1

    .line 403
    const/16 v10, 0xff

    .line 405
    :cond_1a1
    :goto_1a1
    iget-object v12, v0, Lwq/facemask/FruitNinjaView;->particlePaint:Landroid/graphics/Paint;

    shl-int/2addr v10, v3

    .line 406
    sget-object v13, Lwq/facemask/FruitNinjaView;->FRUIT_COLORS:[I

    iget v14, v6, Lwq/facemask/FruitNinjaView$Particle;->color:I

    aget v13, v13, v14

    and-int/2addr v13, v2

    or-int/2addr v10, v13

    .line 405
    invoke-virtual {v12, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 407
    iget v10, v6, Lwq/facemask/FruitNinjaView$Particle;->x:F

    mul-float v10, v10, v7

    add-float/2addr v10, v8

    iget v12, v6, Lwq/facemask/FruitNinjaView$Particle;->y:F

    mul-float v12, v12, v7

    add-float/2addr v12, v9

    .line 408
    iget v6, v6, Lwq/facemask/FruitNinjaView$Particle;->radius:F

    mul-float v6, v6, v7

    iget-object v13, v0, Lwq/facemask/FruitNinjaView;->particlePaint:Landroid/graphics/Paint;

    .line 407
    invoke-virtual {v1, v10, v12, v6, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 397
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_58

    .line 382
    :cond_1c6
    iget-object v4, v0, Lwq/facemask/FruitNinjaView;->trailT:[J

    add-int/lit8 v5, v14, 0x1

    aget-wide v15, v4, v5

    move/from16 v17, v11

    const/high16 v18, 0x3f800000    # 1.0f

    sub-long v10, v12, v15

    .line 383
    const-wide/16 v15, 0x140

    cmp-long v4, v10, v15

    if-lez v4, :cond_1d9

    .line 384
    goto :goto_211

    .line 386
    :cond_1d9
    long-to-float v4, v10

    const/high16 v6, 0x43a00000    # 320.0f

    div-float/2addr v4, v6

    sub-float v10, v18, v4

    const/high16 v4, 0x43610000    # 225.0f

    mul-float v10, v10, v4

    float-to-int v4, v10

    .line 387
    if-ge v4, v3, :cond_1e8

    .line 388
    const/16 v4, 0x18

    .line 390
    :cond_1e8
    iget-object v6, v0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    shl-int/lit8 v3, v4, 0x18

    or-int/2addr v2, v3

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 391
    iget-object v2, v0, Lwq/facemask/FruitNinjaView;->trailX:[F

    aget v2, v2, v5

    mul-float v2, v2, v7

    add-float/2addr v2, v8

    .line 392
    iget-object v3, v0, Lwq/facemask/FruitNinjaView;->trailY:[F

    aget v3, v3, v5

    mul-float v3, v3, v7

    add-float/2addr v3, v9

    .line 393
    iget-object v4, v0, Lwq/facemask/FruitNinjaView;->trailX:[F

    aget v4, v4, v14

    mul-float v4, v4, v7

    add-float/2addr v4, v8

    .line 394
    iget-object v5, v0, Lwq/facemask/FruitNinjaView;->trailY:[F

    aget v5, v5, v14

    mul-float v5, v5, v7

    add-float/2addr v5, v9

    iget-object v6, v0, Lwq/facemask/FruitNinjaView;->bladePaint:Landroid/graphics/Paint;

    .line 391
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 381
    :goto_211
    add-int/lit8 v14, v14, -0x1

    move-object/from16 v1, p1

    move/from16 v11, v17

    goto/16 :goto_4f

    .line 369
    :cond_219
    :goto_219
    return-void
.end method

.method public setActive(Z)V
    .registers 3

    .line 86
    iget-boolean v0, p0, Lwq/facemask/FruitNinjaView;->active:Z

    if-ne v0, p1, :cond_e

    .line 87
    if-eqz p1, :cond_d

    iget-boolean p1, p0, Lwq/facemask/FruitNinjaView;->attached:Z

    if-eqz p1, :cond_d

    .line 88
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->startLoop()V

    .line 90
    :cond_d
    return-void

    .line 92
    :cond_e
    if-nez p1, :cond_13

    .line 93
    invoke-static {}, Lwq/facemask/FruitNinjaOverlay;->recordOff()V

    .line 95
    :cond_13
    iput-boolean p1, p0, Lwq/facemask/FruitNinjaView;->active:Z

    .line 96
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->stopLoop()V

    .line 97
    if-eqz p1, :cond_25

    .line 98
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->resetGame()V

    .line 99
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lwq/facemask/FruitNinjaView;->setVisibility(I)V

    .line 100
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->startLoop()V

    .line 101
    goto :goto_2d

    .line 102
    :cond_25
    invoke-direct {p0}, Lwq/facemask/FruitNinjaView;->resetHand()V

    .line 103
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lwq/facemask/FruitNinjaView;->setVisibility(I)V

    .line 105
    :goto_2d
    return-void
.end method
