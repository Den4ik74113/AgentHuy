.class Lwq/facemask/SettingsPreview$1;
.super Ljava/lang/Object;
.source "SettingsPreview.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lwq/facemask/SettingsPreview;->start(Landroid/view/TextureView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$token:I

.field final synthetic val$view:Landroid/view/TextureView;


# direct methods
.method constructor <init>(Landroid/view/TextureView;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 68
    iput-object p1, p0, Lwq/facemask/SettingsPreview$1;->val$view:Landroid/view/TextureView;

    iput p2, p0, Lwq/facemask/SettingsPreview$1;->val$token:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 72
    const-class p1, Lwq/facemask/SettingsPreview;

    monitor-enter p1

    .line 76
    :try_start_3
    # getter for: Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$000()Landroid/view/TextureView;

    move-result-object p2

    iget-object p3, p0, Lwq/facemask/SettingsPreview$1;->val$view:Landroid/view/TextureView;

    if-ne p2, p3, :cond_45

    # getter for: Lwq/facemask/SettingsPreview;->session:I
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$100()I

    move-result p2

    iget p3, p0, Lwq/facemask/SettingsPreview$1;->val$token:I

    if-ne p2, p3, :cond_45

    .line 79
    # invokes: Lwq/facemask/SettingsPreview;->openLocked()Ljava/lang/String;
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$200()Ljava/lang/String;

    move-result-object p2

    .line 80
    monitor-exit p1
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_49

    .line 81
    if-eqz p2, :cond_44

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_44

    .line 82
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "settings preview: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 83
    iget-object p1, p0, Lwq/facemask/SettingsPreview$1;->val$view:Landroid/view/TextureView;

    invoke-virtual {p1}, Landroid/view/TextureView;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 85
    :cond_44
    return-void

    .line 77
    :cond_45
    :try_start_45
    monitor-exit p1

    return-void

    .line 80
    :goto_47
    monitor-exit p1
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_49

    throw p2

    :catchall_49
    move-exception p2

    goto :goto_47
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 4

    .line 98
    const-class p1, Lwq/facemask/SettingsPreview;

    monitor-enter p1

    .line 99
    :try_start_3
    # getter for: Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$000()Landroid/view/TextureView;

    move-result-object v0

    iget-object v1, p0, Lwq/facemask/SettingsPreview$1;->val$view:Landroid/view/TextureView;

    if-ne v0, v1, :cond_16

    # getter for: Lwq/facemask/SettingsPreview;->session:I
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$100()I

    move-result v0

    iget v1, p0, Lwq/facemask/SettingsPreview$1;->val$token:I

    if-ne v0, v1, :cond_16

    .line 100
    # invokes: Lwq/facemask/SettingsPreview;->stopLocked()V
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$300()V

    .line 102
    :cond_16
    monitor-exit p1

    .line 103
    const/4 p1, 0x1

    return p1

    .line 102
    :goto_19
    monitor-exit p1
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_1b

    throw v0

    :catchall_1b
    move-exception v0

    goto :goto_19
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 89
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    .line 108
    return-void
.end method
