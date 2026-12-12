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

    .line 206
    iput-object p1, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 207
    iput-object p2, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    .line 208
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 212
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;Z)V

    .line 213
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    if-nez v0, :cond_13

    goto :goto_1f

    .line 216
    :cond_13
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 217
    return-void

    .line 214
    :cond_1f
    :goto_1f
    return-void
.end method
