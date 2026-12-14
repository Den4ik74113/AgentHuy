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

    .line 114
    iput-object p1, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 118
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->showLock:Ljava/lang/Object;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$2(Lwq/facemask/LivePreview;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 119
    :try_start_7
    iget-object v1, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->pendingFrame:Landroid/graphics/Bitmap;
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$3(Lwq/facemask/LivePreview;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 120
    iget-object v2, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lwq/facemask/LivePreview;->access$4(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V

    .line 121
    iget-object v2, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    const/4 v4, 0x0

    invoke-static {v2, v4}, Lwq/facemask/LivePreview;->access$5(Lwq/facemask/LivePreview;Z)V

    .line 118
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_54

    .line 123
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_53

    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->suspended:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-eqz v0, :cond_2b

    goto :goto_53

    .line 126
    :cond_2b
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->updateOverlays()V
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)V

    .line 127
    # getter for: Lwq/facemask/LivePreview;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/LivePreview;->access$9()Z

    move-result v0

    if-eqz v0, :cond_49

    if-eqz v1, :cond_49

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_3f

    goto :goto_49

    .line 131
    :cond_3f
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$10(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 132
    return-void

    .line 128
    :cond_49
    :goto_49
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$10(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 129
    return-void

    .line 124
    :cond_53
    :goto_53
    return-void

    .line 118
    :catchall_54
    move-exception v1

    :try_start_55
    monitor-exit v0
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_54

    throw v1
.end method
