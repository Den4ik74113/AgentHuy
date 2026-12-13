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


# direct methods
.method constructor <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 60
    const-class p1, Lwq/facemask/SettingsPreview;

    monitor-enter p1

    .line 61
    :try_start_3
    # getter for: Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$0()Landroid/view/TextureView;

    move-result-object p2

    if-nez p2, :cond_b

    .line 62
    monitor-exit p1

    return-void

    .line 64
    :cond_b
    # invokes: Lwq/facemask/SettingsPreview;->openLocked()Ljava/lang/String;
    invoke-static {}, Lwq/facemask/SettingsPreview;->access$1()Ljava/lang/String;

    move-result-object p2

    .line 60
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_2b

    .line 66
    if-eqz p2, :cond_2a

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_2a

    .line 67
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "settings preview: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 69
    :cond_2a
    return-void

    .line 60
    :catchall_2b
    move-exception p2

    :try_start_2c
    monitor-exit p1
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    throw p2
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 2

    .line 77
    invoke-static {}, Lwq/facemask/SettingsPreview;->stop()V

    .line 78
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 73
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    .line 83
    return-void
.end method
