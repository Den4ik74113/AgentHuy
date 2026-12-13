.class final Lwq/facemask/EncoderMaskOverlay$Capture;
.super Ljava/lang/Object;
.source "EncoderMaskOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/EncoderMaskOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Capture"
.end annotation


# instance fields
.field buffer:Ljava/nio/ByteBuffer;

.field pixels:[I

.field stampMs:J

.field state:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    .registers 2

    .line 1162
    invoke-direct {p0}, Lwq/facemask/EncoderMaskOverlay$Capture;-><init>()V

    return-void
.end method
