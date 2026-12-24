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

    .line 128
    iput-object p1, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 132
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 133
    :try_start_7
    iget-object v1, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 134
    iget-object v2, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 135
    iget-object v2, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    const/4 v4, 0x0

    invoke-static {v2, v4}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;Z)V

    .line 132
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_66

    .line 137
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_65

    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->suspended:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_2b

    goto :goto_65

    .line 140
    :cond_2b
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->updateOverlays()V
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)V

    .line 141
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->showLayer:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$9(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_56

    # getter for: Lwq/facemask/LivePreview;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/LivePreview;->access$10()Z

    move-result v0

    if-eqz v0, :cond_56

    if-eqz v1, :cond_56

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_47

    goto :goto_56

    .line 146
    :cond_47
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 147
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v1}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 148
    return-void

    .line 142
    :cond_56
    :goto_56
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$11(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 143
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    invoke-static {v0, v3}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 144
    return-void

    .line 138
    :cond_65
    :goto_65
    return-void

    .line 132
    :catchall_66
    move-exception v1

    :try_start_67
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_66

    throw v1
.end method
