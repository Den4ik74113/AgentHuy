.class public final Lwq/facemask/LandmarkTrace;
.super Ljava/lang/Object;
.source "LandmarkTrace.java"


# static fields
.field private static volatile enabled:Z

.field private static logged:Z

.field private static volatile points:[F

.field private static xMethod:Ljava/lang/reflect/Method;

.field private static yMethod:Ljava/lang/reflect/Method;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    return-void
.end method

.method public static declared-synchronized capture(Ljava/util/List;)V
    .registers 11

    const-class v0, Lwq/facemask/LandmarkTrace;

    monitor-enter v0

    .line 47
    :try_start_3
    sget-boolean v1, Lwq/facemask/LandmarkTrace;->enabled:Z

    if-eqz v1, :cond_a3

    if-eqz p0, :cond_a3

    .line 50
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    .line 51
    const/4 v2, 0x0

    if-gtz v1, :cond_14

    .line 52
    sput-object v2, Lwq/facemask/LandmarkTrace;->points:[F
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_a7

    .line 53
    monitor-exit v0

    return-void

    .line 56
    :cond_14
    const/4 v3, 0x0

    :try_start_15
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 57
    if-nez v4, :cond_1f

    .line 58
    sput-object v2, Lwq/facemask/LandmarkTrace;->points:[F
    :try_end_1d
    .catchall {:try_start_15 .. :try_end_1d} :catchall_9a

    .line 59
    monitor-exit v0

    return-void

    .line 61
    :cond_1f
    :try_start_1f
    sget-object v5, Lwq/facemask/LandmarkTrace;->xMethod:Ljava/lang/reflect/Method;

    if-eqz v5, :cond_27

    sget-object v5, Lwq/facemask/LandmarkTrace;->yMethod:Ljava/lang/reflect/Method;

    if-nez v5, :cond_3f

    .line 62
    :cond_27
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    .line 63
    const-string v5, "x"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    sput-object v5, Lwq/facemask/LandmarkTrace;->xMethod:Ljava/lang/reflect/Method;

    .line 64
    const-string v5, "y"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    sput-object v4, Lwq/facemask/LandmarkTrace;->yMethod:Ljava/lang/reflect/Method;

    .line 66
    :cond_3f
    mul-int/lit8 v4, v1, 0x2

    new-array v4, v4, [F

    .line 67
    const/4 v5, 0x0

    :goto_44
    if-ge v5, v1, :cond_74

    .line 68
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 69
    if-nez v6, :cond_4d

    .line 70
    goto :goto_71

    .line 72
    :cond_4d
    sget-object v7, Lwq/facemask/LandmarkTrace;->xMethod:Ljava/lang/reflect/Method;

    new-array v8, v3, [Ljava/lang/Object;

    invoke-virtual {v7, v6, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    .line 73
    sget-object v8, Lwq/facemask/LandmarkTrace;->yMethod:Ljava/lang/reflect/Method;

    new-array v9, v3, [Ljava/lang/Object;

    invoke-virtual {v8, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    .line 74
    mul-int/lit8 v8, v5, 0x2

    aput v7, v4, v8

    .line 75
    add-int/lit8 v8, v8, 0x1

    aput v6, v4, v8

    .line 67
    :goto_71
    add-int/lit8 v5, v5, 0x1

    goto :goto_44

    .line 77
    :cond_74
    sput-object v4, Lwq/facemask/LandmarkTrace;->points:[F

    .line 78
    sget-boolean p0, Lwq/facemask/LandmarkTrace;->logged:Z

    if-nez p0, :cond_99

    .line 79
    const/4 p0, 0x1

    sput-boolean p0, Lwq/facemask/LandmarkTrace;->logged:Z

    .line 80
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "trace: "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " landmark points"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_99
    .catchall {:try_start_1f .. :try_end_99} :catchall_9a

    .line 88
    :cond_99
    goto :goto_a1

    .line 82
    :catchall_9a
    move-exception p0

    .line 85
    :try_start_9b
    sput-object v2, Lwq/facemask/LandmarkTrace;->points:[F

    .line 86
    sput-object v2, Lwq/facemask/LandmarkTrace;->xMethod:Ljava/lang/reflect/Method;

    .line 87
    sput-object v2, Lwq/facemask/LandmarkTrace;->yMethod:Ljava/lang/reflect/Method;
    :try_end_a1
    .catchall {:try_start_9b .. :try_end_a1} :catchall_a7

    .line 89
    :goto_a1
    monitor-exit v0

    return-void

    .line 48
    :cond_a3
    monitor-exit v0

    return-void

    .line 46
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

.method public static enabled()Z
    .registers 1

    .line 33
    sget-boolean v0, Lwq/facemask/LandmarkTrace;->enabled:Z

    return v0
.end method

.method public static setEnabled(Z)V
    .registers 1

    .line 26
    sput-boolean p0, Lwq/facemask/LandmarkTrace;->enabled:Z

    .line 27
    if-nez p0, :cond_7

    .line 28
    const/4 p0, 0x0

    sput-object p0, Lwq/facemask/LandmarkTrace;->points:[F

    .line 30
    :cond_7
    return-void
.end method

.method public static snapshot()[F
    .registers 1

    .line 38
    sget-object v0, Lwq/facemask/LandmarkTrace;->points:[F

    return-object v0
.end method
