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

.field private static final CAP_VERTEX:Ljava/lang/String; = "attribute vec3 aPos;\nattribute vec2 aUv;\nuniform mat4 uMvp;\nuniform mat4 uSt;\nvarying vec2 vUv;\nvoid main() {\n  vec4 t = uSt * vec4(aUv, 0.0, 1.0);\n  vUv = vec2(t.x, 1.0 - t.y);\n  gl_Position = uMvp * vec4(aPos, 1.0);\n}\n"

.field private static final DEFAULT_CAPTURE_POOL:I = 0x3

.field private static final DEFAULT_CAPTURE_SIZE:I = 0xe0

.field private static final DEFAULT_UV:[F

.field private static final FRAGMENT:Ljava/lang/String; = "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

.field private static final FRAME_MS:J = 0x21L

.field private static final IDENTITY4:[F

.field private static final LOCK:Ljava/lang/Object;

.field private static final VERTEX:Ljava/lang/String; = "attribute vec2 aPos;\nuniform mat3 uWarp;\nvarying vec2 vUv;\nvoid main() {\n  vec2 q = vec2(aPos.x * 0.5 + 0.5, 0.5 - aPos.y * 0.5);\n  vec2 p = (uWarp * vec3(q, 1.0)).xy;\n  vUv = vec2(p.x, p.y);\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

.field private static aPos:I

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
    .registers 4

    .line 32
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    .line 33
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    .line 93
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 105
    const/4 v1, -0x1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 108
    const/4 v2, 0x7

    new-array v3, v2, [F

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    .line 109
    new-array v3, v2, [F

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    .line 110
    const/16 v3, 0x9

    new-array v3, v3, [F

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    .line 119
    const/4 v3, 0x1

    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 143
    nop

    .line 144
    nop

    .line 145
    nop

    .line 146
    nop

    .line 147
    const/16 v3, 0x10

    new-array v3, v3, [F

    fill-array-data v3, :array_46

    .line 143
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->IDENTITY4:[F

    .line 148
    const/16 v3, 0x8

    new-array v3, v3, [F

    fill-array-data v3, :array_6a

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->DEFAULT_UV:[F

    .line 150
    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->lastCaptureError:Ljava/lang/String;

    .line 164
    sput v1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 167
    new-array v0, v2, [F

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    .line 849
    return-void

    :array_46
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

    :array_6a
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

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 170
    return-void
.end method

.method static synthetic access$0()I
    .registers 1

    .line 94
    sget v0, Lwq/facemask/EncoderMaskOverlay;->generation:I

    return v0
.end method

.method static synthetic access$1(Z)V
    .registers 1

    .line 116
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    return-void
.end method

.method static synthetic access$10(J)V
    .registers 2

    .line 160
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    return-void
.end method

.method static synthetic access$11()J
    .registers 2

    .line 137
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    return-wide v0
.end method

.method static synthetic access$12(Ljava/nio/ByteBuffer;I)V
    .registers 2

    .line 1478
    invoke-static {p0, p1}, Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method static synthetic access$13(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 5

    .line 1083
    invoke-static {p0, p1, p2, p3, p4}, Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V

    return-void
.end method

.method static synthetic access$14(J)V
    .registers 2

    .line 155
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    return-void
.end method

.method static synthetic access$15()I
    .registers 1

    .line 156
    sget v0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return v0
.end method

.method static synthetic access$16(I)V
    .registers 1

    .line 156
    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return-void
.end method

.method static synthetic access$17(J)V
    .registers 2

    .line 153
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    return-void
.end method

.method static synthetic access$18(J)V
    .registers 2

    .line 154
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    return-void
.end method

.method static synthetic access$19()J
    .registers 2

    .line 158
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    return-wide v0
.end method

.method static synthetic access$2(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 3

    .line 554
    invoke-static {p0, p1, p2}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$20()J
    .registers 2

    .line 152
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    return-wide v0
.end method

.method static synthetic access$21(Ljava/lang/String;)V
    .registers 1

    .line 93
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$22()Ljava/lang/String;
    .registers 1

    .line 93
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$23(Z)V
    .registers 1

    .line 92
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return-void
.end method

.method static synthetic access$24(Z)V
    .registers 1

    .line 115
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    return-void
.end method

.method static synthetic access$25()Ljava/lang/Object;
    .registers 1

    .line 33
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$3(Z)V
    .registers 1

    .line 117
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->encoderTracking:Z

    return-void
.end method

.method static synthetic access$4(Z)V
    .registers 1

    .line 119
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    return-void
.end method

.method static synthetic access$5(J)Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 2

    .line 1426
    invoke-static {p0, p1}, Lwq/facemask/EncoderMaskOverlay;->takeCapture(J)Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$6(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    .registers 1

    .line 1469
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    return-void
.end method

.method static synthetic access$7()Z
    .registers 1

    .line 116
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    return v0
.end method

.method static synthetic access$8([III[III)V
    .registers 6

    .line 1062
    invoke-static/range {p0 .. p5}, Lwq/facemask/EncoderMaskOverlay;->scaleRgba([III[III)V

    return-void
.end method

.method static synthetic access$9()J
    .registers 2

    .line 160
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    return-wide v0
.end method

.method private static bindTextureUnit0()[I
    .registers 3

    .line 927
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 928
    const v1, 0x84e0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 929
    const v1, 0x84c0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 930
    const v1, 0x8069

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 931
    return-object v0
.end method

.method private static capture(Ljava/lang/Object;)V
    .registers 9

    .line 703
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 704
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 705
    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    if-eqz v2, :cond_b8

    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-eqz v2, :cond_b8

    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    if-nez v2, :cond_14

    goto/16 :goto_b8

    .line 708
    :cond_14
    sget v2, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    const/4 v3, 0x1

    if-lez v2, :cond_1f

    .line 709
    sget p0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    sub-int/2addr p0, v3

    sput p0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 710
    return-void

    .line 712
    :cond_1f
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->reserveCapture()Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object v2

    .line 713
    const-wide/16 v4, 0x1

    if-nez v2, :cond_2d

    .line 714
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    add-long/2addr v0, v4

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    .line 715
    return-void

    .line 720
    :cond_2d
    const/4 v6, 0x0

    sput-boolean v6, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 721
    nop

    .line 723
    :try_start_31
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->readSnapshot(Ljava/lang/Object;)I

    move-result p0

    .line 724
    if-gtz p0, :cond_49

    .line 725
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z
    :try_end_39
    .catchall {:try_start_31 .. :try_end_39} :catchall_7a

    .line 752
    nop

    .line 753
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 754
    :try_start_3d
    iput v6, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 755
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 753
    monitor-exit p0

    .line 726
    return-void

    .line 753
    :catchall_46
    move-exception v0

    monitor-exit p0
    :try_end_48
    .catchall {:try_start_3d .. :try_end_48} :catchall_46

    throw v0

    .line 728
    :cond_49
    :try_start_49
    iget-object v7, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v7, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 729
    iget-object v7, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {p0, v7}, Lwq/facemask/EncoderMaskOverlay;->drawCapture(ILjava/nio/ByteBuffer;)V

    .line 730
    iput-wide v0, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    .line 731
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->lastCaptureMs:J

    .line 732
    sget p0, Lwq/facemask/EncoderMaskOverlay;->trackEvery:I

    sub-int/2addr p0, v3

    sput p0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 733
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    add-long/2addr v0, v4

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    .line 734
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_64
    .catchall {:try_start_49 .. :try_end_64} :catchall_7a

    .line 735
    const/4 v0, 0x2

    :try_start_65
    iput v0, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I
    :try_end_67
    .catchall {:try_start_65 .. :try_end_67} :catchall_72

    .line 736
    nop

    .line 737
    :try_start_68
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 734
    monitor-exit p0
    :try_end_6e
    .catchall {:try_start_68 .. :try_end_6e} :catchall_6f

    .line 752
    goto :goto_a4

    .line 734
    :catchall_6f
    move-exception v0

    move v1, v3

    goto :goto_74

    :catchall_72
    move-exception v0

    move v1, v6

    :goto_74
    :try_start_74
    monitor-exit p0
    :try_end_75
    .catchall {:try_start_74 .. :try_end_75} :catchall_78

    :try_start_75
    throw v0
    :try_end_76
    .catchall {:try_start_75 .. :try_end_76} :catchall_76

    .line 739
    :catchall_76
    move-exception p0

    goto :goto_7c

    .line 734
    :catchall_78
    move-exception v0

    goto :goto_74

    .line 739
    :catchall_7a
    move-exception p0

    move v1, v6

    .line 744
    :goto_7c
    :try_start_7c
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureFailures:I

    add-int/2addr v0, v3

    sput v0, Lwq/facemask/EncoderMaskOverlay;->captureFailures:I

    .line 745
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->lastCaptureError:Ljava/lang/String;

    .line 746
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureFailures:I

    const/16 v4, 0x8

    if-lt v0, v4, :cond_91

    .line 747
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->failHeadless(Ljava/lang/Throwable;)V

    .line 748
    goto :goto_93

    .line 749
    :cond_91
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z
    :try_end_93
    .catchall {:try_start_7c .. :try_end_93} :catchall_a5

    .line 752
    :goto_93
    if-nez v1, :cond_a4

    .line 753
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 754
    :try_start_98
    iput v6, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 755
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 753
    monitor-exit p0

    goto :goto_a4

    :catchall_a1
    move-exception v0

    monitor-exit p0
    :try_end_a3
    .catchall {:try_start_98 .. :try_end_a3} :catchall_a1

    throw v0

    .line 759
    :cond_a4
    :goto_a4
    return-void

    .line 751
    :catchall_a5
    move-exception p0

    .line 752
    if-nez v1, :cond_b7

    .line 753
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 754
    :try_start_ab
    iput v6, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 755
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 753
    monitor-exit v0

    goto :goto_b7

    :catchall_b4
    move-exception p0

    monitor-exit v0
    :try_end_b6
    .catchall {:try_start_ab .. :try_end_b6} :catchall_b4

    throw p0

    .line 758
    :cond_b7
    :goto_b7
    throw p0

    .line 706
    :cond_b8
    :goto_b8
    return-void
.end method

.method private static cfgInt(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 7

    .line 555
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 557
    :try_start_13
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 558
    array-length v0, p0

    const/4 v1, 0x0

    :goto_1b
    if-lt v1, v0, :cond_1e

    .line 564
    goto :goto_40

    .line 558
    :cond_1e
    aget-object v2, p0, v1

    .line 559
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 560
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 561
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

    .line 558
    :cond_3c
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 564
    :catchall_3f
    move-exception p0

    .line 566
    :goto_40
    return p2
.end method

.method private static compile(ILjava/lang/String;)I
    .registers 4

    .line 685
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 686
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 687
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 688
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 689
    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 690
    aget p1, p1, v1

    if-nez p1, :cond_32

    .line 691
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

    .line 692
    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 693
    return v1

    .line 695
    :cond_32
    return p0
.end method

.method public static configure(IILjava/lang/String;)V
    .registers 16

    .line 177
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->release()V

    .line 178
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->resetStats()V

    .line 179
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 180
    sput p0, Lwq/facemask/EncoderMaskOverlay;->videoW:I

    .line 181
    sput p1, Lwq/facemask/EncoderMaskOverlay;->videoH:I

    .line 182
    const/4 v0, 0x0

    if-lez p0, :cond_1c7

    if-lez p1, :cond_1c7

    if-eqz p2, :cond_1c7

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1d

    goto/16 :goto_1c7

    .line 190
    :cond_1d
    sub-int v1, p0, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    div-int/lit8 v2, p0, 0x32

    const/4 v3, 0x4

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const-string v4, "overlay: "

    const-string v5, "x"

    if-le v1, v2, :cond_5e

    .line 191
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "non-square "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 192
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 193
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 194
    return-void

    .line 196
    :cond_5e
    const-string v1, "ovTex"

    invoke-static {p2, v1, v0}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 197
    const/16 v2, 0xc0

    const/16 v6, 0x1c0

    if-lt v1, v2, :cond_7d

    .line 198
    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    div-int/lit8 v2, v2, 0x8

    mul-int/lit8 v2, v2, 0x8

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 199
    goto :goto_93

    .line 204
    :cond_7d
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    div-int/lit8 v1, v1, 0x8

    mul-int/lit8 v1, v1, 0x8

    const/16 v2, 0x100

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 206
    :goto_93
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    div-int/lit8 v1, v1, 0x8

    mul-int/lit8 v1, v1, 0x8

    const/16 v2, 0x80

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 207
    const-string v1, "ovCap"

    const/16 v2, 0xe0

    invoke-static {p2, v1, v2}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    const/16 v2, 0x180

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v2, 0x60

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 208
    sget v1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v6

    div-int/lit8 v6, v6, 0x8

    mul-int/lit8 v6, v6, 0x8

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 209
    sget v1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    div-int/lit8 v1, v1, 0x8

    mul-int/lit8 v1, v1, 0x8

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 212
    sget v1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v2, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 215
    const-string v1, "ovEvery"

    const/4 v2, 0x1

    invoke-static {p2, v1, v2}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->trackEvery:I

    .line 216
    const-string v1, "ovRefresh"

    invoke-static {p2, v1, v0}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    const/16 v3, 0x64

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->renderIntervalMs:I

    .line 217
    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 218
    sput v0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 220
    :try_start_104
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->initGl()V
    :try_end_107
    .catchall {:try_start_104 .. :try_end_107} :catchall_1a0

    .line 221
    nop

    .line 227
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v1, :cond_19d

    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-nez v1, :cond_112

    goto/16 :goto_19d

    .line 231
    :cond_112
    nop

    .line 233
    :try_start_113
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->initCapture()Z

    move-result v1
    :try_end_117
    .catchall {:try_start_113 .. :try_end_117} :catchall_118

    .line 234
    goto :goto_12c

    :catchall_118
    move-exception v1

    .line 235
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "overlay: capture disabled: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    move v1, v0

    .line 237
    :goto_12c
    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 240
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 241
    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 242
    sget v0, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/lit8 v10, v0, 0x1

    sput v10, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 243
    new-instance v0, Lwq/facemask/EncoderMaskOverlay$Worker;

    sget v8, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v9, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 244
    sget v12, Lwq/facemask/EncoderMaskOverlay;->renderIntervalMs:I

    .line 243
    move-object v6, v0

    move-object v7, p2

    move v11, v1

    invoke-direct/range {v6 .. v12}, Lwq/facemask/EncoderMaskOverlay$Worker;-><init>(Ljava/lang/String;IIIZI)V

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 245
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    const-string v0, "facemask-overlay"

    invoke-virtual {p2, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->setName(Ljava/lang/String;)V

    .line 246
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {p2, v2}, Lwq/facemask/EncoderMaskOverlay$Worker;->setDaemon(Z)V

    .line 247
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {p2}, Lwq/facemask/EncoderMaskOverlay$Worker;->start()V

    .line 248
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "overlay: surface "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " tex="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 249
    const-string p1, " capture="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " mode="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz v1, :cond_18f

    const-string p1, "encoder"

    goto :goto_191

    :cond_18f
    const-string p1, "preview"

    :goto_191
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 248
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 250
    return-void

    .line 228
    :cond_19d
    :goto_19d
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 229
    return-void

    .line 221
    :catchall_1a0
    move-exception p0

    .line 222
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "gl "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 223
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 224
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 225
    return-void

    .line 183
    :cond_1c7
    :goto_1c7
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 184
    return-void
.end method

.method private static draw(F[F[F)V
    .registers 25

    .line 1000
    invoke-static/range {p1 .. p2}, Lwq/facemask/EncoderMaskOverlay;->setWarp([F[F)V

    .line 1001
    const/16 v0, 0x8

    new-array v1, v0, [I

    .line 1002
    const v0, 0x8b8d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 1003
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v3

    .line 1004
    const v0, 0x8894

    const/4 v4, 0x2

    invoke-static {v0, v1, v4}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 1005
    const v0, 0x80c9

    const/4 v5, 0x3

    invoke-static {v0, v1, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 1006
    const v0, 0x80c8

    const/4 v6, 0x4

    invoke-static {v0, v1, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 1007
    const v0, 0x80cb

    const/4 v7, 0x5

    invoke-static {v0, v1, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 1008
    const v0, 0x80ca

    const/4 v8, 0x6

    invoke-static {v0, v1, v8}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 1009
    const/16 v9, 0xbe2

    invoke-static {v9}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v10

    .line 1010
    const/16 v11, 0xb71

    invoke-static {v11}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v12

    .line 1011
    const/16 v13, 0xc11

    invoke-static {v13}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v14

    .line 1012
    const/16 v15, 0xb44

    invoke-static {v15}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v8

    .line 1013
    const/16 v5, 0xb90

    invoke-static {v5}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v4

    .line 1016
    const v6, 0x8892

    :try_start_56
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 1017
    invoke-static {v11}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 1018
    invoke-static {v13}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 1019
    invoke-static {v15}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 1020
    invoke-static {v5}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 1021
    invoke-static {v9}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 1022
    nop

    .line 1023
    nop

    .line 1022
    const/4 v0, 0x1

    const/16 v5, 0x303

    const/16 v15, 0x302

    invoke-static {v15, v5, v0, v5}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 1024
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v15, 0xde1

    invoke-static {v15, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 1025
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    invoke-static {v5, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 1026
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    move/from16 v15, p0

    invoke-static {v5, v15}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 1027
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    sget-object v15, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    invoke-static {v5, v0, v2, v15, v2}, Landroid/opengl/GLES20;->glUniformMatrix3fv(IIZ[FI)V

    .line 1028
    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 1030
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 1031
    sget v16, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    sget-object v21, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    const/16 v17, 0x2

    const/16 v18, 0x1406

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v16 .. v21}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 1032
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 1033
    const/4 v5, 0x4

    invoke-static {v7, v2, v5}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 1034
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V
    :try_end_b3
    .catchall {:try_start_56 .. :try_end_b3} :catchall_e4

    .line 1035
    nop

    .line 1036
    const/4 v5, 0x2

    aget v0, v1, v5

    invoke-static {v6, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 1037
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 1038
    aget v0, v1, v2

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 1039
    const/4 v2, 0x3

    aget v0, v1, v2

    const/4 v2, 0x4

    aget v2, v1, v2

    aget v3, v1, v7

    const/4 v5, 0x6

    aget v1, v1, v5

    invoke-static {v0, v2, v3, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 1040
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1041
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1042
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1043
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1044
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1046
    return-void

    .line 1035
    :catchall_e4
    move-exception v0

    .line 1036
    const/4 v5, 0x2

    aget v5, v1, v5

    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 1037
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 1038
    aget v2, v1, v2

    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 1039
    const/4 v2, 0x3

    aget v2, v1, v2

    const/4 v3, 0x4

    aget v3, v1, v3

    aget v5, v1, v7

    const/4 v6, 0x6

    aget v1, v1, v6

    invoke-static {v2, v3, v5, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 1040
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1041
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1042
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1043
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1044
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 1045
    throw v0
.end method

.method private static drawCapture(ILjava/nio/ByteBuffer;)V
    .registers 28

    .line 852
    const/16 v0, 0xa

    new-array v1, v0, [I

    .line 853
    const v0, 0x8b8d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 854
    const v0, 0x84e0

    const/4 v3, 0x1

    invoke-static {v0, v1, v3}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 855
    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 856
    const v4, 0x8069

    const/4 v5, 0x2

    invoke-static {v4, v1, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 857
    const v4, 0x8d67

    const/4 v6, 0x3

    invoke-static {v4, v1, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 858
    const v4, 0x8ca6

    const/4 v7, 0x4

    invoke-static {v4, v1, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 859
    const/16 v4, 0xba2

    const/4 v8, 0x5

    invoke-static {v4, v1, v8}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 860
    const/16 v4, 0xbe2

    invoke-static {v4}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v9

    .line 861
    const/16 v10, 0xb71

    invoke-static {v10}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v11

    .line 862
    const/16 v12, 0xc11

    invoke-static {v12}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v13

    .line 863
    const/16 v14, 0xb44

    invoke-static {v14}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v15

    .line 864
    const/16 v6, 0xb90

    invoke-static {v6}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v5

    .line 867
    const/16 v16, 0x8

    const/16 v17, 0x7

    const/16 v18, 0x6

    const v7, 0x8d65

    const v8, 0x8d40

    :try_start_5d
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    invoke-static {v8, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 868
    sget v3, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v8, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    invoke-static {v2, v2, v3, v8}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 869
    invoke-static {v4}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 870
    invoke-static {v10}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 871
    invoke-static {v12}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 872
    invoke-static {v14}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 873
    invoke-static {v6}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 874
    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-static {v8, v8, v8, v3}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 875
    const/16 v3, 0x4000

    invoke-static {v3}, Landroid/opengl/GLES20;->glClear(I)V

    .line 877
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 878
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 879
    move/from16 v0, p0

    invoke-static {v7, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 880
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capTex:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 881
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capMvp:I

    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->capMvpData:[F

    const/4 v8, 0x1

    invoke-static {v0, v8, v2, v3, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 882
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capSt:I

    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->capStData:[F

    invoke-static {v0, v8, v2, v3, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 883
    const v0, 0x8892

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 884
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 885
    sget v19, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    sget-object v24, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    const/16 v20, 0x3

    const/16 v21, 0x1406

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v19 .. v24}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 886
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 887
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 888
    sget v19, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    sget-object v24, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    const/16 v20, 0x2

    const/16 v21, 0x1406

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v19 .. v24}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 889
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 890
    const/4 v3, 0x4

    const/4 v8, 0x5

    invoke-static {v8, v2, v3}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 891
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 892
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 894
    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 895
    sget v21, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v22, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 896
    nop

    .line 895
    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v23, 0x1908

    const/16 v24, 0x1401

    move-object/from16 v25, p1

    invoke-static/range {v19 .. v25}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V
    :try_end_102
    .catchall {:try_start_5d .. :try_end_102} :catchall_143

    .line 897
    nop

    .line 898
    const/4 v3, 0x4

    aget v0, v1, v3

    const v3, 0x8d40

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 899
    const/4 v3, 0x5

    aget v0, v1, v3

    aget v3, v1, v18

    aget v8, v1, v17

    aget v6, v1, v16

    invoke-static {v0, v3, v8, v6}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 900
    const/4 v3, 0x2

    aget v0, v1, v3

    const/16 v3, 0xde1

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 901
    const/4 v3, 0x3

    aget v0, v1, v3

    invoke-static {v7, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 902
    const/4 v3, 0x1

    aget v0, v1, v3

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 903
    aget v0, v1, v2

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 904
    invoke-static {v4, v9}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 905
    invoke-static {v10, v11}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 906
    invoke-static {v12, v13}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 907
    invoke-static {v14, v15}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 908
    const/16 v1, 0xb90

    invoke-static {v1, v5}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 910
    return-void

    .line 897
    :catchall_143
    move-exception v0

    .line 898
    const/4 v3, 0x4

    aget v3, v1, v3

    const v6, 0x8d40

    invoke-static {v6, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 899
    const/4 v3, 0x5

    aget v3, v1, v3

    aget v6, v1, v18

    aget v8, v1, v17

    aget v14, v1, v16

    invoke-static {v3, v6, v8, v14}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 900
    const/4 v3, 0x2

    aget v3, v1, v3

    const/16 v6, 0xde1

    invoke-static {v6, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 901
    const/4 v3, 0x3

    aget v3, v1, v3

    invoke-static {v7, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 902
    const/4 v3, 0x1

    aget v3, v1, v3

    invoke-static {v3}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 903
    aget v1, v1, v2

    invoke-static {v1}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 904
    invoke-static {v4, v9}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 905
    invoke-static {v10, v11}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 906
    invoke-static {v12, v13}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 907
    const/16 v1, 0xb44

    invoke-static {v1, v15}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 908
    const/16 v1, 0xb90

    invoke-static {v1, v5}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 909
    throw v0
.end method

.method private static failHeadless(Ljava/lang/Throwable;)V
    .registers 3

    .line 913
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-eqz v0, :cond_3b

    .line 914
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 915
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 916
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

    .line 917
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 918
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 920
    :cond_3b
    return-void
.end method

.method private static fillEmpty(Ljava/nio/ByteBuffer;I)V
    .registers 5

    .line 1479
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 1480
    const/4 v0, 0x0

    move v1, v0

    :goto_5
    mul-int/lit8 v2, p1, 0x4

    if-lt v1, v2, :cond_d

    .line 1483
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 1484
    return-void

    .line 1481
    :cond_d
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 1480
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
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

    .line 820
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-lt v1, v0, :cond_6

    .line 832
    const/4 p0, 0x0

    return-object p0

    .line 820
    :cond_6
    aget-object v2, p1, v1

    .line 821
    nop

    .line 822
    move-object v3, p0

    :goto_a
    if-eqz v3, :cond_20

    const-class v4, Ljava/lang/Object;

    if-ne v3, v4, :cond_11

    goto :goto_20

    .line 824
    :cond_11
    :try_start_11
    invoke-virtual {v3, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 825
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_1a

    .line 826
    return-object v4

    .line 827
    :catchall_1a
    move-exception v4

    .line 829
    invoke-virtual {v3}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v3

    goto :goto_a

    .line 820
    :cond_20
    :goto_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private static floatBuffer([F)Ljava/nio/FloatBuffer;
    .registers 3

    .line 676
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 677
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 676
    nop

    .line 678
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 679
    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 680
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 681
    return-object v0
.end method

.method private static initCapture()Z
    .registers 14

    .line 608
    const v0, 0x8b31

    const-string v1, "attribute vec3 aPos;\nattribute vec2 aUv;\nuniform mat4 uMvp;\nuniform mat4 uSt;\nvarying vec2 vUv;\nvoid main() {\n  vec4 t = uSt * vec4(aUv, 0.0, 1.0);\n  vUv = vec2(t.x, 1.0 - t.y);\n  gl_Position = uMvp * vec4(aPos, 1.0);\n}\n"

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v0

    .line 609
    const v1, 0x8b30

    const-string v2, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES uTex;\nvarying vec2 vUv;\nvoid main() {\n  gl_FragColor = texture2D(uTex, vUv);\n}\n"

    invoke-static {v1, v2}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v1

    .line 610
    const/4 v2, 0x0

    if-eqz v0, :cond_16c

    if-nez v1, :cond_19

    goto/16 :goto_16c

    .line 613
    :cond_19
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v3

    sput v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    .line 614
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 615
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 616
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 617
    const/4 v3, 0x1

    new-array v4, v3, [I

    .line 618
    sget v5, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const v6, 0x8b82

    invoke-static {v5, v6, v4, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 619
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 620
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 621
    aget v0, v4, v2

    if-nez v0, :cond_63

    .line 622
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

    .line 623
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 624
    sput v2, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    .line 625
    return v2

    .line 627
    :cond_63
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "aPos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    .line 628
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "aUv"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    .line 629
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "uMvp"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capMvp:I

    .line 630
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "uSt"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capSt:I

    .line 631
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "uTex"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capTex:I

    .line 633
    new-array v0, v3, [I

    .line 634
    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 635
    aget v0, v0, v2

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    .line 636
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 637
    const/16 v0, 0x2801

    const/16 v4, 0x2601

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 638
    const/16 v0, 0x2800

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 639
    const/16 v0, 0x2802

    const v4, 0x812f

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 640
    const/16 v0, 0x2803

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 641
    nop

    .line 642
    sget v8, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v9, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 641
    const/16 v5, 0xde1

    const/4 v6, 0x0

    const/16 v7, 0x1908

    const/4 v10, 0x0

    const/16 v11, 0x1908

    const/16 v12, 0x1401

    const/4 v13, 0x0

    invoke-static/range {v5 .. v13}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 643
    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 645
    new-array v0, v3, [I

    .line 646
    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 647
    aget v0, v0, v2

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    .line 648
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    const v4, 0x8d40

    invoke-static {v4, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 649
    nop

    .line 650
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    .line 649
    const v5, 0x8ce0

    invoke-static {v4, v5, v1, v0, v2}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 651
    invoke-static {v4}, Landroid/opengl/GLES20;->glCheckFramebufferStatus(I)I

    move-result v0

    .line 652
    invoke-static {v4, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 653
    const v1, 0x8cd5

    if-eq v0, v1, :cond_111

    .line 654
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

    .line 655
    return v2

    .line 658
    :cond_111
    nop

    .line 659
    const/16 v0, 0xc

    new-array v0, v0, [F

    fill-array-data v0, :array_16e

    .line 658
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    .line 660
    const/16 v0, 0x20

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 661
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 660
    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    .line 663
    const/4 v0, 0x3

    new-array v0, v0, [Lwq/facemask/EncoderMaskOverlay$Capture;

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    .line 664
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    mul-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x4

    .line 665
    move v1, v2

    :goto_140
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v4, v4

    if-lt v1, v4, :cond_146

    .line 672
    return v3

    .line 666
    :cond_146
    new-instance v4, Lwq/facemask/EncoderMaskOverlay$Capture;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lwq/facemask/EncoderMaskOverlay$Capture;-><init>(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 667
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    iput-object v5, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    .line 668
    sget v5, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    mul-int/2addr v5, v6

    new-array v5, v5, [I

    iput-object v5, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    .line 669
    iput v2, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 670
    sget-object v5, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    aput-object v4, v5, v1

    .line 665
    add-int/lit8 v1, v1, 0x1

    goto :goto_140

    .line 611
    :cond_16c
    :goto_16c
    return v2

    nop

    :array_16e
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

    .line 570
    const v0, 0x8b31

    const-string v1, "attribute vec2 aPos;\nuniform mat3 uWarp;\nvarying vec2 vUv;\nvoid main() {\n  vec2 q = vec2(aPos.x * 0.5 + 0.5, 0.5 - aPos.y * 0.5);\n  vec2 p = (uWarp * vec3(q, 1.0)).xy;\n  vUv = vec2(p.x, p.y);\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v0

    .line 571
    const v1, 0x8b30

    const-string v2, "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

    invoke-static {v1, v2}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v1

    .line 572
    if-eqz v0, :cond_c5

    if-eqz v1, :cond_c5

    .line 575
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 576
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 577
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 578
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 579
    const/4 v2, 0x1

    new-array v3, v2, [I

    .line 580
    sget v4, Lwq/facemask/EncoderMaskOverlay;->program:I

    const v5, 0x8b82

    const/4 v6, 0x0

    invoke-static {v4, v5, v3, v6}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 581
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 582
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 583
    aget v0, v3, v6

    if-eqz v0, :cond_a3

    .line 589
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "aPos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    .line 590
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uTex"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    .line 591
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uAlpha"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    .line 592
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uWarp"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    .line 594
    new-array v0, v2, [I

    .line 595
    invoke-static {v2, v0, v6}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 596
    aget v0, v0, v6

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 597
    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 598
    const/16 v0, 0x2801

    const/16 v2, 0x2601

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 599
    const/16 v0, 0x2800

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 600
    const/16 v0, 0x2802

    const v2, 0x812f

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 601
    const/16 v0, 0x2803

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 602
    invoke-static {v1, v6}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 604
    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_ce

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 605
    return-void

    .line 584
    :cond_a3
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v0

    .line 585
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 586
    sput v6, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 587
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

    .line 573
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

    .line 515
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return v0
.end method

.method public static isReady()Z
    .registers 7

    .line 493
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    if-lez v0, :cond_a

    .line 494
    return v1

    .line 496
    :cond_a
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->encoderTracking:Z

    const/4 v4, 0x0

    if-eqz v0, :cond_2b

    .line 501
    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    cmp-long v0, v5, v2

    if-nez v0, :cond_2a

    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    cmp-long v0, v5, v2

    if-lez v0, :cond_2a

    .line 502
    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    cmp-long v0, v5, v2

    if-lez v0, :cond_2a

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2a

    .line 501
    return v1

    :cond_2a
    return v4

    .line 509
    :cond_2b
    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    cmp-long v0, v5, v2

    if-nez v0, :cond_46

    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    cmp-long v0, v5, v2

    if-lez v0, :cond_46

    .line 510
    invoke-static {}, Lwq/facemask/MaskPose;->drawablePublished()I

    move-result v0

    if-nez v0, :cond_46

    .line 511
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_46

    .line 509
    return v1

    :cond_46
    return v4
.end method

.method private static newestCaptureLocked()Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 11

    .line 1446
    nop

    .line 1447
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    .line 1448
    const/4 v1, 0x0

    if-nez v0, :cond_7

    .line 1449
    return-object v1

    .line 1451
    :cond_7
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_a
    const/4 v5, 0x2

    if-lt v4, v2, :cond_2e

    .line 1457
    if-eqz v1, :cond_2d

    .line 1458
    array-length v2, v0

    move v4, v3

    :goto_11
    if-lt v4, v2, :cond_17

    .line 1464
    const/4 v0, 0x3

    iput v0, v1, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    goto :goto_2d

    .line 1458
    :cond_17
    aget-object v6, v0, v4

    .line 1459
    if-eqz v6, :cond_2a

    if-eq v6, v1, :cond_2a

    iget v7, v6, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    if-ne v7, v5, :cond_2a

    .line 1460
    iput v3, v6, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 1461
    sget-wide v6, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    sput-wide v6, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    .line 1458
    :cond_2a
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    .line 1466
    :cond_2d
    :goto_2d
    return-object v1

    .line 1451
    :cond_2e
    aget-object v6, v0, v4

    .line 1452
    if-eqz v6, :cond_41

    iget v7, v6, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    if-ne v7, v5, :cond_41

    .line 1453
    if-eqz v1, :cond_40

    iget-wide v7, v6, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    iget-wide v9, v1, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    cmp-long v5, v7, v9

    if-lez v5, :cond_41

    .line 1454
    :cond_40
    move-object v1, v6

    .line 1451
    :cond_41
    add-int/lit8 v4, v4, 0x1

    goto :goto_a
.end method

.method public static onFrame(Ljava/lang/Object;)V
    .registers 14

    .line 259
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    if-eqz v0, :cond_131

    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-nez v0, :cond_a

    goto/16 :goto_131

    .line 262
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 263
    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-eqz v2, :cond_18

    if-eqz p0, :cond_18

    .line 264
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->capture(Ljava/lang/Object;)V

    goto :goto_1f

    .line 265
    :cond_18
    sget-boolean p0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-nez p0, :cond_1f

    .line 268
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    goto :goto_20

    .line 265
    :cond_1f
    :goto_1f
    nop

    .line 270
    :goto_20
    nop

    .line 271
    nop

    .line 272
    nop

    .line 273
    nop

    .line 274
    nop

    .line 275
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 276
    :try_start_28
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    const/4 v3, -0x1

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v2, :cond_47

    .line 277
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 278
    sget v8, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 279
    sget v9, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 280
    sget-boolean v10, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 281
    new-array v11, v4, [F

    .line 282
    sget-object v12, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v12, v7, v11, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 283
    sput-object v6, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 284
    sput v3, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    move-object v6, v2

    move v3, v8

    goto :goto_4a

    .line 276
    :cond_47
    move v9, v5

    move-object v11, v6

    move v10, v7

    .line 275
    :goto_4a
    monitor-exit p0
    :try_end_4b
    .catchall {:try_start_28 .. :try_end_4b} :catchall_12e

    .line 287
    if-eqz v6, :cond_8b

    sget p0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-eq v3, p0, :cond_8b

    .line 289
    :try_start_51
    invoke-static {v6}, Lwq/facemask/EncoderMaskOverlay;->upload(Ljava/nio/ByteBuffer;)V

    .line 290
    sput v3, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 291
    sput v9, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 292
    sput-boolean v10, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 293
    if-eqz v11, :cond_8b

    .line 294
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v11, v7, p0, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_61
    .catchall {:try_start_51 .. :try_end_61} :catchall_62

    .line 296
    goto :goto_8b

    :catchall_62
    move-exception p0

    .line 297
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "upload "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 298
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 299
    sput-boolean v7, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 300
    return-void

    .line 306
    :cond_8b
    :goto_8b
    sget-wide v2, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    const-wide/16 v8, 0x0

    cmp-long p0, v2, v8

    if-eqz p0, :cond_95

    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 307
    :cond_95
    nop

    .line 309
    const/4 p0, 0x1

    :try_start_97
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    invoke-static {v0, v1, v2}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v0
    :try_end_9d
    .catchall {:try_start_97 .. :try_end_9d} :catchall_c1

    .line 310
    if-ne v0, p0, :cond_c4

    .line 313
    :try_start_9f
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v1, v1

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 314
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    aget v3, v2, v7

    mul-float/2addr v3, v1

    aput v3, v2, v7

    .line 315
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    aget v3, v2, p0

    mul-float/2addr v3, v1

    aput v3, v2, p0

    .line 316
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    const/4 v3, 0x2

    aget v4, v2, v3

    mul-float/2addr v4, v1

    aput v4, v2, v3
    :try_end_be
    .catchall {:try_start_9f .. :try_end_be} :catchall_bf

    goto :goto_c3

    .line 318
    :catchall_bf
    move-exception v1

    goto :goto_c3

    :catchall_c1
    move-exception v0

    move v0, v7

    :goto_c3
    nop

    .line 320
    :cond_c4
    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-ltz v1, :cond_12d

    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    const v2, 0x3b449ba6    # 0.003f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_12d

    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    if-eqz v1, :cond_12d

    .line 321
    if-ne v0, p0, :cond_12d

    .line 323
    :try_start_d7
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    const/4 v0, 0x6

    aget p0, p0, v0

    .line 324
    cmpg-float v0, p0, v5

    if-gez v0, :cond_e2

    .line 325
    nop

    .line 326
    goto :goto_ea

    :cond_e2
    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v0, p0, v5

    if-lez v0, :cond_e9

    .line 327
    goto :goto_ea

    .line 326
    :cond_e9
    move v5, p0

    .line 329
    :goto_ea
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 330
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    invoke-static {v5, p0, v2}, Lwq/facemask/EncoderMaskOverlay;->draw(F[F[F)V

    .line 331
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    long-to-int p0, v2

    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 332
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    :try_end_104
    .catchall {:try_start_d7 .. :try_end_104} :catchall_105

    .line 333
    goto :goto_12d

    :catchall_105
    move-exception p0

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "draw "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 335
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 336
    sput-boolean v7, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 339
    :cond_12d
    :goto_12d
    return-void

    .line 275
    :catchall_12e
    move-exception v0

    :try_start_12f
    monitor-exit p0
    :try_end_130
    .catchall {:try_start_12f .. :try_end_130} :catchall_12e

    throw v0

    .line 260
    :cond_131
    :goto_131
    return-void
.end method

.method private static publish(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 6

    .line 1085
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1086
    :try_start_3
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 1087
    sput p1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 1088
    sput p2, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 1089
    sput-boolean p3, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 1090
    if-eqz p4, :cond_15

    .line 1091
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x7

    const/4 p2, 0x0

    invoke-static {p4, p2, p0, p2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1092
    goto :goto_1b

    .line 1093
    :cond_15
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x0

    invoke-static {p0, p1}, Ljava/util/Arrays;->fill([FF)V

    .line 1095
    :goto_1b
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 1085
    monitor-exit v0

    .line 1097
    return-void

    .line 1085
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

    .line 837
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 838
    return-object v0

    .line 840
    :cond_4
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 841
    instance-of p1, p0, [F

    if-eqz p1, :cond_13

    .line 842
    check-cast p0, [F

    .line 843
    array-length p1, p0

    if-lt p1, p2, :cond_12

    move-object v0, p0

    :cond_12
    return-object v0

    .line 845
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

    .line 780
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 781
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->snapshotClass:Ljava/lang/Class;

    const-string v2, "textureId"

    if-eq v1, v0, :cond_57

    .line 785
    const-string v1, "texId"

    const-string v3, "texture"

    filled-new-array {v2, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->findField(Ljava/lang/Class;[Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    .line 786
    nop

    .line 787
    const-string v1, "surfaceTransform"

    const-string v3, "surfaceTextureMatrix"

    const-string v4, "stMatrix"

    const-string v5, "transformMatrix"

    const-string v6, "texMatrix"

    filled-new-array {v4, v5, v6, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 786
    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->findField(Ljava/lang/Class;[Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fStMatrix:Ljava/lang/reflect/Field;

    .line 788
    nop

    .line 789
    const-string v1, "transform"

    const-string v3, "mvpMatrix"

    const-string v4, "mvp"

    const-string v5, "vertexMatrix"

    filled-new-array {v3, v4, v5, v1}, [Ljava/lang/String;

    move-result-object v1

    .line 788
    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->findField(Ljava/lang/Class;[Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fMvpMatrix:Ljava/lang/reflect/Field;

    .line 790
    nop

    .line 791
    const-string v1, "uv"

    const-string v3, "uvCoords"

    const-string v4, "textureCoords"

    const-string v5, "texCoords"

    const-string v6, "textureCoordinates"

    filled-new-array {v4, v5, v6, v1, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 790
    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->findField(Ljava/lang/Class;[Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fTextureCoords:Ljava/lang/reflect/Field;

    .line 792
    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->snapshotClass:Ljava/lang/Class;

    .line 794
    :cond_57
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_a8

    .line 797
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    .line 798
    const/4 v1, 0x0

    if-gtz v0, :cond_65

    .line 799
    return v1

    .line 801
    :cond_65
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->fStMatrix:Ljava/lang/reflect/Field;

    const/16 v3, 0x10

    invoke-static {v2, p0, v3}, Lwq/facemask/EncoderMaskOverlay;->readFloatArray(Ljava/lang/reflect/Field;Ljava/lang/Object;I)[F

    move-result-object v2

    .line 802
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->fMvpMatrix:Ljava/lang/reflect/Field;

    invoke-static {v4, p0, v3}, Lwq/facemask/EncoderMaskOverlay;->readFloatArray(Ljava/lang/reflect/Field;Ljava/lang/Object;I)[F

    move-result-object v4

    .line 803
    sget-object v5, Lwq/facemask/EncoderMaskOverlay;->fTextureCoords:Ljava/lang/reflect/Field;

    const/16 v6, 0x8

    invoke-static {v5, p0, v6}, Lwq/facemask/EncoderMaskOverlay;->readFloatArray(Ljava/lang/reflect/Field;Ljava/lang/Object;I)[F

    move-result-object p0

    .line 807
    if-eqz v2, :cond_81

    array-length v5, v2

    if-lt v5, v3, :cond_81

    goto :goto_83

    :cond_81
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->IDENTITY4:[F

    :goto_83
    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->capStData:[F

    .line 808
    if-eqz v4, :cond_8b

    array-length v2, v4

    if-lt v2, v3, :cond_8b

    goto :goto_8d

    :cond_8b
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->IDENTITY4:[F

    :goto_8d
    sput-object v4, Lwq/facemask/EncoderMaskOverlay;->capMvpData:[F

    .line 809
    if-eqz p0, :cond_94

    array-length v2, p0

    if-ge v2, v6, :cond_96

    .line 810
    :cond_94
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->DEFAULT_UV:[F

    .line 812
    :cond_96
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v2}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 813
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v2, p0, v1, v6}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    .line 814
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 815
    sput v1, Lwq/facemask/EncoderMaskOverlay;->captureFailures:I

    .line 816
    return v0

    .line 795
    :cond_a8
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, v2}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static release()V
    .registers 10

    .line 389
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 390
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 391
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 392
    sget v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    sput v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 393
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 394
    const/4 v3, 0x0

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 395
    if-eqz v1, :cond_28

    .line 396
    invoke-static {v1, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 397
    invoke-virtual {v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 399
    const-wide/16 v4, 0x320

    :try_start_1c
    invoke-virtual {v1, v4, v5}, Lwq/facemask/EncoderMaskOverlay$Worker;->join(J)V
    :try_end_1f
    .catch Ljava/lang/InterruptedException; {:try_start_1c .. :try_end_1f} :catch_20

    .line 400
    goto :goto_28

    :catch_20
    move-exception v1

    .line 401
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 408
    :cond_28
    :goto_28
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 409
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 410
    :try_start_2e
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 411
    const/4 v4, -0x1

    sput v4, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 412
    const/4 v5, 0x0

    sput v5, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 413
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 409
    monitor-exit v1
    :try_end_39
    .catchall {:try_start_2e .. :try_end_39} :catchall_c4

    .line 415
    sget-object v6, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v6

    .line 416
    :try_start_3c
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    if-eqz v1, :cond_50

    .line 417
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v7, v1

    move v8, v0

    :goto_44
    if-lt v8, v7, :cond_47

    goto :goto_50

    :cond_47
    aget-object v9, v1, v8

    .line 418
    if-eqz v9, :cond_4d

    .line 419
    iput v0, v9, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 417
    :cond_4d
    add-int/lit8 v8, v8, 0x1

    goto :goto_44

    .line 423
    :cond_50
    :goto_50
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 415
    monitor-exit v6
    :try_end_56
    .catchall {:try_start_3c .. :try_end_56} :catchall_c1

    .line 425
    sput v4, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 426
    sput v5, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 427
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 428
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v1, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 429
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v1, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 431
    :try_start_66
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz v1, :cond_73

    .line 432
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 434
    :cond_73
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    if-eqz v1, :cond_80

    .line 435
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 437
    :cond_80
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v1, :cond_89

    .line 438
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 440
    :cond_89
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    if-eqz v1, :cond_92

    .line 441
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 443
    :cond_92
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    if-eqz v1, :cond_a2

    .line 444
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V
    :try_end_9f
    .catchall {:try_start_66 .. :try_end_9f} :catchall_a0

    goto :goto_a1

    .line 446
    :catchall_a0
    move-exception v1

    :goto_a1
    nop

    .line 448
    :cond_a2
    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 449
    sput v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    .line 450
    sput v0, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    .line 451
    sput v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 452
    sput v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    .line 453
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 454
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 455
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    .line 456
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    .line 457
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    .line 458
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->snapshotClass:Ljava/lang/Class;

    .line 459
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    .line 460
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fStMatrix:Ljava/lang/reflect/Field;

    .line 461
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fMvpMatrix:Ljava/lang/reflect/Field;

    .line 462
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fTextureCoords:Ljava/lang/reflect/Field;

    .line 463
    return-void

    .line 415
    :catchall_c1
    move-exception v0

    :try_start_c2
    monitor-exit v6
    :try_end_c3
    .catchall {:try_start_c2 .. :try_end_c3} :catchall_c1

    throw v0

    .line 409
    :catchall_c4
    move-exception v0

    :try_start_c5
    monitor-exit v1
    :try_end_c6
    .catchall {:try_start_c5 .. :try_end_c6} :catchall_c4

    throw v0
.end method

.method private static releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    .registers 3

    .line 1470
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1471
    if-eqz p0, :cond_8

    .line 1472
    const/4 v1, 0x0

    :try_start_6
    iput v1, p0, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 1474
    :cond_8
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 1470
    monitor-exit v0

    .line 1476
    return-void

    .line 1470
    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_f

    throw p0
.end method

.method private static reserveCapture()Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 6

    .line 762
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 763
    :try_start_3
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 764
    monitor-exit v0

    return-object v2

    .line 766
    :cond_a
    const/4 v1, 0x0

    :goto_b
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v3, v3

    if-lt v1, v3, :cond_12

    .line 775
    monitor-exit v0

    return-object v2

    .line 767
    :cond_12
    sget v3, Lwq/facemask/EncoderMaskOverlay;->captureCursor:I

    add-int/2addr v3, v1

    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v4, v4

    rem-int/2addr v3, v4

    .line 768
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    aget-object v4, v4, v3

    .line 769
    if-eqz v4, :cond_2f

    iget v5, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    if-nez v5, :cond_2f

    .line 770
    const/4 v1, 0x1

    iput v1, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 771
    add-int/2addr v3, v1

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v1, v1

    rem-int/2addr v3, v1

    sput v3, Lwq/facemask/EncoderMaskOverlay;->captureCursor:I

    .line 772
    monitor-exit v0

    return-object v4

    .line 766
    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 762
    :catchall_32
    move-exception v1

    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_32

    throw v1
.end method

.method public static reset()V
    .registers 8

    .line 351
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 352
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 353
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 354
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 355
    sget v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 356
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 357
    if-eqz v1, :cond_19

    .line 359
    invoke-static {v1, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 360
    invoke-virtual {v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 363
    :cond_19
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 364
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 365
    const/4 v2, 0x0

    :try_start_20
    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 366
    const/4 v2, -0x1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 367
    const/4 v3, 0x0

    sput v3, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 368
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 364
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_20 .. :try_end_2b} :catchall_5c

    .line 370
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 371
    :try_start_2e
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    if-eqz v1, :cond_42

    .line 372
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v5, v1

    move v6, v0

    :goto_36
    if-lt v6, v5, :cond_39

    goto :goto_42

    :cond_39
    aget-object v7, v1, v6

    .line 373
    if-eqz v7, :cond_3f

    .line 374
    iput v0, v7, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 372
    :cond_3f
    add-int/lit8 v6, v6, 0x1

    goto :goto_36

    .line 378
    :cond_42
    :goto_42
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 370
    monitor-exit v4
    :try_end_48
    .catchall {:try_start_2e .. :try_end_48} :catchall_59

    .line 380
    sput v2, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 381
    sput v3, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 382
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 383
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([FF)V

    .line 384
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([FF)V

    .line 385
    return-void

    .line 370
    :catchall_59
    move-exception v0

    :try_start_5a
    monitor-exit v4
    :try_end_5b
    .catchall {:try_start_5a .. :try_end_5b} :catchall_59

    throw v0

    .line 364
    :catchall_5c
    move-exception v0

    :try_start_5d
    monitor-exit v1
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_5c

    throw v0
.end method

.method public static resetStats()V
    .registers 4

    .line 467
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    .line 468
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    .line 469
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    .line 470
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    .line 471
    const/4 v2, 0x0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    .line 472
    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 473
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    .line 474
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    .line 475
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    .line 476
    sput v2, Lwq/facemask/EncoderMaskOverlay;->captureFailures:I

    .line 477
    const-string v3, ""

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->lastCaptureError:Ljava/lang/String;

    .line 478
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 479
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->lastCaptureMs:J

    .line 480
    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->encoderTracking:Z

    .line 481
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 482
    sput v2, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 483
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    .line 484
    return-void
.end method

.method private static scaleRgba([III[III)V
    .registers 23

    .line 1064
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    const/4 v6, 0x0

    if-ne v1, v4, :cond_16

    if-ne v2, v5, :cond_16

    .line 1065
    mul-int/2addr v1, v2

    invoke-static {v0, v6, v3, v6, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1066
    return-void

    .line 1068
    :cond_16
    shl-int/lit8 v7, v2, 0x10

    const/4 v8, 0x1

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v9

    div-int/2addr v7, v9

    .line 1069
    shl-int/lit8 v9, v1, 0x10

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v10

    div-int/2addr v9, v10

    .line 1070
    nop

    .line 1071
    move v10, v6

    move v11, v10

    :goto_28
    if-lt v10, v5, :cond_2b

    .line 1081
    return-void

    .line 1072
    :cond_2b
    add-int/lit8 v12, v2, -0x1

    shr-int/lit8 v13, v11, 0x10

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    mul-int/2addr v12, v1

    .line 1073
    mul-int v13, v10, v4

    .line 1074
    nop

    .line 1075
    move v14, v6

    move v15, v14

    :goto_39
    if-lt v14, v4, :cond_3f

    .line 1079
    add-int/2addr v11, v7

    .line 1071
    add-int/lit8 v10, v10, 0x1

    goto :goto_28

    .line 1076
    :cond_3f
    add-int v16, v13, v14

    add-int/lit8 v6, v1, -0x1

    shr-int/lit8 v8, v15, 0x10

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    add-int/2addr v6, v12

    aget v6, v0, v6

    aput v6, v3, v16

    .line 1077
    add-int/2addr v15, v9

    .line 1075
    add-int/lit8 v14, v14, 0x1

    const/4 v6, 0x0

    const/4 v8, 0x1

    goto :goto_39
.end method

.method private static setEnabled(IZ)V
    .registers 2

    .line 1049
    if-eqz p1, :cond_6

    .line 1050
    invoke-static {p0}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 1051
    goto :goto_9

    .line 1052
    :cond_6
    invoke-static {p0}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 1054
    :goto_9
    return-void
.end method

.method private static setWarp([F[F)V
    .registers 13

    .line 964
    const/4 v0, 0x2

    aget v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_c

    aget v1, p0, v0

    goto :goto_d

    :cond_c
    move v1, v2

    .line 965
    :goto_d
    aget v3, p1, v0

    cmpl-float v3, v3, v2

    if-lez v3, :cond_16

    aget v3, p1, v0

    goto :goto_17

    :cond_16
    move v3, v2

    .line 968
    :goto_17
    div-float/2addr v1, v3

    .line 969
    const/high16 v3, 0x3e800000    # 0.25f

    cmpg-float v4, v1, v3

    if-gez v4, :cond_21

    .line 970
    nop

    .line 971
    move v1, v3

    goto :goto_28

    :cond_21
    const/high16 v3, 0x40800000    # 4.0f

    cmpl-float v4, v1, v3

    if-lez v4, :cond_28

    .line 972
    move v1, v3

    .line 975
    :cond_28
    :goto_28
    const/4 v3, 0x3

    aget v4, p0, v3

    aget v5, p1, v3

    sub-float/2addr v4, v5

    .line 976
    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 977
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 978
    const/4 v5, 0x0

    aget v7, p0, v5

    sget v8, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v8, v8

    div-float/2addr v7, v8

    .line 979
    const/4 v8, 0x1

    aget p0, p0, v8

    sget v9, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v9, v9

    div-float/2addr p0, v9

    .line 980
    aget v9, p1, v5

    sget v10, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v10, v10

    div-float/2addr v9, v10

    .line 981
    aget p1, p1, v8

    sget v10, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v10, v10

    div-float/2addr p1, v10

    .line 982
    mul-float/2addr v6, v1

    .line 983
    neg-float v10, v1

    mul-float/2addr v10, v4

    .line 984
    mul-float/2addr v1, v4

    .line 985
    nop

    .line 988
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v6, v4, v5

    .line 989
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v1, v4, v8

    .line 990
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v5, 0x0

    aput v5, v4, v0

    .line 991
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v10, v0, v3

    .line 992
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v3, 0x4

    aput v6, v0, v3

    .line 993
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v3, 0x5

    aput v5, v0, v3

    .line 994
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    mul-float v3, v6, v9

    mul-float/2addr v10, p1

    add-float/2addr v3, v10

    sub-float/2addr v7, v3

    const/4 v3, 0x6

    aput v7, v0, v3

    .line 995
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    mul-float/2addr v1, v9

    mul-float/2addr v6, p1

    add-float/2addr v1, v6

    sub-float/2addr p0, v1

    const/4 p1, 0x7

    aput p0, v0, p1

    .line 996
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/16 p1, 0x8

    aput v2, p0, p1

    .line 997
    return-void
.end method

.method public static stats()Ljava/lang/String;
    .registers 11

    .line 519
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

    .line 520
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

    .line 521
    const-string v1, " cap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    if-eqz v1, :cond_45

    sget v1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    goto :goto_46

    :cond_45
    const/4 v1, 0x0

    :goto_46
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 522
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

    .line 523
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

    .line 519
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 524
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    const-wide/16 v2, 0x0

    if-nez v1, :cond_8a

    sget-wide v4, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    cmp-long v1, v4, v2

    if-lez v1, :cond_af

    .line 525
    :cond_8a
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

    .line 527
    :cond_af
    sget-wide v4, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    cmp-long v1, v4, v2

    if-lez v1, :cond_ce

    .line 528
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

    .line 530
    :cond_ce
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    const-string v4, "ms"

    if-lez v1, :cond_f1

    .line 531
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

    .line 533
    :cond_f1
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    if-lez v1, :cond_112

    .line 534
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

    .line 536
    :cond_112
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sget-wide v7, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    sub-long/2addr v5, v7

    .line 537
    const-wide/16 v7, 0x3e8

    cmp-long v1, v5, v7

    if-lez v1, :cond_16d

    .line 538
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " poseHz="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v9, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    mul-long/2addr v9, v7

    div-long/2addr v9, v5

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 539
    const-string v1, " drawHz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v9, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    mul-long/2addr v9, v7

    div-long/2addr v9, v5

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 538
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 540
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    if-nez v1, :cond_152

    sget-wide v9, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    cmp-long v1, v9, v2

    if-lez v1, :cond_16d

    .line 541
    :cond_152
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " trackHz="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    mul-long/2addr v1, v7

    div-long/2addr v1, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 544
    :cond_16d
    invoke-static {}, Lwq/facemask/AudioSync;->leadMs()I

    move-result v1

    .line 545
    if-ltz v1, :cond_18e

    .line 546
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

    .line 548
    :cond_18e
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1af

    .line 549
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

    .line 551
    :cond_1af
    return-object v0
.end method

.method private static takeCapture(J)Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 4

    .line 1427
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1428
    :try_start_3
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->newestCaptureLocked()Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object v1

    .line 1429
    if-eqz v1, :cond_b

    .line 1430
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_19

    return-object v1

    .line 1433
    :cond_b
    :try_start_b
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v1, p0, p1}, Ljava/lang/Object;->wait(J)V
    :try_end_10
    .catch Ljava/lang/InterruptedException; {:try_start_b .. :try_end_10} :catch_11
    .catchall {:try_start_b .. :try_end_10} :catchall_19

    goto :goto_12

    .line 1434
    :catch_11
    move-exception p0

    :goto_12
    nop

    .line 1436
    :try_start_13
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->newestCaptureLocked()Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1427
    :catchall_19
    move-exception p0

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_13 .. :try_end_1b} :catchall_19

    throw p0
.end method

.method private static unbindTextureUnit0([I)V
    .registers 3

    .line 935
    const/4 v0, 0x1

    aget v0, p0, v0

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 936
    const/4 v0, 0x0

    aget p0, p0, v0

    invoke-static {p0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 937
    return-void
.end method

.method private static upload(Ljava/nio/ByteBuffer;)V
    .registers 12

    .line 940
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v0

    .line 942
    const/4 v1, 0x0

    :try_start_5
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 943
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v2, 0xde1

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 944
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    if-nez v1, :cond_2a

    .line 945
    nop

    .line 946
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 945
    const/16 v2, 0xde1

    const/4 v3, 0x0

    const/16 v4, 0x1908

    const/4 v7, 0x0

    const/16 v8, 0x1908

    const/16 v9, 0x1401

    move-object v10, p0

    invoke-static/range {v2 .. v10}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 947
    const/4 p0, 0x1

    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 948
    goto :goto_3d

    .line 949
    :cond_2a
    nop

    .line 950
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 949
    const/16 v1, 0xde1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v7, 0x1908

    const/16 v8, 0x1401

    move-object v9, p0

    invoke-static/range {v1 .. v9}, Landroid/opengl/GLES20;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V
    :try_end_3c
    .catchall {:try_start_5 .. :try_end_3c} :catchall_41

    .line 952
    nop

    .line 953
    :goto_3d
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 955
    return-void

    .line 952
    :catchall_41
    move-exception p0

    .line 953
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 954
    throw p0
.end method
