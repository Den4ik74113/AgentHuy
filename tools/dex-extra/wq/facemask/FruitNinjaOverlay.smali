.class public final Lwq/facemask/FruitNinjaOverlay;
.super Ljava/lang/Object;
.source "FruitNinjaOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwq/facemask/FruitNinjaOverlay$GameState;
    }
.end annotation


# static fields
.field private static final MAX_FRUITS:I = 0x8

.field private static final MAX_PARTICLES:I = 0x80

.field private static final MAX_TRAIL:I = 0x10

.field private static final REC_LOCK:Ljava/lang/Object;

.field private static final TRAIL_MS:F = 320.0f

.field private static final bladePaint:Landroid/graphics/Paint;

.field private static cachedGame:Lwq/facemask/FruitNinjaOverlay$GameState;

.field private static cachedRaw:Ljava/lang/String;

.field private static volatile count:I

.field private static volatile drawable:Z

.field private static final events:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final fillPaint:Landroid/graphics/Paint;

.field private static lastWasOff:Z

.field private static pauseStartMs:J

.field private static paused:Z

.field private static pausedTotalMs:J

.field private static volatile recording:Z

.field private static recordingStartMs:J

.field private static scratch:Landroid/graphics/Bitmap;

.field private static scratchCanvas:Landroid/graphics/Canvas;

.field private static final shadowPaint:Landroid/graphics/Paint;

.field private static volatile starts:[F

.field private static volatile states:[Ljava/lang/String;

.field private static final textPaint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 35
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/FruitNinjaOverlay;->REC_LOCK:Ljava/lang/Object;

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lwq/facemask/FruitNinjaOverlay;->events:Ljava/util/List;

    .line 44
    const/4 v0, 0x0

    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/FruitNinjaOverlay;->starts:[F

    .line 45
    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lwq/facemask/FruitNinjaOverlay;->states:[Ljava/lang/String;

    .line 54
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lwq/facemask/FruitNinjaOverlay;->fillPaint:Landroid/graphics/Paint;

    .line 55
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lwq/facemask/FruitNinjaOverlay;->bladePaint:Landroid/graphics/Paint;

    .line 56
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lwq/facemask/FruitNinjaOverlay;->textPaint:Landroid/graphics/Paint;

    .line 57
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lwq/facemask/FruitNinjaOverlay;->shadowPaint:Landroid/graphics/Paint;

    .line 60
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->bladePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 61
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->bladePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 62
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->bladePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 63
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->textPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 64
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 65
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->shadowPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x56000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 66
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    .line 67
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->fillPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 68
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    return-void
.end method

.method public static active()Z
    .registers 1

    .line 264
    sget v0, Lwq/facemask/FruitNinjaOverlay;->count:I

    if-lez v0, :cond_a

    sget-boolean v0, Lwq/facemask/FruitNinjaOverlay;->drawable:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method private static appendState(Ljava/lang/String;Z)V
    .registers 8

    .line 169
    if-eqz p1, :cond_7

    sget-boolean v0, Lwq/facemask/FruitNinjaOverlay;->lastWasOff:Z

    if-eqz v0, :cond_7

    .line 170
    return-void

    .line 174
    :cond_7
    sget-boolean v0, Lwq/facemask/FruitNinjaOverlay;->paused:Z

    if-eqz v0, :cond_e

    sget-wide v0, Lwq/facemask/FruitNinjaOverlay;->pauseStartMs:J

    goto :goto_12

    :cond_e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 175
    :goto_12
    sget-wide v2, Lwq/facemask/FruitNinjaOverlay;->recordingStartMs:J

    sub-long/2addr v0, v2

    sget-wide v2, Lwq/facemask/FruitNinjaOverlay;->pausedTotalMs:J

    sub-long/2addr v0, v2

    .line 176
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_1f

    .line 177
    move-wide v0, v2

    .line 179
    :cond_1f
    const-wide/16 v2, 0x3e8

    div-long v4, v0, v2

    .line 180
    rem-long/2addr v0, v2

    .line 181
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v3, v1, v4

    const/4 v3, 0x1

    aput-object v0, v1, v3

    const/4 v0, 0x2

    aput-object p0, v1, v0

    const-string p0, "%d.%03d=%s"

    invoke-static {v2, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 182
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->events:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    sput-boolean p1, Lwq/facemask/FruitNinjaOverlay;->lastWasOff:Z

    .line 184
    return-void
.end method

.method public static declared-synchronized apply([IIIF)V
    .registers 12

    const-class v0, Lwq/facemask/FruitNinjaOverlay;

    monitor-enter v0

    .line 274
    :try_start_3
    sget v1, Lwq/facemask/FruitNinjaOverlay;->count:I

    .line 275
    if-eqz p0, :cond_60

    if-lez p1, :cond_60

    if-lez p2, :cond_60

    if-lez v1, :cond_60

    .line 276
    array-length v2, p0

    mul-int v3, p1, p2

    if-ge v2, v3, :cond_13

    goto :goto_60

    .line 279
    :cond_13
    sget-object v2, Lwq/facemask/FruitNinjaOverlay;->starts:[F

    .line 280
    sget-object v3, Lwq/facemask/FruitNinjaOverlay;->states:[Ljava/lang/String;
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_62

    .line 283
    nop

    .line 284
    add-int/lit8 v1, v1, -0x1

    .line 285
    nop

    .line 286
    const/4 v4, 0x0

    const/4 v5, -0x1

    :goto_1d
    if-le v4, v1, :cond_4e

    .line 295
    if-gez v5, :cond_23

    .line 296
    monitor-exit v0

    return-void

    .line 298
    :cond_23
    :try_start_23
    aget-object p3, v3, v5

    .line 299
    if-eqz p3, :cond_4c

    const-string v1, "-"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    goto :goto_4c

    .line 303
    :cond_30
    sget-object v1, Lwq/facemask/FruitNinjaOverlay;->cachedRaw:Ljava/lang/String;

    if-ne p3, v1, :cond_3b

    sget-object v1, Lwq/facemask/FruitNinjaOverlay;->cachedGame:Lwq/facemask/FruitNinjaOverlay$GameState;

    if-eqz v1, :cond_3b

    .line 304
    sget-object p3, Lwq/facemask/FruitNinjaOverlay;->cachedGame:Lwq/facemask/FruitNinjaOverlay$GameState;

    .line 305
    goto :goto_44

    .line 306
    :cond_3b
    invoke-static {p3}, Lwq/facemask/FruitNinjaOverlay;->parseState(Ljava/lang/String;)Lwq/facemask/FruitNinjaOverlay$GameState;

    move-result-object v1

    .line 307
    sput-object p3, Lwq/facemask/FruitNinjaOverlay;->cachedRaw:Ljava/lang/String;

    .line 308
    sput-object v1, Lwq/facemask/FruitNinjaOverlay;->cachedGame:Lwq/facemask/FruitNinjaOverlay$GameState;
    :try_end_43
    .catchall {:try_start_23 .. :try_end_43} :catchall_62

    move-object p3, v1

    .line 310
    :goto_44
    if-nez p3, :cond_48

    .line 311
    monitor-exit v0

    return-void

    .line 313
    :cond_48
    :try_start_48
    invoke-static {p0, p1, p2, p3}, Lwq/facemask/FruitNinjaOverlay;->render([IIILwq/facemask/FruitNinjaOverlay$GameState;)V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_62

    .line 314
    goto :goto_75

    .line 300
    :cond_4c
    :goto_4c
    monitor-exit v0

    return-void

    .line 287
    :cond_4e
    add-int v6, v4, v1

    ushr-int/lit8 v6, v6, 0x1

    .line 288
    :try_start_52
    aget v7, v2, v6
    :try_end_54
    .catchall {:try_start_52 .. :try_end_54} :catchall_62

    cmpg-float v7, v7, p3

    if-gtz v7, :cond_5d

    .line 289
    nop

    .line 290
    add-int/lit8 v4, v6, 0x1

    .line 291
    move v5, v6

    goto :goto_1d

    .line 292
    :cond_5d
    add-int/lit8 v1, v6, -0x1

    goto :goto_1d

    .line 277
    :cond_60
    :goto_60
    monitor-exit v0

    return-void

    .line 314
    :catchall_62
    move-exception p0

    .line 315
    :try_start_63
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "fruit ninja overlay: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_75
    .catchall {:try_start_63 .. :try_end_75} :catchall_77

    .line 317
    :goto_75
    monitor-exit v0

    return-void

    .line 273
    :catchall_77
    move-exception p0

    :try_start_78
    monitor-exit v0
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_77

    throw p0
.end method

.method public static declared-synchronized clear()V
    .registers 3

    const-class v0, Lwq/facemask/FruitNinjaOverlay;

    monitor-enter v0

    .line 254
    const/4 v1, 0x0

    :try_start_4
    new-array v2, v1, [F

    sput-object v2, Lwq/facemask/FruitNinjaOverlay;->starts:[F

    .line 255
    new-array v2, v1, [Ljava/lang/String;

    sput-object v2, Lwq/facemask/FruitNinjaOverlay;->states:[Ljava/lang/String;

    .line 256
    sput v1, Lwq/facemask/FruitNinjaOverlay;->count:I

    .line 257
    sput-boolean v1, Lwq/facemask/FruitNinjaOverlay;->drawable:Z

    .line 258
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/FruitNinjaOverlay;->cachedRaw:Ljava/lang/String;

    .line 259
    sput-object v1, Lwq/facemask/FruitNinjaOverlay;->cachedGame:Lwq/facemask/FruitNinjaOverlay$GameState;
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_17

    .line 260
    monitor-exit v0

    return-void

    .line 253
    :catchall_17
    move-exception v1

    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw v1
.end method

.method private static color(I)I
    .registers 3

    .line 417
    sget-object v0, Lwq/facemask/FruitNinjaView;->FRUIT_COLORS:[I

    .line 418
    if-ltz p0, :cond_a

    array-length v1, v0

    if-ge p0, v1, :cond_a

    .line 419
    aget p0, v0, p0

    return p0

    .line 421
    :cond_a
    const/4 p0, 0x0

    aget p0, v0, p0

    return p0
.end method

.method public static declared-synchronized configure(Ljava/lang/String;)V
    .registers 13

    const-class v0, Lwq/facemask/FruitNinjaOverlay;

    monitor-enter v0

    .line 192
    const/4 v1, 0x0

    :try_start_4
    new-array v2, v1, [F

    sput-object v2, Lwq/facemask/FruitNinjaOverlay;->starts:[F

    .line 193
    new-array v2, v1, [Ljava/lang/String;

    sput-object v2, Lwq/facemask/FruitNinjaOverlay;->states:[Ljava/lang/String;

    .line 194
    sput v1, Lwq/facemask/FruitNinjaOverlay;->count:I

    .line 195
    sput-boolean v1, Lwq/facemask/FruitNinjaOverlay;->drawable:Z

    .line 196
    const/4 v2, 0x0

    sput-object v2, Lwq/facemask/FruitNinjaOverlay;->cachedRaw:Ljava/lang/String;

    .line 197
    sput-object v2, Lwq/facemask/FruitNinjaOverlay;->cachedGame:Lwq/facemask/FruitNinjaOverlay$GameState;

    .line 198
    if-eqz p0, :cond_bc

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_23

    goto/16 :goto_bc

    .line 201
    :cond_23
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 202
    array-length v2, p0

    new-array v2, v2, [F

    .line 203
    array-length v3, p0

    new-array v3, v3, [Ljava/lang/String;

    .line 204
    nop

    .line 205
    nop

    .line 206
    array-length v4, p0
    :try_end_32
    .catchall {:try_start_4 .. :try_end_32} :catchall_be

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_35
    const/4 v8, 0x1

    if-lt v5, v4, :cond_6f

    .line 230
    if-nez v6, :cond_3c

    .line 231
    monitor-exit v0

    return-void

    .line 235
    :cond_3c
    nop

    :goto_3d
    if-lt v8, v6, :cond_49

    .line 247
    :try_start_3f
    sput-object v2, Lwq/facemask/FruitNinjaOverlay;->starts:[F

    .line 248
    sput-object v3, Lwq/facemask/FruitNinjaOverlay;->states:[Ljava/lang/String;

    .line 249
    sput-boolean v7, Lwq/facemask/FruitNinjaOverlay;->drawable:Z

    .line 250
    sput v6, Lwq/facemask/FruitNinjaOverlay;->count:I
    :try_end_47
    .catchall {:try_start_3f .. :try_end_47} :catchall_be

    .line 251
    monitor-exit v0

    return-void

    .line 236
    :cond_49
    :try_start_49
    aget p0, v2, v8

    .line 237
    aget-object v1, v3, v8

    .line 238
    add-int/lit8 v4, v8, -0x1

    .line 239
    nop

    :goto_50
    if-ltz v4, :cond_66

    aget v5, v2, v4

    cmpl-float v5, v5, p0

    if-gtz v5, :cond_59

    goto :goto_66

    .line 240
    :cond_59
    add-int/lit8 v5, v4, 0x1

    aget v9, v2, v4

    aput v9, v2, v5

    .line 241
    aget-object v9, v3, v4

    aput-object v9, v3, v5

    .line 242
    add-int/lit8 v4, v4, -0x1

    goto :goto_50

    .line 244
    :cond_66
    :goto_66
    add-int/lit8 v4, v4, 0x1

    aput p0, v2, v4

    .line 245
    aput-object v1, v3, v4

    .line 235
    add-int/lit8 v8, v8, 0x1

    goto :goto_3d

    .line 206
    :cond_6f
    aget-object v9, p0, v5

    .line 207
    if-nez v9, :cond_74

    .line 208
    goto :goto_b8

    .line 210
    :cond_74
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 211
    const/16 v10, 0x3d

    invoke-virtual {v9, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    .line 212
    if-lez v10, :cond_b8

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v11
    :try_end_84
    .catchall {:try_start_49 .. :try_end_84} :catchall_be

    sub-int/2addr v11, v8

    if-lt v10, v11, :cond_88

    .line 213
    goto :goto_b8

    .line 216
    :cond_88
    :try_start_88
    invoke-virtual {v9, v1, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v11

    .line 217
    add-int/lit8 v10, v10, 0x1

    invoke-virtual {v9, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 218
    const/4 v10, 0x0

    cmpg-float v10, v11, v10

    if-ltz v10, :cond_b8

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_a6

    .line 219
    goto :goto_b8

    .line 221
    :cond_a6
    aput v11, v2, v6

    .line 222
    aput-object v9, v3, v6

    .line 223
    const-string v10, "-"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_b0
    .catchall {:try_start_88 .. :try_end_b0} :catchall_b6

    if-nez v9, :cond_b3

    .line 224
    const/4 v7, 0x1

    .line 226
    :cond_b3
    add-int/lit8 v6, v6, 0x1

    .line 227
    :goto_b5
    goto :goto_b8

    :catchall_b6
    move-exception v8

    goto :goto_b5

    .line 206
    :cond_b8
    :goto_b8
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_35

    .line 199
    :cond_bc
    :goto_bc
    monitor-exit v0

    return-void

    .line 191
    :catchall_be
    move-exception p0

    :try_start_bf
    monitor-exit v0
    :try_end_c0
    .catchall {:try_start_bf .. :try_end_c0} :catchall_be

    throw p0
.end method

.method public static finishRecording()Ljava/lang/String;
    .registers 5

    .line 115
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->REC_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 116
    :try_start_3
    sget-boolean v1, Lwq/facemask/FruitNinjaOverlay;->recording:Z

    if-nez v1, :cond_b

    .line 117
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_5f

    const-string v0, ""

    return-object v0

    .line 119
    :cond_b
    const/4 v1, 0x0

    :try_start_c
    sput-boolean v1, Lwq/facemask/FruitNinjaOverlay;->recording:Z

    .line 120
    sput-boolean v1, Lwq/facemask/FruitNinjaOverlay;->paused:Z

    .line 121
    const-wide/16 v2, 0x0

    sput-wide v2, Lwq/facemask/FruitNinjaOverlay;->pauseStartMs:J

    .line 122
    sget-object v2, Lwq/facemask/FruitNinjaOverlay;->events:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_27

    .line 123
    sget-object v2, Lwq/facemask/FruitNinjaOverlay;->events:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 124
    sput-boolean v1, Lwq/facemask/FruitNinjaOverlay;->lastWasOff:Z

    .line 125
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_c .. :try_end_24} :catchall_5f

    const-string v0, ""

    return-object v0

    .line 127
    :cond_27
    :try_start_27
    new-instance v2, Ljava/lang/StringBuilder;

    sget-object v3, Lwq/facemask/FruitNinjaOverlay;->events:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    mul-int/lit8 v3, v3, 0x60

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 128
    const/4 v3, 0x0

    :goto_35
    sget-object v4, Lwq/facemask/FruitNinjaOverlay;->events:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lt v3, v4, :cond_4a

    .line 134
    sget-object v3, Lwq/facemask/FruitNinjaOverlay;->events:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 135
    sput-boolean v1, Lwq/facemask/FruitNinjaOverlay;->lastWasOff:Z

    .line 136
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 129
    :cond_4a
    if-lez v3, :cond_51

    .line 130
    const/16 v4, 0xa

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 132
    :cond_51
    sget-object v4, Lwq/facemask/FruitNinjaOverlay;->events:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    .line 115
    :catchall_5f
    move-exception v1

    monitor-exit v0
    :try_end_61
    .catchall {:try_start_27 .. :try_end_61} :catchall_5f

    throw v1
.end method

.method public static isRecording()Z
    .registers 1

    .line 141
    sget-boolean v0, Lwq/facemask/FruitNinjaOverlay;->recording:Z

    return v0
.end method

.method private static parseState(Ljava/lang/String;)Lwq/facemask/FruitNinjaOverlay$GameState;
    .registers 18

    .line 445
    move-object/from16 v0, p0

    const/16 v1, 0x3b

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 446
    const/4 v3, 0x0

    if-gez v2, :cond_c

    .line 447
    return-object v3

    .line 449
    :cond_c
    add-int/lit8 v4, v2, 0x1

    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    .line 450
    if-gez v5, :cond_15

    .line 451
    return-object v3

    .line 453
    :cond_15
    add-int/lit8 v6, v5, 0x1

    invoke-virtual {v0, v1, v6}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    .line 454
    if-gez v7, :cond_1e

    .line 455
    return-object v3

    .line 457
    :cond_1e
    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v0, v1, v8}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 458
    if-gez v1, :cond_27

    .line 459
    return-object v3

    .line 461
    :cond_27
    new-instance v9, Lwq/facemask/FruitNinjaOverlay$GameState;

    invoke-direct {v9, v3}, Lwq/facemask/FruitNinjaOverlay$GameState;-><init>(Lwq/facemask/FruitNinjaOverlay$GameState;)V

    .line 462
    const/4 v3, 0x1

    new-array v10, v3, [I

    .line 463
    const/4 v11, 0x0

    invoke-static {v0, v10, v2, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v2

    iput v2, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->score:I

    .line 464
    aput v4, v10, v11

    .line 465
    invoke-static {v0, v10, v5, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v2

    iput v2, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->hint:I

    .line 467
    nop

    .line 468
    aput v6, v10, v11

    .line 469
    invoke-static {v0, v10, v7, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v2

    .line 470
    const/4 v4, 0x0

    :goto_46
    const/high16 v5, 0x447a0000    # 1000.0f

    if-ge v4, v2, :cond_89

    aget v6, v10, v11

    if-lt v6, v7, :cond_51

    const/16 v16, 0x1

    goto :goto_8b

    .line 471
    :cond_51
    invoke-static {v0, v10, v7, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v6

    .line 472
    invoke-static {v0, v10, v7, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v12

    .line 473
    invoke-static {v0, v10, v7, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v13

    .line 474
    invoke-static {v0, v10, v7, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v14

    .line 475
    iget v15, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->fruitCount:I

    const/16 v16, 0x1

    const/16 v3, 0x8

    if-ge v15, v3, :cond_85

    .line 476
    iget v3, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->fruitCount:I

    add-int/lit8 v15, v3, 0x1

    iput v15, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->fruitCount:I

    .line 477
    iget-object v15, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->fx:[F

    int-to-float v6, v6

    div-float/2addr v6, v5

    aput v6, v15, v3

    .line 478
    iget-object v6, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->fy:[F

    int-to-float v12, v12

    div-float/2addr v12, v5

    aput v12, v6, v3

    .line 479
    iget-object v6, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->fr:[F

    int-to-float v12, v13

    div-float/2addr v12, v5

    aput v12, v6, v3

    .line 480
    iget-object v5, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->fc:[I

    aput v14, v5, v3

    .line 470
    :cond_85
    add-int/lit8 v4, v4, 0x1

    const/4 v3, 0x1

    goto :goto_46

    :cond_89
    const/16 v16, 0x1

    .line 484
    :goto_8b
    nop

    .line 485
    aput v8, v10, v11

    .line 486
    invoke-static {v0, v10, v1, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v2

    .line 487
    const/4 v3, 0x0

    :goto_93
    if-ge v3, v2, :cond_d7

    aget v4, v10, v11

    if-lt v4, v1, :cond_9a

    goto :goto_d7

    .line 488
    :cond_9a
    invoke-static {v0, v10, v1, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v4

    .line 489
    invoke-static {v0, v10, v1, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v6

    .line 490
    invoke-static {v0, v10, v1, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v7

    .line 491
    invoke-static {v0, v10, v1, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v8

    .line 492
    invoke-static {v0, v10, v1, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v12

    .line 493
    iget v13, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->particleCount:I

    const/16 v14, 0x80

    if-ge v13, v14, :cond_d4

    .line 494
    iget v13, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->particleCount:I

    add-int/lit8 v14, v13, 0x1

    iput v14, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->particleCount:I

    .line 495
    iget-object v14, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->px:[F

    int-to-float v4, v4

    div-float/2addr v4, v5

    aput v4, v14, v13

    .line 496
    iget-object v4, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->py:[F

    int-to-float v6, v6

    div-float/2addr v6, v5

    aput v6, v4, v13

    .line 497
    iget-object v4, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->pr:[F

    int-to-float v6, v7

    div-float/2addr v6, v5

    aput v6, v4, v13

    .line 498
    iget-object v4, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->pl:[I

    aput v8, v4, v13

    .line 499
    iget-object v4, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->pc:[I

    aput v12, v4, v13

    .line 487
    :cond_d4
    add-int/lit8 v3, v3, 0x1

    goto :goto_93

    .line 503
    :cond_d7
    :goto_d7
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    .line 504
    add-int/lit8 v1, v1, 0x1

    aput v1, v10, v11

    .line 505
    invoke-static {v0, v10, v2, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v1

    .line 506
    const/4 v3, 0x0

    :goto_e4
    if-ge v3, v1, :cond_116

    aget v4, v10, v11

    if-lt v4, v2, :cond_eb

    goto :goto_116

    .line 507
    :cond_eb
    invoke-static {v0, v10, v2, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v4

    .line 508
    invoke-static {v0, v10, v2, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v6

    .line 509
    invoke-static {v0, v10, v2, v11}, Lwq/facemask/FruitNinjaOverlay;->readToken(Ljava/lang/String;[III)I

    move-result v7

    .line 510
    iget v8, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->trailCount:I

    const/16 v12, 0x10

    if-ge v8, v12, :cond_113

    .line 511
    iget v8, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->trailCount:I

    add-int/lit8 v12, v8, 0x1

    iput v12, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->trailCount:I

    .line 512
    iget-object v12, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->tx:[F

    int-to-float v4, v4

    div-float/2addr v4, v5

    aput v4, v12, v8

    .line 513
    iget-object v4, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->ty:[F

    int-to-float v6, v6

    div-float/2addr v6, v5

    aput v6, v4, v8

    .line 514
    iget-object v4, v9, Lwq/facemask/FruitNinjaOverlay$GameState;->ta:[I

    aput v7, v4, v8

    .line 506
    :cond_113
    add-int/lit8 v3, v3, 0x1

    goto :goto_e4

    .line 517
    :cond_116
    :goto_116
    return-object v9
.end method

.method private static readToken(Ljava/lang/String;[III)I
    .registers 11

    .line 522
    const/4 v0, 0x0

    aget v1, p1, v0

    .line 523
    nop

    :goto_4
    if-ge v1, p2, :cond_1a

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2c

    if-eq v2, v3, :cond_17

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x20

    if-eq v2, v3, :cond_17

    goto :goto_1a

    .line 524
    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 526
    :cond_1a
    :goto_1a
    nop

    .line 527
    if-ge v1, p2, :cond_2a

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2d

    if-ne v2, v3, :cond_2a

    .line 528
    nop

    .line 529
    add-int/lit8 v1, v1, 0x1

    const/4 v2, -0x1

    goto :goto_2b

    .line 531
    :cond_2a
    const/4 v2, 0x1

    :goto_2b
    nop

    .line 532
    nop

    .line 533
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2f
    if-lt v1, p2, :cond_32

    goto :goto_49

    .line 534
    :cond_32
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 535
    const/16 v6, 0x30

    if-lt v5, v6, :cond_49

    const/16 v6, 0x39

    if-le v5, v6, :cond_3f

    .line 536
    goto :goto_49

    .line 538
    :cond_3f
    mul-int/lit8 v3, v3, 0xa

    add-int/lit8 v5, v5, -0x30

    add-int/2addr v3, v5

    .line 539
    add-int/lit8 v4, v4, 0x1

    .line 540
    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    .line 542
    :cond_49
    :goto_49
    if-nez v4, :cond_4e

    .line 543
    aput v1, p1, v0

    .line 544
    return p3

    .line 546
    :cond_4e
    aput v1, p1, v0

    .line 547
    mul-int v3, v3, v2

    return v3
.end method

.method public static recordOff()V
    .registers 3

    .line 159
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->REC_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 160
    :try_start_3
    sget-boolean v1, Lwq/facemask/FruitNinjaOverlay;->recording:Z

    if-nez v1, :cond_9

    .line 161
    monitor-exit v0

    return-void

    .line 163
    :cond_9
    const-string v1, "-"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lwq/facemask/FruitNinjaOverlay;->appendState(Ljava/lang/String;Z)V

    .line 159
    monitor-exit v0

    .line 165
    return-void

    .line 159
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public static recordState(Ljava/lang/String;)V
    .registers 3

    .line 146
    if-eqz p0, :cond_20

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_20

    .line 149
    :cond_9
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->REC_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 150
    :try_start_c
    sget-boolean v1, Lwq/facemask/FruitNinjaOverlay;->recording:Z

    if-eqz v1, :cond_1b

    sget-boolean v1, Lwq/facemask/FruitNinjaOverlay;->paused:Z

    if-eqz v1, :cond_15

    goto :goto_1b

    .line 153
    :cond_15
    const/4 v1, 0x0

    invoke-static {p0, v1}, Lwq/facemask/FruitNinjaOverlay;->appendState(Ljava/lang/String;Z)V

    .line 149
    monitor-exit v0

    .line 155
    return-void

    .line 151
    :cond_1b
    :goto_1b
    monitor-exit v0

    return-void

    .line 149
    :catchall_1d
    move-exception p0

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_1d

    throw p0

    .line 147
    :cond_20
    :goto_20
    return-void
.end method

.method private static render([IIILwq/facemask/FruitNinjaOverlay$GameState;)V
    .registers 19

    .line 320
    move/from16 v3, p1

    move/from16 v7, p2

    move-object/from16 v8, p3

    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->scratch:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1a

    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->scratch:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-ne v0, v3, :cond_1a

    .line 321
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->scratch:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-eq v0, v7, :cond_2b

    .line 322
    :cond_1a
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v7, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lwq/facemask/FruitNinjaOverlay;->scratch:Landroid/graphics/Bitmap;

    .line 323
    new-instance v0, Landroid/graphics/Canvas;

    sget-object v1, Lwq/facemask/FruitNinjaOverlay;->scratch:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    sput-object v0, Lwq/facemask/FruitNinjaOverlay;->scratchCanvas:Landroid/graphics/Canvas;

    .line 325
    :cond_2b
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->scratch:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move/from16 v6, p1

    move-object v1, p0

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 326
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->scratchCanvas:Landroid/graphics/Canvas;

    .line 327
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v6, v1

    .line 328
    int-to-float v1, v3

    sub-float/2addr v1, v6

    const/high16 v2, 0x40000000    # 2.0f

    div-float v9, v1, v2

    .line 329
    int-to-float v1, v7

    sub-float/2addr v1, v6

    div-float v10, v1, v2

    .line 331
    sget-object v1, Lwq/facemask/FruitNinjaOverlay;->bladePaint:Landroid/graphics/Paint;

    const v2, 0x3c449ba6    # 0.012f

    mul-float v2, v2, v6

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 332
    iget v1, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->trailCount:I

    .line 333
    const/4 v11, 0x2

    sub-int/2addr v1, v11

    move v12, v1

    :goto_5c
    const v1, 0xffffff

    const/16 v2, 0x18

    if-gez v12, :cond_1dc

    .line 349
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_65
    iget v12, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->particleCount:I

    if-lt v5, v12, :cond_193

    .line 364
    nop

    :goto_6a
    iget v1, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->fruitCount:I

    if-lt v4, v1, :cond_12d

    .line 378
    const v1, 0x3d449ba6    # 0.048f

    mul-float v1, v1, v6

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 379
    sget-object v2, Lwq/facemask/FruitNinjaOverlay;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 380
    sget-object v2, Lwq/facemask/FruitNinjaOverlay;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 381
    sget-object v1, Lwq/facemask/FruitNinjaOverlay;->textPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 382
    sget-object v1, Lwq/facemask/FruitNinjaOverlay;->shadowPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 383
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0421\u0447\u0451\u0442: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->score:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 384
    const v2, 0x3f733333    # 0.95f

    mul-float v2, v2, v6

    add-float/2addr v2, v9

    .line 385
    const v4, 0x3db851ec    # 0.09f

    mul-float v4, v4, v6

    add-float/2addr v4, v10

    .line 386
    const v5, 0x3ba3d70a    # 0.005f

    mul-float v5, v5, v6

    .line 387
    add-float v12, v2, v5

    .line 388
    add-float v13, v4, v5

    sget-object v14, Lwq/facemask/FruitNinjaOverlay;->shadowPaint:Landroid/graphics/Paint;

    .line 387
    invoke-virtual {v0, v1, v12, v13, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 389
    sget-object v12, Lwq/facemask/FruitNinjaOverlay;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v4, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 391
    iget v1, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->hint:I

    if-eqz v1, :cond_121

    .line 392
    nop

    .line 393
    iget v1, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->hint:I

    if-ne v1, v11, :cond_e6

    .line 394
    invoke-static {}, Lwq/facemask/TrackSignals;->gestureError()Ljava/lang/String;

    move-result-object v1

    .line 395
    const-string v2, "\u0422\u0440\u0435\u043a\u0435\u0440 \u0440\u0443\u043a \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    if-eqz v1, :cond_e5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_e5

    .line 396
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v8, 0x22

    if-gt v4, v8, :cond_e1

    goto :goto_e2

    .line 397
    :cond_e1
    move-object v1, v2

    .line 396
    :goto_e2
    nop

    .line 398
    move-object v2, v1

    goto :goto_e8

    .line 399
    :cond_e5
    goto :goto_e8

    .line 393
    :cond_e6
    const-string v2, "\u0420\u0435\u0436\u044c\u0442\u0435 \u0444\u0440\u0443\u043a\u0442\u044b \u043f\u0430\u043b\u044c\u0446\u0430\u043c\u0438"

    .line 402
    :goto_e8
    const v1, 0x3d0b4396    # 0.034f

    mul-float v1, v1, v6

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 403
    sget-object v4, Lwq/facemask/FruitNinjaOverlay;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 404
    sget-object v4, Lwq/facemask/FruitNinjaOverlay;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 405
    sget-object v1, Lwq/facemask/FruitNinjaOverlay;->textPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 406
    sget-object v1, Lwq/facemask/FruitNinjaOverlay;->shadowPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 407
    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v1, v1, v6

    add-float/2addr v9, v1

    .line 408
    const v1, 0x3f70a3d7    # 0.94f

    mul-float v6, v6, v1

    add-float/2addr v10, v6

    .line 409
    add-float/2addr v5, v10

    sget-object v1, Lwq/facemask/FruitNinjaOverlay;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2, v9, v5, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 410
    sget-object v1, Lwq/facemask/FruitNinjaOverlay;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2, v9, v10, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 413
    :cond_121
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->scratch:Landroid/graphics/Bitmap;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move/from16 v6, p1

    move-object v1, p0

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 414
    return-void

    .line 365
    :cond_12d
    iget-object v1, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->fx:[F

    aget v1, v1, v4

    mul-float v1, v1, v6

    add-float/2addr v1, v9

    .line 366
    iget-object v2, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->fy:[F

    aget v2, v2, v4

    mul-float v2, v2, v6

    add-float/2addr v2, v10

    .line 367
    iget-object v3, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->fr:[F

    aget v3, v3, v4

    mul-float v3, v3, v6

    .line 368
    sget-object v5, Lwq/facemask/FruitNinjaOverlay;->fillPaint:Landroid/graphics/Paint;

    iget-object v7, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->fc:[I

    aget v7, v7, v4

    invoke-static {v7}, Lwq/facemask/FruitNinjaOverlay;->color(I)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 369
    sget-object v5, Lwq/facemask/FruitNinjaOverlay;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 370
    sget-object v5, Lwq/facemask/FruitNinjaOverlay;->fillPaint:Landroid/graphics/Paint;

    const v7, 0x55555555

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 371
    const v5, 0x3eb33333    # 0.35f

    mul-float v5, v5, v3

    add-float v7, v1, v5

    add-float/2addr v5, v2

    .line 372
    const v12, 0x3ee66666    # 0.45f

    mul-float v12, v12, v3

    sget-object v13, Lwq/facemask/FruitNinjaOverlay;->fillPaint:Landroid/graphics/Paint;

    .line 371
    invoke-virtual {v0, v7, v5, v12, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 373
    sget-object v5, Lwq/facemask/FruitNinjaOverlay;->fillPaint:Landroid/graphics/Paint;

    const v7, 0x66ffffff

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 374
    const v5, 0x3ea3d70a    # 0.32f

    mul-float v5, v5, v3

    sub-float/2addr v1, v5

    const v5, 0x3eae147b    # 0.34f

    mul-float v5, v5, v3

    sub-float/2addr v2, v5

    .line 375
    const v5, 0x3e851eb8    # 0.26f

    mul-float v3, v3, v5

    sget-object v5, Lwq/facemask/FruitNinjaOverlay;->fillPaint:Landroid/graphics/Paint;

    .line 374
    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 364
    add-int/lit8 v4, v4, 0x1

    move/from16 v3, p1

    move/from16 v7, p2

    goto/16 :goto_6a

    .line 350
    :cond_193
    iget-object v3, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->pl:[I

    aget v3, v3, v5

    .line 351
    if-gez v3, :cond_19c

    .line 352
    nop

    .line 353
    const/4 v3, 0x0

    goto :goto_1a2

    :cond_19c
    const/16 v7, 0x3e8

    if-le v3, v7, :cond_1a2

    .line 354
    const/16 v3, 0x3e8

    .line 356
    :cond_1a2
    :goto_1a2
    int-to-float v3, v3

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v3, v7

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float v3, v3, v7

    float-to-int v3, v3

    .line 357
    sget-object v7, Lwq/facemask/FruitNinjaOverlay;->fillPaint:Landroid/graphics/Paint;

    shl-int/2addr v3, v2

    .line 358
    iget-object v12, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->pc:[I

    aget v12, v12, v5

    invoke-static {v12}, Lwq/facemask/FruitNinjaOverlay;->color(I)I

    move-result v12

    and-int/2addr v12, v1

    or-int/2addr v3, v12

    .line 357
    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 359
    iget-object v3, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->px:[F

    aget v3, v3, v5

    mul-float v3, v3, v6

    add-float/2addr v3, v9

    .line 360
    iget-object v7, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->py:[F

    aget v7, v7, v5

    mul-float v7, v7, v6

    add-float/2addr v7, v10

    .line 361
    iget-object v12, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->pr:[F

    aget v12, v12, v5

    mul-float v12, v12, v6

    sget-object v13, Lwq/facemask/FruitNinjaOverlay;->fillPaint:Landroid/graphics/Paint;

    .line 359
    invoke-virtual {v0, v3, v7, v12, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 349
    add-int/lit8 v5, v5, 0x1

    move/from16 v3, p1

    move/from16 v7, p2

    goto/16 :goto_65

    .line 334
    :cond_1dc
    iget-object v3, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->ta:[I

    add-int/lit8 v4, v12, 0x1

    aget v3, v3, v4

    .line 335
    int-to-float v3, v3

    const/high16 v5, 0x43a00000    # 320.0f

    cmpl-float v7, v3, v5

    if-lez v7, :cond_1ea

    .line 336
    goto :goto_220

    .line 338
    :cond_1ea
    const/high16 v7, 0x3f800000    # 1.0f

    div-float/2addr v3, v5

    sub-float/2addr v7, v3

    const/high16 v3, 0x43610000    # 225.0f

    mul-float v7, v7, v3

    float-to-int v3, v7

    .line 339
    if-ge v3, v2, :cond_1f7

    .line 340
    const/16 v3, 0x18

    .line 342
    :cond_1f7
    sget-object v5, Lwq/facemask/FruitNinjaOverlay;->bladePaint:Landroid/graphics/Paint;

    shl-int/lit8 v2, v3, 0x18

    or-int/2addr v1, v2

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 343
    iget-object v1, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->tx:[F

    aget v1, v1, v4

    mul-float v1, v1, v6

    add-float/2addr v1, v9

    .line 344
    iget-object v2, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->ty:[F

    aget v2, v2, v4

    mul-float v2, v2, v6

    add-float/2addr v2, v10

    .line 345
    iget-object v3, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->tx:[F

    aget v3, v3, v12

    mul-float v3, v3, v6

    add-float/2addr v3, v9

    .line 346
    iget-object v4, v8, Lwq/facemask/FruitNinjaOverlay$GameState;->ty:[F

    aget v4, v4, v12

    mul-float v4, v4, v6

    add-float/2addr v4, v10

    sget-object v5, Lwq/facemask/FruitNinjaOverlay;->bladePaint:Landroid/graphics/Paint;

    .line 343
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 333
    :goto_220
    add-int/lit8 v12, v12, -0x1

    move/from16 v3, p1

    move/from16 v7, p2

    goto/16 :goto_5c
.end method

.method public static setPaused(Z)V
    .registers 8

    .line 92
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->REC_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 93
    :try_start_3
    sget-boolean v1, Lwq/facemask/FruitNinjaOverlay;->recording:Z

    if-eqz v1, :cond_2f

    sget-boolean v1, Lwq/facemask/FruitNinjaOverlay;->paused:Z

    if-ne v1, p0, :cond_c

    goto :goto_2f

    .line 96
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 97
    if-eqz p0, :cond_18

    .line 98
    const/4 p0, 0x1

    sput-boolean p0, Lwq/facemask/FruitNinjaOverlay;->paused:Z

    .line 99
    sput-wide v1, Lwq/facemask/FruitNinjaOverlay;->pauseStartMs:J

    .line 100
    goto :goto_2d

    .line 101
    :cond_18
    sget-wide v3, Lwq/facemask/FruitNinjaOverlay;->pauseStartMs:J

    cmp-long p0, v1, v3

    if-lez p0, :cond_26

    .line 102
    sget-wide v3, Lwq/facemask/FruitNinjaOverlay;->pausedTotalMs:J

    sget-wide v5, Lwq/facemask/FruitNinjaOverlay;->pauseStartMs:J

    sub-long/2addr v1, v5

    add-long/2addr v3, v1

    sput-wide v3, Lwq/facemask/FruitNinjaOverlay;->pausedTotalMs:J

    .line 104
    :cond_26
    const/4 p0, 0x0

    sput-boolean p0, Lwq/facemask/FruitNinjaOverlay;->paused:Z

    .line 105
    const-wide/16 v1, 0x0

    sput-wide v1, Lwq/facemask/FruitNinjaOverlay;->pauseStartMs:J

    .line 92
    :goto_2d
    monitor-exit v0

    .line 108
    return-void

    .line 94
    :cond_2f
    :goto_2f
    monitor-exit v0

    return-void

    .line 92
    :catchall_31
    move-exception p0

    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_31

    throw p0
.end method

.method public static startRecording()V
    .registers 4

    .line 79
    sget-object v0, Lwq/facemask/FruitNinjaOverlay;->REC_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 80
    :try_start_3
    sget-object v1, Lwq/facemask/FruitNinjaOverlay;->events:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 81
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/FruitNinjaOverlay;->recording:Z

    .line 82
    const/4 v1, 0x0

    sput-boolean v1, Lwq/facemask/FruitNinjaOverlay;->paused:Z

    .line 83
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lwq/facemask/FruitNinjaOverlay;->recordingStartMs:J

    .line 84
    const-wide/16 v2, 0x0

    sput-wide v2, Lwq/facemask/FruitNinjaOverlay;->pausedTotalMs:J

    .line 85
    sput-wide v2, Lwq/facemask/FruitNinjaOverlay;->pauseStartMs:J

    .line 86
    sput-boolean v1, Lwq/facemask/FruitNinjaOverlay;->lastWasOff:Z

    .line 79
    monitor-exit v0

    .line 88
    return-void

    .line 79
    :catchall_1e
    move-exception v1

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_1e

    throw v1
.end method
