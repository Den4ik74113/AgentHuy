.class public final Lwq/facemask/PauseGestureProbe;
.super Ljava/lang/Object;
.source "PauseGestureProbe.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwq/facemask/PauseGestureProbe$Session;
    }
.end annotation


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field private static final TAG:Ljava/lang/String; = "facemask-pause-probe"

.field private static session:Lwq/facemask/PauseGestureProbe$Session;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 45
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/PauseGestureProbe;->LOCK:Ljava/lang/Object;

    .line 46
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    return-void
.end method

.method public static isRunning()Z
    .registers 2

    .line 92
    sget-object v0, Lwq/facemask/PauseGestureProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 93
    :try_start_3
    sget-object v1, Lwq/facemask/PauseGestureProbe;->session:Lwq/facemask/PauseGestureProbe$Session;

    if-eqz v1, :cond_9

    const/4 v1, 0x1

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    :goto_a
    monitor-exit v0

    return v1

    .line 92
    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public static start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 57
    if-nez p0, :cond_5

    .line 58
    const-string p0, "context is null"

    return-object p0

    .line 60
    :cond_5
    if-eqz p1, :cond_2f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e

    goto :goto_2f

    .line 63
    :cond_e
    sget-object v0, Lwq/facemask/PauseGestureProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 64
    :try_start_11
    sget-object v1, Lwq/facemask/PauseGestureProbe;->session:Lwq/facemask/PauseGestureProbe$Session;

    if-eqz v1, :cond_19

    .line 65
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_2c

    const-string p0, ""

    return-object p0

    .line 67
    :cond_19
    :try_start_19
    new-instance v1, Lwq/facemask/PauseGestureProbe$Session;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 68
    nop

    .line 67
    invoke-direct {v1, p0, p1, p2, p3}, Lwq/facemask/PauseGestureProbe$Session;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    sput-object v1, Lwq/facemask/PauseGestureProbe;->session:Lwq/facemask/PauseGestureProbe$Session;

    .line 70
    invoke-virtual {v1}, Lwq/facemask/PauseGestureProbe$Session;->begin()V

    .line 71
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_19 .. :try_end_29} :catchall_2c

    const-string p0, ""

    return-object p0

    .line 63
    :catchall_2c
    move-exception p0

    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    throw p0

    .line 61
    :cond_2f
    :goto_2f
    const-string p0, "gesture model is not configured"

    return-object p0
.end method

.method public static stop(J)V
    .registers 5

    .line 82
    sget-object v0, Lwq/facemask/PauseGestureProbe;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 83
    :try_start_3
    sget-object v1, Lwq/facemask/PauseGestureProbe;->session:Lwq/facemask/PauseGestureProbe$Session;

    .line 84
    const/4 v2, 0x0

    sput-object v2, Lwq/facemask/PauseGestureProbe;->session:Lwq/facemask/PauseGestureProbe$Session;

    .line 82
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_f

    .line 86
    if-eqz v1, :cond_e

    .line 87
    invoke-virtual {v1, p0, p1}, Lwq/facemask/PauseGestureProbe$Session;->stop(J)V

    .line 89
    :cond_e
    return-void

    .line 82
    :catchall_f
    move-exception p0

    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw p0
.end method
