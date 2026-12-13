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

.field private static final FRAGMENT:Ljava/lang/String; = "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

.field private static final FRAME_MS:J = 0x21L

.field private static final LOCK:Ljava/lang/Object;

.field private static final VERTEX:Ljava/lang/String; = "attribute vec2 aPos;\nuniform mat3 uWarp;\nuniform float uMirror;\nvarying vec2 vUv;\nvoid main() {\n  vec2 q = vec2(aPos.x * 0.5 + 0.5, 0.5 - aPos.y * 0.5);\n  vec2 p = (uWarp * vec3(q, 1.0)).xy;\n  float u = mix(p.x, 1.0 - p.x, uMirror);\n  vUv = vec2(u, p.y);\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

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

.field private static volatile captureReady:Z

.field private static captureSize:I

.field private static volatile capturedFrames:J

.field private static captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

.field private static final drawPose:[F

.field private static volatile drawnFrames:J

.field private static volatile droppedCaptures:J

.field private static volatile emptyPoses:J

.field private static enabled:Z

.field private static volatile encoderTracking:Z

.field private static volatile error:Ljava/lang/String;

.field private static fMvpMatrix:Ljava/lang/reflect/Field;

.field private static fStMatrix:Ljava/lang/reflect/Field;

.field private static fTextureCoords:Ljava/lang/reflect/Field;

.field private static fTextureId:Ljava/lang/reflect/Field;

.field private static volatile generation:I

.field private static volatile headless:Z

.field private static volatile lastCaptureMs:J

.field private static volatile lastDrawMs:I

.field private static volatile lastRenderMs:I

.field private static volatile latestFrameMs:J

.field private static mirrorX:Z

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

.field private static uMirror:I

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

.field private static worker:Lwq/facemask/EncoderMaskOverlay$Worker;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 32
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    .line 33
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    .line 95
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 109
    const/4 v0, -0x1

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 112
    const/4 v1, 0x7

    new-array v2, v1, [F

    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    .line 113
    new-array v2, v1, [F

    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    .line 114
    const/16 v2, 0x9

    new-array v2, v2, [F

    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    .line 123
    const/4 v2, 0x1

    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 160
    sput v0, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 163
    new-array v0, v1, [F

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    .line 745
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    return-void
.end method

.method static synthetic access$0()I
    .registers 1

    .line 96
    sget v0, Lwq/facemask/EncoderMaskOverlay;->generation:I

    return v0
.end method

.method static synthetic access$1(Z)V
    .registers 1

    .line 120
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    return-void
.end method

.method static synthetic access$10(J)V
    .registers 2

    .line 156
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    return-void
.end method

.method static synthetic access$11()J
    .registers 2

    .line 141
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    return-wide v0
.end method

.method static synthetic access$12(Ljava/nio/ByteBuffer;I)V
    .registers 2

    .line 1354
    invoke-static {p0, p1}, Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method static synthetic access$13(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 5

    .line 980
    invoke-static {p0, p1, p2, p3, p4}, Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V

    return-void
.end method

.method static synthetic access$14(J)V
    .registers 2

    .line 151
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    return-void
.end method

.method static synthetic access$15()I
    .registers 1

    .line 152
    sget v0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return v0
.end method

.method static synthetic access$16(I)V
    .registers 1

    .line 152
    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return-void
.end method

.method static synthetic access$17(J)V
    .registers 2

    .line 149
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    return-void
.end method

.method static synthetic access$18(J)V
    .registers 2

    .line 150
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    return-void
.end method

.method static synthetic access$19()J
    .registers 2

    .line 154
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    return-wide v0
.end method

.method static synthetic access$2(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 3

    .line 504
    invoke-static {p0, p1, p2}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$20()J
    .registers 2

    .line 148
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    return-wide v0
.end method

.method static synthetic access$21(Ljava/lang/String;)V
    .registers 1

    .line 95
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$22()Ljava/lang/String;
    .registers 1

    .line 95
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$23(Z)V
    .registers 1

    .line 94
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return-void
.end method

.method static synthetic access$24(Z)V
    .registers 1

    .line 119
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

    .line 121
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->encoderTracking:Z

    return-void
.end method

.method static synthetic access$4(Z)V
    .registers 1

    .line 123
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    return-void
.end method

.method static synthetic access$5(J)Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 2

    .line 1323
    invoke-static {p0, p1}, Lwq/facemask/EncoderMaskOverlay;->takeCapture(J)Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$6(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    .registers 1

    .line 1345
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    return-void
.end method

.method static synthetic access$7()Z
    .registers 1

    .line 120
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    return v0
.end method

.method static synthetic access$8([III[III)V
    .registers 6

    .line 959
    invoke-static/range {p0 .. p5}, Lwq/facemask/EncoderMaskOverlay;->scaleRgba([III[III)V

    return-void
.end method

.method static synthetic access$9()J
    .registers 2

    .line 156
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    return-wide v0
.end method

.method private static bindTextureUnit0()[I
    .registers 3

    .line 823
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 824
    const v1, 0x84e0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 825
    const v1, 0x84c0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 826
    const v1, 0x8069

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 827
    return-object v0
.end method

.method private static capture(Ljava/lang/Object;)V
    .registers 9

    .line 654
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 655
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 656
    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    if-eqz v2, :cond_a4

    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-eqz v2, :cond_a4

    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    if-nez v2, :cond_14

    goto/16 :goto_a4

    .line 659
    :cond_14
    sget v2, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    const/4 v3, 0x1

    if-lez v2, :cond_1f

    .line 660
    sget p0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    sub-int/2addr p0, v3

    sput p0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 661
    return-void

    .line 663
    :cond_1f
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->reserveCapture()Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object v2

    .line 664
    const-wide/16 v4, 0x1

    if-nez v2, :cond_2d

    .line 665
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    add-long/2addr v0, v4

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    .line 666
    return-void

    .line 671
    :cond_2d
    const/4 v6, 0x0

    sput-boolean v6, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 672
    nop

    .line 674
    :try_start_31
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->readSnapshot(Ljava/lang/Object;)I

    move-result p0

    .line 675
    if-gtz p0, :cond_49

    .line 676
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z
    :try_end_39
    .catchall {:try_start_31 .. :try_end_39} :catchall_7a

    .line 693
    nop

    .line 694
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 695
    :try_start_3d
    iput v6, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 696
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 694
    monitor-exit p0

    .line 677
    return-void

    .line 694
    :catchall_46
    move-exception v0

    monitor-exit p0
    :try_end_48
    .catchall {:try_start_3d .. :try_end_48} :catchall_46

    throw v0

    .line 679
    :cond_49
    :try_start_49
    iget-object v7, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v7, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v7

    check-cast v7, Ljava/nio/ByteBuffer;

    .line 680
    iget-object v7, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {p0, v7}, Lwq/facemask/EncoderMaskOverlay;->drawCapture(ILjava/nio/ByteBuffer;)V

    .line 681
    iput-wide v0, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    .line 682
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->lastCaptureMs:J

    .line 683
    sget p0, Lwq/facemask/EncoderMaskOverlay;->trackEvery:I

    sub-int/2addr p0, v3

    sput p0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 684
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    add-long/2addr v0, v4

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    .line 685
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_67
    .catchall {:try_start_49 .. :try_end_67} :catchall_7a

    .line 686
    const/4 v0, 0x2

    :try_start_68
    iput v0, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I
    :try_end_6a
    .catchall {:try_start_68 .. :try_end_6a} :catchall_74

    .line 687
    nop

    .line 688
    :try_start_6b
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 685
    monitor-exit p0

    .line 693
    goto :goto_90

    .line 685
    :catchall_72
    move-exception v0

    goto :goto_76

    :catchall_74
    move-exception v0

    const/4 v3, 0x0

    :goto_76
    monitor-exit p0
    :try_end_77
    .catchall {:try_start_6b .. :try_end_77} :catchall_72

    :try_start_77
    throw v0
    :try_end_78
    .catchall {:try_start_77 .. :try_end_78} :catchall_78

    .line 690
    :catchall_78
    move-exception p0

    goto :goto_7c

    :catchall_7a
    move-exception p0

    const/4 v3, 0x0

    .line 691
    :goto_7c
    :try_start_7c
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->failHeadless(Ljava/lang/Throwable;)V
    :try_end_7f
    .catchall {:try_start_7c .. :try_end_7f} :catchall_91

    .line 693
    if-nez v3, :cond_90

    .line 694
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 695
    :try_start_84
    iput v6, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 696
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 694
    monitor-exit p0

    goto :goto_90

    :catchall_8d
    move-exception v0

    monitor-exit p0
    :try_end_8f
    .catchall {:try_start_84 .. :try_end_8f} :catchall_8d

    throw v0

    .line 700
    :cond_90
    :goto_90
    return-void

    .line 692
    :catchall_91
    move-exception p0

    .line 693
    if-nez v3, :cond_a3

    .line 694
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 695
    :try_start_97
    iput v6, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 696
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 694
    monitor-exit v0

    goto :goto_a3

    :catchall_a0
    move-exception p0

    monitor-exit v0
    :try_end_a2
    .catchall {:try_start_97 .. :try_end_a2} :catchall_a0

    throw p0

    .line 699
    :cond_a3
    :goto_a3
    throw p0

    .line 657
    :cond_a4
    :goto_a4
    return-void
.end method

.method private static cfgInt(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 7

    .line 505
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 507
    :try_start_13
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 508
    array-length v0, p0

    const/4 v1, 0x0

    :goto_1b
    if-lt v1, v0, :cond_1e

    .line 514
    goto :goto_40

    .line 508
    :cond_1e
    aget-object v2, p0, v1

    .line 509
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 510
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 511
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

    .line 508
    :cond_3c
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 514
    :catchall_3f
    move-exception p0

    .line 516
    :goto_40
    return p2
.end method

.method private static compile(ILjava/lang/String;)I
    .registers 4

    .line 636
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 637
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 638
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 639
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 640
    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 641
    aget p1, p1, v1

    if-nez p1, :cond_32

    .line 642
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

    .line 643
    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 644
    return v1

    .line 646
    :cond_32
    return p0
.end method

.method public static configure(IILjava/lang/String;Z)V
    .registers 18

    .line 173
    move v1, p0

    move v2, p1

    move-object/from16 v4, p2

    move/from16 v10, p3

    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->release()V

    .line 174
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->resetStats()V

    .line 175
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 176
    sput v1, Lwq/facemask/EncoderMaskOverlay;->videoW:I

    .line 177
    sput v2, Lwq/facemask/EncoderMaskOverlay;->videoH:I

    .line 178
    const/4 v3, 0x0

    if-lez v1, :cond_1dc

    if-lez v2, :cond_1dc

    if-eqz v4, :cond_1dc

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_23

    goto/16 :goto_1dc

    .line 186
    :cond_23
    sub-int v0, v1, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    div-int/lit8 v5, v1, 0x32

    const/4 v6, 0x4

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const-string v7, "overlay: "

    const-string v11, "x"

    if-le v0, v5, :cond_64

    .line 187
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

    .line 188
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 190
    return-void

    .line 192
    :cond_64
    const-string v0, "ovTex"

    invoke-static {v4, v0, v3}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 193
    const/16 v5, 0xc0

    const/16 v8, 0x1c0

    if-lt v0, v5, :cond_83

    .line 194
    invoke-static {v0, v8}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v5

    div-int/lit8 v5, v5, 0x8

    mul-int/lit8 v5, v5, 0x8

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 195
    goto :goto_99

    .line 200
    :cond_83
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

    .line 202
    :goto_99
    sget v0, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    div-int/lit8 v0, v0, 0x8

    mul-int/lit8 v0, v0, 0x8

    const/16 v5, 0x80

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 203
    const-string v0, "ovCap"

    const/16 v5, 0xe0

    invoke-static {v4, v0, v5}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/16 v5, 0x180

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v5, 0x60

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 204
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v8

    div-int/lit8 v8, v8, 0x8

    mul-int/lit8 v8, v8, 0x8

    invoke-static {v0, v8}, Ljava/lang/Math;->min(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 205
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    div-int/lit8 v0, v0, 0x8

    mul-int/lit8 v0, v0, 0x8

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 208
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 211
    const-string v0, "ovEvery"

    const/4 v12, 0x1

    invoke-static {v4, v0, v12}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->trackEvery:I

    .line 212
    const-string v0, "ovRefresh"

    invoke-static {v4, v0, v3}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/16 v5, 0x64

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->renderIntervalMs:I

    .line 213
    sput-boolean v12, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 214
    sput v3, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 215
    sput-boolean v10, Lwq/facemask/EncoderMaskOverlay;->mirrorX:Z

    .line 217
    :try_start_10c
    invoke-static/range {p3 .. p3}, Lwq/facemask/EncoderMaskOverlay;->initGl(Z)V
    :try_end_10f
    .catchall {:try_start_10c .. :try_end_10f} :catchall_1b4

    .line 218
    nop

    .line 224
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v0, :cond_1b1

    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-nez v0, :cond_11a

    goto/16 :goto_1b1

    .line 228
    :cond_11a
    nop

    .line 230
    :try_start_11b
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->initCapture()Z

    move-result v0
    :try_end_11f
    .catchall {:try_start_11b .. :try_end_11f} :catchall_120

    .line 231
    goto :goto_135

    :catchall_120
    move-exception v0

    move-object v5, v0

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "overlay: capture disabled: "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 234
    :goto_135
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 237
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 238
    sput-boolean v12, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 239
    sget v3, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/lit8 v7, v3, 0x1

    sput v7, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 240
    new-instance v13, Lwq/facemask/EncoderMaskOverlay$Worker;

    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 241
    sget v9, Lwq/facemask/EncoderMaskOverlay;->renderIntervalMs:I

    .line 240
    move-object v3, v13

    move-object/from16 v4, p2

    move v8, v0

    invoke-direct/range {v3 .. v9}, Lwq/facemask/EncoderMaskOverlay$Worker;-><init>(Ljava/lang/String;IIIZI)V

    sput-object v13, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 242
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    const-string v4, "facemask-overlay"

    invoke-virtual {v3, v4}, Lwq/facemask/EncoderMaskOverlay$Worker;->setName(Ljava/lang/String;)V

    .line 243
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {v3, v12}, Lwq/facemask/EncoderMaskOverlay$Worker;->setDaemon(Z)V

    .line 244
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {v3}, Lwq/facemask/EncoderMaskOverlay$Worker;->start()V

    .line 245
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

    .line 246
    const-string v2, " capture="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_199

    const-string v0, "encoder"

    goto :goto_19b

    :cond_199
    const-string v0, "preview"

    :goto_19b
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 247
    const-string v1, " mirror="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 245
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 248
    return-void

    .line 225
    :cond_1b1
    :goto_1b1
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 226
    return-void

    .line 218
    :catchall_1b4
    move-exception v0

    move-object v1, v0

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "gl "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 220
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 222
    return-void

    .line 179
    :cond_1dc
    :goto_1dc
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 180
    return-void
.end method

.method private static draw(F[F[F)V
    .registers 25

    .line 896
    invoke-static/range {p1 .. p2}, Lwq/facemask/EncoderMaskOverlay;->setWarp([F[F)V

    .line 897
    const/16 v0, 0x8

    new-array v1, v0, [I

    .line 898
    const v0, 0x8b8d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 899
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v3

    .line 900
    const v0, 0x8894

    const/4 v4, 0x2

    invoke-static {v0, v1, v4}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 901
    const v0, 0x80c9

    const/4 v5, 0x3

    invoke-static {v0, v1, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 902
    const v0, 0x80c8

    const/4 v6, 0x4

    invoke-static {v0, v1, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 903
    const v0, 0x80cb

    const/4 v7, 0x5

    invoke-static {v0, v1, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 904
    const v0, 0x80ca

    const/4 v8, 0x6

    invoke-static {v0, v1, v8}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 905
    const/16 v9, 0xbe2

    invoke-static {v9}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v10

    .line 906
    const/16 v11, 0xb71

    invoke-static {v11}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v12

    .line 907
    const/16 v13, 0xc11

    invoke-static {v13}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v14

    .line 908
    const/16 v15, 0xb44

    invoke-static {v15}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v8

    .line 909
    const/16 v5, 0xb90

    invoke-static {v5}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v4

    .line 912
    const v6, 0x8892

    :try_start_56
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 913
    invoke-static {v11}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 914
    invoke-static {v13}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 915
    invoke-static {v15}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 916
    invoke-static {v5}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 917
    invoke-static {v9}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 918
    nop

    .line 919
    nop

    .line 918
    const/4 v0, 0x1

    const/16 v5, 0x303

    const/16 v15, 0x302

    invoke-static {v15, v5, v0, v5}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 920
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v15, 0xde1

    invoke-static {v15, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 921
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    invoke-static {v5, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 922
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    move/from16 v15, p0

    invoke-static {v5, v15}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 923
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    sget-object v15, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    invoke-static {v5, v0, v2, v15, v2}, Landroid/opengl/GLES20;->glUniformMatrix3fv(IIZ[FI)V

    .line 924
    sget v0, Lwq/facemask/EncoderMaskOverlay;->uMirror:I

    sget-boolean v5, Lwq/facemask/EncoderMaskOverlay;->mirrorX:Z

    if-eqz v5, :cond_97

    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_98

    :cond_97
    const/4 v5, 0x0

    :goto_98
    invoke-static {v0, v5}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 925
    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 927
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/FloatBuffer;

    .line 928
    sget v16, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    sget-object v21, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    const/16 v17, 0x2

    const/16 v18, 0x1406

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v16 .. v21}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 929
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 930
    const/4 v5, 0x4

    invoke-static {v7, v2, v5}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 931
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V
    :try_end_c3
    .catchall {:try_start_56 .. :try_end_c3} :catchall_f4

    .line 932
    nop

    .line 933
    const/4 v5, 0x2

    aget v0, v1, v5

    invoke-static {v6, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 934
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 935
    aget v0, v1, v2

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 936
    const/4 v2, 0x3

    aget v0, v1, v2

    const/4 v2, 0x4

    aget v2, v1, v2

    aget v3, v1, v7

    const/4 v5, 0x6

    aget v1, v1, v5

    invoke-static {v0, v2, v3, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 937
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 938
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 939
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 940
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 941
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 943
    return-void

    .line 932
    :catchall_f4
    move-exception v0

    .line 933
    const/4 v5, 0x2

    aget v5, v1, v5

    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 934
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 935
    aget v2, v1, v2

    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 936
    const/4 v2, 0x3

    aget v2, v1, v2

    const/4 v3, 0x4

    aget v3, v1, v3

    aget v5, v1, v7

    const/4 v6, 0x6

    aget v1, v1, v6

    invoke-static {v2, v3, v5, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 937
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 938
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 939
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 940
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 941
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 942
    throw v0
.end method

.method private static drawCapture(ILjava/nio/ByteBuffer;)V
    .registers 28

    .line 748
    const/16 v0, 0xa

    new-array v1, v0, [I

    .line 749
    const v0, 0x8b8d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 750
    const v0, 0x84e0

    const/4 v3, 0x1

    invoke-static {v0, v1, v3}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 751
    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 752
    const v4, 0x8069

    const/4 v5, 0x2

    invoke-static {v4, v1, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 753
    const v4, 0x8d67

    const/4 v6, 0x3

    invoke-static {v4, v1, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 754
    const v4, 0x8ca6

    const/4 v7, 0x4

    invoke-static {v4, v1, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 755
    const/16 v4, 0xba2

    const/4 v8, 0x5

    invoke-static {v4, v1, v8}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 756
    const/16 v4, 0xbe2

    invoke-static {v4}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v9

    .line 757
    const/16 v10, 0xb71

    invoke-static {v10}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v11

    .line 758
    const/16 v12, 0xc11

    invoke-static {v12}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v13

    .line 759
    const/16 v14, 0xb44

    invoke-static {v14}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v15

    .line 760
    const/16 v6, 0xb90

    invoke-static {v6}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v5

    .line 763
    const/16 v16, 0x8

    const/16 v17, 0x7

    const/16 v18, 0x6

    const v7, 0x8d65

    const v8, 0x8d40

    :try_start_5d
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    invoke-static {v8, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 764
    sget v3, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v8, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    invoke-static {v2, v2, v3, v8}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 765
    invoke-static {v4}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 766
    invoke-static {v10}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 767
    invoke-static {v12}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 768
    invoke-static {v14}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 769
    invoke-static {v6}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 770
    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-static {v8, v8, v8, v3}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 771
    const/16 v3, 0x4000

    invoke-static {v3}, Landroid/opengl/GLES20;->glClear(I)V

    .line 773
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 774
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 775
    move/from16 v0, p0

    invoke-static {v7, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 776
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capTex:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 777
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capMvp:I

    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->capMvpData:[F

    const/4 v8, 0x1

    invoke-static {v0, v8, v2, v3, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 778
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capSt:I

    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->capStData:[F

    invoke-static {v0, v8, v2, v3, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 779
    const v0, 0x8892

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 780
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/FloatBuffer;

    .line 781
    sget v19, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    sget-object v24, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    const/16 v20, 0x3

    const/16 v21, 0x1406

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v19 .. v24}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 782
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 783
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/FloatBuffer;

    .line 784
    sget v19, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    sget-object v24, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    const/16 v20, 0x2

    const/16 v21, 0x1406

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v19 .. v24}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 785
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 786
    const/4 v3, 0x4

    const/4 v8, 0x5

    invoke-static {v8, v2, v3}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 787
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 788
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 790
    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    .line 791
    sget v21, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v22, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 792
    nop

    .line 791
    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v23, 0x1908

    const/16 v24, 0x1401

    move-object/from16 v25, p1

    invoke-static/range {v19 .. v25}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V
    :try_end_10b
    .catchall {:try_start_5d .. :try_end_10b} :catchall_14c

    .line 793
    nop

    .line 794
    const/4 v3, 0x4

    aget v0, v1, v3

    const v3, 0x8d40

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 795
    const/4 v3, 0x5

    aget v0, v1, v3

    aget v3, v1, v18

    aget v8, v1, v17

    aget v6, v1, v16

    invoke-static {v0, v3, v8, v6}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 796
    const/4 v3, 0x2

    aget v0, v1, v3

    const/16 v3, 0xde1

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 797
    const/4 v3, 0x3

    aget v0, v1, v3

    invoke-static {v7, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 798
    const/4 v3, 0x1

    aget v0, v1, v3

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 799
    aget v0, v1, v2

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 800
    invoke-static {v4, v9}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 801
    invoke-static {v10, v11}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 802
    invoke-static {v12, v13}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 803
    invoke-static {v14, v15}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 804
    const/16 v1, 0xb90

    invoke-static {v1, v5}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 806
    return-void

    .line 793
    :catchall_14c
    move-exception v0

    .line 794
    const/4 v3, 0x4

    aget v3, v1, v3

    const v6, 0x8d40

    invoke-static {v6, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 795
    const/4 v3, 0x5

    aget v3, v1, v3

    aget v6, v1, v18

    aget v8, v1, v17

    aget v14, v1, v16

    invoke-static {v3, v6, v8, v14}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 796
    const/4 v3, 0x2

    aget v3, v1, v3

    const/16 v6, 0xde1

    invoke-static {v6, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 797
    const/4 v3, 0x3

    aget v3, v1, v3

    invoke-static {v7, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 798
    const/4 v3, 0x1

    aget v3, v1, v3

    invoke-static {v3}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 799
    aget v1, v1, v2

    invoke-static {v1}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 800
    invoke-static {v4, v9}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 801
    invoke-static {v10, v11}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 802
    invoke-static {v12, v13}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 803
    const/16 v1, 0xb44

    invoke-static {v1, v15}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 804
    const/16 v1, 0xb90

    invoke-static {v1, v5}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 805
    throw v0
.end method

.method private static failHeadless(Ljava/lang/Throwable;)V
    .registers 3

    .line 809
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-eqz v0, :cond_31

    .line 810
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 811
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 812
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "capture "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 813
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 814
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 816
    :cond_31
    return-void
.end method

.method private static fillEmpty(Ljava/nio/ByteBuffer;I)V
    .registers 5

    .line 1355
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 1356
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_8
    mul-int/lit8 v2, p1, 0x4

    if-lt v1, v2, :cond_13

    .line 1359
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    .line 1360
    return-void

    .line 1357
    :cond_13
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 1356
    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method

.method private static floatBuffer([F)Ljava/nio/FloatBuffer;
    .registers 3

    .line 627
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 628
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 627
    nop

    .line 629
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 630
    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 631
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/FloatBuffer;

    .line 632
    return-object v0
.end method

.method private static initCapture()Z
    .registers 14

    .line 559
    const v0, 0x8b31

    const-string v1, "attribute vec3 aPos;\nattribute vec2 aUv;\nuniform mat4 uMvp;\nuniform mat4 uSt;\nvarying vec2 vUv;\nvoid main() {\n  vec4 t = uSt * vec4(aUv, 0.0, 1.0);\n  vUv = vec2(t.x, 1.0 - t.y);\n  gl_Position = uMvp * vec4(aPos, 1.0);\n}\n"

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v0

    .line 560
    const v1, 0x8b30

    const-string v2, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES uTex;\nvarying vec2 vUv;\nvoid main() {\n  gl_FragColor = texture2D(uTex, vUv);\n}\n"

    invoke-static {v1, v2}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v1

    .line 561
    const/4 v2, 0x0

    if-eqz v0, :cond_16e

    if-nez v1, :cond_19

    goto/16 :goto_16e

    .line 564
    :cond_19
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v3

    sput v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    .line 565
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 566
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 567
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 568
    const/4 v3, 0x1

    new-array v4, v3, [I

    .line 569
    sget v5, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const v6, 0x8b82

    invoke-static {v5, v6, v4, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 570
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 571
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 572
    aget v0, v4, v2

    if-nez v0, :cond_63

    .line 573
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

    .line 574
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 575
    sput v2, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    .line 576
    return v2

    .line 578
    :cond_63
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "aPos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    .line 579
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "aUv"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    .line 580
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "uMvp"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capMvp:I

    .line 581
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "uSt"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capSt:I

    .line 582
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "uTex"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capTex:I

    .line 584
    new-array v0, v3, [I

    .line 585
    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 586
    aget v0, v0, v2

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    .line 587
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 588
    const/16 v0, 0x2801

    const/16 v4, 0x2601

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 589
    const/16 v0, 0x2800

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 590
    const/16 v0, 0x2802

    const v4, 0x812f

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 591
    const/16 v0, 0x2803

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 592
    nop

    .line 593
    sget v8, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v9, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 592
    const/16 v5, 0xde1

    const/4 v6, 0x0

    const/16 v7, 0x1908

    const/4 v10, 0x0

    const/16 v11, 0x1908

    const/16 v12, 0x1401

    const/4 v13, 0x0

    invoke-static/range {v5 .. v13}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 594
    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 596
    new-array v0, v3, [I

    .line 597
    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 598
    aget v0, v0, v2

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    .line 599
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    const v4, 0x8d40

    invoke-static {v4, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 600
    nop

    .line 601
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    .line 600
    const v5, 0x8ce0

    invoke-static {v4, v5, v1, v0, v2}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 602
    invoke-static {v4}, Landroid/opengl/GLES20;->glCheckFramebufferStatus(I)I

    move-result v0

    .line 603
    invoke-static {v4, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 604
    const v1, 0x8cd5

    if-eq v0, v1, :cond_111

    .line 605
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

    .line 606
    return v2

    .line 609
    :cond_111
    nop

    .line 610
    const/16 v0, 0xc

    new-array v0, v0, [F

    fill-array-data v0, :array_170

    .line 609
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    .line 611
    const/16 v0, 0x20

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 612
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 611
    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    .line 614
    const/4 v0, 0x3

    new-array v0, v0, [Lwq/facemask/EncoderMaskOverlay$Capture;

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    .line 615
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    mul-int v0, v0, v1

    mul-int/lit8 v0, v0, 0x4

    .line 616
    const/4 v1, 0x0

    :goto_141
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v4, v4

    if-lt v1, v4, :cond_147

    .line 623
    return v3

    .line 617
    :cond_147
    new-instance v4, Lwq/facemask/EncoderMaskOverlay$Capture;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lwq/facemask/EncoderMaskOverlay$Capture;-><init>(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 618
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    iput-object v5, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    .line 619
    sget v5, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    mul-int v5, v5, v6

    new-array v5, v5, [I

    iput-object v5, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    .line 620
    iput v2, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 621
    sget-object v5, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    aput-object v4, v5, v1

    .line 616
    add-int/lit8 v1, v1, 0x1

    goto :goto_141

    .line 562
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

.method private static initGl(Z)V
    .registers 7

    .line 520
    const p0, 0x8b31

    const-string v0, "attribute vec2 aPos;\nuniform mat3 uWarp;\nuniform float uMirror;\nvarying vec2 vUv;\nvoid main() {\n  vec2 q = vec2(aPos.x * 0.5 + 0.5, 0.5 - aPos.y * 0.5);\n  vec2 p = (uWarp * vec3(q, 1.0)).xy;\n  float u = mix(p.x, 1.0 - p.x, uMirror);\n  vUv = vec2(u, p.y);\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

    invoke-static {p0, v0}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result p0

    .line 521
    const v0, 0x8b30

    const-string v1, "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v0

    .line 522
    if-eqz p0, :cond_cf

    if-eqz v0, :cond_cf

    .line 525
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 526
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1, p0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 527
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 528
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 529
    const/4 v1, 0x1

    new-array v2, v1, [I

    .line 530
    sget v3, Lwq/facemask/EncoderMaskOverlay;->program:I

    const v4, 0x8b82

    const/4 v5, 0x0

    invoke-static {v3, v4, v2, v5}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 531
    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 532
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 533
    aget p0, v2, v5

    if-eqz p0, :cond_ad

    .line 539
    sget p0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v0, "aPos"

    invoke-static {p0, v0}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p0

    sput p0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    .line 540
    sget p0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v0, "uTex"

    invoke-static {p0, v0}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p0

    sput p0, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    .line 541
    sget p0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v0, "uAlpha"

    invoke-static {p0, v0}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p0

    sput p0, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    .line 542
    sget p0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v0, "uWarp"

    invoke-static {p0, v0}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p0

    sput p0, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    .line 543
    sget p0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v0, "uMirror"

    invoke-static {p0, v0}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p0

    sput p0, Lwq/facemask/EncoderMaskOverlay;->uMirror:I

    .line 545
    new-array p0, v1, [I

    .line 546
    invoke-static {v1, p0, v5}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 547
    aget p0, p0, v5

    sput p0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 548
    sget p0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v0, 0xde1

    invoke-static {v0, p0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 549
    const/16 p0, 0x2801

    const/16 v1, 0x2601

    invoke-static {v0, p0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 550
    const/16 p0, 0x2800

    invoke-static {v0, p0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 551
    const/16 p0, 0x2802

    const v1, 0x812f

    invoke-static {v0, p0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 552
    const/16 p0, 0x2803

    invoke-static {v0, p0, v1}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 553
    invoke-static {v0, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 555
    const/16 p0, 0x8

    new-array p0, p0, [F

    fill-array-data p0, :array_d8

    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 556
    return-void

    .line 534
    :cond_ad
    sget p0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {p0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object p0

    .line 535
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 536
    sput v5, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 537
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "link "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 523
    :cond_cf
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "shader compile failed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :array_d8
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

    .line 465
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return v0
.end method

.method public static isReady()Z
    .registers 7

    .line 443
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_a

    .line 444
    return v2

    .line 446
    :cond_a
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->encoderTracking:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    .line 451
    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    cmp-long v0, v5, v3

    if-nez v0, :cond_2a

    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    cmp-long v0, v5, v3

    if-lez v0, :cond_2a

    .line 452
    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    cmp-long v0, v5, v3

    if-lez v0, :cond_2a

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2a

    .line 451
    return v2

    :cond_2a
    return v1

    .line 459
    :cond_2b
    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    cmp-long v0, v5, v3

    if-nez v0, :cond_46

    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    cmp-long v0, v5, v3

    if-lez v0, :cond_46

    .line 460
    invoke-static {}, Lwq/facemask/MaskPose;->drawablePublished()I

    move-result v0

    if-nez v0, :cond_46

    .line 461
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_46

    .line 459
    return v2

    :cond_46
    return v1
.end method

.method public static onFrame(Ljava/lang/Object;)V
    .registers 14

    .line 257
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    if-eqz v0, :cond_134

    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-nez v0, :cond_a

    goto/16 :goto_134

    .line 260
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 261
    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-eqz v2, :cond_18

    if-eqz p0, :cond_18

    .line 262
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->capture(Ljava/lang/Object;)V

    goto :goto_1f

    .line 263
    :cond_18
    sget-boolean p0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-nez p0, :cond_1f

    .line 266
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    goto :goto_20

    .line 263
    :cond_1f
    :goto_1f
    nop

    .line 268
    :goto_20
    nop

    .line 269
    nop

    .line 270
    nop

    .line 271
    nop

    .line 272
    nop

    .line 273
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 274
    :try_start_28
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    const/4 v3, -0x1

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v2, :cond_47

    .line 275
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 276
    sget v8, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 277
    sget v9, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 278
    sget-boolean v10, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 279
    new-array v11, v4, [F

    .line 280
    sget-object v12, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v12, v7, v11, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 281
    sput-object v6, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 282
    sput v3, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    move-object v6, v2

    move v3, v8

    goto :goto_4a

    .line 274
    :cond_47
    move-object v11, v6

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 273
    :goto_4a
    monitor-exit p0
    :try_end_4b
    .catchall {:try_start_28 .. :try_end_4b} :catchall_131

    .line 285
    if-eqz v6, :cond_8b

    sget p0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-eq v3, p0, :cond_8b

    .line 287
    :try_start_51
    invoke-static {v6}, Lwq/facemask/EncoderMaskOverlay;->upload(Ljava/nio/ByteBuffer;)V

    .line 288
    sput v3, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 289
    sput v9, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 290
    sput-boolean v10, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 291
    if-eqz v11, :cond_8b

    .line 292
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v11, v7, p0, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_61
    .catchall {:try_start_51 .. :try_end_61} :catchall_62

    .line 294
    goto :goto_8b

    :catchall_62
    move-exception p0

    .line 295
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "upload "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 296
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 297
    sput-boolean v7, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 298
    return-void

    .line 304
    :cond_8b
    :goto_8b
    sget-wide v2, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    const-wide/16 v8, 0x0

    cmp-long p0, v2, v8

    if-eqz p0, :cond_95

    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 305
    :cond_95
    nop

    .line 307
    const/4 p0, 0x1

    :try_start_97
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    invoke-static {v0, v1, v2}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v0
    :try_end_9d
    .catchall {:try_start_97 .. :try_end_9d} :catchall_c4

    .line 308
    if-ne v0, p0, :cond_c7

    .line 311
    :try_start_9f
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v1, v1

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 312
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    aget v3, v2, v7

    mul-float v3, v3, v1

    aput v3, v2, v7

    .line 313
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    aget v3, v2, p0

    mul-float v3, v3, v1

    aput v3, v2, p0

    .line 314
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    const/4 v3, 0x2

    aget v4, v2, v3

    mul-float v4, v4, v1

    aput v4, v2, v3
    :try_end_c1
    .catchall {:try_start_9f .. :try_end_c1} :catchall_c2

    goto :goto_c6

    .line 316
    :catchall_c2
    move-exception v1

    goto :goto_c6

    :catchall_c4
    move-exception v0

    const/4 v0, 0x0

    :goto_c6
    nop

    .line 318
    :cond_c7
    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-ltz v1, :cond_130

    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    const v2, 0x3b449ba6    # 0.003f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_130

    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    if-eqz v1, :cond_130

    .line 319
    if-ne v0, p0, :cond_130

    .line 321
    :try_start_da
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    const/4 v0, 0x6

    aget p0, p0, v0

    .line 322
    cmpg-float v0, p0, v5

    if-gez v0, :cond_e5

    .line 323
    nop

    .line 324
    goto :goto_ed

    :cond_e5
    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v0, p0, v5

    if-lez v0, :cond_ec

    .line 325
    goto :goto_ed

    .line 324
    :cond_ec
    move v5, p0

    .line 327
    :goto_ed
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 328
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    invoke-static {v5, p0, v2}, Lwq/facemask/EncoderMaskOverlay;->draw(F[F[F)V

    .line 329
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    long-to-int p0, v2

    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 330
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    :try_end_107
    .catchall {:try_start_da .. :try_end_107} :catchall_108

    .line 331
    goto :goto_130

    :catchall_108
    move-exception p0

    .line 332
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "draw "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 333
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 334
    sput-boolean v7, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 337
    :cond_130
    :goto_130
    return-void

    .line 273
    :catchall_131
    move-exception v0

    :try_start_132
    monitor-exit p0
    :try_end_133
    .catchall {:try_start_132 .. :try_end_133} :catchall_131

    throw v0

    .line 258
    :cond_134
    :goto_134
    return-void
.end method

.method private static publish(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 6

    .line 982
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 983
    :try_start_3
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 984
    sput p1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 985
    sput p2, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 986
    sput-boolean p3, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 987
    if-eqz p4, :cond_15

    .line 988
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x7

    const/4 p2, 0x0

    invoke-static {p4, p2, p0, p2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 989
    goto :goto_1b

    .line 990
    :cond_15
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x0

    invoke-static {p0, p1}, Ljava/util/Arrays;->fill([FF)V

    .line 992
    :goto_1b
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 982
    monitor-exit v0

    .line 994
    return-void

    .line 982
    :catchall_22
    move-exception p0

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_22

    throw p0
.end method

.method private static readSnapshot(Ljava/lang/Object;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 721
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 722
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->snapshotClass:Ljava/lang/Class;

    if-eq v1, v0, :cond_2a

    .line 723
    const-string v1, "textureId"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    .line 724
    const-string v1, "stMatrix"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fStMatrix:Ljava/lang/reflect/Field;

    .line 725
    const-string v1, "mvpMatrix"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fMvpMatrix:Ljava/lang/reflect/Field;

    .line 726
    const-string v1, "textureCoords"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fTextureCoords:Ljava/lang/reflect/Field;

    .line 727
    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->snapshotClass:Ljava/lang/Class;

    .line 729
    :cond_2a
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    .line 730
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->fStMatrix:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 731
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->fMvpMatrix:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 732
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->fTextureCoords:Ljava/lang/reflect/Field;

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    .line 733
    if-eqz v1, :cond_6e

    if-eqz v2, :cond_6e

    if-eqz p0, :cond_6e

    array-length v3, p0

    const/16 v4, 0x8

    if-lt v3, v4, :cond_6e

    .line 736
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v3}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v3

    check-cast v3, Ljava/nio/FloatBuffer;

    .line 737
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    const/4 v5, 0x0

    invoke-virtual {v3, p0, v5, v4}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    .line 738
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p0, v5}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/FloatBuffer;

    .line 739
    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->capMvpData:[F

    .line 740
    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->capStData:[F

    .line 741
    return v0

    .line 734
    :cond_6e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "empty frame snapshot"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static release()V
    .registers 10

    .line 341
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 342
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 343
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 344
    sget v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    sput v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 345
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 346
    const/4 v3, 0x0

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 347
    if-eqz v1, :cond_28

    .line 348
    invoke-static {v1, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 349
    invoke-virtual {v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 351
    const-wide/16 v4, 0x320

    :try_start_1c
    invoke-virtual {v1, v4, v5}, Lwq/facemask/EncoderMaskOverlay$Worker;->join(J)V
    :try_end_1f
    .catch Ljava/lang/InterruptedException; {:try_start_1c .. :try_end_1f} :catch_20

    .line 352
    goto :goto_28

    :catch_20
    move-exception v1

    .line 353
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 360
    :cond_28
    :goto_28
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 361
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 362
    :try_start_2e
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 363
    const/4 v4, -0x1

    sput v4, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 364
    const/4 v5, 0x0

    sput v5, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 365
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 361
    monitor-exit v1
    :try_end_39
    .catchall {:try_start_2e .. :try_end_39} :catchall_c4

    .line 367
    sget-object v6, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v6

    .line 368
    :try_start_3c
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    if-eqz v1, :cond_50

    .line 369
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v7, v1

    const/4 v8, 0x0

    :goto_44
    if-lt v8, v7, :cond_47

    goto :goto_50

    :cond_47
    aget-object v9, v1, v8

    .line 370
    if-eqz v9, :cond_4d

    .line 371
    iput v0, v9, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 369
    :cond_4d
    add-int/lit8 v8, v8, 0x1

    goto :goto_44

    .line 375
    :cond_50
    :goto_50
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 367
    monitor-exit v6
    :try_end_56
    .catchall {:try_start_3c .. :try_end_56} :catchall_c1

    .line 377
    sput v4, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 378
    sput v5, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 379
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 380
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v1, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 381
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v1, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 383
    :try_start_66
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz v1, :cond_73

    .line 384
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 386
    :cond_73
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    if-eqz v1, :cond_80

    .line 387
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 389
    :cond_80
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v1, :cond_89

    .line 390
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 392
    :cond_89
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    if-eqz v1, :cond_92

    .line 393
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 395
    :cond_92
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    if-eqz v1, :cond_a2

    .line 396
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V
    :try_end_9f
    .catchall {:try_start_66 .. :try_end_9f} :catchall_a0

    goto :goto_a1

    .line 398
    :catchall_a0
    move-exception v1

    :goto_a1
    nop

    .line 400
    :cond_a2
    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 401
    sput v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    .line 402
    sput v0, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    .line 403
    sput v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 404
    sput v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    .line 405
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 406
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 407
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    .line 408
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    .line 409
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    .line 410
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->snapshotClass:Ljava/lang/Class;

    .line 411
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    .line 412
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fStMatrix:Ljava/lang/reflect/Field;

    .line 413
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fMvpMatrix:Ljava/lang/reflect/Field;

    .line 414
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fTextureCoords:Ljava/lang/reflect/Field;

    .line 415
    return-void

    .line 367
    :catchall_c1
    move-exception v0

    :try_start_c2
    monitor-exit v6
    :try_end_c3
    .catchall {:try_start_c2 .. :try_end_c3} :catchall_c1

    throw v0

    .line 361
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

    .line 1346
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1347
    if-eqz p0, :cond_8

    .line 1348
    const/4 v1, 0x0

    :try_start_6
    iput v1, p0, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 1350
    :cond_8
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 1346
    monitor-exit v0

    .line 1352
    return-void

    .line 1346
    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_f

    throw p0
.end method

.method private static reserveCapture()Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 6

    .line 703
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 704
    :try_start_3
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 705
    monitor-exit v0

    return-object v2

    .line 707
    :cond_a
    const/4 v1, 0x0

    :goto_b
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v3, v3

    if-lt v1, v3, :cond_12

    .line 716
    monitor-exit v0

    return-object v2

    .line 708
    :cond_12
    sget v3, Lwq/facemask/EncoderMaskOverlay;->captureCursor:I

    add-int/2addr v3, v1

    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v4, v4

    rem-int/2addr v3, v4

    .line 709
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    aget-object v4, v4, v3

    .line 710
    if-eqz v4, :cond_2f

    iget v5, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    if-nez v5, :cond_2f

    .line 711
    const/4 v1, 0x1

    iput v1, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 712
    add-int/2addr v3, v1

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v1, v1

    rem-int/2addr v3, v1

    sput v3, Lwq/facemask/EncoderMaskOverlay;->captureCursor:I

    .line 713
    monitor-exit v0

    return-object v4

    .line 707
    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 703
    :catchall_32
    move-exception v1

    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_32

    throw v1
.end method

.method public static resetStats()V
    .registers 3

    .line 419
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    .line 420
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    .line 421
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    .line 422
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    .line 423
    const/4 v2, 0x0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    .line 424
    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 425
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    .line 426
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    .line 427
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    .line 428
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 429
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->lastCaptureMs:J

    .line 430
    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->encoderTracking:Z

    .line 431
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 432
    sput v2, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 433
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    .line 434
    return-void
.end method

.method private static scaleRgba([III[III)V
    .registers 23

    .line 961
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    const/4 v6, 0x0

    if-ne v1, v4, :cond_17

    if-ne v2, v5, :cond_17

    .line 962
    mul-int v1, v1, v2

    invoke-static {v0, v6, v3, v6, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 963
    return-void

    .line 965
    :cond_17
    shl-int/lit8 v7, v2, 0x10

    const/4 v8, 0x1

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v9

    div-int/2addr v7, v9

    .line 966
    shl-int/lit8 v9, v1, 0x10

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v10

    div-int/2addr v9, v10

    .line 967
    nop

    .line 968
    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_29
    if-lt v10, v5, :cond_2c

    .line 978
    return-void

    .line 969
    :cond_2c
    add-int/lit8 v12, v2, -0x1

    shr-int/lit8 v13, v11, 0x10

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    mul-int v12, v12, v1

    .line 970
    mul-int v13, v10, v4

    .line 971
    nop

    .line 972
    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_3b
    if-lt v14, v4, :cond_41

    .line 976
    add-int/2addr v11, v7

    .line 968
    add-int/lit8 v10, v10, 0x1

    goto :goto_29

    .line 973
    :cond_41
    add-int v16, v13, v14

    add-int/lit8 v6, v1, -0x1

    shr-int/lit8 v8, v15, 0x10

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    add-int/2addr v6, v12

    aget v6, v0, v6

    aput v6, v3, v16

    .line 974
    add-int/2addr v15, v9

    .line 972
    add-int/lit8 v14, v14, 0x1

    const/4 v6, 0x0

    const/4 v8, 0x1

    goto :goto_3b
.end method

.method private static setEnabled(IZ)V
    .registers 2

    .line 946
    if-eqz p1, :cond_6

    .line 947
    invoke-static {p0}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 948
    goto :goto_9

    .line 949
    :cond_6
    invoke-static {p0}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 951
    :goto_9
    return-void
.end method

.method private static setWarp([F[F)V
    .registers 13

    .line 860
    const/4 v0, 0x2

    aget v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_c

    aget v1, p0, v0

    goto :goto_e

    :cond_c
    const/high16 v1, 0x3f800000    # 1.0f

    .line 861
    :goto_e
    aget v3, p1, v0

    cmpl-float v3, v3, v2

    if-lez v3, :cond_17

    aget v3, p1, v0

    goto :goto_19

    :cond_17
    const/high16 v3, 0x3f800000    # 1.0f

    .line 864
    :goto_19
    div-float/2addr v1, v3

    .line 865
    const/high16 v3, 0x3e800000    # 0.25f

    cmpg-float v4, v1, v3

    if-gez v4, :cond_24

    .line 866
    nop

    .line 867
    const/high16 v1, 0x3e800000    # 0.25f

    goto :goto_2c

    :cond_24
    const/high16 v3, 0x40800000    # 4.0f

    cmpl-float v4, v1, v3

    if-lez v4, :cond_2c

    .line 868
    const/high16 v1, 0x40800000    # 4.0f

    .line 871
    :cond_2c
    :goto_2c
    const/4 v3, 0x3

    aget v4, p0, v3

    aget v5, p1, v3

    sub-float/2addr v4, v5

    .line 872
    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 873
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 874
    const/4 v5, 0x0

    aget v7, p0, v5

    sget v8, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v8, v8

    div-float/2addr v7, v8

    .line 875
    const/4 v8, 0x1

    aget p0, p0, v8

    sget v9, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v9, v9

    div-float/2addr p0, v9

    .line 876
    aget v9, p1, v5

    sget v10, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v10, v10

    div-float/2addr v9, v10

    .line 877
    aget p1, p1, v8

    sget v10, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v10, v10

    div-float/2addr p1, v10

    .line 878
    mul-float v6, v6, v1

    .line 879
    neg-float v10, v1

    mul-float v10, v10, v4

    .line 880
    mul-float v1, v1, v4

    .line 881
    nop

    .line 884
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v6, v4, v5

    .line 885
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v1, v4, v8

    .line 886
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v5, 0x0

    aput v5, v4, v0

    .line 887
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v10, v0, v3

    .line 888
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v3, 0x4

    aput v6, v0, v3

    .line 889
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v3, 0x5

    aput v5, v0, v3

    .line 890
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    mul-float v3, v6, v9

    mul-float v10, v10, p1

    add-float/2addr v3, v10

    sub-float/2addr v7, v3

    const/4 v3, 0x6

    aput v7, v0, v3

    .line 891
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    mul-float v1, v1, v9

    mul-float v6, v6, p1

    add-float/2addr v1, v6

    sub-float/2addr p0, v1

    const/4 p1, 0x7

    aput p0, v0, p1

    .line 892
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/16 p1, 0x8

    aput v2, p0, p1

    .line 893
    return-void
.end method

.method public static stats()Ljava/lang/String;
    .registers 11

    .line 469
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

    .line 470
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

    .line 471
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

    .line 472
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

    .line 473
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

    .line 469
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 474
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    const-wide/16 v2, 0x0

    if-nez v1, :cond_8a

    sget-wide v4, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    cmp-long v1, v4, v2

    if-lez v1, :cond_af

    .line 475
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

    .line 477
    :cond_af
    sget-wide v4, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    cmp-long v1, v4, v2

    if-lez v1, :cond_ce

    .line 478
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

    .line 480
    :cond_ce
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    const-string v4, "ms"

    if-lez v1, :cond_f1

    .line 481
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

    .line 483
    :cond_f1
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    if-lez v1, :cond_112

    .line 484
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

    .line 486
    :cond_112
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sget-wide v7, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    sub-long/2addr v5, v7

    .line 487
    const-wide/16 v7, 0x3e8

    cmp-long v1, v5, v7

    if-lez v1, :cond_170

    .line 488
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

    .line 489
    const-string v1, " drawHz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v9, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    mul-long v9, v9, v7

    div-long/2addr v9, v5

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 488
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 490
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    if-nez v1, :cond_154

    sget-wide v9, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    cmp-long v1, v9, v2

    if-lez v1, :cond_170

    .line 491
    :cond_154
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

    .line 494
    :cond_170
    invoke-static {}, Lwq/facemask/AudioSync;->leadMs()I

    move-result v1

    .line 495
    if-ltz v1, :cond_191

    .line 496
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

    .line 498
    :cond_191
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1b2

    .line 499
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

    .line 501
    :cond_1b2
    return-object v0
.end method

.method private static takeCapture(J)Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 11

    .line 1324
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1325
    :try_start_3
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    const/4 v2, 0x0

    if-eqz v1, :cond_b

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    goto :goto_d

    :cond_b
    new-array v1, v2, [Lwq/facemask/EncoderMaskOverlay$Capture;

    :goto_d
    array-length v3, v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_48

    const/4 v4, 0x0

    :goto_f
    const/4 v5, 0x3

    const/4 v6, 0x2

    if-lt v4, v3, :cond_39

    .line 1332
    :try_start_13
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v1, p0, p1}, Ljava/lang/Object;->wait(J)V
    :try_end_18
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_18} :catch_19
    .catchall {:try_start_13 .. :try_end_18} :catchall_48

    goto :goto_1a

    .line 1333
    :catch_19
    move-exception p0

    :goto_1a
    nop

    .line 1335
    :try_start_1b
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    if-eqz p0, :cond_22

    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    goto :goto_24

    :cond_22
    new-array p0, v2, [Lwq/facemask/EncoderMaskOverlay$Capture;

    :goto_24
    array-length p1, p0

    :goto_25
    if-lt v2, p1, :cond_2a

    .line 1341
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 1335
    :cond_2a
    aget-object v1, p0, v2

    .line 1336
    if-eqz v1, :cond_36

    iget v3, v1, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    if-ne v3, v6, :cond_36

    .line 1337
    iput v5, v1, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 1338
    monitor-exit v0

    return-object v1

    .line 1335
    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 1325
    :cond_39
    aget-object v7, v1, v4

    .line 1326
    if-eqz v7, :cond_45

    iget v8, v7, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    if-ne v8, v6, :cond_45

    .line 1327
    iput v5, v7, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 1328
    monitor-exit v0

    return-object v7

    .line 1325
    :cond_45
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 1324
    :catchall_48
    move-exception p0

    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_1b .. :try_end_4a} :catchall_48

    throw p0
.end method

.method private static unbindTextureUnit0([I)V
    .registers 3

    .line 831
    const/4 v0, 0x1

    aget v0, p0, v0

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 832
    const/4 v0, 0x0

    aget p0, p0, v0

    invoke-static {p0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 833
    return-void
.end method

.method private static upload(Ljava/nio/ByteBuffer;)V
    .registers 12

    .line 836
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v0

    .line 838
    const/4 v1, 0x0

    :try_start_5
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    .line 839
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v2, 0xde1

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 840
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    if-nez v1, :cond_2d

    .line 841
    nop

    .line 842
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 841
    const/16 v2, 0xde1

    const/4 v3, 0x0

    const/16 v4, 0x1908

    const/4 v7, 0x0

    const/16 v8, 0x1908

    const/16 v9, 0x1401

    move-object v10, p0

    invoke-static/range {v2 .. v10}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 843
    const/4 p0, 0x1

    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 844
    goto :goto_40

    .line 845
    :cond_2d
    nop

    .line 846
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 845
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

    .line 848
    nop

    .line 849
    :goto_40
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 851
    return-void

    .line 848
    :catchall_44
    move-exception p0

    .line 849
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 850
    throw p0
.end method
