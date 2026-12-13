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

    .line 306
    iput-object p1, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 307
    iput-object p2, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    .line 308
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 312
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;Z)V

    .line 313
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_25

    .line 316
    :cond_19
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 317
    return-void

    .line 314
    :cond_25
    :goto_25
    return-void
.end method
