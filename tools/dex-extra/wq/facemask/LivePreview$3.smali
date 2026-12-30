.class Lwq/facemask/LivePreview$3;
.super Ljava/lang/Object;
.source "LivePreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/LivePreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lwq/facemask/LivePreview;


# direct methods
.method constructor <init>(Lwq/facemask/LivePreview;)V
    .registers 2

    .line 139
    iput-object p1, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 143
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 144
    :try_start_7
    iget-object v1, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 145
    iget-object v2, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 146
    iget-object v2, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    const/4 v4, 0x0

    invoke-static {v2, v4}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;Z)V

    .line 143
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_6f

    .line 148
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_6e

    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->suspended:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_2b

    goto :goto_6e

    .line 151
    :cond_2b
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->switching:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 152
    return-void

    .line 154
    :cond_34
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->updateOverlays()V
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;)V

    .line 155
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->showLayer:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$10(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_5f

    # getter for: Lwq/facemask/LivePreview;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/LivePreview;->access$11()Z

    move-result v0

    if-eqz v0, :cond_5f

    if-eqz v1, :cond_5f

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_50

    goto :goto_5f

    .line 160
    :cond_50
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 161
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v1}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 162
    return-void

    .line 156
    :cond_5f
    :goto_5f
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 157
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v3}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 158
    return-void

    .line 149
    :cond_6e
    :goto_6e
    return-void

    .line 143
    :catchall_6f
    move-exception v1

    :try_start_70
    monitor-exit v0
    :try_end_71
    .catchall {:try_start_70 .. :try_end_71} :catchall_6f

    throw v1
.end method
