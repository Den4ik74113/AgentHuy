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
.field private final synthetic val$token:I

.field private final synthetic val$view:Landroid/view/TextureView;


# direct methods
.method constructor <init>(Landroid/view/TextureView;I)V
    .registers 3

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
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$0()Landroid/view/TextureView;

    move-result-object p2

    iget-object p3, p0, Lwq/facemask/SettingsPreview$1;->val$view:Landroid/view/TextureView;

    if-ne p2, p3, :cond_42

    # getter for: Lwq/facemask/SettingsPreview;->session:I
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$1()I

    move-result p2

    iget p3, p0, Lwq/facemask/SettingsPreview$1;->val$token:I

    if-eq p2, p3, :cond_14

    goto :goto_42

    .line 79
    :cond_14
    # invokes: Lwq/facemask/SettingsPreview;->openLocked()Ljava/lang/String;
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$2()Ljava/lang/String;

    move-result-object p2

    .line 72
    monitor-exit p1
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_44

    .line 81
    if-eqz p2, :cond_41

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_41

    .line 82
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "settings preview: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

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
    :cond_41
    return-void

    .line 77
    :cond_42
    :goto_42
    :try_start_42
    monitor-exit p1

    return-void

    .line 72
    :catchall_44
    move-exception p2

    monitor-exit p1
    :try_end_46
    .catchall {:try_start_42 .. :try_end_46} :catchall_44

    throw p2
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 4

    .line 98
    const-class p1, Lwq/facemask/SettingsPreview;

    monitor-enter p1

    .line 99
    :try_start_3
    # getter for: Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$0()Landroid/view/TextureView;

    move-result-object v0

    iget-object v1, p0, Lwq/facemask/SettingsPreview$1;->val$view:Landroid/view/TextureView;

    if-ne v0, v1, :cond_16

    # getter for: Lwq/facemask/SettingsPreview;->session:I
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$1()I

    move-result v0

    iget v1, p0, Lwq/facemask/SettingsPreview$1;->val$token:I

    if-ne v0, v1, :cond_16

    .line 100
    # invokes: Lwq/facemask/SettingsPreview;->stopLocked()V
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$3()V

    .line 98
    :cond_16
    monitor-exit p1

    .line 103
    const/4 p1, 0x1

    return p1

    .line 98
    :catchall_19
    move-exception v0

    monitor-exit p1
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_19

    throw v0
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
