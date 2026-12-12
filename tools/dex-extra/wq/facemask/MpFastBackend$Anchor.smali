.class final Lwq/facemask/MpFastBackend$Anchor;
.super Ljava/lang/Object;
.source "MpFastBackend.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/MpFastBackend;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Anchor"
.end annotation


# instance fields
.field final fastDist:F

.field final fastLx:F

.field final fastLy:F

.field final fastRoll:F

.field final fastRx:F

.field final fastRy:F

.field final heavyHw:F

.field final heavyLx:F

.field final heavyLy:F

.field final heavyRoll:F

.field final heavyRx:F

.field final heavyRy:F

.field final outH:I

.field final outW:I

.field final pitch:F

.field final yaw:F


# direct methods
.method constructor <init>(Lwq/facemask/FaceBackend$Result;Lwq/facemask/MpFastBackend$FastSample;II)V
    .registers 6

    .line 697
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 698
    iget v0, p1, Lwq/facemask/FaceBackend$Result;->lx:F

    iput v0, p0, Lwq/facemask/MpFastBackend$Anchor;->heavyLx:F

    .line 699
    iget v0, p1, Lwq/facemask/FaceBackend$Result;->ly:F

    iput v0, p0, Lwq/facemask/MpFastBackend$Anchor;->heavyLy:F

    .line 700
    iget v0, p1, Lwq/facemask/FaceBackend$Result;->rx:F

    iput v0, p0, Lwq/facemask/MpFastBackend$Anchor;->heavyRx:F

    .line 701
    iget v0, p1, Lwq/facemask/FaceBackend$Result;->ry:F

    iput v0, p0, Lwq/facemask/MpFastBackend$Anchor;->heavyRy:F

    .line 702
    iget v0, p1, Lwq/facemask/FaceBackend$Result;->roll:F

    iput v0, p0, Lwq/facemask/MpFastBackend$Anchor;->heavyRoll:F

    .line 703
    iget v0, p1, Lwq/facemask/FaceBackend$Result;->hw:F

    iput v0, p0, Lwq/facemask/MpFastBackend$Anchor;->heavyHw:F

    .line 704
    iget v0, p1, Lwq/facemask/FaceBackend$Result;->yaw:F

    iput v0, p0, Lwq/facemask/MpFastBackend$Anchor;->yaw:F

    .line 705
    iget p1, p1, Lwq/facemask/FaceBackend$Result;->pitch:F

    iput p1, p0, Lwq/facemask/MpFastBackend$Anchor;->pitch:F

    .line 706
    iget p1, p2, Lwq/facemask/MpFastBackend$FastSample;->lx:F

    iput p1, p0, Lwq/facemask/MpFastBackend$Anchor;->fastLx:F

    .line 707
    iget p1, p2, Lwq/facemask/MpFastBackend$FastSample;->ly:F

    iput p1, p0, Lwq/facemask/MpFastBackend$Anchor;->fastLy:F

    .line 708
    iget p1, p2, Lwq/facemask/MpFastBackend$FastSample;->rx:F

    iput p1, p0, Lwq/facemask/MpFastBackend$Anchor;->fastRx:F

    .line 709
    iget p1, p2, Lwq/facemask/MpFastBackend$FastSample;->ry:F

    iput p1, p0, Lwq/facemask/MpFastBackend$Anchor;->fastRy:F

    .line 710
    iget p1, p2, Lwq/facemask/MpFastBackend$FastSample;->roll:F

    iput p1, p0, Lwq/facemask/MpFastBackend$Anchor;->fastRoll:F

    .line 711
    iget p1, p2, Lwq/facemask/MpFastBackend$FastSample;->dist:F

    iput p1, p0, Lwq/facemask/MpFastBackend$Anchor;->fastDist:F

    .line 712
    iput p3, p0, Lwq/facemask/MpFastBackend$Anchor;->outW:I

    .line 713
    iput p4, p0, Lwq/facemask/MpFastBackend$Anchor;->outH:I

    .line 714
    return-void
.end method
