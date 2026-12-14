.class public final Lwq/facemask/AudioSync;
.super Ljava/lang/Object;
.source "AudioSync.java"


# static fields
.field private static final MAX_DELTA_NS:J = 0x3b9aca00L

.field private static final MIN_DELTA_NS:J = -0x2faf080L

.field private static arrivalField:Ljava/lang/reflect/Field;

.field private static volatile leadMs:I

.field private static volatile logged:Z

.field private static snapshotClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static sourceField:Ljava/lang/reflect/Field;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    const/4 v0, -0x1

    sput v0, Lwq/facemask/AudioSync;->leadMs:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    return-void
.end method

.method public static fixSnapshot(Ljava/lang/Object;)V
    .registers 12

    .line 47
    if-nez p0, :cond_3

    .line 48
    return-void

    .line 51
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 52
    sget-object v1, Lwq/facemask/AudioSync;->snapshotClass:Ljava/lang/Class;

    if-eq v1, v0, :cond_1d

    .line 53
    const-string v1, "sourceTimestampNs"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/AudioSync;->sourceField:Ljava/lang/reflect/Field;

    .line 54
    const-string v1, "arrivalTimeNs"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/AudioSync;->arrivalField:Ljava/lang/reflect/Field;

    .line 55
    sput-object v0, Lwq/facemask/AudioSync;->snapshotClass:Ljava/lang/Class;

    .line 57
    :cond_1d
    sget-object v0, Lwq/facemask/AudioSync;->sourceField:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v0

    .line 58
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_2a

    .line 59
    return-void

    .line 61
    :cond_2a
    sget-object v4, Lwq/facemask/AudioSync;->arrivalField:Ljava/lang/reflect/Field;

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v4

    .line 62
    sub-long/2addr v4, v0

    .line 63
    const-wide/32 v6, -0x2faf080

    cmp-long v8, v4, v6

    if-ltz v8, :cond_82

    const-wide/32 v6, 0x3b9aca00

    cmp-long v8, v4, v6

    if-gtz v8, :cond_82

    .line 68
    sget v6, Lwq/facemask/AudioSync;->leadMs:I

    const-wide/32 v7, 0xf4240

    if-gez v6, :cond_58

    .line 69
    div-long v9, v4, v7

    .line 70
    cmp-long v6, v9, v2

    if-gez v6, :cond_4d

    .line 71
    goto :goto_55

    .line 72
    :cond_4d
    const-wide/16 v2, 0x190

    cmp-long v6, v9, v2

    if-lez v6, :cond_54

    .line 73
    goto :goto_55

    .line 72
    :cond_54
    move-wide v2, v9

    .line 75
    :goto_55
    long-to-int v3, v2

    sput v3, Lwq/facemask/AudioSync;->leadMs:I

    .line 77
    :cond_58
    sget-boolean v2, Lwq/facemask/AudioSync;->logged:Z

    if-nez v2, :cond_7c

    .line 78
    const/4 v2, 0x1

    sput-boolean v2, Lwq/facemask/AudioSync;->logged:Z

    .line 79
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sync: camera latency "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    div-long/2addr v4, v7

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ms -> video anchored to camera clock"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 82
    :cond_7c
    sget-object v2, Lwq/facemask/AudioSync;->arrivalField:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0, v0, v1}, Ljava/lang/reflect/Field;->setLong(Ljava/lang/Object;J)V
    :try_end_81
    .catchall {:try_start_3 .. :try_end_81} :catchall_83

    .line 84
    goto :goto_84

    .line 66
    :cond_82
    return-void

    .line 83
    :catchall_83
    move-exception p0

    .line 85
    :goto_84
    return-void
.end method

.method public static leadMs()I
    .registers 1

    .line 89
    sget v0, Lwq/facemask/AudioSync;->leadMs:I

    return v0
.end method
