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

    .line 603
    iput-object p1, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 604
    iput-object p2, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    .line 605
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 609
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$700(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 610
    return-void

    .line 612
    :cond_9
    # getter for: Lwq/facemask/LivePreview;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/LivePreview;->access$900()Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_27

    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_27

    .line 616
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1700(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 617
    return-void

    .line 613
    :cond_27
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$1700(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 614
    return-void
.end method
