.class public final Lwq/facemask/MaskGate;
.super Ljava/lang/Object;
.source "MaskGate.java"


# static fields
.field private static final EMPTY:[F

.field private static volatile baseCfg:Lwq/facemask/Config;

.field private static volatile baseOpacity:F

.field private static volatile count:I

.field private static volatile ends:[F

.field private static volatile starts:[F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 22
    const/4 v0, 0x0

    new-array v0, v0, [F

    sput-object v0, Lwq/facemask/MaskGate;->EMPTY:[F

    .line 24
    sput-object v0, Lwq/facemask/MaskGate;->starts:[F

    .line 25
    sput-object v0, Lwq/facemask/MaskGate;->ends:[F

    .line 28
    const/high16 v0, 0x7fc00000    # Float.NaN

    sput v0, Lwq/facemask/MaskGate;->baseOpacity:F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    return-void
.end method

.method public static apply(Lwq/facemask/Config;F)V
    .registers 8

    .line 98
    sget v0, Lwq/facemask/MaskGate;->count:I

    .line 99
    if-eqz p0, :cond_37

    if-nez v0, :cond_7

    goto :goto_37

    .line 102
    :cond_7
    sget-object v1, Lwq/facemask/MaskGate;->baseCfg:Lwq/facemask/Config;

    if-eq v1, p0, :cond_13

    sput-object p0, Lwq/facemask/MaskGate;->baseCfg:Lwq/facemask/Config;

    iget v1, p0, Lwq/facemask/Config;->opacity:F

    sput v1, Lwq/facemask/MaskGate;->baseOpacity:F

    .line 105
    :cond_13
    sget-object v1, Lwq/facemask/MaskGate;->starts:[F

    .line 106
    sget-object v2, Lwq/facemask/MaskGate;->ends:[F

    .line 107
    nop

    .line 108
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1a
    if-lt v4, v0, :cond_1d

    goto :goto_2b

    .line 109
    :cond_1d
    aget v5, v1, v4

    cmpl-float v5, p1, v5

    if-ltz v5, :cond_34

    aget v5, v2, v4

    cmpg-float v5, p1, v5

    if-gez v5, :cond_34

    .line 110
    nop

    .line 111
    const/4 v3, 0x1

    .line 114
    :goto_2b
    if-eqz v3, :cond_2f

    const/4 p1, 0x0

    goto :goto_31

    :cond_2f
    sget p1, Lwq/facemask/MaskGate;->baseOpacity:F

    :goto_31
    iput p1, p0, Lwq/facemask/Config;->opacity:F

    .line 115
    return-void

    .line 108
    :cond_34
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    .line 100
    :cond_37
    :goto_37
    return-void
.end method

.method public static declared-synchronized blocked(F)Z
    .registers 8

    const-class v0, Lwq/facemask/MaskGate;

    monitor-enter v0

    .line 118
    :try_start_3
    sget v1, Lwq/facemask/MaskGate;->count:I

    .line 119
    sget-object v2, Lwq/facemask/MaskGate;->starts:[F

    .line 120
    sget-object v3, Lwq/facemask/MaskGate;->ends:[F
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_21

    .line 121
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_b
    if-lt v5, v1, :cond_f

    .line 126
    monitor-exit v0

    return v4

    .line 122
    :cond_f
    :try_start_f
    aget v6, v2, v5

    cmpl-float v6, p0, v6

    if-ltz v6, :cond_1e

    aget v6, v3, v5
    :try_end_17
    .catchall {:try_start_f .. :try_end_17} :catchall_21

    cmpg-float v6, p0, v6

    if-gez v6, :cond_1e

    .line 123
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 121
    :cond_1e
    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    .line 117
    :catchall_21
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized clear()V
    .registers 2

    const-class v0, Lwq/facemask/MaskGate;

    monitor-enter v0

    .line 87
    const/high16 v1, 0x7fc00000    # Float.NaN

    :try_start_5
    sput v1, Lwq/facemask/MaskGate;->baseOpacity:F

    .line 88
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/MaskGate;->baseCfg:Lwq/facemask/Config;

    sget-object v1, Lwq/facemask/MaskGate;->EMPTY:[F

    sput-object v1, Lwq/facemask/MaskGate;->starts:[F

    .line 89
    sput-object v1, Lwq/facemask/MaskGate;->ends:[F

    .line 90
    const/4 v1, 0x0

    sput v1, Lwq/facemask/MaskGate;->count:I
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_12

    .line 91
    monitor-exit v0

    return-void

    .line 86
    :catchall_12
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized configure(Ljava/lang/String;)V
    .registers 12

    const-class v0, Lwq/facemask/MaskGate;

    monitor-enter v0

    .line 35
    const/high16 v1, 0x7fc00000    # Float.NaN

    :try_start_5
    sput v1, Lwq/facemask/MaskGate;->baseOpacity:F

    .line 36
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/MaskGate;->baseCfg:Lwq/facemask/Config;

    sget-object v1, Lwq/facemask/MaskGate;->EMPTY:[F

    sput-object v1, Lwq/facemask/MaskGate;->starts:[F

    .line 37
    sput-object v1, Lwq/facemask/MaskGate;->ends:[F

    .line 38
    const/4 v1, 0x0

    sput v1, Lwq/facemask/MaskGate;->count:I

    .line 39
    if-eqz p0, :cond_a5

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1e

    goto/16 :goto_a5

    .line 42
    :cond_1e
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v2, ";"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 43
    nop

    .line 44
    array-length v2, p0

    new-array v2, v2, [F

    .line 45
    array-length v3, p0

    new-array v3, v3, [F

    .line 46
    array-length v4, p0
    :try_end_30
    .catchall {:try_start_5 .. :try_end_30} :catchall_a7

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_32
    const/4 v7, 0x1

    if-lt v5, v4, :cond_68

    .line 63
    if-nez v6, :cond_39

    .line 64
    monitor-exit v0

    return-void

    .line 68
    :cond_39
    nop

    :goto_3a
    if-lt v7, v6, :cond_44

    .line 80
    :try_start_3c
    sput-object v2, Lwq/facemask/MaskGate;->starts:[F

    .line 81
    sput-object v3, Lwq/facemask/MaskGate;->ends:[F

    .line 83
    sput v6, Lwq/facemask/MaskGate;->count:I
    :try_end_42
    .catchall {:try_start_3c .. :try_end_42} :catchall_a7

    .line 84
    monitor-exit v0

    return-void

    .line 69
    :cond_44
    :try_start_44
    aget p0, v2, v7

    .line 70
    aget v1, v3, v7

    .line 71
    add-int/lit8 v4, v7, -0x1

    .line 72
    nop

    :goto_4b
    if-ltz v4, :cond_5f

    aget v5, v2, v4

    cmpl-float v8, v5, p0

    if-gtz v8, :cond_54

    goto :goto_5f

    .line 73
    :cond_54
    add-int/lit8 v8, v4, 0x1

    aput v5, v2, v8

    .line 74
    aget v5, v3, v4

    aput v5, v3, v8

    .line 75
    add-int/lit8 v4, v4, -0x1

    goto :goto_4b

    .line 77
    :cond_5f
    :goto_5f
    add-int/lit8 v4, v4, 0x1

    aput p0, v2, v4

    .line 78
    aput v1, v3, v4

    .line 68
    add-int/lit8 v7, v7, 0x1

    goto :goto_3a

    .line 46
    :cond_68
    aget-object v8, p0, v5

    .line 47
    const/16 v9, 0x2d

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 48
    if-lez v9, :cond_a2

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10
    :try_end_76
    .catchall {:try_start_44 .. :try_end_76} :catchall_a7

    sub-int/2addr v10, v7

    if-lt v9, v10, :cond_7a

    .line 49
    goto :goto_a2

    .line 52
    :cond_7a
    :try_start_7a
    invoke-virtual {v8, v1, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v7

    .line 53
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    .line 54
    cmpg-float v9, v8, v7

    if-gtz v9, :cond_99

    .line 55
    goto :goto_a2

    .line 57
    :cond_99
    aput v7, v2, v6

    .line 58
    aput v8, v3, v6
    :try_end_9d
    .catchall {:try_start_7a .. :try_end_9d} :catchall_a0

    .line 59
    add-int/lit8 v6, v6, 0x1

    .line 60
    :goto_9f
    goto :goto_a2

    :catchall_a0
    move-exception v7

    goto :goto_9f

    .line 46
    :cond_a2
    :goto_a2
    add-int/lit8 v5, v5, 0x1

    goto :goto_32

    .line 40
    :cond_a5
    :goto_a5
    monitor-exit v0

    return-void

    .line 34
    :catchall_a7
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static windows()I
    .registers 1

    .line 130
    sget v0, Lwq/facemask/MaskGate;->count:I

    return v0
.end method
