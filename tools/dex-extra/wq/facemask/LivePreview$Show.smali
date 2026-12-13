.class final Lwq/facemask/LivePreview$Show;
.super Ljava/lang/Object;
.source "LivePreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/LivePreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Show"
.end annotation


# instance fields
.field private final frame:Landroid/graphics/Bitmap;

.field final synthetic this$0:Lwq/facemask/LivePreview;


# direct methods
.method constructor <init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 3

    .line 416
    iput-object p1, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 417
    iput-object p2, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    .line 418
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 422
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_21

    .line 425
    :cond_15
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 426
    return-void

    .line 423
    :cond_21
    :goto_21
    return-void
.end method
