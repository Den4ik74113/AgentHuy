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

    .line 129
    iput-object p1, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 134
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 135
    :try_start_7
    iget-object v1, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 136
    iget-object v2, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->pendingGeneration:I
    invoke-static {v2}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;)I

    move-result v2

    .line 137
    iget-object v3, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 138
    iget-object v3, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;I)V

    .line 139
    iget-object v3, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v3, v5}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;Z)V

    .line 134
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_7 .. :try_end_25} :catchall_7a

    .line 141
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_79

    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->suspended:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_36

    goto :goto_79

    .line 144
    :cond_36
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->switchGeneration:I
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$10(Lwq/facemask/LivePreview;)I

    move-result v0

    if-eq v2, v0, :cond_3f

    .line 146
    return-void

    .line 148
    :cond_3f
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->updateOverlays()V
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)V

    .line 149
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->showLayer:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_6a

    # getter for: Lwq/facemask/LivePreview;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/LivePreview;->access$13()Z

    move-result v0

    if-eqz v0, :cond_6a

    if-eqz v1, :cond_6a

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_5b

    goto :goto_6a

    .line 154
    :cond_5b
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 155
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v1}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 156
    return-void

    .line 150
    :cond_6a
    :goto_6a
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$14(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 151
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v4}, Lwq/facemask/LivePreview;->access$15(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 152
    return-void

    .line 142
    :cond_79
    :goto_79
    return-void

    .line 134
    :catchall_7a
    move-exception v1

    :try_start_7b
    monitor-exit v0
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_7a

    throw v1
.end method
