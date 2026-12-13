.class public final Lwq/facemask/EncoderMaskOverlay;
.super Ljava/lang/Object;
.source "EncoderMaskOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwq/facemask/EncoderMaskOverlay$Capture;,
        Lwq/facemask/EncoderMaskOverlay$Worker;
    }
.end annotation


# static fields
.field private static final CAP_FRAGMENT:Ljava/lang/String; = "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES uTex;\nvarying vec2 vUv;\nvoid main() {\n  gl_FragColor = texture2D(uTex, vUv);\n}\n"

.field private static final CAP_LOCK:Ljava/lang/Object;

.field private static final CAP_VERTEX:Ljava/lang/String; = "attribute vec3 aPos;\nattribute vec2 aUv;\nuniform mat4 uMvp;\nuniform mat4 uSt;\nvarying vec2 vUv;\nvoid main() {\n  vec4 t = uSt * vec4(aUv, 0.0, 1.0);\n  vUv = t.xy;\n  gl_Position = uMvp * vec4(aPos, 1.0);\n}\n"

.field private static final DEFAULT_CAPTURE_POOL:I = 0x3

.field private static final DEFAULT_CAPTURE_SIZE:I = 0xe0

.field private static final DEFAULT_UV:[F

.field private static final FRAGMENT:Ljava/lang/String; = "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

.field private static final FRAME_MS:J = 0x21L

.field private static final IDENTITY4:[F

.field private static final LOCK:Ljava/lang/Object;

.field private static final VERTEX:Ljava/lang/String; = "attribute vec2 aPos;\nuniform mat3 uWarp;\nvarying vec2 vUv;\nvoid main() {\n  vec2 q = vec2(aPos.x * 0.5 + 0.5, 0.5 - aPos.y * 0.5);\n  vec2 p = (uWarp * vec3(q, 1.0)).xy;\n  vUv = vec2(p.x, p.y);\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

.field private static aPos:I

.field private static volatile cameraAllowed:Z

.field private static capFbo:I

.field private static capMvp:I

.field private static capMvpData:[F

.field private static capPos:I

.field private static capProgram:I

.field private static capQuad:Ljava/nio/FloatBuffer;

.field private static capSt:I

.field private static capStData:[F

.field private static capTex:I

.field private static capTexture:I

.field private static capUv:I

.field private static capUvBuffer:Ljava/nio/FloatBuffer;

.field private static captureCursor:I

.field private static captureFailures:I

.field private static volatile captureReady:Z

.field private static captureSize:I

.field private static volatile capturedFrames:J

.field private static captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

.field private static final drawPose:[F

.field private static volatile drawnFrames:J

.field private static volatile droppedCaptures:J

.field private static volatile emptyPoses:J

.field private static volatile enabled:Z

.field private static volatile encoderTracking:Z

.field private static volatile error:Ljava/lang/String;

.field private static fMvpMatrix:Ljava/lang/reflect/Field;

.field private static fStMatrix:Ljava/lang/reflect/Field;

.field private static fTextureCoords:Ljava/lang/reflect/Field;

.field private static fTextureId:Ljava/lang/reflect/Field;

.field private static volatile generation:I

.field private static volatile headless:Z

.field private static lastCaptureError:Ljava/lang/String;

.field private static volatile lastCaptureMs:J

.field private static volatile lastDrawMs:I

.field private static volatile lastRenderMs:I

.field private static volatile latestFrameMs:J

.field private static volatile processedFrames:J

.field private static program:I

.field private static quad:Ljava/nio/FloatBuffer;

.field private static ready:Ljava/nio/ByteBuffer;

.field private static readyAlpha:F

.field private static final readyPose:[F

.field private static readyVersion:I

.field private static readyVisible:Z

.field private static renderIntervalMs:I

.field private static volatile renderedPoses:J

.field private static volatile skipFrames:I

.field private static snapshotClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static volatile statsStartMs:J

.field private static texAllocated:Z

.field private static texSize:I

.field private static texture:I

.field private static trackEvery:I

.field private static uAlpha:I

.field private static uTex:I

.field private static uWarp:I

.field private static uploadedAlpha:F

.field private static final uploadedPose:[F

.field private static uploadedVersion:I

.field private static uploadedVisible:Z

.field private static videoH:I

.field private static videoW:I

.field private static volatile visiblePoses:J

.field private static volatile wantCapture:Z

.field private static final warp:[F

.field private static volatile worker:Lwq/facemask/EncoderMaskOverlay$Worker;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 32
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    .line 33
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    .line 102
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 103
    const-string v1, ""

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 115
    const/4 v2, -0x1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 118
    const/4 v3, 0x7

    new-array v4, v3, [F

    sput-object v4, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    .line 119
    new-array v4, v3, [F

    sput-object v4, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    .line 120
    const/16 v4, 0x9

    new-array v4, v4, [F

    sput-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    .line 129
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 153
    nop

    .line 154
    nop

    .line 155
    nop

    .line 156
    nop

    .line 157
    const/16 v0, 0x10

    new-array v0, v0, [F

    fill-array-data v0, :array_48

    .line 153
    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->IDENTITY4:[F

    .line 158
    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_6c

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->DEFAULT_UV:[F

    .line 160
    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->lastCaptureError:Ljava/lang/String;

    .line 174
    sput v2, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 177
    new-array v0, v3, [F

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    .line 912
    return-void

    :array_48
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_6c
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    return-void
.end method

.method static synthetic access$0()I
    .registers 1

    .line 104
    sget v0, Lwq/facemask/EncoderMaskOverlay;->generation:I

    return v0
.end method

.method static synthetic access$1(Z)V
    .registers 1

    .line 126
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    return-void
.end method

.method static synthetic access$10()J
    .registers 2

    .line 170
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    return-wide v0
.end method

.method static synthetic access$11(J)V
    .registers 2

    .line 170
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    return-void
.end method

.method static synthetic access$12()J
    .registers 2

    .line 147
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    return-wide v0
.end method

.method static synthetic access$13(Ljava/nio/ByteBuffer;I)V
    .registers 2

    .line 1563
    invoke-static {p0, p1}, Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method static synthetic access$14(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 5

    .line 1146
    invoke-static {p0, p1, p2, p3, p4}, Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V

    return-void
.end method

.method static synthetic access$15(J)V
    .registers 2

    .line 165
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    return-void
.end method

.method static synthetic access$16()I
    .registers 1

    .line 166
    sget v0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return v0
.end method

.method static synthetic access$17(I)V
    .registers 1

    .line 166
    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return-void
.end method

.method static synthetic access$18(J)V
    .registers 2

    .line 163
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    return-void
.end method

.method static synthetic access$19(J)V
    .registers 2

    .line 164
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    return-void
.end method

.method static synthetic access$2(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 3

    .line 617
    invoke-static {p0, p1, p2}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$20()J
    .registers 2

    .line 168
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    return-wide v0
.end method

.method static synthetic access$21()J
    .registers 2

    .line 162
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    return-wide v0
.end method

.method static synthetic access$22(Ljava/lang/String;)V
    .registers 1

    .line 103
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$23()Ljava/lang/String;
    .registers 1

    .line 103
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$24(Z)V
    .registers 1

    .line 95
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return-void
.end method

.method static synthetic access$25(Z)V
    .registers 1

    .line 125
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    return-void
.end method

.method static synthetic access$26()Ljava/lang/Object;
    .registers 1

    .line 33
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$3(Z)V
    .registers 1

    .line 127
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->encoderTracking:Z

    return-void
.end method

.method static synthetic access$4(Z)V
    .registers 1

    .line 129
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    return-void
.end method

.method static synthetic access$5()Z
    .registers 1

    .line 102
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    return v0
.end method

.method static synthetic access$6(J)Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 2

    .line 1511
    invoke-static {p0, p1}, Lwq/facemask/EncoderMaskOverlay;->takeCapture(J)Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$7(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    .registers 1

    .line 1554
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    return-void
.end method

.method static synthetic access$8()Z
    .registers 1

    .line 126
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    return v0
.end method

.method static synthetic access$9([III[III)V
    .registers 6

    .line 1125
    invoke-static/range {p0 .. p5}, Lwq/facemask/EncoderMaskOverlay;->scaleRgba([III[III)V

    return-void
.end method

.method private static bindTextureUnit0()[I
    .registers 3

    .line 990
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 991
    const v1, 0x84e0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 992
    const v1, 0x84c0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 993
    const v1, 0x8069

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 994
    return-object v0
.end method

.method private static capture(Ljava/lang/Object;)V
    .registers 9

    .line 766
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 767
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 768
    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-eqz v2, :cond_bf

    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    if-eqz v2, :cond_bf

    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-eqz v2, :cond_bf

    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    if-nez v2, :cond_18

    goto/16 :goto_bf

    .line 771
    :cond_18
    sget v2, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    const/4 v3, 0x1

    if-lez v2, :cond_23

    .line 772
    sget p0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    sub-int/2addr p0, v3

    sput p0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 773
    return-void

    .line 775
    :cond_23
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->reserveCapture()Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object v2

    .line 776
    const-wide/16 v4, 0x1

    if-nez v2, :cond_31

    .line 777
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    add-long/2addr v0, v4

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    .line 778
    return-void

    .line 783
    :cond_31
    const/4 v6, 0x0

    sput-boolean v6, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 784
    nop

    .line 786
    :try_start_35
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->readSnapshot(Ljava/lang/Object;)I

    move-result p0

    .line 787
    if-gtz p0, :cond_4d

    .line 788
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z
    :try_end_3d
    .catchall {:try_start_35 .. :try_end_3d} :catchall_81

    .line 815
    nop

    .line 816
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 817
    :try_start_41
    iput v6, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 818
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 816
    monitor-exit p0

    .line 789
    return-void

    .line 816
    :catchall_4a
    move-exception v0

    monitor-exit p0
    :try_end_4c
    .catchall {:try_start_41 .. :try_end_4c} :catchall_4a

    throw v0

    .line 791
    :cond_4d
    :try_start_4d
    iget-object v7, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v7, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v7

    check-cast v7, Ljava/nio/ByteBuffer;

    .line 792
    iget-object v7, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {p0, v7}, Lwq/facemask/EncoderMaskOverlay;->drawCapture(ILjava/nio/ByteBuffer;)V

    .line 793
    iput-wide v0, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    .line 794
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->lastCaptureMs:J

    .line 795
    sget p0, Lwq/facemask/EncoderMaskOverlay;->trackEvery:I

    sub-int/2addr p0, v3

    sput p0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 796
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    add-long/2addr v0, v4

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    .line 797
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_6b
    .catchall {:try_start_4d .. :try_end_6b} :catchall_81

    .line 798
    const/4 v0, 0x2

    :try_start_6c
    iput v0, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I
    :try_end_6e
    .catchall {:try_start_6c .. :try_end_6e} :catchall_79

    .line 799
    nop

    .line 800
    :try_start_6f
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 797
    monitor-exit p0
    :try_end_75
    .catchall {:try_start_6f .. :try_end_75} :catchall_76

    .line 815
    goto :goto_ab

    .line 797
    :catchall_76
    move-exception v0

    const/4 v1, 0x1

    goto :goto_7b

    :catchall_79
    move-exception v0

    const/4 v1, 0x0

    :goto_7b
    :try_start_7b
    monitor-exit p0
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_7f

    :try_start_7c
    throw v0
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_7d

    .line 802
    :catchall_7d
    move-exception p0

    goto :goto_83

    .line 797
    :catchall_7f
    move-exception v0

    goto :goto_7b

    .line 802
    :catchall_81
    move-exception p0

    const/4 v1, 0x0

    .line 807
    :goto_83
    :try_start_83
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureFailures:I

    add-int/2addr v0, v3

    sput v0, Lwq/facemask/EncoderMaskOverlay;->captureFailures:I

    .line 808
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->lastCaptureError:Ljava/lang/String;

    .line 809
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureFailures:I

    const/16 v4, 0x8

    if-lt v0, v4, :cond_98

    .line 810
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->failHeadless(Ljava/lang/Throwable;)V

    .line 811
    goto :goto_9a

    .line 812
    :cond_98
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z
    :try_end_9a
    .catchall {:try_start_83 .. :try_end_9a} :catchall_ac

    .line 815
    :goto_9a
    if-nez v1, :cond_ab

    .line 816
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 817
    :try_start_9f
    iput v6, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 818
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 816
    monitor-exit p0

    goto :goto_ab

    :catchall_a8
    move-exception v0

    monitor-exit p0
    :try_end_aa
    .catchall {:try_start_9f .. :try_end_aa} :catchall_a8

    throw v0

    .line 822
    :cond_ab
    :goto_ab
    return-void

    .line 814
    :catchall_ac
    move-exception p0

    .line 815
    if-nez v1, :cond_be

    .line 816
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 817
    :try_start_b2
    iput v6, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 818
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 816
    monitor-exit v0

    goto :goto_be

    :catchall_bb
    move-exception p0

    monitor-exit v0
    :try_end_bd
    .catchall {:try_start_b2 .. :try_end_bd} :catchall_bb

    throw p0

    .line 821
    :cond_be
    :goto_be
    throw p0

    .line 769
    :cond_bf
    :goto_bf
    return-void
.end method

.method private static cfgInt(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 7

    .line 618
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 620
    :try_start_13
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 621
    array-length v0, p0

    const/4 v1, 0x0

    :goto_1b
    if-lt v1, v0, :cond_1e

    .line 627
    goto :goto_40

    .line 621
    :cond_1e
    aget-object v2, p0, v1

    .line 622
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 623
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 624
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_3a
    .catchall {:try_start_13 .. :try_end_3a} :catchall_3f

    float-to-int p0, p0

    return p0

    .line 621
    :cond_3c
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 627
    :catchall_3f
    move-exception p0

    .line 629
    :goto_40
    return p2
.end method

.method private static compile(ILjava/lang/String;)I
    .registers 4

    .line 748
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 749
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 750
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 751
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 752
    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 753
    aget p1, p1, v1

    if-nez p1, :cond_32

    .line 754
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "overlay: shader "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 755
    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 756
    return v1

    .line 758
    :cond_32
    return p0
.end method

.method public static configure(IILjava/lang/String;)V
    .registers 16

    .line 187
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->release()V

    .line 188
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->resetStats()V

    .line 189
    const/4 v10, 0x1

    sput-boolean v10, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 190
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 191
    sput p0, Lwq/facemask/EncoderMaskOverlay;->videoW:I

    .line 192
    sput p1, Lwq/facemask/EncoderMaskOverlay;->videoH:I

    .line 193
    const/4 v3, 0x0

    if-lez p0, :cond_1cb

    if-lez p1, :cond_1cb

    if-eqz p2, :cond_1cb

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_20

    goto/16 :goto_1cb

    .line 201
    :cond_20
    sub-int v0, p0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    div-int/lit8 v5, p0, 0x32

    const/4 v6, 0x4

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const-string v7, "overlay: "

    const-string v11, "x"

    if-le v0, v5, :cond_61

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "non-square "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 203
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 205
    return-void

    .line 207
    :cond_61
    const-string v0, "ovTex"

    invoke-static {p2, v0, v3}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 208
    const/16 v5, 0xc0

    const/16 v8, 0x1c0

    if-lt v0, v5, :cond_80

    .line 209
    invoke-static {v0, v8}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v5

    div-int/lit8 v5, v5, 0x8

    mul-int/lit8 v5, v5, 0x8

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 210
    goto :goto_96

    .line 215
    :cond_80
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    div-int/lit8 v0, v0, 0x8

    mul-int/lit8 v0, v0, 0x8

    const/16 v5, 0x100

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 217
    :goto_96
    sget v0, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    div-int/lit8 v0, v0, 0x8

    mul-int/lit8 v0, v0, 0x8

    const/16 v5, 0x80

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 218
    const-string v0, "ovCap"

    const/16 v5, 0xe0

    invoke-static {p2, v0, v5}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/16 v5, 0x180

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v5, 0x60

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 219
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v8

    div-int/lit8 v8, v8, 0x8

    mul-int/lit8 v8, v8, 0x8

    invoke-static {v0, v8}, Ljava/lang/Math;->min(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 220
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    div-int/lit8 v0, v0, 0x8

    mul-int/lit8 v0, v0, 0x8

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 223
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 226
    const-string v0, "ovEvery"

    invoke-static {p2, v0, v10}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->trackEvery:I

    .line 227
    const-string v0, "ovRefresh"

    invoke-static {p2, v0, v3}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/16 v5, 0x64

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->renderIntervalMs:I

    .line 228
    sput-boolean v10, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 229
    sput v3, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 231
    :try_start_106
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->initGl()V
    :try_end_109
    .catchall {:try_start_106 .. :try_end_109} :catchall_1a3

    .line 232
    nop

    .line 238
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v0, :cond_1a0

    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-nez v0, :cond_114

    goto/16 :goto_1a0

    .line 242
    :cond_114
    nop

    .line 244
    :try_start_115
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->initCapture()Z

    move-result v0
    :try_end_119
    .catchall {:try_start_115 .. :try_end_119} :catchall_11a

    .line 245
    goto :goto_12f

    :catchall_11a
    move-exception v0

    move-object v5, v0

    .line 246
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "overlay: capture disabled: "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 248
    :goto_12f
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 251
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 252
    sput-boolean v10, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 253
    sget v3, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/lit8 v7, v3, 0x1

    sput v7, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 254
    new-instance v12, Lwq/facemask/EncoderMaskOverlay$Worker;

    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 255
    sget v9, Lwq/facemask/EncoderMaskOverlay;->renderIntervalMs:I

    .line 254
    move-object v3, v12

    move-object v4, p2

    move v8, v0

    invoke-direct/range {v3 .. v9}, Lwq/facemask/EncoderMaskOverlay$Worker;-><init>(Ljava/lang/String;IIIZI)V

    sput-object v12, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 256
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    const-string v4, "facemask-overlay"

    invoke-virtual {v3, v4}, Lwq/facemask/EncoderMaskOverlay$Worker;->setName(Ljava/lang/String;)V

    .line 257
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {v3, v10}, Lwq/facemask/EncoderMaskOverlay$Worker;->setDaemon(Z)V

    .line 258
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {v3}, Lwq/facemask/EncoderMaskOverlay$Worker;->start()V

    .line 259
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "overlay: surface "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " tex="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 260
    const-string v2, " capture="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_192

    const-string v0, "encoder"

    goto :goto_194

    :cond_192
    const-string v0, "preview"

    :goto_194
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 259
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 261
    return-void

    .line 239
    :cond_1a0
    :goto_1a0
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 240
    return-void

    .line 232
    :catchall_1a3
    move-exception v0

    move-object v1, v0

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "gl "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 234
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 235
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 236
    return-void

    .line 194
    :cond_1cb
    :goto_1cb
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 195
    return-void
.end method

.method private static draw(F[F[F)V
    .registers 25

    .line 1063
    invoke-static/range {p1 .. p2}, Lwq/facemask/EncoderMaskOverlay;->setWarp([F[F)V

    .line 1064
    const/16 v0, 0x8

    new-array v1, v0, [I

    .line 1065
    const v0, 0x8b8d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 1066
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v3

    .line 1067
    const v0, 0x8894

    const/4 v4, 0x2

    invoke-static {v0, v1, v4}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 1068
    const v0, 0x80c9

    const/4 v5, 0x3

    invoke-static {v0, v1, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 1069
    const v0, 0x80c8

    const/4 v6, 0x4

    invoke-static {v0, v1, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 1070
    const v0, 0x80cb

    const/4 v7, 0x5

    invoke-static {v0, v1, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 1071
    const v0, 0x80ca

    const/4 v8, 0x6

    invoke-static {v0, v1, v8}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 1072
    const/16 v9, 0xbe2

    invoke-static {v9}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v10

    .line 1073
    const/16 v11, 0xb71

    invoke-static {v11}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v12

    .line 1074
    const/16 v13, 0xc11

    invoke-static {v13}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v14

    .line 1075
    const/16 v15, 0xb44

    invoke-static {v15}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v8

    .line 1076
    const/16 v5, 0xb90

    invoke-static {v5}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v4

    .line 1079
    const v6, 0x8892

    :try_start_56
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 1080
    invoke-static {v11}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 1081
    invoke-static {v13}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 1082
    invoke-static {v15}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 1083
    invoke-static {v5}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 1084
    invoke-static {v9}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 1085
    nop

    .line 1086
    nop

    .line 1085
    const/4 v0, 0x1

    const/16 v5, 0x303

    const/16 v15, 0x302

    invoke-static {v15, v5, v0, v5}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 1087
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v15, 0xde1

    invoke-static {v15, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 1088
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    invoke-static {v5, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 1089
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    move/from16 v15, p0

    invoke-static {v5, v15}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 1090
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    sget-object v15, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    invoke-static {v5, v0, v2, v15, v2}, Landroid/opengl/GLES20;->glUniformMatrix3fv(IIZ[FI)V

    .line 1091
    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 1093
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/FloatBuffer;

    .line 1094
    sget v16, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    sget-object v21, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    const/16 v17, 0x2

    const/16 v18, 0x1406

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v16 .. v21}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 1095
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 1096
    const/4 v5, 0x4

    invoke-static {v7, v2, v5}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 1097
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V
    :try_end_b6
    .catchall {:try_start_56 .. :try_end_b6} :catchall_e7

    .line 1098
    nop

    .line 1099
    const/4 v5, 0x2

    aget v0, v1, v5

    invoke-static {v6, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 1100
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 1101
    aget v0, v1, v2

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 1102
    const/4 v2, 0x3

    aget v0, v1, v2

    const/4 v2, 0x4

    aget v2, v1, v2

    aget v3, v1, v7

    const/4 v5, 0x6

    aget v1, v1, v5

    invoke-static {v0, v2, v3, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 1103
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1104
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1105
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1106
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1107
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1109
    return-void

    .line 1098
    :catchall_e7
    move-exception v0

    .line 1099
    const/4 v5, 0x2

    aget v5, v1, v5

    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 1100
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 1101
    aget v2, v1, v2

    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 1102
    const/4 v2, 0x3

    aget v2, v1, v2

    const/4 v3, 0x4

    aget v3, v1, v3

    aget v5, v1, v7

    const/4 v6, 0x6

    aget v1, v1, v6

    invoke-static {v2, v3, v5, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 1103
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1104
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1105
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1106
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1107
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1108
    throw v0
.end method

.method private static drawCapture(ILjava/nio/ByteBuffer;)V
    .registers 28

    .line 915
    const/16 v0, 0xa

    new-array v1, v0, [I

    .line 916
    const v0, 0x8b8d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 917
    const v0, 0x84e0

    const/4 v3, 0x1

    invoke-static {v0, v1, v3}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 918
    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 919
    const v4, 0x8069

    const/4 v5, 0x2

    invoke-static {v4, v1, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 920
    const v4, 0x8d67

    const/4 v6, 0x3

    invoke-static {v4, v1, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 921
    const v4, 0x8ca6

    const/4 v7, 0x4

    invoke-static {v4, v1, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 922
    const/16 v4, 0xba2

    const/4 v8, 0x5

    invoke-static {v4, v1, v8}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 923
    const/16 v4, 0xbe2

    invoke-static {v4}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v9

    .line 924
    const/16 v10, 0xb71

    invoke-static {v10}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v11

    .line 925
    const/16 v12, 0xc11

    invoke-static {v12}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v13

    .line 926
    const/16 v14, 0xb44

    invoke-static {v14}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v15

    .line 927
    const/16 v6, 0xb90

    invoke-static {v6}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v5

    .line 930
    const/16 v16, 0x8

    const/16 v17, 0x7

    const/16 v18, 0x6

    const v7, 0x8d65

    const v8, 0x8d40

    :try_start_5d
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    invoke-static {v8, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 931
    sget v3, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v8, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    invoke-static {v2, v2, v3, v8}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 932
    invoke-static {v4}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 933
    invoke-static {v10}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 934
    invoke-static {v12}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 935
    invoke-static {v14}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 936
    invoke-static {v6}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 937
    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-static {v8, v8, v8, v3}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 938
    const/16 v3, 0x4000

    invoke-static {v3}, Landroid/opengl/GLES20;->glClear(I)V

    .line 940
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 941
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 942
    move/from16 v0, p0

    invoke-static {v7, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 943
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capTex:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 944
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capMvp:I

    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->capMvpData:[F

    const/4 v8, 0x1

    invoke-static {v0, v8, v2, v3, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 945
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capSt:I

    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->capStData:[F

    invoke-static {v0, v8, v2, v3, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 946
    const v0, 0x8892

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 947
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/FloatBuffer;

    .line 948
    sget v19, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    sget-object v24, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    const/16 v20, 0x3

    const/16 v21, 0x1406

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v19 .. v24}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 949
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 950
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/FloatBuffer;

    .line 951
    sget v19, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    sget-object v24, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    const/16 v20, 0x2

    const/16 v21, 0x1406

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v19 .. v24}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 952
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 953
    const/4 v3, 0x4

    const/4 v8, 0x5

    invoke-static {v8, v2, v3}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 954
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 955
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 957
    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    .line 958
    sget v21, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v22, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 959
    nop

    .line 958
    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v23, 0x1908

    const/16 v24, 0x1401

    move-object/from16 v25, p1

    invoke-static/range {v19 .. v25}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V
    :try_end_10b
    .catchall {:try_start_5d .. :try_end_10b} :catchall_14c

    .line 960
    nop

    .line 961
    const/4 v3, 0x4

    aget v0, v1, v3

    const v3, 0x8d40

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 962
    const/4 v3, 0x5

    aget v0, v1, v3

    aget v3, v1, v18

    aget v8, v1, v17

    aget v6, v1, v16

    invoke-static {v0, v3, v8, v6}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 963
    const/4 v3, 0x2

    aget v0, v1, v3

    const/16 v3, 0xde1

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 964
    const/4 v3, 0x3

    aget v0, v1, v3

    invoke-static {v7, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 965
    const/4 v3, 0x1

    aget v0, v1, v3

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 966
    aget v0, v1, v2

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 967
    invoke-static {v4, v9}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 968
    invoke-static {v10, v11}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 969
    invoke-static {v12, v13}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 970
    invoke-static {v14, v15}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 971
    const/16 v1, 0xb90

    invoke-static {v1, v5}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 973
    return-void

    .line 960
    :catchall_14c
    move-exception v0

    .line 961
    const/4 v3, 0x4

    aget v3, v1, v3

    const v6, 0x8d40

    invoke-static {v6, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 962
    const/4 v3, 0x5

    aget v3, v1, v3

    aget v6, v1, v18

    aget v8, v1, v17

    aget v14, v1, v16

    invoke-static {v3, v6, v8, v14}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 963
    const/4 v3, 0x2

    aget v3, v1, v3

    const/16 v6, 0xde1

    invoke-static {v6, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 964
    const/4 v3, 0x3

    aget v3, v1, v3

    invoke-static {v7, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 965
    const/4 v3, 0x1

    aget v3, v1, v3

    invoke-static {v3}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 966
    aget v1, v1, v2

    invoke-static {v1}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 967
    invoke-static {v4, v9}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 968
    invoke-static {v10, v11}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 969
    invoke-static {v12, v13}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 970
    const/16 v1, 0xb44

    invoke-static {v1, v15}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 971
    const/16 v1, 0xb90

    invoke-static {v1, v5}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 972
    throw v0
.end method

.method private static failHeadless(Ljava/lang/Throwable;)V
    .registers 3

    .line 976
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-eqz v0, :cond_3b

    .line 977
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 978
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 979
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "capture "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->lastCaptureError:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1a

    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->lastCaptureError:Ljava/lang/String;

    :cond_1a
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 980
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 981
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 983
    :cond_3b
    return-void
.end method

.method private static fillEmpty(Ljava/nio/ByteBuffer;I)V
    .registers 5

    .line 1564
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 1565
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_8
    mul-int/lit8 v2, p1, 0x4

    if-lt v1, v2, :cond_13

    .line 1568
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    .line 1569
    return-void

    .line 1566
    :cond_13
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 1565
    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method

.method private static varargs findField(Ljava/lang/Class;[Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 883
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-lt v1, v0, :cond_6

    .line 895
    const/4 p0, 0x0

    return-object p0

    .line 883
    :cond_6
    aget-object v2, p1, v1

    .line 884
    nop

    .line 885
    move-object v3, p0

    :goto_a
    if-eqz v3, :cond_20

    const-class v4, Ljava/lang/Object;

    if-ne v3, v4, :cond_11

    goto :goto_20

    .line 887
    :cond_11
    :try_start_11
    invoke-virtual {v3, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 888
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_1a

    .line 889
    return-object v4

    .line 890
    :catchall_1a
    move-exception v4

    .line 892
    invoke-virtual {v3}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v3

    goto :goto_a

    .line 883
    :cond_20
    :goto_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private static floatBuffer([F)Ljava/nio/FloatBuffer;
    .registers 3

    .line 739
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 740
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 739
    nop

    .line 741
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 742
    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 743
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/FloatBuffer;

    .line 744
    return-object v0
.end method

.method private static initCapture()Z
    .registers 14

    .line 671
    const v0, 0x8b31

    const-string v1, "attribute vec3 aPos;\nattribute vec2 aUv;\nuniform mat4 uMvp;\nuniform mat4 uSt;\nvarying vec2 vUv;\nvoid main() {\n  vec4 t = uSt * vec4(aUv, 0.0, 1.0);\n  vUv = t.xy;\n  gl_Position = uMvp * vec4(aPos, 1.0);\n}\n"

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v0

    .line 672
    const v1, 0x8b30

    const-string v2, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES uTex;\nvarying vec2 vUv;\nvoid main() {\n  gl_FragColor = texture2D(uTex, vUv);\n}\n"

    invoke-static {v1, v2}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v1

    .line 673
    const/4 v2, 0x0

    if-eqz v0, :cond_16e

    if-nez v1, :cond_19

    goto/16 :goto_16e

    .line 676
    :cond_19
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v3

    sput v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    .line 677
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 678
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 679
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 680
    const/4 v3, 0x1

    new-array v4, v3, [I

    .line 681
    sget v5, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const v6, 0x8b82

    invoke-static {v5, v6, v4, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 682
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 683
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 684
    aget v0, v4, v2

    if-nez v0, :cond_63

    .line 685
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "overlay: capture link "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 686
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 687
    sput v2, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    .line 688
    return v2

    .line 690
    :cond_63
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "aPos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    .line 691
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "aUv"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    .line 692
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "uMvp"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capMvp:I

    .line 693
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "uSt"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capSt:I

    .line 694
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "uTex"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capTex:I

    .line 696
    new-array v0, v3, [I

    .line 697
    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 698
    aget v0, v0, v2

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    .line 699
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 700
    const/16 v0, 0x2801

    const/16 v4, 0x2601

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 701
    const/16 v0, 0x2800

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 702
    const/16 v0, 0x2802

    const v4, 0x812f

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 703
    const/16 v0, 0x2803

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 704
    nop

    .line 705
    sget v8, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v9, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 704
    const/16 v5, 0xde1

    const/4 v6, 0x0

    const/16 v7, 0x1908

    const/4 v10, 0x0

    const/16 v11, 0x1908

    const/16 v12, 0x1401

    const/4 v13, 0x0

    invoke-static/range {v5 .. v13}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 706
    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 708
    new-array v0, v3, [I

    .line 709
    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 710
    aget v0, v0, v2

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    .line 711
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    const v4, 0x8d40

    invoke-static {v4, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 712
    nop

    .line 713
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    .line 712
    const v5, 0x8ce0

    invoke-static {v4, v5, v1, v0, v2}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 714
    invoke-static {v4}, Landroid/opengl/GLES20;->glCheckFramebufferStatus(I)I

    move-result v0

    .line 715
    invoke-static {v4, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 716
    const v1, 0x8cd5

    if-eq v0, v1, :cond_111

    .line 717
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "overlay: capture FBO incomplete 0x"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 718
    return v2

    .line 721
    :cond_111
    nop

    .line 722
    const/16 v0, 0xc

    new-array v0, v0, [F

    fill-array-data v0, :array_170

    .line 721
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    .line 723
    const/16 v0, 0x20

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 724
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 723
    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    .line 726
    const/4 v0, 0x3

    new-array v0, v0, [Lwq/facemask/EncoderMaskOverlay$Capture;

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    .line 727
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    mul-int v0, v0, v1

    mul-int/lit8 v0, v0, 0x4

    .line 728
    const/4 v1, 0x0

    :goto_141
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v4, v4

    if-lt v1, v4, :cond_147

    .line 735
    return v3

    .line 729
    :cond_147
    new-instance v4, Lwq/facemask/EncoderMaskOverlay$Capture;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lwq/facemask/EncoderMaskOverlay$Capture;-><init>(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 730
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    iput-object v5, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    .line 731
    sget v5, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    mul-int v5, v5, v6

    new-array v5, v5, [I

    iput-object v5, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    .line 732
    iput v2, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 733
    sget-object v5, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    aput-object v4, v5, v1

    .line 728
    add-int/lit8 v1, v1, 0x1

    goto :goto_141

    .line 674
    :cond_16e
    :goto_16e
    return v2

    nop

    :array_170
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        0x0
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private static initGl()V
    .registers 7

    .line 633
    const v0, 0x8b31

    const-string v1, "attribute vec2 aPos;\nuniform mat3 uWarp;\nvarying vec2 vUv;\nvoid main() {\n  vec2 q = vec2(aPos.x * 0.5 + 0.5, 0.5 - aPos.y * 0.5);\n  vec2 p = (uWarp * vec3(q, 1.0)).xy;\n  vUv = vec2(p.x, p.y);\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v0

    .line 634
    const v1, 0x8b30

    const-string v2, "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

    invoke-static {v1, v2}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v1

    .line 635
    if-eqz v0, :cond_c5

    if-eqz v1, :cond_c5

    .line 638
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 639
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 640
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 641
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 642
    const/4 v2, 0x1

    new-array v3, v2, [I

    .line 643
    sget v4, Lwq/facemask/EncoderMaskOverlay;->program:I

    const v5, 0x8b82

    const/4 v6, 0x0

    invoke-static {v4, v5, v3, v6}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 644
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 645
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 646
    aget v0, v3, v6

    if-eqz v0, :cond_a3

    .line 652
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "aPos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    .line 653
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uTex"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    .line 654
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uAlpha"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    .line 655
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uWarp"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    .line 657
    new-array v0, v2, [I

    .line 658
    invoke-static {v2, v0, v6}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 659
    aget v0, v0, v6

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 660
    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 661
    const/16 v0, 0x2801

    const/16 v2, 0x2601

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 662
    const/16 v0, 0x2800

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 663
    const/16 v0, 0x2802

    const v2, 0x812f

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 664
    const/16 v0, 0x2803

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 665
    invoke-static {v1, v6}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 667
    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_ce

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 668
    return-void

    .line 647
    :cond_a3
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v0

    .line 648
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 649
    sput v6, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 650
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "link "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 636
    :cond_c5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "shader compile failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :array_ce
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static isEnabled()Z
    .registers 1

    .line 577
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return v0
.end method

.method public static isReady()Z
    .registers 7

    .line 555
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_a

    .line 556
    return v2

    .line 558
    :cond_a
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->encoderTracking:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    .line 563
    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    cmp-long v0, v5, v3

    if-nez v0, :cond_2a

    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    cmp-long v0, v5, v3

    if-lez v0, :cond_2a

    .line 564
    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    cmp-long v0, v5, v3

    if-lez v0, :cond_2a

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2a

    .line 563
    return v2

    :cond_2a
    return v1

    .line 571
    :cond_2b
    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    cmp-long v0, v5, v3

    if-nez v0, :cond_46

    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    cmp-long v0, v5, v3

    if-lez v0, :cond_46

    .line 572
    invoke-static {}, Lwq/facemask/MaskPose;->drawablePublished()I

    move-result v0

    if-nez v0, :cond_46

    .line 573
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_46

    .line 571
    return v2

    :cond_46
    return v1
.end method

.method private static newestCaptureLocked()Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 11

    .line 1531
    nop

    .line 1532
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    .line 1533
    const/4 v1, 0x0

    if-nez v0, :cond_7

    .line 1534
    return-object v1

    .line 1536
    :cond_7
    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a
    const/4 v5, 0x2

    if-lt v4, v2, :cond_2e

    .line 1542
    if-eqz v1, :cond_2d

    .line 1543
    array-length v2, v0

    const/4 v4, 0x0

    :goto_11
    if-lt v4, v2, :cond_17

    .line 1549
    const/4 v0, 0x3

    iput v0, v1, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    goto :goto_2d

    .line 1543
    :cond_17
    aget-object v6, v0, v4

    .line 1544
    if-eqz v6, :cond_2a

    if-eq v6, v1, :cond_2a

    iget v7, v6, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    if-ne v7, v5, :cond_2a

    .line 1545
    iput v3, v6, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 1546
    sget-wide v6, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    sput-wide v6, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    .line 1543
    :cond_2a
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    .line 1551
    :cond_2d
    :goto_2d
    return-object v1

    .line 1536
    :cond_2e
    aget-object v6, v0, v4

    .line 1537
    if-eqz v6, :cond_41

    iget v7, v6, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    if-ne v7, v5, :cond_41

    .line 1538
    if-eqz v1, :cond_40

    iget-wide v7, v6, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    iget-wide v9, v1, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    cmp-long v5, v7, v9

    if-lez v5, :cond_41

    .line 1539
    :cond_40
    move-object v1, v6

    .line 1536
    :cond_41
    add-int/lit8 v4, v4, 0x1

    goto :goto_a
.end method

.method public static onFrame(Ljava/lang/Object;)V
    .registers 14

    .line 270
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    if-eqz v0, :cond_138

    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz v0, :cond_138

    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-nez v0, :cond_e

    goto/16 :goto_138

    .line 273
    :cond_e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 274
    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-eqz v2, :cond_1c

    if-eqz p0, :cond_1c

    .line 275
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->capture(Ljava/lang/Object;)V

    goto :goto_23

    .line 276
    :cond_1c
    sget-boolean p0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-nez p0, :cond_23

    .line 279
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    goto :goto_24

    .line 276
    :cond_23
    :goto_23
    nop

    .line 281
    :goto_24
    nop

    .line 282
    nop

    .line 283
    nop

    .line 284
    nop

    .line 285
    nop

    .line 286
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 287
    :try_start_2c
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    const/4 v3, -0x1

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v2, :cond_4b

    .line 288
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 289
    sget v8, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 290
    sget v9, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 291
    sget-boolean v10, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 292
    new-array v11, v4, [F

    .line 293
    sget-object v12, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v12, v7, v11, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 294
    sput-object v6, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 295
    sput v3, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    move-object v6, v2

    move v3, v8

    goto :goto_4e

    .line 287
    :cond_4b
    move-object v11, v6

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 286
    :goto_4e
    monitor-exit p0
    :try_end_4f
    .catchall {:try_start_2c .. :try_end_4f} :catchall_135

    .line 298
    if-eqz v6, :cond_8f

    sget p0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-eq v3, p0, :cond_8f

    .line 300
    :try_start_55
    invoke-static {v6}, Lwq/facemask/EncoderMaskOverlay;->upload(Ljava/nio/ByteBuffer;)V

    .line 301
    sput v3, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 302
    sput v9, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 303
    sput-boolean v10, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 304
    if-eqz v11, :cond_8f

    .line 305
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v11, v7, p0, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_65
    .catchall {:try_start_55 .. :try_end_65} :catchall_66

    .line 307
    goto :goto_8f

    :catchall_66
    move-exception p0

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "upload "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 309
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 310
    sput-boolean v7, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 311
    return-void

    .line 317
    :cond_8f
    :goto_8f
    sget-wide v2, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    const-wide/16 v8, 0x0

    cmp-long p0, v2, v8

    if-eqz p0, :cond_99

    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 318
    :cond_99
    nop

    .line 320
    const/4 p0, 0x1

    :try_start_9b
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    invoke-static {v0, v1, v2}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v0
    :try_end_a1
    .catchall {:try_start_9b .. :try_end_a1} :catchall_c8

    .line 321
    if-ne v0, p0, :cond_cb

    .line 324
    :try_start_a3
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v1, v1

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 325
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    aget v3, v2, v7

    mul-float v3, v3, v1

    aput v3, v2, v7

    .line 326
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    aget v3, v2, p0

    mul-float v3, v3, v1

    aput v3, v2, p0

    .line 327
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    const/4 v3, 0x2

    aget v4, v2, v3

    mul-float v4, v4, v1

    aput v4, v2, v3
    :try_end_c5
    .catchall {:try_start_a3 .. :try_end_c5} :catchall_c6

    goto :goto_ca

    .line 329
    :catchall_c6
    move-exception v1

    goto :goto_ca

    :catchall_c8
    move-exception v0

    const/4 v0, 0x0

    :goto_ca
    nop

    .line 331
    :cond_cb
    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-ltz v1, :cond_134

    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    const v2, 0x3b449ba6    # 0.003f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_134

    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    if-eqz v1, :cond_134

    .line 332
    if-ne v0, p0, :cond_134

    .line 334
    :try_start_de
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    const/4 v0, 0x6

    aget p0, p0, v0

    .line 335
    cmpg-float v0, p0, v5

    if-gez v0, :cond_e9

    .line 336
    nop

    .line 337
    goto :goto_f1

    :cond_e9
    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v0, p0, v5

    if-lez v0, :cond_f0

    .line 338
    goto :goto_f1

    .line 337
    :cond_f0
    move v5, p0

    .line 340
    :goto_f1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 341
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    invoke-static {v5, p0, v2}, Lwq/facemask/EncoderMaskOverlay;->draw(F[F[F)V

    .line 342
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    long-to-int p0, v2

    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 343
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    :try_end_10b
    .catchall {:try_start_de .. :try_end_10b} :catchall_10c

    .line 344
    goto :goto_134

    :catchall_10c
    move-exception p0

    .line 345
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "draw "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 346
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 347
    sput-boolean v7, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 350
    :cond_134
    :goto_134
    return-void

    .line 286
    :catchall_135
    move-exception v0

    :try_start_136
    monitor-exit p0
    :try_end_137
    .catchall {:try_start_136 .. :try_end_137} :catchall_135

    throw v0

    .line 271
    :cond_138
    :goto_138
    return-void
.end method

.method private static publish(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 6

    .line 1148
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1149
    :try_start_3
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 1150
    sput p1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 1151
    sput p2, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 1152
    sput-boolean p3, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 1153
    if-eqz p4, :cond_15

    .line 1154
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x7

    const/4 p2, 0x0

    invoke-static {p4, p2, p0, p2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1155
    goto :goto_1b

    .line 1156
    :cond_15
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x0

    invoke-static {p0, p1}, Ljava/util/Arrays;->fill([FF)V

    .line 1158
    :goto_1b
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 1148
    monitor-exit v0

    .line 1160
    return-void

    .line 1148
    :catchall_22
    move-exception p0

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_22

    throw p0
.end method

.method private static readFloatArray(Ljava/lang/reflect/Field;Ljava/lang/Object;I)[F
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 900
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 901
    return-object v0

    .line 903
    :cond_4
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 904
    instance-of p1, p0, [F

    if-eqz p1, :cond_13

    .line 905
    check-cast p0, [F

    .line 906
    array-length p1, p0

    if-lt p1, p2, :cond_12

    move-object v0, p0

    :cond_12
    return-object v0

    .line 908
    :cond_13
    return-object v0
.end method

.method private static readSnapshot(Ljava/lang/Object;)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 843
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 844
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->snapshotClass:Ljava/lang/Class;

    const-string v2, "textureId"

    if-eq v1, v0, :cond_57

    .line 848
    const-string v1, "texId"

    const-string v3, "texture"

    filled-new-array {v2, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->findField(Ljava/lang/Class;[Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    .line 849
    nop

    .line 850
    const-string v1, "surfaceTransform"

    const-string v3, "surfaceTextureMatrix"

    const-string v4, "stMatrix"

    const-string v5, "transformMatrix"

    const-string v6, "texMatrix"

    filled-new-array {v4, v5, v6, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 849
    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->findField(Ljava/lang/Class;[Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fStMatrix:Ljava/lang/reflect/Field;

    .line 851
    nop

    .line 852
    const-string v1, "transform"

    const-string v3, "mvpMatrix"

    const-string v4, "mvp"

    const-string v5, "vertexMatrix"

    filled-new-array {v3, v4, v5, v1}, [Ljava/lang/String;

    move-result-object v1

    .line 851
    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->findField(Ljava/lang/Class;[Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fMvpMatrix:Ljava/lang/reflect/Field;

    .line 853
    nop

    .line 854
    const-string v1, "uv"

    const-string v3, "uvCoords"

    const-string v4, "textureCoords"

    const-string v5, "texCoords"

    const-string v6, "textureCoordinates"

    filled-new-array {v4, v5, v6, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 853
    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->findField(Ljava/lang/Class;[Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fTextureCoords:Ljava/lang/reflect/Field;

    .line 855
    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->snapshotClass:Ljava/lang/Class;

    .line 857
    :cond_57
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_ae

    .line 860
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    .line 861
    const/4 v1, 0x0

    if-gtz v0, :cond_65

    .line 862
    return v1

    .line 864
    :cond_65
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->fStMatrix:Ljava/lang/reflect/Field;

    const/16 v3, 0x10

    invoke-static {v2, p0, v3}, Lwq/facemask/EncoderMaskOverlay;->readFloatArray(Ljava/lang/reflect/Field;Ljava/lang/Object;I)[F

    move-result-object v2

    .line 865
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->fMvpMatrix:Ljava/lang/reflect/Field;

    invoke-static {v4, p0, v3}, Lwq/facemask/EncoderMaskOverlay;->readFloatArray(Ljava/lang/reflect/Field;Ljava/lang/Object;I)[F

    move-result-object v4

    .line 866
    sget-object v5, Lwq/facemask/EncoderMaskOverlay;->fTextureCoords:Ljava/lang/reflect/Field;

    const/16 v6, 0x8

    invoke-static {v5, p0, v6}, Lwq/facemask/EncoderMaskOverlay;->readFloatArray(Ljava/lang/reflect/Field;Ljava/lang/Object;I)[F

    move-result-object p0

    .line 870
    if-eqz v2, :cond_81

    array-length v5, v2

    if-lt v5, v3, :cond_81

    goto :goto_83

    :cond_81
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->IDENTITY4:[F

    :goto_83
    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->capStData:[F

    .line 871
    if-eqz v4, :cond_8b

    array-length v2, v4

    if-lt v2, v3, :cond_8b

    goto :goto_8d

    :cond_8b
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->IDENTITY4:[F

    :goto_8d
    sput-object v4, Lwq/facemask/EncoderMaskOverlay;->capMvpData:[F

    .line 872
    if-eqz p0, :cond_94

    array-length v2, p0

    if-ge v2, v6, :cond_96

    .line 873
    :cond_94
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->DEFAULT_UV:[F

    .line 875
    :cond_96
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v2}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v2

    check-cast v2, Ljava/nio/FloatBuffer;

    .line 876
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v2, p0, v1, v6}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    .line 877
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/FloatBuffer;

    .line 878
    sput v1, Lwq/facemask/EncoderMaskOverlay;->captureFailures:I

    .line 879
    return v0

    .line 858
    :cond_ae
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, v2}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static release()V
    .registers 10

    .line 450
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 451
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 452
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 453
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 454
    sget v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v2, v1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 455
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 456
    const/4 v3, 0x0

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 457
    if-eqz v2, :cond_2a

    .line 458
    invoke-static {v2, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 459
    invoke-virtual {v2}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 461
    const-wide/16 v4, 0x320

    :try_start_1e
    invoke-virtual {v2, v4, v5}, Lwq/facemask/EncoderMaskOverlay$Worker;->join(J)V
    :try_end_21
    .catch Ljava/lang/InterruptedException; {:try_start_1e .. :try_end_21} :catch_22

    .line 462
    goto :goto_2a

    :catch_22
    move-exception v2

    .line 463
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 470
    :cond_2a
    :goto_2a
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 471
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 472
    :try_start_30
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 473
    const/4 v4, -0x1

    sput v4, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 474
    const/4 v5, 0x0

    sput v5, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 475
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 471
    monitor-exit v2
    :try_end_3b
    .catchall {:try_start_30 .. :try_end_3b} :catchall_c6

    .line 477
    sget-object v6, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v6

    .line 478
    :try_start_3e
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    if-eqz v2, :cond_52

    .line 479
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v7, v2

    const/4 v8, 0x0

    :goto_46
    if-lt v8, v7, :cond_49

    goto :goto_52

    :cond_49
    aget-object v9, v2, v8

    .line 480
    if-eqz v9, :cond_4f

    .line 481
    iput v0, v9, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 479
    :cond_4f
    add-int/lit8 v8, v8, 0x1

    goto :goto_46

    .line 485
    :cond_52
    :goto_52
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 477
    monitor-exit v6
    :try_end_58
    .catchall {:try_start_3e .. :try_end_58} :catchall_c3

    .line 487
    sput v4, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 488
    sput v5, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 489
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 490
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v2, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 491
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v2, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 493
    :try_start_68
    sget v2, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz v2, :cond_75

    .line 494
    sget v2, Lwq/facemask/EncoderMaskOverlay;->texture:I

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 496
    :cond_75
    sget v2, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    if-eqz v2, :cond_82

    .line 497
    sget v2, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 499
    :cond_82
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v2, :cond_8b

    .line 500
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 502
    :cond_8b
    sget v2, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    if-eqz v2, :cond_94

    .line 503
    sget v2, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 505
    :cond_94
    sget v2, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    if-eqz v2, :cond_a4

    .line 506
    sget v2, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V
    :try_end_a1
    .catchall {:try_start_68 .. :try_end_a1} :catchall_a2

    goto :goto_a3

    .line 508
    :catchall_a2
    move-exception v1

    :goto_a3
    nop

    .line 510
    :cond_a4
    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 511
    sput v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    .line 512
    sput v0, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    .line 513
    sput v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 514
    sput v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    .line 515
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 516
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 517
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    .line 518
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    .line 519
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    .line 520
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->snapshotClass:Ljava/lang/Class;

    .line 521
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    .line 522
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fStMatrix:Ljava/lang/reflect/Field;

    .line 523
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fMvpMatrix:Ljava/lang/reflect/Field;

    .line 524
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fTextureCoords:Ljava/lang/reflect/Field;

    .line 525
    return-void

    .line 477
    :catchall_c3
    move-exception v0

    :try_start_c4
    monitor-exit v6
    :try_end_c5
    .catchall {:try_start_c4 .. :try_end_c5} :catchall_c3

    throw v0

    .line 471
    :catchall_c6
    move-exception v0

    :try_start_c7
    monitor-exit v2
    :try_end_c8
    .catchall {:try_start_c7 .. :try_end_c8} :catchall_c6

    throw v0
.end method

.method private static releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    .registers 3

    .line 1555
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1556
    if-eqz p0, :cond_8

    .line 1557
    const/4 v1, 0x0

    :try_start_6
    iput v1, p0, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 1559
    :cond_8
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 1555
    monitor-exit v0

    .line 1561
    return-void

    .line 1555
    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_f

    throw p0
.end method

.method private static reserveCapture()Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 6

    .line 825
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 826
    :try_start_3
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 827
    monitor-exit v0

    return-object v2

    .line 829
    :cond_a
    const/4 v1, 0x0

    :goto_b
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v3, v3

    if-lt v1, v3, :cond_12

    .line 838
    monitor-exit v0

    return-object v2

    .line 830
    :cond_12
    sget v3, Lwq/facemask/EncoderMaskOverlay;->captureCursor:I

    add-int/2addr v3, v1

    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v4, v4

    rem-int/2addr v3, v4

    .line 831
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    aget-object v4, v4, v3

    .line 832
    if-eqz v4, :cond_2f

    iget v5, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    if-nez v5, :cond_2f

    .line 833
    const/4 v1, 0x1

    iput v1, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 834
    add-int/2addr v3, v1

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v1, v1

    rem-int/2addr v3, v1

    sput v3, Lwq/facemask/EncoderMaskOverlay;->captureCursor:I

    .line 835
    monitor-exit v0

    return-object v4

    .line 829
    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 825
    :catchall_32
    move-exception v1

    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_32

    throw v1
.end method

.method public static reset()V
    .registers 8

    .line 362
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 363
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 364
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 365
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 366
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 367
    sget v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v2, v1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 368
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 369
    if-eqz v1, :cond_1b

    .line 371
    invoke-static {v1, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 372
    invoke-virtual {v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 375
    :cond_1b
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 376
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 377
    const/4 v2, 0x0

    :try_start_22
    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 378
    const/4 v2, -0x1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 379
    const/4 v3, 0x0

    sput v3, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 380
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 376
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_22 .. :try_end_2d} :catchall_5e

    .line 382
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 383
    :try_start_30
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    if-eqz v1, :cond_44

    .line 384
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v5, v1

    const/4 v6, 0x0

    :goto_38
    if-lt v6, v5, :cond_3b

    goto :goto_44

    :cond_3b
    aget-object v7, v1, v6

    .line 385
    if-eqz v7, :cond_41

    .line 386
    iput v0, v7, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 384
    :cond_41
    add-int/lit8 v6, v6, 0x1

    goto :goto_38

    .line 390
    :cond_44
    :goto_44
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 382
    monitor-exit v4
    :try_end_4a
    .catchall {:try_start_30 .. :try_end_4a} :catchall_5b

    .line 392
    sput v2, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 393
    sput v3, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 394
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 395
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([FF)V

    .line 396
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([FF)V

    .line 397
    return-void

    .line 382
    :catchall_5b
    move-exception v0

    :try_start_5c
    monitor-exit v4
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    throw v0

    .line 376
    :catchall_5e
    move-exception v0

    :try_start_5f
    monitor-exit v1
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_5e

    throw v0
.end method

.method public static resetStats()V
    .registers 4

    .line 529
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    .line 530
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    .line 531
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    .line 532
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    .line 533
    const/4 v2, 0x0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    .line 534
    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 535
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    .line 536
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    .line 537
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    .line 538
    sput v2, Lwq/facemask/EncoderMaskOverlay;->captureFailures:I

    .line 539
    const-string v3, ""

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->lastCaptureError:Ljava/lang/String;

    .line 540
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 541
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->lastCaptureMs:J

    .line 542
    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->encoderTracking:Z

    .line 543
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 544
    sput v2, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 545
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    .line 546
    return-void
.end method

.method private static scaleRgba([III[III)V
    .registers 23

    .line 1127
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    const/4 v6, 0x0

    if-ne v1, v4, :cond_17

    if-ne v2, v5, :cond_17

    .line 1128
    mul-int v1, v1, v2

    invoke-static {v0, v6, v3, v6, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1129
    return-void

    .line 1131
    :cond_17
    shl-int/lit8 v7, v2, 0x10

    const/4 v8, 0x1

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v9

    div-int/2addr v7, v9

    .line 1132
    shl-int/lit8 v9, v1, 0x10

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v10

    div-int/2addr v9, v10

    .line 1133
    nop

    .line 1134
    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_29
    if-lt v10, v5, :cond_2c

    .line 1144
    return-void

    .line 1135
    :cond_2c
    add-int/lit8 v12, v2, -0x1

    shr-int/lit8 v13, v11, 0x10

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    mul-int v12, v12, v1

    .line 1136
    mul-int v13, v10, v4

    .line 1137
    nop

    .line 1138
    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_3b
    if-lt v14, v4, :cond_41

    .line 1142
    add-int/2addr v11, v7

    .line 1134
    add-int/lit8 v10, v10, 0x1

    goto :goto_29

    .line 1139
    :cond_41
    add-int v16, v13, v14

    add-int/lit8 v6, v1, -0x1

    shr-int/lit8 v8, v15, 0x10

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    add-int/2addr v6, v12

    aget v6, v0, v6

    aput v6, v3, v16

    .line 1140
    add-int/2addr v15, v9

    .line 1138
    add-int/lit8 v14, v14, 0x1

    const/4 v6, 0x0

    const/4 v8, 0x1

    goto :goto_3b
.end method

.method public static setCameraAllowed(Z)V
    .registers 8

    .line 409
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-ne v0, p0, :cond_5

    .line 410
    return-void

    .line 412
    :cond_5
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 413
    const/4 v0, 0x0

    if-nez p0, :cond_54

    .line 414
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 415
    sput v0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 416
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 417
    const/4 v1, 0x0

    :try_start_12
    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 418
    const/4 v1, -0x1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 419
    const/4 v2, 0x0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 420
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 416
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_12 .. :try_end_1d} :catchall_51

    .line 422
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 423
    :try_start_20
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    if-eqz p0, :cond_34

    .line 424
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v4, p0

    const/4 v5, 0x0

    :goto_28
    if-lt v5, v4, :cond_2b

    goto :goto_34

    :cond_2b
    aget-object v6, p0, v5

    .line 425
    if-eqz v6, :cond_31

    .line 426
    iput v0, v6, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 424
    :cond_31
    add-int/lit8 v5, v5, 0x1

    goto :goto_28

    .line 430
    :cond_34
    :goto_34
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 422
    monitor-exit v3
    :try_end_3a
    .catchall {:try_start_20 .. :try_end_3a} :catchall_4e

    .line 432
    sput v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 433
    sput v2, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 434
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 435
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {p0, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 438
    invoke-static {}, Lwq/facemask/MaskPose;->clearEncoder()V

    .line 439
    const-string p0, "overlay: camera gate closed"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 440
    goto :goto_61

    .line 422
    :catchall_4e
    move-exception p0

    :try_start_4f
    monitor-exit v3
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_4e

    throw p0

    .line 416
    :catchall_51
    move-exception v0

    :try_start_52
    monitor-exit p0
    :try_end_53
    .catchall {:try_start_52 .. :try_end_53} :catchall_51

    throw v0

    .line 441
    :cond_54
    invoke-static {}, Lwq/facemask/MaskPose;->clearEncoder()V

    .line 442
    sput v0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 443
    const/4 p0, 0x1

    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 444
    const-string p0, "overlay: camera gate open"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 446
    :goto_61
    return-void
.end method

.method private static setEnabled(IZ)V
    .registers 2

    .line 1112
    if-eqz p1, :cond_6

    .line 1113
    invoke-static {p0}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 1114
    goto :goto_9

    .line 1115
    :cond_6
    invoke-static {p0}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 1117
    :goto_9
    return-void
.end method

.method private static setWarp([F[F)V
    .registers 13

    .line 1027
    const/4 v0, 0x2

    aget v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_c

    aget v1, p0, v0

    goto :goto_e

    :cond_c
    const/high16 v1, 0x3f800000    # 1.0f

    .line 1028
    :goto_e
    aget v3, p1, v0

    cmpl-float v3, v3, v2

    if-lez v3, :cond_17

    aget v3, p1, v0

    goto :goto_19

    :cond_17
    const/high16 v3, 0x3f800000    # 1.0f

    .line 1031
    :goto_19
    div-float/2addr v1, v3

    .line 1032
    const/high16 v3, 0x3e800000    # 0.25f

    cmpg-float v4, v1, v3

    if-gez v4, :cond_24

    .line 1033
    nop

    .line 1034
    const/high16 v1, 0x3e800000    # 0.25f

    goto :goto_2c

    :cond_24
    const/high16 v3, 0x40800000    # 4.0f

    cmpl-float v4, v1, v3

    if-lez v4, :cond_2c

    .line 1035
    const/high16 v1, 0x40800000    # 4.0f

    .line 1038
    :cond_2c
    :goto_2c
    const/4 v3, 0x3

    aget v4, p0, v3

    aget v5, p1, v3

    sub-float/2addr v4, v5

    .line 1039
    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 1040
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 1041
    const/4 v5, 0x0

    aget v7, p0, v5

    sget v8, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v8, v8

    div-float/2addr v7, v8

    .line 1042
    const/4 v8, 0x1

    aget p0, p0, v8

    sget v9, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v9, v9

    div-float/2addr p0, v9

    .line 1043
    aget v9, p1, v5

    sget v10, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v10, v10

    div-float/2addr v9, v10

    .line 1044
    aget p1, p1, v8

    sget v10, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v10, v10

    div-float/2addr p1, v10

    .line 1045
    mul-float v6, v6, v1

    .line 1046
    neg-float v10, v1

    mul-float v10, v10, v4

    .line 1047
    mul-float v1, v1, v4

    .line 1048
    nop

    .line 1051
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v6, v4, v5

    .line 1052
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v1, v4, v8

    .line 1053
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v5, 0x0

    aput v5, v4, v0

    .line 1054
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v10, v0, v3

    .line 1055
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v3, 0x4

    aput v6, v0, v3

    .line 1056
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v3, 0x5

    aput v5, v0, v3

    .line 1057
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    mul-float v3, v6, v9

    mul-float v10, v10, p1

    add-float/2addr v3, v10

    sub-float/2addr v7, v3

    const/4 v3, 0x6

    aput v7, v0, v3

    .line 1058
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    mul-float v1, v1, v9

    mul-float v6, v6, p1

    add-float/2addr v1, v6

    sub-float/2addr p0, v1

    const/4 p1, 0x7

    aput p0, v0, p1

    .line 1059
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/16 p1, 0x8

    aput v2, p0, p1

    .line 1060
    return-void
.end method

.method public static stats()Ljava/lang/String;
    .registers 11

    .line 581
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "overlay "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    if-eqz v1, :cond_e

    const-string v1, "on"

    goto :goto_10

    :cond_e
    const-string v1, "off"

    :goto_10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 582
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-eqz v1, :cond_1b

    const-string v1, ""

    goto :goto_1d

    :cond_1b
    const-string v1, " camera=off"

    :goto_1d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 583
    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lwq/facemask/EncoderMaskOverlay;->videoW:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lwq/facemask/EncoderMaskOverlay;->videoH:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " tex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 584
    const-string v1, " cap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    if-eqz v1, :cond_52

    sget v1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    goto :goto_53

    :cond_52
    const/4 v1, 0x0

    :goto_53
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 585
    const-string v1, " poses="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " visible="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 586
    const-string v1, " empty="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " frames="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 581
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 587
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    const-wide/16 v2, 0x0

    if-nez v1, :cond_97

    sget-wide v4, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    cmp-long v1, v4, v2

    if-lez v1, :cond_bc

    .line 588
    :cond_97
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " captured="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v4, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " processed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v4, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 590
    :cond_bc
    sget-wide v4, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    cmp-long v1, v4, v2

    if-lez v1, :cond_db

    .line 591
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " dropped="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v4, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 593
    :cond_db
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    const-string v4, "ms"

    if-lez v1, :cond_fe

    .line 594
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " render="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 596
    :cond_fe
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    if-lez v1, :cond_11f

    .line 597
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " draw="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 599
    :cond_11f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sget-wide v7, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    sub-long/2addr v5, v7

    .line 600
    const-wide/16 v7, 0x3e8

    cmp-long v1, v5, v7

    if-lez v1, :cond_17d

    .line 601
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " poseHz="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v9, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    mul-long v9, v9, v7

    div-long/2addr v9, v5

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 602
    const-string v1, " drawHz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v9, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    mul-long v9, v9, v7

    div-long/2addr v9, v5

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 601
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 603
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    if-nez v1, :cond_161

    sget-wide v9, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    cmp-long v1, v9, v2

    if-lez v1, :cond_17d

    .line 604
    :cond_161
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " trackHz="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    mul-long v1, v1, v7

    div-long/2addr v1, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 607
    :cond_17d
    invoke-static {}, Lwq/facemask/AudioSync;->leadMs()I

    move-result v1

    .line 608
    if-ltz v1, :cond_19e

    .line 609
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " sync="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 611
    :cond_19e
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1bf

    .line 612
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " err="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 614
    :cond_1bf
    return-object v0
.end method

.method private static takeCapture(J)Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 4

    .line 1512
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1513
    :try_start_3
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->newestCaptureLocked()Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object v1

    .line 1514
    if-eqz v1, :cond_b

    .line 1515
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_19

    return-object v1

    .line 1518
    :cond_b
    :try_start_b
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v1, p0, p1}, Ljava/lang/Object;->wait(J)V
    :try_end_10
    .catch Ljava/lang/InterruptedException; {:try_start_b .. :try_end_10} :catch_11
    .catchall {:try_start_b .. :try_end_10} :catchall_19

    goto :goto_12

    .line 1519
    :catch_11
    move-exception p0

    :goto_12
    nop

    .line 1521
    :try_start_13
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->newestCaptureLocked()Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1512
    :catchall_19
    move-exception p0

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_13 .. :try_end_1b} :catchall_19

    throw p0
.end method

.method private static unbindTextureUnit0([I)V
    .registers 3

    .line 998
    const/4 v0, 0x1

    aget v0, p0, v0

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 999
    const/4 v0, 0x0

    aget p0, p0, v0

    invoke-static {p0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 1000
    return-void
.end method

.method private static upload(Ljava/nio/ByteBuffer;)V
    .registers 12

    .line 1003
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v0

    .line 1005
    const/4 v1, 0x0

    :try_start_5
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    .line 1006
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v2, 0xde1

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 1007
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    if-nez v1, :cond_2d

    .line 1008
    nop

    .line 1009
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 1008
    const/16 v2, 0xde1

    const/4 v3, 0x0

    const/16 v4, 0x1908

    const/4 v7, 0x0

    const/16 v8, 0x1908

    const/16 v9, 0x1401

    move-object v10, p0

    invoke-static/range {v2 .. v10}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 1010
    const/4 p0, 0x1

    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 1011
    goto :goto_40

    .line 1012
    :cond_2d
    nop

    .line 1013
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 1012
    const/16 v1, 0xde1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v7, 0x1908

    const/16 v8, 0x1401

    move-object v9, p0

    invoke-static/range {v1 .. v9}, Landroid/opengl/GLES20;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V
    :try_end_3f
    .catchall {:try_start_5 .. :try_end_3f} :catchall_44

    .line 1015
    nop

    .line 1016
    :goto_40
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 1018
    return-void

    .line 1015
    :catchall_44
    move-exception p0

    .line 1016
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 1017
    throw p0
.end method
