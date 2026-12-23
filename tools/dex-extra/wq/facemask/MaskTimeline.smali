.class public final Lwq/facemask/MaskTimeline;
.super Ljava/lang/Object;
.source "MaskTimeline.java"


# static fields
.field private static volatile configs:[Ljava/lang/String;

.field private static volatile count:I

.field private static index:I

.field private static lastFailAt:J

.field private static retryPending:Z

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

    .line 27
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method public static apply(Lwq/facemask/MaskEngine;F)V
    .registers 13

    .line 92
    sget v0, Lwq/facemask/MaskTimeline;->count:I

    .line 93
    if-eqz p0, :cond_80

    const/4 v1, 0x1

    if-gt v0, v1, :cond_9

    goto/16 :goto_80

    .line 96
    :cond_9
    sget-object v2, Lwq/facemask/MaskTimeline;->starts:[F

    .line 97
    sget v3, Lwq/facemask/MaskTimeline;->index:I

    .line 98
    nop

    .line 99
    move v4, v3

    :goto_f
    add-int/lit8 v5, v4, 0x1

    if-ge v5, v0, :cond_1c

    aget v6, v2, v5

    cmpl-float v6, p1, v6

    if-gez v6, :cond_1a

    goto :goto_1c

    .line 100
    :cond_1a
    move v4, v5

    goto :goto_f

    .line 102
    :cond_1c
    :goto_1c
    if-ne v4, v3, :cond_1f

    .line 103
    return-void

    .line 105
    :cond_1f
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    .line 106
    sget-boolean p1, Lwq/facemask/MaskTimeline;->retryPending:Z

    if-eqz p1, :cond_33

    sget-wide v7, Lwq/facemask/MaskTimeline;->lastFailAt:J

    sub-long v7, v5, v7

    const-wide/32 v9, 0x3b9aca00

    cmp-long p1, v7, v9

    if-gez p1, :cond_33

    .line 107
    return-void

    .line 109
    :cond_33
    nop

    .line 110
    nop

    .line 112
    const/4 p1, 0x0

    :try_start_36
    sget-object v0, Lwq/facemask/MaskTimeline;->configs:[Ljava/lang/String;

    aget-object v0, v0, v4

    invoke-static {v0}, Lwq/facemask/Config;->parse(Ljava/lang/String;)Lwq/facemask/Config;

    move-result-object v0

    .line 113
    if-eqz v0, :cond_48

    invoke-virtual {p0, v0}, Lwq/facemask/MaskEngine;->applyConfig(Lwq/facemask/Config;)Z

    move-result p0
    :try_end_44
    .catchall {:try_start_36 .. :try_end_44} :catchall_4b

    if-eqz p0, :cond_48

    const/4 p0, 0x1

    goto :goto_49

    :cond_48
    const/4 p0, 0x0

    .line 114
    :goto_49
    const/4 v0, 0x0

    goto :goto_4e

    :catchall_4b
    move-exception p0

    .line 115
    move-object v0, p0

    const/4 p0, 0x0

    .line 117
    :goto_4e
    if-eqz p0, :cond_55

    .line 118
    sput v4, Lwq/facemask/MaskTimeline;->index:I

    .line 119
    sput-boolean p1, Lwq/facemask/MaskTimeline;->retryPending:Z

    .line 120
    return-void

    .line 124
    :cond_55
    sput-boolean v1, Lwq/facemask/MaskTimeline;->retryPending:Z

    .line 125
    sput-wide v5, Lwq/facemask/MaskTimeline;->lastFailAt:J

    .line 126
    if-eqz v0, :cond_6b

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "mask timeline: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_7c

    .line 127
    :cond_6b
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "mask timeline: apply failed at "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget p1, v2, v4

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 126
    :goto_7c
    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 128
    return-void

    .line 94
    :cond_80
    :goto_80
    return-void
.end method

.method public static declared-synchronized clear()V
    .registers 3

    const-class v0, Lwq/facemask/MaskTimeline;

    monitor-enter v0

    .line 132
    const/4 v1, 0x0

    :try_start_4
    new-array v2, v1, [F

    sput-object v2, Lwq/facemask/MaskTimeline;->starts:[F

    .line 133
    new-array v2, v1, [Ljava/lang/String;

    sput-object v2, Lwq/facemask/MaskTimeline;->configs:[Ljava/lang/String;

    .line 134
    sput v1, Lwq/facemask/MaskTimeline;->count:I

    .line 135
    sput v1, Lwq/facemask/MaskTimeline;->index:I

    .line 136
    sput-boolean v1, Lwq/facemask/MaskTimeline;->retryPending:Z

    .line 137
    const-wide/16 v1, 0x0

    sput-wide v1, Lwq/facemask/MaskTimeline;->lastFailAt:J
    :try_end_16
    .catchall {:try_start_4 .. :try_end_16} :catchall_18

    .line 138
    monitor-exit v0

    return-void

    .line 131
    :catchall_18
    move-exception v1

    :try_start_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    throw v1
.end method

.method public static declared-synchronized configure(Ljava/lang/String;)V
    .registers 12

    const-class v0, Lwq/facemask/MaskTimeline;

    monitor-enter v0

    .line 34
    const/4 v1, 0x0

    :try_start_4
    new-array v2, v1, [F

    sput-object v2, Lwq/facemask/MaskTimeline;->starts:[F

    .line 35
    new-array v2, v1, [Ljava/lang/String;

    sput-object v2, Lwq/facemask/MaskTimeline;->configs:[Ljava/lang/String;

    .line 36
    sput v1, Lwq/facemask/MaskTimeline;->count:I

    .line 37
    sput v1, Lwq/facemask/MaskTimeline;->index:I

    .line 38
    sput-boolean v1, Lwq/facemask/MaskTimeline;->retryPending:Z

    .line 39
    const-wide/16 v2, 0x0

    sput-wide v2, Lwq/facemask/MaskTimeline;->lastFailAt:J

    .line 40
    if-eqz p0, :cond_af

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_24

    goto/16 :goto_af

    .line 43
    :cond_24
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 44
    array-length v2, p0

    new-array v2, v2, [F

    .line 45
    array-length v3, p0

    new-array v3, v3, [Ljava/lang/String;

    .line 46
    nop

    .line 47
    array-length v4, p0
    :try_end_32
    .catchall {:try_start_4 .. :try_end_32} :catchall_b1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_34
    const/4 v7, 0x1

    if-lt v5, v4, :cond_6c

    .line 68
    if-nez v6, :cond_3b

    .line 69
    monitor-exit v0

    return-void

    .line 73
    :cond_3b
    nop

    :goto_3c
    if-lt v7, v6, :cond_46

    .line 85
    :try_start_3e
    sput-object v2, Lwq/facemask/MaskTimeline;->starts:[F

    .line 86
    sput-object v3, Lwq/facemask/MaskTimeline;->configs:[Ljava/lang/String;

    .line 87
    sput v6, Lwq/facemask/MaskTimeline;->count:I
    :try_end_44
    .catchall {:try_start_3e .. :try_end_44} :catchall_b1

    .line 88
    monitor-exit v0

    return-void

    .line 74
    :cond_46
    :try_start_46
    aget p0, v2, v7

    .line 75
    aget-object v1, v3, v7

    .line 76
    add-int/lit8 v4, v7, -0x1

    .line 77
    nop

    :goto_4d
    if-ltz v4, :cond_63

    aget v5, v2, v4

    cmpl-float v5, v5, p0

    if-gtz v5, :cond_56

    goto :goto_63

    .line 78
    :cond_56
    add-int/lit8 v5, v4, 0x1

    aget v8, v2, v4

    aput v8, v2, v5

    .line 79
    aget-object v8, v3, v4

    aput-object v8, v3, v5

    .line 80
    add-int/lit8 v4, v4, -0x1

    goto :goto_4d

    .line 82
    :cond_63
    :goto_63
    add-int/lit8 v4, v4, 0x1

    aput p0, v2, v4

    .line 83
    aput-object v1, v3, v4

    .line 73
    add-int/lit8 v7, v7, 0x1

    goto :goto_3c

    .line 47
    :cond_6c
    aget-object v8, p0, v5

    .line 48
    if-nez v8, :cond_71

    .line 49
    goto :goto_ac

    .line 51
    :cond_71
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 52
    const/16 v9, 0x3d

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 53
    if-lez v9, :cond_ac

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10
    :try_end_81
    .catchall {:try_start_46 .. :try_end_81} :catchall_b1

    sub-int/2addr v10, v7

    if-lt v9, v10, :cond_85

    .line 54
    goto :goto_ac

    .line 57
    :cond_85
    :try_start_85
    invoke-virtual {v8, v1, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v7

    .line 58
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 59
    const/4 v9, 0x0

    cmpg-float v9, v7, v9

    if-ltz v9, :cond_ac

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_a3

    .line 60
    goto :goto_ac

    .line 62
    :cond_a3
    aput v7, v2, v6

    .line 63
    aput-object v8, v3, v6
    :try_end_a7
    .catchall {:try_start_85 .. :try_end_a7} :catchall_aa

    .line 64
    add-int/lit8 v6, v6, 0x1

    .line 65
    :goto_a9
    goto :goto_ac

    :catchall_aa
    move-exception v7

    goto :goto_a9

    .line 47
    :cond_ac
    :goto_ac
    add-int/lit8 v5, v5, 0x1

    goto :goto_34

    .line 41
    :cond_af
    :goto_af
    monitor-exit v0

    return-void

    .line 33
    :catchall_b1
    move-exception p0

    :try_start_b2
    monitor-exit v0
    :try_end_b3
    .catchall {:try_start_b2 .. :try_end_b3} :catchall_b1

    throw p0
.end method
