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

.field private static texture:Landroid/view/TextureView;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    return-void
.end method

.method static synthetic access$0()Landroid/view/TextureView;
    .registers 1

    .line 30
    sget-object v0, Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;

    return-object v0
.end method

.method static synthetic access$1()Ljava/lang/String;
    .registers 1

    .line 121
    invoke-static {}, Lwq/facemask/SettingsPreview;->openLocked()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2(Landroid/hardware/Camera;)V
    .registers 1

    .line 255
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

    .line 192
    if-eqz p0, :cond_47

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_47

    .line 195
    :cond_9
    nop

    .line 196
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/Camera$Size;

    .line 197
    nop

    .line 198
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const v1, 0x7fffffff

    :cond_19
    :goto_19
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_20

    .line 208
    return-object v0

    .line 198
    :cond_20
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/Camera$Size;

    .line 199
    iget v3, v2, Landroid/hardware/Camera$Size;->width:I

    const/16 v4, 0x500

    if-gt v3, v4, :cond_19

    iget v3, v2, Landroid/hardware/Camera$Size;->height:I

    const/16 v4, 0x400

    if-le v3, v4, :cond_33

    .line 200
    goto :goto_19

    .line 202
    :cond_33
    iget v3, v2, Landroid/hardware/Camera$Size;->width:I

    iget v4, v2, Landroid/hardware/Camera$Size;->height:I

    mul-int v3, v3, v4

    const v4, 0x4b000

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 203
    if-ge v3, v1, :cond_19

    .line 204
    nop

    .line 205
    move-object v0, v2

    move v1, v3

    goto :goto_19

    .line 193
    :cond_47
    :goto_47
    const/4 p0, 0x0

    return-object p0
.end method

.method private static displayOrientation(Landroid/content/Context;Landroid/hardware/Camera$CameraInfo;)I
    .registers 4

    .line 212
    nop

    .line 214
    const/4 v0, 0x1

    :try_start_2
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 215
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0
    :try_end_12
    .catchall {:try_start_2 .. :try_end_12} :catchall_26

    .line 216
    if-ne p0, v0, :cond_18

    .line 217
    nop

    .line 218
    const/16 p0, 0x5a

    goto :goto_28

    :cond_18
    const/4 v1, 0x2

    if-ne p0, v1, :cond_1f

    .line 219
    nop

    .line 220
    const/16 p0, 0xb4

    goto :goto_28

    :cond_1f
    const/4 v1, 0x3

    if-ne p0, v1, :cond_27

    .line 221
    nop

    .line 223
    const/16 p0, 0x10e

    goto :goto_28

    :catchall_26
    move-exception p0

    .line 225
    :cond_27
    const/4 p0, 0x0

    :goto_28
    iget v1, p1, Landroid/hardware/Camera$CameraInfo;->facing:I

    if-ne v1, v0, :cond_36

    .line 226
    iget p1, p1, Landroid/hardware/Camera$CameraInfo;->orientation:I

    add-int/2addr p1, p0

    rem-int/lit16 p1, p1, 0x168

    .line 227
    rsub-int p0, p1, 0x168

    rem-int/lit16 p0, p0, 0x168

    return p0

    .line 229
    :cond_36
    iget p1, p1, Landroid/hardware/Camera$CameraInfo;->orientation:I

    sub-int/2addr p1, p0

    add-int/lit16 p1, p1, 0x168

    rem-int/lit16 p1, p1, 0x168

    return p1
.end method

.method private static findFrontCamera()I
    .registers 6

    .line 180
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v0

    .line 181
    new-instance v1, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v1}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 182
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_b
    if-lt v3, v0, :cond_12

    .line 188
    if-lez v0, :cond_10

    goto :goto_11

    :cond_10
    const/4 v2, -0x1

    :goto_11
    return v2

    .line 183
    :cond_12
    invoke-static {v3, v1}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 184
    iget v4, v1, Landroid/hardware/Camera$CameraInfo;->facing:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1b

    .line 185
    return v3

    .line 182
    :cond_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_b
.end method

.method private static openLocked()Ljava/lang/String;
    .registers 10

    .line 122
    const-string v0, "continuous-video"

    sget-object v1, Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;

    .line 123
    if-eqz v1, :cond_fa

    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v2

    if-nez v2, :cond_e

    goto/16 :goto_fa

    .line 126
    :cond_e
    invoke-static {}, Lwq/facemask/SettingsPreview;->waitForRelease()V

    .line 127
    nop

    .line 129
    const/4 v2, 0x0

    :try_start_13
    invoke-static {}, Lwq/facemask/SettingsPreview;->findFrontCamera()I

    move-result v3
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_da

    .line 130
    if-gez v3, :cond_1c

    .line 131
    const-string v0, "front camera not found"

    return-object v0

    .line 133
    :cond_1c
    :try_start_1c
    new-instance v4, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v4}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 134
    invoke-static {v3, v4}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 135
    invoke-static {v3}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v5
    :try_end_28
    .catchall {:try_start_1c .. :try_end_28} :catchall_da

    .line 136
    :try_start_28
    invoke-virtual {v5}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v6

    .line 137
    invoke-virtual {v6}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewSizes()Ljava/util/List;

    move-result-object v7

    invoke-static {v7}, Lwq/facemask/SettingsPreview;->chooseSize(Ljava/util/List;)Landroid/hardware/Camera$Size;

    move-result-object v7

    .line 138
    if-eqz v7, :cond_3d

    .line 139
    iget v8, v7, Landroid/hardware/Camera$Size;->width:I

    iget v9, v7, Landroid/hardware/Camera$Size;->height:I

    invoke-virtual {v6, v8, v9}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V
    :try_end_3d
    .catchall {:try_start_28 .. :try_end_3d} :catchall_d8

    .line 142
    :cond_3d
    :try_start_3d
    invoke-virtual {v6}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v8

    .line 143
    if-eqz v8, :cond_4f

    invoke-interface {v8, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4f

    .line 144
    invoke-virtual {v6, v0}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V
    :try_end_4c
    .catchall {:try_start_3d .. :try_end_4c} :catchall_4d

    goto :goto_4e

    .line 146
    :catchall_4d
    move-exception v0

    :goto_4e
    nop

    .line 148
    :cond_4f
    :try_start_4f
    invoke-virtual {v5, v6}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 149
    invoke-virtual {v1}, Landroid/view/TextureView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v4}, Lwq/facemask/SettingsPreview;->displayOrientation(Landroid/content/Context;Landroid/hardware/Camera$CameraInfo;)I

    move-result v0

    invoke-virtual {v5, v0}, Landroid/hardware/Camera;->setDisplayOrientation(I)V

    .line 150
    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    .line 151
    invoke-virtual {v5}, Landroid/hardware/Camera;->startPreview()V

    .line 152
    sput-object v5, Lwq/facemask/SettingsPreview;->camera:Landroid/hardware/Camera;

    .line 154
    invoke-virtual {v1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_78

    .line 155
    invoke-virtual {v1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_79

    :cond_78
    move-object v0, v2

    .line 154
    :goto_79
    nop

    .line 156
    if-nez v0, :cond_82

    .line 157
    invoke-static {}, Lwq/facemask/SettingsPreview;->releaseCameraAsync()V
    :try_end_7f
    .catchall {:try_start_4f .. :try_end_7f} :catchall_d8

    .line 158
    const-string v0, "camera container is missing"

    return-object v0

    .line 160
    :cond_82
    :try_start_82
    sget-object v4, Lwq/facemask/SettingsPreview;->config:Ljava/lang/String;

    sget-object v6, Lwq/facemask/SettingsPreview;->quality:Ljava/lang/String;

    invoke-static {v1, v0, v4, v6}, Lwq/facemask/LivePreview;->start(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 161
    if-eqz v0, :cond_96

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_96

    .line 162
    invoke-static {}, Lwq/facemask/SettingsPreview;->releaseCameraAsync()V

    .line 163
    return-object v0

    .line 165
    :cond_96
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/SettingsPreview;->liveStarted:Z

    .line 166
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "settings preview: camera "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 167
    if-eqz v7, :cond_c8

    new-instance v1, Ljava/lang/StringBuilder;

    iget v3, v7, Landroid/hardware/Camera$Size;->width:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "x"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, v7, Landroid/hardware/Camera$Size;->height:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_ca

    :cond_c8
    const-string v1, "default"

    :goto_ca
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 166
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_d5
    .catchall {:try_start_82 .. :try_end_d5} :catchall_d8

    .line 168
    const-string v0, ""

    return-object v0

    .line 169
    :catchall_d8
    move-exception v0

    goto :goto_dc

    :catchall_da
    move-exception v0

    move-object v5, v2

    .line 170
    :goto_dc
    if-eqz v5, :cond_e1

    .line 171
    invoke-static {v5}, Lwq/facemask/SettingsPreview;->releaseDetached(Landroid/hardware/Camera;)V

    .line 173
    :cond_e1
    sput-object v2, Lwq/facemask/SettingsPreview;->camera:Landroid/hardware/Camera;

    .line 174
    const-string v1, "facemask-settings-preview"

    const-string v2, "open"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 175
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "camera: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 124
    :cond_fa
    :goto_fa
    const-string v0, "camera surface is not ready"

    return-object v0
.end method

.method private static releaseCameraAsync()V
    .registers 3

    .line 234
    sget-object v0, Lwq/facemask/SettingsPreview;->camera:Landroid/hardware/Camera;

    .line 235
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/SettingsPreview;->camera:Landroid/hardware/Camera;

    .line 236
    if-nez v0, :cond_8

    .line 237
    return-void

    .line 239
    :cond_8
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lwq/facemask/SettingsPreview$2;

    invoke-direct {v2, v0}, Lwq/facemask/SettingsPreview$2;-><init>(Landroid/hardware/Camera;)V

    .line 244
    nop

    .line 239
    const-string v0, "facemask-camera-release"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 245
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 246
    sput-object v1, Lwq/facemask/SettingsPreview;->releaseThread:Ljava/lang/Thread;

    .line 247
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 248
    return-void
.end method

.method private static releaseDetached(Landroid/hardware/Camera;)V
    .registers 2

    .line 257
    :try_start_0
    invoke-virtual {p0}, Landroid/hardware/Camera;->stopPreview()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 258
    :goto_3
    goto :goto_6

    :catchall_4
    move-exception v0

    goto :goto_3

    .line 261
    :goto_6
    :try_start_6
    invoke-virtual {p0}, Landroid/hardware/Camera;->release()V
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_a

    .line 262
    :goto_9
    goto :goto_c

    :catchall_a
    move-exception p0

    goto :goto_9

    .line 264
    :goto_c
    return-void
.end method

.method public static declared-synchronized start(Landroid/view/TextureView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-class v0, Lwq/facemask/SettingsPreview;

    monitor-enter v0

    .line 45
    :try_start_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_11

    .line 46
    const-string p0, "preview must be started on the UI thread"
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_43

    monitor-exit v0

    return-object p0

    .line 48
    :cond_11
    :try_start_11
    invoke-static {}, Lwq/facemask/SettingsPreview;->stopLocked()V

    .line 49
    if-nez p0, :cond_1a

    .line 50
    const-string p0, "camera view is not ready"
    :try_end_18
    .catchall {:try_start_11 .. :try_end_18} :catchall_43

    monitor-exit v0

    return-object p0

    .line 52
    :cond_1a
    :try_start_1a
    sput-object p0, Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;

    .line 53
    sput-object p1, Lwq/facemask/SettingsPreview;->config:Ljava/lang/String;

    .line 54
    sput-object p2, Lwq/facemask/SettingsPreview;->quality:Ljava/lang/String;

    .line 55
    invoke-virtual {p0}, Landroid/view/TextureView;->isAvailable()Z

    move-result p1

    if-eqz p1, :cond_37

    .line 56
    invoke-static {}, Lwq/facemask/SettingsPreview;->openLocked()Ljava/lang/String;

    move-result-object p0

    .line 57
    if-eqz p0, :cond_35

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_35

    .line 58
    invoke-static {}, Lwq/facemask/SettingsPreview;->stopLocked()V
    :try_end_35
    .catchall {:try_start_1a .. :try_end_35} :catchall_43

    .line 60
    :cond_35
    monitor-exit v0

    return-object p0

    .line 62
    :cond_37
    :try_start_37
    new-instance p1, Lwq/facemask/SettingsPreview$1;

    invoke-direct {p1, p0}, Lwq/facemask/SettingsPreview$1;-><init>(Landroid/view/TextureView;)V

    invoke-virtual {p0, p1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 92
    const-string p0, ""
    :try_end_41
    .catchall {:try_start_37 .. :try_end_41} :catchall_43

    monitor-exit v0

    return-object p0

    .line 44
    :catchall_43
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized stop()V
    .registers 2

    const-class v0, Lwq/facemask/SettingsPreview;

    monitor-enter v0

    .line 96
    :try_start_3
    invoke-static {}, Lwq/facemask/SettingsPreview;->stopLocked()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 97
    monitor-exit v0

    return-void

    .line 95
    :catchall_8
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static stopLocked()V
    .registers 3

    .line 100
    sget-object v0, Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;

    .line 101
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;

    .line 102
    sput-object v1, Lwq/facemask/SettingsPreview;->config:Ljava/lang/String;

    .line 103
    sput-object v1, Lwq/facemask/SettingsPreview;->quality:Ljava/lang/String;

    .line 104
    if-eqz v0, :cond_11

    .line 106
    :try_start_b
    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_f

    .line 107
    :goto_e
    goto :goto_11

    :catchall_f
    move-exception v0

    goto :goto_e

    .line 110
    :cond_11
    :goto_11
    sget-boolean v0, Lwq/facemask/SettingsPreview;->liveStarted:Z

    if-eqz v0, :cond_24

    .line 111
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/SettingsPreview;->liveStarted:Z

    .line 113
    :try_start_18
    invoke-static {}, Lwq/facemask/LivePreview;->stop()V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_1c

    .line 114
    goto :goto_24

    :catchall_1c
    move-exception v0

    .line 115
    const-string v1, "facemask-settings-preview"

    const-string v2, "live preview stop"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 118
    :cond_24
    :goto_24
    invoke-static {}, Lwq/facemask/SettingsPreview;->releaseCameraAsync()V

    .line 119
    return-void
.end method

.method private static waitForRelease()V
    .registers 3

    .line 268
    sget-object v0, Lwq/facemask/SettingsPreview;->releaseThread:Ljava/lang/Thread;

    .line 269
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/SettingsPreview;->releaseThread:Ljava/lang/Thread;

    .line 270
    if-eqz v0, :cond_1d

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_e

    goto :goto_1d

    .line 274
    :cond_e
    const-wide/16 v1, 0x4b0

    :try_start_10
    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_13
    .catch Ljava/lang/InterruptedException; {:try_start_10 .. :try_end_13} :catch_14

    .line 275
    goto :goto_1c

    :catch_14
    move-exception v0

    .line 276
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 278
    :goto_1c
    return-void

    .line 271
    :cond_1d
    :goto_1d
    return-void
.end method
