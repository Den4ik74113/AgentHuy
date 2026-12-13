.class public final Lwq/facemask/SettingsPreview;
.super Ljava/lang/Object;
.source "SettingsPreview.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "facemask-settings-preview"

.field private static camera:Landroid/hardware/Camera;

.field private static config:Ljava/lang/String;

.field private static liveStarted:Z

.field private static quality:Ljava/lang/String;

.field private static texture:Landroid/view/TextureView;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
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

    .line 116
    invoke-static {}, Lwq/facemask/SettingsPreview;->openLocked()Ljava/lang/String;

    move-result-object v0

    return-object v0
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

    .line 189
    if-eqz p0, :cond_47

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_47

    .line 192
    :cond_9
    nop

    .line 193
    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/Camera$Size;

    .line 194
    nop

    .line 195
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const v1, 0x7fffffff

    :cond_19
    :goto_19
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_20

    .line 205
    return-object v0

    .line 195
    :cond_20
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/Camera$Size;

    .line 196
    iget v3, v2, Landroid/hardware/Camera$Size;->width:I

    const/16 v4, 0x500

    if-gt v3, v4, :cond_19

    iget v3, v2, Landroid/hardware/Camera$Size;->height:I

    const/16 v4, 0x400

    if-le v3, v4, :cond_33

    .line 197
    goto :goto_19

    .line 199
    :cond_33
    iget v3, v2, Landroid/hardware/Camera$Size;->width:I

    iget v4, v2, Landroid/hardware/Camera$Size;->height:I

    mul-int v3, v3, v4

    const v4, 0x4b000

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 200
    if-ge v3, v1, :cond_19

    .line 201
    nop

    .line 202
    move-object v0, v2

    move v1, v3

    goto :goto_19

    .line 190
    :cond_47
    :goto_47
    const/4 p0, 0x0

    return-object p0
.end method

.method private static displayOrientation(Landroid/content/Context;Landroid/hardware/Camera$CameraInfo;)I
    .registers 4

    .line 209
    nop

    .line 211
    const/4 v0, 0x1

    :try_start_2
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 212
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0
    :try_end_12
    .catchall {:try_start_2 .. :try_end_12} :catchall_26

    .line 213
    if-ne p0, v0, :cond_18

    .line 214
    nop

    .line 215
    const/16 p0, 0x5a

    goto :goto_28

    :cond_18
    const/4 v1, 0x2

    if-ne p0, v1, :cond_1f

    .line 216
    nop

    .line 217
    const/16 p0, 0xb4

    goto :goto_28

    :cond_1f
    const/4 v1, 0x3

    if-ne p0, v1, :cond_27

    .line 218
    nop

    .line 220
    const/16 p0, 0x10e

    goto :goto_28

    :catchall_26
    move-exception p0

    .line 222
    :cond_27
    const/4 p0, 0x0

    :goto_28
    iget v1, p1, Landroid/hardware/Camera$CameraInfo;->facing:I

    if-ne v1, v0, :cond_36

    .line 223
    iget p1, p1, Landroid/hardware/Camera$CameraInfo;->orientation:I

    add-int/2addr p1, p0

    rem-int/lit16 p1, p1, 0x168

    .line 224
    rsub-int p0, p1, 0x168

    rem-int/lit16 p0, p0, 0x168

    return p0

    .line 226
    :cond_36
    iget p1, p1, Landroid/hardware/Camera$CameraInfo;->orientation:I

    sub-int/2addr p1, p0

    add-int/lit16 p1, p1, 0x168

    rem-int/lit16 p1, p1, 0x168

    return p1
.end method

.method private static findFrontCamera()I
    .registers 6

    .line 177
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v0

    .line 178
    new-instance v1, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v1}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 179
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_b
    if-lt v3, v0, :cond_12

    .line 185
    if-lez v0, :cond_10

    goto :goto_11

    :cond_10
    const/4 v2, -0x1

    :goto_11
    return v2

    .line 180
    :cond_12
    invoke-static {v3, v1}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 181
    iget v4, v1, Landroid/hardware/Camera$CameraInfo;->facing:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1b

    .line 182
    return v3

    .line 179
    :cond_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_b
.end method

.method private static openLocked()Ljava/lang/String;
    .registers 10

    .line 117
    const-string v0, "continuous-video"

    sget-object v1, Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;

    .line 118
    if-eqz v1, :cond_fa

    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v2

    if-nez v2, :cond_e

    goto/16 :goto_fa

    .line 121
    :cond_e
    nop

    .line 123
    const/4 v2, 0x0

    :try_start_10
    invoke-static {}, Lwq/facemask/SettingsPreview;->findFrontCamera()I

    move-result v3
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_d7

    .line 124
    if-gez v3, :cond_19

    .line 125
    const-string v0, "front camera not found"

    return-object v0

    .line 127
    :cond_19
    :try_start_19
    new-instance v4, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v4}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 128
    invoke-static {v3, v4}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 129
    invoke-static {v3}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v5
    :try_end_25
    .catchall {:try_start_19 .. :try_end_25} :catchall_d7

    .line 130
    :try_start_25
    invoke-virtual {v5}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v6

    .line 131
    invoke-virtual {v6}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewSizes()Ljava/util/List;

    move-result-object v7

    invoke-static {v7}, Lwq/facemask/SettingsPreview;->chooseSize(Ljava/util/List;)Landroid/hardware/Camera$Size;

    move-result-object v7

    .line 132
    if-eqz v7, :cond_3a

    .line 133
    iget v8, v7, Landroid/hardware/Camera$Size;->width:I

    iget v9, v7, Landroid/hardware/Camera$Size;->height:I

    invoke-virtual {v6, v8, v9}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V
    :try_end_3a
    .catchall {:try_start_25 .. :try_end_3a} :catchall_d5

    .line 136
    :cond_3a
    :try_start_3a
    invoke-virtual {v6}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v8

    .line 137
    if-eqz v8, :cond_4c

    invoke-interface {v8, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4c

    .line 138
    invoke-virtual {v6, v0}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V
    :try_end_49
    .catchall {:try_start_3a .. :try_end_49} :catchall_4a

    goto :goto_4b

    .line 140
    :catchall_4a
    move-exception v0

    :goto_4b
    nop

    .line 142
    :cond_4c
    :try_start_4c
    invoke-virtual {v5, v6}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 143
    invoke-virtual {v1}, Landroid/view/TextureView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v4}, Lwq/facemask/SettingsPreview;->displayOrientation(Landroid/content/Context;Landroid/hardware/Camera$CameraInfo;)I

    move-result v0

    invoke-virtual {v5, v0}, Landroid/hardware/Camera;->setDisplayOrientation(I)V

    .line 144
    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    .line 145
    invoke-virtual {v5}, Landroid/hardware/Camera;->startPreview()V

    .line 146
    sput-object v5, Lwq/facemask/SettingsPreview;->camera:Landroid/hardware/Camera;

    .line 148
    invoke-virtual {v1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_75

    .line 149
    invoke-virtual {v1}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_76

    :cond_75
    move-object v0, v2

    .line 148
    :goto_76
    nop

    .line 150
    if-nez v0, :cond_7f

    .line 151
    invoke-static {}, Lwq/facemask/SettingsPreview;->releaseCamera()V
    :try_end_7c
    .catchall {:try_start_4c .. :try_end_7c} :catchall_d5

    .line 152
    const-string v0, "camera container is missing"

    return-object v0

    .line 154
    :cond_7f
    :try_start_7f
    sget-object v4, Lwq/facemask/SettingsPreview;->config:Ljava/lang/String;

    sget-object v6, Lwq/facemask/SettingsPreview;->quality:Ljava/lang/String;

    invoke-static {v1, v0, v4, v6}, Lwq/facemask/LivePreview;->start(Landroid/view/TextureView;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 155
    if-eqz v0, :cond_93

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_93

    .line 156
    invoke-static {}, Lwq/facemask/SettingsPreview;->releaseCamera()V

    .line 157
    return-object v0

    .line 159
    :cond_93
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/SettingsPreview;->liveStarted:Z

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "settings preview: camera "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 161
    if-eqz v7, :cond_c5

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

    goto :goto_c7

    :cond_c5
    const-string v1, "default"

    :goto_c7
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 160
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V
    :try_end_d2
    .catchall {:try_start_7f .. :try_end_d2} :catchall_d5

    .line 162
    const-string v0, ""

    return-object v0

    .line 163
    :catchall_d5
    move-exception v0

    goto :goto_d9

    :catchall_d7
    move-exception v0

    move-object v5, v2

    .line 164
    :goto_d9
    if-eqz v5, :cond_e1

    .line 166
    :try_start_db
    invoke-virtual {v5}, Landroid/hardware/Camera;->release()V
    :try_end_de
    .catchall {:try_start_db .. :try_end_de} :catchall_df

    .line 167
    :goto_de
    goto :goto_e1

    :catchall_df
    move-exception v1

    goto :goto_de

    .line 170
    :cond_e1
    :goto_e1
    sput-object v2, Lwq/facemask/SettingsPreview;->camera:Landroid/hardware/Camera;

    .line 171
    const-string v1, "facemask-settings-preview"

    const-string v2, "open"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 172
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "camera: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 119
    :cond_fa
    :goto_fa
    const-string v0, "camera surface is not ready"

    return-object v0
.end method

.method private static releaseCamera()V
    .registers 2

    .line 230
    sget-object v0, Lwq/facemask/SettingsPreview;->camera:Landroid/hardware/Camera;

    .line 231
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/SettingsPreview;->camera:Landroid/hardware/Camera;

    .line 232
    if-nez v0, :cond_8

    .line 233
    return-void

    .line 236
    :cond_8
    :try_start_8
    invoke-virtual {v0}, Landroid/hardware/Camera;->stopPreview()V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    .line 237
    :goto_b
    goto :goto_e

    :catchall_c
    move-exception v1

    goto :goto_b

    .line 240
    :goto_e
    :try_start_e
    invoke-virtual {v0}, Landroid/hardware/Camera;->release()V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_12

    .line 241
    :goto_11
    goto :goto_14

    :catchall_12
    move-exception v0

    goto :goto_11

    .line 243
    :goto_14
    return-void
.end method

.method public static declared-synchronized start(Landroid/view/TextureView;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-class v0, Lwq/facemask/SettingsPreview;

    monitor-enter v0

    .line 40
    :try_start_3
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_11

    .line 41
    const-string p0, "preview must be started on the UI thread"
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_43

    monitor-exit v0

    return-object p0

    .line 43
    :cond_11
    :try_start_11
    invoke-static {}, Lwq/facemask/SettingsPreview;->stopLocked()V

    .line 44
    if-nez p0, :cond_1a

    .line 45
    const-string p0, "camera view is not ready"
    :try_end_18
    .catchall {:try_start_11 .. :try_end_18} :catchall_43

    monitor-exit v0

    return-object p0

    .line 47
    :cond_1a
    :try_start_1a
    sput-object p0, Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;

    .line 48
    sput-object p1, Lwq/facemask/SettingsPreview;->config:Ljava/lang/String;

    .line 49
    sput-object p2, Lwq/facemask/SettingsPreview;->quality:Ljava/lang/String;

    .line 50
    invoke-virtual {p0}, Landroid/view/TextureView;->isAvailable()Z

    move-result p1

    if-eqz p1, :cond_37

    .line 51
    invoke-static {}, Lwq/facemask/SettingsPreview;->openLocked()Ljava/lang/String;

    move-result-object p0

    .line 52
    if-eqz p0, :cond_35

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_35

    .line 53
    invoke-static {}, Lwq/facemask/SettingsPreview;->stopLocked()V
    :try_end_35
    .catchall {:try_start_1a .. :try_end_35} :catchall_43

    .line 55
    :cond_35
    monitor-exit v0

    return-object p0

    .line 57
    :cond_37
    :try_start_37
    new-instance p1, Lwq/facemask/SettingsPreview$1;

    invoke-direct {p1, p0}, Lwq/facemask/SettingsPreview$1;-><init>(Landroid/view/TextureView;)V

    invoke-virtual {p0, p1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 87
    const-string p0, ""
    :try_end_41
    .catchall {:try_start_37 .. :try_end_41} :catchall_43

    monitor-exit v0

    return-object p0

    .line 39
    :catchall_43
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized stop()V
    .registers 2

    const-class v0, Lwq/facemask/SettingsPreview;

    monitor-enter v0

    .line 91
    :try_start_3
    invoke-static {}, Lwq/facemask/SettingsPreview;->stopLocked()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 92
    monitor-exit v0

    return-void

    .line 90
    :catchall_8
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static stopLocked()V
    .registers 3

    .line 95
    sget-object v0, Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;

    .line 96
    const/4 v1, 0x0

    sput-object v1, Lwq/facemask/SettingsPreview;->texture:Landroid/view/TextureView;

    .line 97
    sput-object v1, Lwq/facemask/SettingsPreview;->config:Ljava/lang/String;

    .line 98
    sput-object v1, Lwq/facemask/SettingsPreview;->quality:Ljava/lang/String;

    .line 99
    if-eqz v0, :cond_11

    .line 101
    :try_start_b
    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_f

    .line 102
    :goto_e
    goto :goto_11

    :catchall_f
    move-exception v0

    goto :goto_e

    .line 105
    :cond_11
    :goto_11
    sget-boolean v0, Lwq/facemask/SettingsPreview;->liveStarted:Z

    if-eqz v0, :cond_24

    .line 106
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/SettingsPreview;->liveStarted:Z

    .line 108
    :try_start_18
    invoke-static {}, Lwq/facemask/LivePreview;->stop()V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_1c

    .line 109
    goto :goto_24

    :catchall_1c
    move-exception v0

    .line 110
    const-string v1, "facemask-settings-preview"

    const-string v2, "live preview stop"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 113
    :cond_24
    :goto_24
    invoke-static {}, Lwq/facemask/SettingsPreview;->releaseCamera()V

    .line 114
    return-void
.end method
