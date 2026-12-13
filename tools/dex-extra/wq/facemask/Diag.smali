.class public final Lwq/facemask/Diag;
.super Ljava/lang/Object;
.source "Diag.java"


# static fields
.field private static final LIMIT:I = 0x12c

.field private static final QUEUE:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "facemask"

.field private static volatile count:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 17
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    .line 16
    sput-object v0, Lwq/facemask/Diag;->QUEUE:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 18
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    return-void
.end method

.method public static log(Ljava/lang/String;)V
    .registers 3

    .line 24
    if-eqz p0, :cond_32

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_32

    .line 28
    :cond_9
    :try_start_9
    sget-object v0, Lwq/facemask/Diag;->QUEUE:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 29
    sget v0, Lwq/facemask/Diag;->count:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lwq/facemask/Diag;->count:I

    const/16 v1, 0x12c

    if-lt v0, v1, :cond_29

    .line 30
    sget-object v0, Lwq/facemask/Diag;->QUEUE:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_29

    .line 31
    sget v0, Lwq/facemask/Diag;->count:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lwq/facemask/Diag;->count:I
    :try_end_26
    .catchall {:try_start_9 .. :try_end_26} :catchall_27

    goto :goto_28

    .line 34
    :catchall_27
    move-exception v0

    :goto_28
    nop

    .line 37
    :cond_29
    :try_start_29
    const-string v0, "facemask"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2e
    .catchall {:try_start_29 .. :try_end_2e} :catchall_2f

    goto :goto_30

    .line 38
    :catchall_2f
    move-exception p0

    :goto_30
    nop

    .line 40
    return-void

    .line 25
    :cond_32
    :goto_32
    return-void
.end method

.method public static poll()Ljava/lang/String;
    .registers 2

    .line 43
    sget-object v0, Lwq/facemask/Diag;->QUEUE:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 44
    if-eqz v0, :cond_14

    sget v1, Lwq/facemask/Diag;->count:I

    if-lez v1, :cond_14

    .line 45
    sget v1, Lwq/facemask/Diag;->count:I

    add-int/lit8 v1, v1, -0x1

    sput v1, Lwq/facemask/Diag;->count:I

    .line 47
    :cond_14
    return-object v0
.end method
