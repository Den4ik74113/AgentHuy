.class final Lwq/facemask/FruitNinjaOverlay$GameState;
.super Ljava/lang/Object;
.source "FruitNinjaOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/FruitNinjaOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GameState"
.end annotation


# instance fields
.field final fc:[I

.field final fr:[F

.field fruitCount:I

.field final fx:[F

.field final fy:[F

.field hint:I

.field particleCount:I

.field final pc:[I

.field final pl:[I

.field final pr:[F

.field final px:[F

.field final py:[F

.field score:I

.field final ta:[I

.field trailCount:I

.field final tx:[F

.field final ty:[F


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 424
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 428
    const/16 v0, 0x8

    new-array v1, v0, [F

    iput-object v1, p0, Lwq/facemask/FruitNinjaOverlay$GameState;->fx:[F

    .line 429
    new-array v1, v0, [F

    iput-object v1, p0, Lwq/facemask/FruitNinjaOverlay$GameState;->fy:[F

    .line 430
    new-array v1, v0, [F

    iput-object v1, p0, Lwq/facemask/FruitNinjaOverlay$GameState;->fr:[F

    .line 431
    new-array v0, v0, [I

    iput-object v0, p0, Lwq/facemask/FruitNinjaOverlay$GameState;->fc:[I

    .line 433
    const/16 v0, 0x80

    new-array v1, v0, [F

    iput-object v1, p0, Lwq/facemask/FruitNinjaOverlay$GameState;->px:[F

    .line 434
    new-array v1, v0, [F

    iput-object v1, p0, Lwq/facemask/FruitNinjaOverlay$GameState;->py:[F

    .line 435
    new-array v1, v0, [F

    iput-object v1, p0, Lwq/facemask/FruitNinjaOverlay$GameState;->pr:[F

    .line 436
    new-array v1, v0, [I

    iput-object v1, p0, Lwq/facemask/FruitNinjaOverlay$GameState;->pl:[I

    .line 437
    new-array v0, v0, [I

    iput-object v0, p0, Lwq/facemask/FruitNinjaOverlay$GameState;->pc:[I

    .line 439
    const/16 v0, 0x10

    new-array v1, v0, [F

    iput-object v1, p0, Lwq/facemask/FruitNinjaOverlay$GameState;->tx:[F

    .line 440
    new-array v1, v0, [F

    iput-object v1, p0, Lwq/facemask/FruitNinjaOverlay$GameState;->ty:[F

    .line 441
    new-array v0, v0, [I

    iput-object v0, p0, Lwq/facemask/FruitNinjaOverlay$GameState;->ta:[I

    .line 424
    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/FruitNinjaOverlay$GameState;)V
    .registers 2

    .line 424
    invoke-direct {p0}, Lwq/facemask/FruitNinjaOverlay$GameState;-><init>()V

    return-void
.end method
