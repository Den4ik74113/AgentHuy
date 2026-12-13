.class final Lwq/facemask/MpFastBackend$FastSample;
.super Ljava/lang/Object;
.source "MpFastBackend.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/MpFastBackend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FastSample"
.end annotation


# instance fields
.field bw:F

.field bx:F

.field by:F

.field conf:F

.field dist:F

.field lx:F

.field ly:F

.field roll:F

.field rx:F

.field ry:F

.field yaw:F


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 722
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/MpFastBackend$FastSample;)V
    .registers 2

    .line 722
    invoke-direct {p0}, Lwq/facemask/MpFastBackend$FastSample;-><init>()V

    return-void
.end method


# virtual methods
.method toResult()Lwq/facemask/FaceBackend$Result;
    .registers 3

    .line 736
    new-instance v0, Lwq/facemask/FaceBackend$Result;

    invoke-direct {v0}, Lwq/facemask/FaceBackend$Result;-><init>()V

    .line 737
    iget v1, p0, Lwq/facemask/MpFastBackend$FastSample;->lx:F

    iput v1, v0, Lwq/facemask/FaceBackend$Result;->lx:F

    .line 738
    iget v1, p0, Lwq/facemask/MpFastBackend$FastSample;->ly:F

    iput v1, v0, Lwq/facemask/FaceBackend$Result;->ly:F

    .line 739
    iget v1, p0, Lwq/facemask/MpFastBackend$FastSample;->rx:F

    iput v1, v0, Lwq/facemask/FaceBackend$Result;->rx:F

    .line 740
    iget v1, p0, Lwq/facemask/MpFastBackend$FastSample;->ry:F

    iput v1, v0, Lwq/facemask/FaceBackend$Result;->ry:F

    .line 741
    iget v1, p0, Lwq/facemask/MpFastBackend$FastSample;->roll:F

    iput v1, v0, Lwq/facemask/FaceBackend$Result;->roll:F

    .line 742
    const/high16 v1, 0x7fc00000    # Float.NaN

    iput v1, v0, Lwq/facemask/FaceBackend$Result;->hw:F

    .line 743
    iget v1, p0, Lwq/facemask/MpFastBackend$FastSample;->bx:F

    iput v1, v0, Lwq/facemask/FaceBackend$Result;->bx:F

    .line 744
    iget v1, p0, Lwq/facemask/MpFastBackend$FastSample;->by:F

    iput v1, v0, Lwq/facemask/FaceBackend$Result;->by:F

    .line 745
    iget v1, p0, Lwq/facemask/MpFastBackend$FastSample;->bw:F

    iput v1, v0, Lwq/facemask/FaceBackend$Result;->bw:F

    .line 746
    iget v1, p0, Lwq/facemask/MpFastBackend$FastSample;->conf:F

    iput v1, v0, Lwq/facemask/FaceBackend$Result;->conf:F

    .line 747
    iget v1, p0, Lwq/facemask/MpFastBackend$FastSample;->yaw:F

    iput v1, v0, Lwq/facemask/FaceBackend$Result;->yaw:F

    .line 748
    return-object v0
.end method
