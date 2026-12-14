.class public final Lwq/facemask/SettingsPreview;
.super Ljava/lang/Object;
.source "SettingsPreview.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "facemask-settings-preview"

.field private static camera:Landroid/hardware/Camera;

.field private static config:Ljava/lang/String;

.field private static liveStarted:Z

.field private static quality:Ljava/lang/String;

.field private static releaseThread:Ljava/lang/Thread;

.field private static session:I

.field private static texture:Landroid/view/TextureView;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    return-void
.end method

.method static synthetic access$000()Landroid/view/TextureView;
    .registers 1

    .line 25
    sget-object v0, Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;

    return-object v0
.end method

.method static synthetic access$100()I
    .registers 1

    .line 25
    sget v0, Lwq/facemask/SettingsPreview;->session:I

    return v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .registers 1

    .line 25
    invoke-static {}, Lwq/facemask/SettingsPreview;->openLocked()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300()V
    .registers 0

    .line 25
    invoke-static {}, Lwq/facemask/SettingsPreview;->stopLocked()V

    return-void
.end method

.method static synthetic access$400(Landroid/hardware/Camera;)V
    .registers 1

    .line 25
    invoke-static {p0}, Lwq/facemask/SettingsPreview;->releaseDetached(Landroid/hardware/Camera;)V

    return-void
.end method

.method private static chooseSize(Ljava/util/List;)Landroid/hardware/Camera$Size;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Size;",
            ">;)",
            "Landroid/hardware/Camera$Size;"
        }
    .end annotation

    .line 219
    if-eqz p0, :cond_47

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_47

    .line 222
    nop

    .line 223
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/Camera$Size;

    .line 224
    nop

    .line 225
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const v1, 0x7fffffff

    :goto_18
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/Camera$Size;

    .line 226
    iget v3, v2, Landroid/hardware/Camera$Size;->width:I

    const/16 v4, 0x500

    if-gt v3, v4, :cond_45

    iget v3, v2, Landroid/hardware/Camera$Size;->height:I

    const/16 v4, 0x400

    if-le v3, v4, :cond_31

    .line 227
    goto :goto_45

    .line 229
    :cond_31
    iget v3, v2, Landroid/hardware/Camera$Size;->width:I

    iget v4, v2, Landroid/hardware/Camera$Size;->height:I

    mul-int v3, v3, v4

    const v4, 0x4b000

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 230
    if-ge v3, v1, :cond_44

    .line 231
    nop

    .line 232
    move-object v0, v2

    move v1, v3

    .line 234
    :cond_44
    nop

    .line 225
    :cond_45
    :goto_45
    goto :goto_18

    .line 235
    :cond_46
    return-object v0

    .line 220
    :cond_47
    const/4 p0, 0x0

    return-object p0
.end method

.method private static displayOrientation(Landroid/content/Context;Landroid/hardware/Camera$CameraInfo;)I
    .registers 5

    .line 239
    nop

    .line 241
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_3
    const-string v2, "window"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 242
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_2a

    .line 243
    if-ne p0, v0, :cond_1a

    .line 244
    const/16 p0, 0x5a

    const/16 v1, 0x5a

    goto :goto_29

    .line 245
    :cond_1a
    const/4 v2, 0x2

    if-ne p0, v2, :cond_22

    .line 246
    const/16 p0, 0xb4

    const/16 v1, 0xb4

    goto :goto_29

    .line 247
    :cond_22
    const/4 v2, 0x3

    if-ne p0, v2, :cond_29

    .line 248
    const/16 p0, 0x10e

    const/16 v1, 0x10e

    .line 251
    :cond_29
    :goto_29
    goto :goto_2b

    .line 250
    :catchall_2a
    move-exception p0

    .line 252
    :goto_2b
    iget p0, p1, Landroid/hardware/Camera$CameraInfo;->facing:I

    if-ne p0, v0, :cond_39

    .line 253
    iget p0, p1, Landroid/hardware/Camera$CameraInfo;->orientation:I

    add-int/2addr p0, v1

    rem-int/lit16 p0, p0, 0x168

    .line 254
    rsub-int p0, p0, 0x168

    rem-int/lit16 p0, p0, 0x168

    return p0

    .line 256
    :cond_39
    iget p0, p1, Landroid/hardware/Camera$CameraInfo;->orientation:I

    sub-int/2addr p0, v1

    add-int/lit16 p0, p0, 0x168

    rem-int/lit16 p0, p0, 0x168

    return p0
.end method

.method private static findFrontCamera()I
    .registers 6

    .line 207
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v0

    .line 208
    new-instance v1, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v1}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 209
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v0, :cond_19

    .line 210
    invoke-static {v3, v1}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 211
    iget v4, v1, Landroid/hardware/Camera$CameraInfo;->facing:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_16

    .line 212
    return v3

    .line 209
    :cond_16
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 215
    :cond_19
    if-gtz v0, :cond_1c

    const/4 v2, -0x1

    :cond_1c
    return v2
.end method

.method private static openLocked()Ljava/lang/String;
    .registers 11

    .line 143
    const-string v0, "continuous-video"

    sget-object v1, Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;

    .line 144
    if-eqz v1, :cond_108

    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v2

    if-eqz v2, :cond_108

    .line 147
    sget-object v2, Lwq/facemask/SettingsPreview;->camera:Landroid/hardware/Camera;

    const-string v3, ""

    if-nez v2, :cond_107

    sget-boolean v2, Lwq/facemask/SettingsPreview;->liveStarted:Z

    if-nez v2, :cond_107

    .line 153
    invoke-static {}, Lwq/facemask/SettingsPreview;->waitForRelease()V

    .line 154
    nop

    .line 156
    const/4 v2, 0x0

    :try_start_1b
    invoke-static {}, Lwq/facemask/SettingsPreview;->findFrontCamera()I

    move-result v4

    .line 157
    if-gez v4, :cond_24

    .line 158
    const-string v0, "front camera not found"

    return-object v0

    .line 160
    :cond_24
    new-instance v5, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v5}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 161
    invoke-static {v4, v5}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 162
    invoke-static {v4}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v6
    :try_end_30
    .catchall {:try_start_1b .. :try_end_30} :catchall_e2

    .line 163
    :try_start_30
    invoke-virtual {v6}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v7

    .line 164
    invoke-virtual {v7}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewSizes()Ljava/util/List;

    move-result-object v8

    invoke-static {v8}, Lwq/facemask/SettingsPreview;->chooseSize(Ljava/util/List;)Landroid/hardware/Camera$Size;

    move-result-object v8

    .line 165
    if-eqz v8, :cond_45

    .line 166
    iget v9, v8, Landroid/hardware/Camera$Size;->width:I

    iget v10, v8, Landroid/hardware/Camera$Size;->height:I

    invoke-virtual {v7, v9, v10}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V
    :try_end_45
    .catchall {:try_start_30 .. :try_end_45} :catchall_e0

    .line 169
    :cond_45
    :try_start_45
    invoke-virtual {v7}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v9

    .line 170
    if-eqz v9, :cond_54

    invoke-interface {v9, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_54

    .line 171
    invoke-virtual {v7, v0}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V
    :try_end_54
    .catchall {:try_start_45 .. :try_end_54} :catchall_55

    .line 174
    :cond_54
    goto :goto_56

    .line 173
    :catchall_55
    move-exception v0

    .line 175
    :goto_56
    :try_start_56
    invoke-virtual {v6, v7}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 176
    invoke-virtual {v1}, Landroid/view/TextureView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v5}, Lwq/facemask/SettingsPreview;->displayOrientation(Landroid/content/Context;Landroid/hardware/Camera$CameraInfo;)I

    move-result v0

    invoke-virtual {v6, v0}, Landroid/hardware/Camera;->setDisplayOrientation(I)V

    .line 177
    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    .line 178
    invoke-virtual {v6}, Landroid/hardware/Camera;->startPreview()V

    .line 179
    sput-object v6, Lwq/facemask/SettingsPreview;->camera:Landroid/hardware/Camera;

    .line 181
    invoke-virtual {v1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_7f

    .line 182
    invoke-virtual {v1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_80

    :cond_7f
    move-object v0, v2

    .line 183
    :goto_80
    if-nez v0, :cond_88

    .line 184
    invoke-static {}, Lwq/facemask/SettingsPreview;->releaseCameraAsync()V

    .line 185
    const-string v0, "camera container is missing"

    return-object v0

    .line 187
    :cond_88
    sget-object v5, Lwq/facemask/SettingsPreview;->config:Ljava/lang/String;

    sget-object v7, Lwq/facemask/SettingsPreview;->quality:Ljava/lang/String;

    invoke-static {v1, v0, v5, v7}, Lwq/facemask/LivePreview;->start(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 188
    if-eqz v0, :cond_9c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_9c

    .line 189
    invoke-static {}, Lwq/facemask/SettingsPreview;->releaseCameraAsync()V

    .line 190
    return-object v0

    .line 192
    :cond_9c
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/SettingsPreview;->liveStarted:Z

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "settings preview: camera "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 194
    if-eqz v8, :cond_d2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, v8, Landroid/hardware/Camera$Size;->width:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "x"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, v8, Landroid/hardware/Camera$Size;->height:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_d4

    :cond_d2
    const-string v1, "default"

    :goto_d4
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 193
    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_df
    .catchall {:try_start_56 .. :try_end_df} :catchall_e0

    .line 195
    return-object v3

    .line 196
    :catchall_e0
    move-exception v0

    goto :goto_e4

    :catchall_e2
    move-exception v0

    move-object v6, v2

    .line 197
    :goto_e4
    if-eqz v6, :cond_e9

    .line 198
    invoke-static {v6}, Lwq/facemask/SettingsPreview;->releaseDetached(Landroid/hardware/Camera;)V

    .line 200
    :cond_e9
    sput-object v2, Lwq/facemask/SettingsPreview;->camera:Landroid/hardware/Camera;

    .line 201
    const-string v1, "facemask-settings-preview"

    const-string v2, "open"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    nop

    .line 202
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "camera: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 151
    :cond_107
    return-object v3

    .line 145
    :cond_108
    const-string v0, "camera surface is not ready"

    return-object v0
.end method

.method private static releaseCameraAsync()V
    .registers 3

    .line 261
    sget-object v0, Lwq/facemask/SettingsPreview;->camera:Landroid/hardware/Camera;

    .line 262
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/SettingsPreview;->camera:Landroid/hardware/Camera;

    .line 263
    if-nez v0, :cond_8

    .line 264
    return-void

    .line 266
    :cond_8
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lwq/facemask/SettingsPreview$2;

    invoke-direct {v2, v0}, Lwq/facemask/SettingsPreview$2;-><init>(Landroid/hardware/Camera;)V

    const-string v0, "facemask-camera-release"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 272
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 273
    sput-object v1, Lwq/facemask/SettingsPreview;->releaseThread:Ljava/lang/Thread;

    .line 274
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 275
    return-void
.end method

.method private static releaseDetached(Landroid/hardware/Camera;)V
    .registers 2

    .line 284
    :try_start_0
    invoke-virtual {p0}, Landroid/hardware/Camera;->stopPreview()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 286
    goto :goto_5

    .line 285
    :catchall_4
    move-exception v0

    .line 288
    :goto_5
    :try_start_5
    invoke-virtual {p0}, Landroid/hardware/Camera;->release()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 290
    goto :goto_a

    .line 289
    :catchall_9
    move-exception p0

    .line 291
    :goto_a
    return-void
.end method

.method public static declared-synchronized start(Landroid/view/TextureView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-class v0, Lwq/facemask/SettingsPreview;

    monitor-enter v0

    .line 50
    :try_start_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_11

    .line 51
    const-string p0, "preview must be started on the UI thread"
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_4b

    monitor-exit v0

    return-object p0

    .line 53
    :cond_11
    :try_start_11
    invoke-static {}, Lwq/facemask/SettingsPreview;->stopLocked()V

    .line 54
    if-nez p0, :cond_1a

    .line 55
    const-string p0, "camera view is not ready"
    :try_end_18
    .catchall {:try_start_11 .. :try_end_18} :catchall_4b

    monitor-exit v0

    return-object p0

    .line 57
    :cond_1a
    :try_start_1a
    sput-object p0, Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;

    .line 58
    sput-object p1, Lwq/facemask/SettingsPreview;->config:Ljava/lang/String;

    .line 59
    sput-object p2, Lwq/facemask/SettingsPreview;->quality:Ljava/lang/String;

    .line 60
    sget p1, Lwq/facemask/SettingsPreview;->session:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lwq/facemask/SettingsPreview;->session:I

    .line 61
    invoke-virtual {p0}, Landroid/view/TextureView;->isAvailable()Z

    move-result p2

    if-eqz p2, :cond_3d

    .line 62
    invoke-static {}, Lwq/facemask/SettingsPreview;->openLocked()Ljava/lang/String;

    move-result-object p0

    .line 63
    if-eqz p0, :cond_3b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_3b

    .line 64
    invoke-static {}, Lwq/facemask/SettingsPreview;->stopLocked()V
    :try_end_3b
    .catchall {:try_start_1a .. :try_end_3b} :catchall_4b

    .line 66
    :cond_3b
    monitor-exit v0

    return-object p0

    .line 68
    :cond_3d
    :try_start_3d
    new-instance p2, Lwq/facemask/SettingsPreview$1;

    invoke-direct {p2, p0, p1}, Lwq/facemask/SettingsPreview$1;-><init>(Landroid/view/TextureView;I)V

    invoke-virtual {p0, p2}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 110
    const-string p0, ""
    :try_end_47
    .catchall {:try_start_3d .. :try_end_47} :catchall_4b

    monitor-exit v0

    return-object p0

    .line 49
    :goto_49
    :try_start_49
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_4b

    throw p0

    :catchall_4b
    move-exception p0

    goto :goto_49
.end method

.method public static declared-synchronized stop()V
    .registers 2

    const-class v0, Lwq/facemask/SettingsPreview;

    monitor-enter v0

    .line 119
    :try_start_3
    invoke-static {}, Lwq/facemask/SettingsPreview;->stopLocked()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_a

    .line 120
    monitor-exit v0

    return-void

    .line 118
    :goto_8
    :try_start_8
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_a

    throw v1

    :catchall_a
    move-exception v1

    goto :goto_8
.end method

.method private static stopLocked()V
    .registers 3

    .line 127
    sget v0, Lwq/facemask/SettingsPreview;->session:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lwq/facemask/SettingsPreview;->session:I

    .line 128
    const/4 v0, 0x0

    sput-object v0, Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;

    .line 129
    sput-object v0, Lwq/facemask/SettingsPreview;->config:Ljava/lang/String;

    .line 130
    sput-object v0, Lwq/facemask/SettingsPreview;->quality:Ljava/lang/String;

    .line 131
    sget-boolean v0, Lwq/facemask/SettingsPreview;->liveStarted:Z

    if-eqz v0, :cond_21

    .line 132
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/SettingsPreview;->liveStarted:Z

    .line 134
    :try_start_14
    invoke-static {}, Lwq/facemask/LivePreview;->stop()V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    .line 137
    goto :goto_21

    .line 135
    :catchall_18
    move-exception v0

    .line 136
    const-string v1, "facemask-settings-preview"

    const-string v2, "live preview stop"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    nop

    .line 139
    :cond_21
    :goto_21
    invoke-static {}, Lwq/facemask/SettingsPreview;->releaseCameraAsync()V

    .line 140
    return-void
.end method

.method private static waitForRelease()V
    .registers 3

    .line 295
    sget-object v0, Lwq/facemask/SettingsPreview;->releaseThread:Ljava/lang/Thread;

    .line 296
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/SettingsPreview;->releaseThread:Ljava/lang/Thread;

    .line 297
    if-eqz v0, :cond_1c

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-eq v0, v1, :cond_1c

    .line 301
    const-wide/16 v1, 0x4b0

    :try_start_f
    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_12
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_12} :catch_13

    .line 304
    goto :goto_1b

    .line 302
    :catch_13
    move-exception v0

    .line 303
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 305
    :goto_1b
    return-void

    .line 298
    :cond_1c
    return-void
.end method
