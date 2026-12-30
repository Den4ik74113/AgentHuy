.class final Lwq/facemask/LivePreview$Frame;
.super Ljava/lang/Object;
.source "LivePreview.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/LivePreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Frame"
.end annotation


# instance fields
.field final bitmap:Landroid/graphics/Bitmap;

.field final generation:I

.field final sampleMs:J

.field final stampMs:J


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;JJI)V
    .registers 7

    .line 1027
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1028
    iput-object p1, p0, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 1029
    iput-wide p2, p0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    .line 1030
    iput-wide p4, p0, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    .line 1031
    iput p6, p0, Lwq/facemask/LivePreview$Frame;->generation:I

    .line 1032
    return-void
.end method
