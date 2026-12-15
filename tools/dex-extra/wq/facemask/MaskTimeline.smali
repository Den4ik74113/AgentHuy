.class public final Lwq/facemask/MaskTimeline;
.super Ljava/lang/Object;
.source "MaskTimeline.java"


# static fields
.field private static volatile configs:[Ljava/lang/String;

.field private static volatile count:I

.field private static index:I

.field private static volatile starts:[F


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 19
    const/4 v0, 0x0

    new-array v1, v0, [F

    sput-object v1, Lwq/facemask/MaskTimeline;->starts:[F

    .line 20
    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lwq/facemask/MaskTimeline;->configs:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    return-void
.end method

.method public static apply(Lwq/facemask/MaskEngine;F)V
    .registers 8

    .line 87
    sget v0, Lwq/facemask/MaskTimeline;->count:I

    .line 88
    if-eqz p0, :cond_5e

    const/4 v1, 0x1

    if-le v0, v1, :cond_5e

    .line 91
    sget-object v1, Lwq/facemask/MaskTimeline;->starts:[F

    .line 92
    sget v2, Lwq/facemask/MaskTimeline;->index:I

    .line 93
    move v3, v2

    .line 94
    :goto_c
    add-int/lit8 v4, v3, 0x1

    if-ge v4, v0, :cond_18

    aget v5, v1, v4

    cmpl-float v5, p1, v5

    if-ltz v5, :cond_18

    .line 95
    move v3, v4

    goto :goto_c

    .line 97
    :cond_18
    if-ne v3, v2, :cond_1b

    .line 98
    return-void

    .line 100
    :cond_1b
    sput v3, Lwq/facemask/MaskTimeline;->index:I

    .line 102
    :try_start_1d
    sget-object p1, Lwq/facemask/MaskTimeline;->configs:[Ljava/lang/String;

    aget-object p1, p1, v3

    invoke-static {p1}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object p1

    .line 103
    if-eqz p1, :cond_2d

    invoke-virtual {p0, p1}, Lwq/facemask/MaskEngine;->applyConfig(Lwq/facemask/Config;)Z

    move-result p0

    if-nez p0, :cond_45

    .line 104
    :cond_2d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "mask timeline: apply failed at "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    aget p1, v1, v3

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_45
    .catchall {:try_start_1d .. :try_end_45} :catchall_46

    .line 108
    :cond_45
    goto :goto_5d

    .line 106
    :catchall_46
    move-exception p0

    .line 107
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mask timeline: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 109
    :goto_5d
    return-void

    .line 89
    :cond_5e
    return-void
.end method

.method public static declared-synchronized clear()V
    .registers 3

    const-class v0, Lwq/facemask/MaskTimeline;

    monitor-enter v0

    .line 113
    const/4 v1, 0x0

    :try_start_4
    new-array v2, v1, [F

    sput-object v2, Lwq/facemask/MaskTimeline;->starts:[F

    .line 114
    new-array v2, v1, [Ljava/lang/String;

    sput-object v2, Lwq/facemask/MaskTimeline;->configs:[Ljava/lang/String;

    .line 115
    sput v1, Lwq/facemask/MaskTimeline;->count:I

    .line 116
    sput v1, Lwq/facemask/MaskTimeline;->index:I
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_14

    .line 117
    monitor-exit v0

    return-void

    .line 112
    :goto_12
    :try_start_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_14

    throw v1

    :catchall_14
    move-exception v1

    goto :goto_12
.end method

.method public static declared-synchronized configure(Ljava/lang/String;)V
    .registers 12

    const-class v0, Lwq/facemask/MaskTimeline;

    monitor-enter v0

    .line 31
    const/4 v1, 0x0

    :try_start_4
    new-array v2, v1, [F

    sput-object v2, Lwq/facemask/MaskTimeline;->starts:[F

    .line 32
    new-array v2, v1, [Ljava/lang/String;

    sput-object v2, Lwq/facemask/MaskTimeline;->configs:[Ljava/lang/String;

    .line 33
    sput v1, Lwq/facemask/MaskTimeline;->count:I

    .line 34
    sput v1, Lwq/facemask/MaskTimeline;->index:I

    .line 35
    if-eqz p0, :cond_a4

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_a4

    .line 38
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 39
    array-length v2, p0

    new-array v2, v2, [F

    .line 40
    array-length v3, p0

    new-array v3, v3, [Ljava/lang/String;

    .line 41
    nop

    .line 42
    array-length v4, p0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_2c
    const/4 v7, 0x1

    if-ge v5, v4, :cond_71

    aget-object v8, p0, v5

    .line 43
    if-nez v8, :cond_34

    .line 44
    goto :goto_6e

    .line 46
    :cond_34
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 47
    const/16 v9, 0x3d

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 48
    if-lez v9, :cond_6e

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10
    :try_end_44
    .catchall {:try_start_4 .. :try_end_44} :catchall_a8

    sub-int/2addr v10, v7

    if-lt v9, v10, :cond_48

    .line 49
    goto :goto_6e

    .line 52
    :cond_48
    :try_start_48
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

    .line 54
    const/4 v9, 0x0

    cmpg-float v9, v7, v9

    if-ltz v9, :cond_6c

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-eqz v9, :cond_6c

    .line 57
    aput v7, v2, v6

    .line 58
    aput-object v8, v3, v6
    :try_end_69
    .catchall {:try_start_48 .. :try_end_69} :catchall_6d

    .line 59
    add-int/lit8 v6, v6, 0x1

    .line 61
    goto :goto_6e

    .line 55
    :cond_6c
    goto :goto_6e

    .line 60
    :catchall_6d
    move-exception v7

    .line 42
    :cond_6e
    :goto_6e
    add-int/lit8 v5, v5, 0x1

    goto :goto_2c

    .line 63
    :cond_71
    if-nez v6, :cond_75

    .line 64
    monitor-exit v0

    return-void

    .line 68
    :cond_75
    nop

    :goto_76
    if-ge v7, v6, :cond_9c

    .line 69
    :try_start_78
    aget p0, v2, v7

    .line 70
    aget-object v1, v3, v7

    .line 71
    add-int/lit8 v4, v7, -0x1

    .line 72
    :goto_7e
    if-ltz v4, :cond_93

    aget v5, v2, v4

    cmpl-float v5, v5, p0

    if-lez v5, :cond_93

    .line 73
    add-int/lit8 v5, v4, 0x1

    aget v8, v2, v4

    aput v8, v2, v5

    .line 74
    aget-object v8, v3, v4

    aput-object v8, v3, v5

    .line 75
    add-int/lit8 v4, v4, -0x1

    goto :goto_7e

    .line 77
    :cond_93
    add-int/lit8 v4, v4, 0x1

    aput p0, v2, v4

    .line 78
    aput-object v1, v3, v4

    .line 68
    add-int/lit8 v7, v7, 0x1

    goto :goto_76

    .line 80
    :cond_9c
    sput-object v2, Lwq/facemask/MaskTimeline;->starts:[F

    .line 81
    sput-object v3, Lwq/facemask/MaskTimeline;->configs:[Ljava/lang/String;

    .line 82
    sput v6, Lwq/facemask/MaskTimeline;->count:I
    :try_end_a2
    .catchall {:try_start_78 .. :try_end_a2} :catchall_a8

    .line 83
    monitor-exit v0

    return-void

    .line 36
    :cond_a4
    monitor-exit v0

    return-void

    .line 30
    :goto_a6
    :try_start_a6
    monitor-exit v0
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_a8

    throw p0

    :catchall_a8
    move-exception p0

    goto :goto_a6
.end method
