.class public final Lwq/facemask/MaskGate;
.super Ljava/lang/Object;
.source "MaskGate.java"


# static fields
.field private static final EMPTY:[F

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
    sget-object v0, Lwq/facemask/MaskGate;->EMPTY:[F

    sput-object v0, Lwq/facemask/MaskGate;->starts:[F

    .line 25
    sget-object v0, Lwq/facemask/MaskGate;->EMPTY:[F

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
    if-eqz p0, :cond_36

    if-eqz v0, :cond_36

    .line 102
    sget v1, Lwq/facemask/MaskGate;->baseOpacity:F

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 103
    iget v1, p0, Lwq/facemask/Config;->opacity:F

    sput v1, Lwq/facemask/MaskGate;->baseOpacity:F

    .line 105
    :cond_12
    sget-object v1, Lwq/facemask/MaskGate;->starts:[F

    .line 106
    sget-object v2, Lwq/facemask/MaskGate;->ends:[F

    .line 107
    nop

    .line 108
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_19
    if-ge v4, v0, :cond_2d

    .line 109
    aget v5, v1, v4

    cmpl-float v5, p1, v5

    if-ltz v5, :cond_2a

    aget v5, v2, v4

    cmpg-float v5, p1, v5

    if-gez v5, :cond_2a

    .line 110
    nop

    .line 111
    const/4 v3, 0x1

    goto :goto_2d

    .line 108
    :cond_2a
    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    .line 114
    :cond_2d
    :goto_2d
    if-eqz v3, :cond_31

    const/4 p1, 0x0

    goto :goto_33

    :cond_31
    sget p1, Lwq/facemask/MaskGate;->baseOpacity:F

    :goto_33
    iput p1, p0, Lwq/facemask/Config;->opacity:F

    .line 115
    return-void

    .line 100
    :cond_36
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

    .line 121
    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_b
    if-ge v5, v1, :cond_1f

    .line 122
    aget v6, v2, v5

    cmpl-float v6, p0, v6

    if-ltz v6, :cond_1c

    aget v6, v3, v5
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_23

    cmpg-float v6, p0, v6

    if-gez v6, :cond_1c

    .line 123
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 121
    :cond_1c
    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    .line 126
    :cond_1f
    monitor-exit v0

    return v4

    .line 117
    :goto_21
    :try_start_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_23

    throw p0

    :catchall_23
    move-exception p0

    goto :goto_21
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
    sget-object v1, Lwq/facemask/MaskGate;->EMPTY:[F

    sput-object v1, Lwq/facemask/MaskGate;->starts:[F

    .line 89
    sget-object v1, Lwq/facemask/MaskGate;->EMPTY:[F

    sput-object v1, Lwq/facemask/MaskGate;->ends:[F

    .line 90
    const/4 v1, 0x0

    sput v1, Lwq/facemask/MaskGate;->count:I
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_16

    .line 91
    monitor-exit v0

    return-void

    .line 86
    :goto_14
    :try_start_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_16

    throw v1

    :catchall_16
    move-exception v1

    goto :goto_14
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
    sget-object v1, Lwq/facemask/MaskGate;->EMPTY:[F

    sput-object v1, Lwq/facemask/MaskGate;->starts:[F

    .line 37
    sget-object v1, Lwq/facemask/MaskGate;->EMPTY:[F

    sput-object v1, Lwq/facemask/MaskGate;->ends:[F

    .line 38
    const/4 v1, 0x0

    sput v1, Lwq/facemask/MaskGate;->count:I

    .line 39
    if-eqz p0, :cond_a3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_a3

    .line 42
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v2, ";"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 43
    move-result-object p0

    .line 44
    array-length v2, p0

    new-array v2, v2, [F

    .line 45
    array-length v3, p0

    new-array v3, v3, [F

    .line 46
    array-length v4, p0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_31
    const/4 v7, 0x1

    if-ge v5, v4, :cond_70

    aget-object v8, p0, v5

    .line 47
    const/16 v9, 0x2d

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 48
    if-lez v9, :cond_6d

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10
    :try_end_42
    .catchall {:try_start_5 .. :try_end_42} :catchall_a7

    sub-int/2addr v10, v7

    if-lt v9, v10, :cond_46

    .line 49
    goto :goto_6d

    .line 52
    :cond_46
    :try_start_46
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

    if-gtz v9, :cond_65

    .line 55
    goto :goto_6d

    .line 57
    :cond_65
    aput v7, v2, v6

    .line 58
    aput v8, v3, v6
    :try_end_69
    .catchall {:try_start_46 .. :try_end_69} :catchall_6c

    .line 59
    add-int/lit8 v6, v6, 0x1

    .line 61
    goto :goto_6d

    .line 60
    :catchall_6c
    move-exception v7

    .line 46
    :cond_6d
    :goto_6d
    add-int/lit8 v5, v5, 0x1

    goto :goto_31

    .line 63
    :cond_70
    if-nez v6, :cond_74

    .line 64
    monitor-exit v0

    return-void

    .line 68
    :cond_74
    nop

    :goto_75
    if-ge v7, v6, :cond_9b

    .line 69
    :try_start_77
    aget p0, v2, v7

    .line 70
    aget v1, v3, v7

    .line 71
    add-int/lit8 v4, v7, -0x1

    .line 72
    :goto_7d
    if-ltz v4, :cond_92

    aget v5, v2, v4

    cmpl-float v5, v5, p0

    if-lez v5, :cond_92

    .line 73
    add-int/lit8 v5, v4, 0x1

    aget v8, v2, v4

    aput v8, v2, v5

    .line 74
    aget v8, v3, v4

    aput v8, v3, v5

    .line 75
    add-int/lit8 v4, v4, -0x1

    goto :goto_7d

    .line 77
    :cond_92
    add-int/lit8 v4, v4, 0x1

    aput p0, v2, v4

    .line 78
    aput v1, v3, v4

    .line 68
    add-int/lit8 v7, v7, 0x1

    goto :goto_75

    .line 80
    :cond_9b
    sput-object v2, Lwq/facemask/MaskGate;->starts:[F

    .line 81
    sput-object v3, Lwq/facemask/MaskGate;->ends:[F

    .line 83
    sput v6, Lwq/facemask/MaskGate;->count:I
    :try_end_a1
    .catchall {:try_start_77 .. :try_end_a1} :catchall_a7

    .line 84
    monitor-exit v0

    return-void

    .line 40
    :cond_a3
    monitor-exit v0

    return-void

    .line 34
    :goto_a5
    :try_start_a5
    monitor-exit v0
    :try_end_a6
    .catchall {:try_start_a5 .. :try_end_a6} :catchall_a7

    throw p0

    :catchall_a7
    move-exception p0

    goto :goto_a5
.end method

.method public static windows()I
    .registers 1

    .line 130
    sget v0, Lwq/facemask/MaskGate;->count:I

    return v0
.end method
