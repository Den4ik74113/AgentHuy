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

.field final sampleMs:J

.field final stampMs:J


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;JJ)V
    .registers 6

    .line 751
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 752
    iput-object p1, p0, Lwq/facemask/LivePreview$Frame;->bitmap:Landroid/graphics/Bitmap;

    .line 753
    iput-wide p2, p0, Lwq/facemask/LivePreview$Frame;->stampMs:J

    .line 754
    iput-wide p4, p0, Lwq/facemask/LivePreview$Frame;->sampleMs:J

    .line 755
    return-void
.end method
