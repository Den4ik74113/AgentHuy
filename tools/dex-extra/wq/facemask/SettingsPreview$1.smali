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
.field private final synthetic val$view:Landroid/view/TextureView;


# direct methods
.method constructor <init>(Landroid/view/TextureView;)V
    .registers 2

    .line 62
    iput-object p1, p0, Lwq/facemask/SettingsPreview$1;->val$view:Landroid/view/TextureView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 66
    const-class p1, Lwq/facemask/SettingsPreview;

    monitor-enter p1

    .line 67
    :try_start_3
    # getter for: Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$0()Landroid/view/TextureView;

    move-result-object p2

    if-nez p2, :cond_b

    .line 68
    monitor-exit p1

    return-void

    .line 70
    :cond_b
    # invokes: Lwq/facemask/SettingsPreview;->openLocked()Ljava/lang/String;
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$1()Ljava/lang/String;

    move-result-object p2

    .line 66
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_39

    .line 72
    if-eqz p2, :cond_38

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_38

    .line 73
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "settings preview: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 74
    iget-object p1, p0, Lwq/facemask/SettingsPreview$1;->val$view:Landroid/view/TextureView;

    invoke-virtual {p1}, Landroid/view/TextureView;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 76
    :cond_38
    return-void

    .line 66
    :catchall_39
    move-exception p2

    :try_start_3a
    monitor-exit p1
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_39

    throw p2
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 2

    .line 84
    invoke-static {}, Lwq/facemask/SettingsPreview;->stop()V

    .line 85
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 80
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    .line 90
    return-void
.end method
