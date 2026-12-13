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

.field private static final DEFAULT_LOOKAHEAD_MS:I = 0x21

.field private static final FRAGMENT:Ljava/lang/String; = "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

.field private static final FRAME_MS:J = 0x21L

.field private static final LOCK:Ljava/lang/Object;

.field private static final VERTEX:Ljava/lang/String; = "attribute vec2 aPos;\nattribute vec2 aUv;\nvarying vec2 vUv;\nvoid main() {\n  vUv = aUv;\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

.field private static aPos:I

.field private static aUv:I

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

.field private static volatile lastRenderMs:I

.field private static volatile latestFrameMs:J

.field private static lookaheadMs:I

.field private static volatile processedFrames:J

.field private static program:I

.field private static quad:Ljava/nio/FloatBuffer;

.field private static ready:Ljava/nio/ByteBuffer;

.field private static readyAlpha:F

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

.field private static texAllocated:Z

.field private static texSize:I

.field private static texture:I

.field private static trackEvery:I

.field private static uAlpha:I

.field private static uTex:I

.field private static uploadedAlpha:F

.field private static uploadedVersion:I

.field private static uploadedVisible:Z

.field private static uvs:Ljava/nio/FloatBuffer;

.field private static videoH:I

.field private static videoW:I

.field private static volatile visiblePoses:J

.field private static volatile wantCapture:Z

.field private static worker:Lwq/facemask/EncoderMaskOverlay$Worker;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 32
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    .line 33
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    .line 85
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 97
    const/4 v0, -0x1

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 109
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 145
    sput v0, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 687
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 150
    return-void
.end method

.method static synthetic access$0()I
    .registers 1

    .line 86
    sget v0, Lwq/facemask/EncoderMaskOverlay;->generation:I

    return v0
.end method

.method static synthetic access$1(Z)V
    .registers 1

    .line 106
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    return-void
.end method

.method static synthetic access$10(J)V
    .registers 2

    .line 142
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    return-void
.end method

.method static synthetic access$11()J
    .registers 2

    .line 128
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    return-wide v0
.end method

.method static synthetic access$12(Ljava/nio/ByteBuffer;I)V
    .registers 2

    .line 1239
    invoke-static {p0, p1}, Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method static synthetic access$13(Ljava/nio/ByteBuffer;IFZ)V
    .registers 4

    .line 881
    invoke-static {p0, p1, p2, p3}, Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ)V

    return-void
.end method

.method static synthetic access$14(J)V
    .registers 2

    .line 138
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    return-void
.end method

.method static synthetic access$15()I
    .registers 1

    .line 139
    sget v0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return v0
.end method

.method static synthetic access$16(I)V
    .registers 1

    .line 139
    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return-void
.end method

.method static synthetic access$17(J)V
    .registers 2

    .line 136
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    return-void
.end method

.method static synthetic access$18(J)V
    .registers 2

    .line 137
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    return-void
.end method

.method static synthetic access$19()J
    .registers 2

    .line 140
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    return-wide v0
.end method

.method static synthetic access$2(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 3

    .line 443
    invoke-static {p0, p1, p2}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$20()J
    .registers 2

    .line 135
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    return-wide v0
.end method

.method static synthetic access$21(Ljava/lang/String;)V
    .registers 1

    .line 85
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$22()Ljava/lang/String;
    .registers 1

    .line 85
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$23(Z)V
    .registers 1

    .line 84
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return-void
.end method

.method static synthetic access$24(Z)V
    .registers 1

    .line 105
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

    .line 107
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->encoderTracking:Z

    return-void
.end method

.method static synthetic access$4(Z)V
    .registers 1

    .line 109
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    return-void
.end method

.method static synthetic access$5(J)Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 2

    .line 1208
    invoke-static {p0, p1}, Lwq/facemask/EncoderMaskOverlay;->takeCapture(J)Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$6(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    .registers 1

    .line 1230
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    return-void
.end method

.method static synthetic access$7()Z
    .registers 1

    .line 106
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    return v0
.end method

.method static synthetic access$8([III[III)V
    .registers 6

    .line 860
    invoke-static/range {p0 .. p5}, Lwq/facemask/EncoderMaskOverlay;->scaleRgba([III[III)V

    return-void
.end method

.method static synthetic access$9()J
    .registers 2

    .line 142
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    return-wide v0
.end method

.method private static bindTextureUnit0()[I
    .registers 3

    .line 765
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 766
    const v1, 0x84e0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 767
    const v1, 0x84c0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 768
    const v1, 0x8069

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 769
    return-object v0
.end method

.method private static capture(Ljava/lang/Object;)V
    .registers 9

    .line 596
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 597
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 598
    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    if-eqz v2, :cond_a1

    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-eqz v2, :cond_a1

    sget-boolean v2, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    if-nez v2, :cond_14

    goto/16 :goto_a1

    .line 601
    :cond_14
    sget v2, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    const/4 v3, 0x1

    if-lez v2, :cond_1f

    .line 602
    sget p0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    sub-int/2addr p0, v3

    sput p0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 603
    return-void

    .line 605
    :cond_1f
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->reserveCapture()Lwq/facemask/EncoderMaskOverlay$Capture;

    move-result-object v2

    .line 606
    const-wide/16 v4, 0x1

    if-nez v2, :cond_2d

    .line 607
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    add-long/2addr v0, v4

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    .line 608
    return-void

    .line 613
    :cond_2d
    const/4 v6, 0x0

    sput-boolean v6, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 614
    nop

    .line 616
    :try_start_31
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->readSnapshot(Ljava/lang/Object;)I

    move-result p0

    .line 617
    if-gtz p0, :cond_49

    .line 618
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z
    :try_end_39
    .catchall {:try_start_31 .. :try_end_39} :catchall_77

    .line 635
    nop

    .line 636
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 637
    :try_start_3d
    iput v6, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 638
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 636
    monitor-exit p0

    .line 619
    return-void

    .line 636
    :catchall_46
    move-exception v0

    monitor-exit p0
    :try_end_48
    .catchall {:try_start_3d .. :try_end_48} :catchall_46

    throw v0

    .line 621
    :cond_49
    :try_start_49
    iget-object v7, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v7, v6}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 622
    iget-object v7, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {p0, v7}, Lwq/facemask/EncoderMaskOverlay;->drawCapture(ILjava/nio/ByteBuffer;)V

    .line 623
    iput-wide v0, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->stampMs:J

    .line 624
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->lastCaptureMs:J

    .line 625
    sget p0, Lwq/facemask/EncoderMaskOverlay;->trackEvery:I

    sub-int/2addr p0, v3

    sput p0, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 626
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    add-long/2addr v0, v4

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    .line 627
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_64
    .catchall {:try_start_49 .. :try_end_64} :catchall_77

    .line 628
    const/4 v0, 0x2

    :try_start_65
    iput v0, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I
    :try_end_67
    .catchall {:try_start_65 .. :try_end_67} :catchall_71

    .line 629
    nop

    .line 630
    :try_start_68
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 627
    monitor-exit p0

    .line 635
    goto :goto_8d

    .line 627
    :catchall_6f
    move-exception v0

    goto :goto_73

    :catchall_71
    move-exception v0

    const/4 v3, 0x0

    :goto_73
    monitor-exit p0
    :try_end_74
    .catchall {:try_start_68 .. :try_end_74} :catchall_6f

    :try_start_74
    throw v0
    :try_end_75
    .catchall {:try_start_74 .. :try_end_75} :catchall_75

    .line 632
    :catchall_75
    move-exception p0

    goto :goto_79

    :catchall_77
    move-exception p0

    const/4 v3, 0x0

    .line 633
    :goto_79
    :try_start_79
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->failHeadless(Ljava/lang/Throwable;)V
    :try_end_7c
    .catchall {:try_start_79 .. :try_end_7c} :catchall_8e

    .line 635
    if-nez v3, :cond_8d

    .line 636
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 637
    :try_start_81
    iput v6, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 638
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 636
    monitor-exit p0

    goto :goto_8d

    :catchall_8a
    move-exception v0

    monitor-exit p0
    :try_end_8c
    .catchall {:try_start_81 .. :try_end_8c} :catchall_8a

    throw v0

    .line 642
    :cond_8d
    :goto_8d
    return-void

    .line 634
    :catchall_8e
    move-exception p0

    .line 635
    if-nez v3, :cond_a0

    .line 636
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 637
    :try_start_94
    iput v6, v2, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 638
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 636
    monitor-exit v0

    goto :goto_a0

    :catchall_9d
    move-exception p0

    monitor-exit v0
    :try_end_9f
    .catchall {:try_start_94 .. :try_end_9f} :catchall_9d

    throw p0

    .line 641
    :cond_a0
    :goto_a0
    throw p0

    .line 599
    :cond_a1
    :goto_a1
    return-void
.end method

.method private static cfgInt(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 7

    .line 444
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 446
    :try_start_13
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 447
    array-length v0, p0

    const/4 v1, 0x0

    :goto_1b
    if-lt v1, v0, :cond_1e

    .line 453
    goto :goto_40

    .line 447
    :cond_1e
    aget-object v2, p0, v1

    .line 448
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 449
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 450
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

    .line 447
    :cond_3c
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 453
    :catchall_3f
    move-exception p0

    .line 455
    :goto_40
    return p2
.end method

.method private static compile(ILjava/lang/String;)I
    .registers 4

    .line 578
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 579
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 580
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 581
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 582
    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 583
    aget p1, p1, v1

    if-nez p1, :cond_32

    .line 584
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

    .line 585
    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 586
    return v1

    .line 588
    :cond_32
    return p0
.end method

.method public static configure(IILjava/lang/String;Z)V
    .registers 18

    .line 157
    move v1, p0

    move v2, p1

    move-object/from16 v4, p2

    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->release()V

    .line 158
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->resetStats()V

    .line 159
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 160
    sput v1, Lwq/facemask/EncoderMaskOverlay;->videoW:I

    .line 161
    sput v2, Lwq/facemask/EncoderMaskOverlay;->videoH:I

    .line 162
    const/4 v3, 0x0

    if-lez v1, :cond_1f0

    if-lez v2, :cond_1f0

    if-eqz v4, :cond_1f0

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_21

    goto/16 :goto_1f0

    .line 170
    :cond_21
    sub-int v0, v1, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    div-int/lit8 v5, v1, 0x32

    const/4 v6, 0x4

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const-string v7, "overlay: "

    const-string v11, "x"

    if-le v0, v5, :cond_62

    .line 171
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

    .line 172
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 174
    return-void

    .line 176
    :cond_62
    const-string v0, "ovTex"

    invoke-static {v4, v0, v3}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 177
    const/16 v5, 0xc0

    const/16 v8, 0x1c0

    if-lt v0, v5, :cond_81

    .line 178
    invoke-static {v0, v8}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v5

    div-int/lit8 v5, v5, 0x8

    mul-int/lit8 v5, v5, 0x8

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 179
    goto :goto_97

    .line 184
    :cond_81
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

    .line 186
    :goto_97
    sget v0, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    div-int/lit8 v0, v0, 0x8

    mul-int/lit8 v0, v0, 0x8

    const/16 v5, 0x80

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 187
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

    .line 188
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v8

    div-int/lit8 v8, v8, 0x8

    mul-int/lit8 v8, v8, 0x8

    invoke-static {v0, v8}, Ljava/lang/Math;->min(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 189
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    div-int/lit8 v0, v0, 0x8

    mul-int/lit8 v0, v0, 0x8

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 192
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 193
    const-string v0, "ovLook"

    const/16 v5, 0x21

    invoke-static {v4, v0, v5}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/16 v5, 0x50

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->lookaheadMs:I

    .line 194
    const-string v0, "ovEvery"

    const/4 v12, 0x1

    invoke-static {v4, v0, v12}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->trackEvery:I

    .line 195
    const-string v0, "ovRefresh"

    invoke-static {v4, v0, v3}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/16 v5, 0x64

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->renderIntervalMs:I

    .line 196
    sput-boolean v12, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 197
    sput v3, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 199
    :try_start_11c
    invoke-static/range {p3 .. p3}, Lwq/facemask/EncoderMaskOverlay;->initGl(Z)V
    :try_end_11f
    .catchall {:try_start_11c .. :try_end_11f} :catchall_1c8

    .line 200
    nop

    .line 206
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v0, :cond_1c5

    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-nez v0, :cond_12a

    goto/16 :goto_1c5

    .line 210
    :cond_12a
    nop

    .line 212
    :try_start_12b
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->initCapture()Z

    move-result v0
    :try_end_12f
    .catchall {:try_start_12b .. :try_end_12f} :catchall_130

    .line 213
    goto :goto_145

    :catchall_130
    move-exception v0

    move-object v5, v0

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "overlay: capture disabled: "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 216
    :goto_145
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 219
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 220
    sput-boolean v12, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 221
    sget v3, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/lit8 v7, v3, 0x1

    sput v7, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 222
    new-instance v13, Lwq/facemask/EncoderMaskOverlay$Worker;

    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 223
    sget v9, Lwq/facemask/EncoderMaskOverlay;->lookaheadMs:I

    sget v10, Lwq/facemask/EncoderMaskOverlay;->renderIntervalMs:I

    .line 222
    move-object v3, v13

    move-object/from16 v4, p2

    move v8, v0

    invoke-direct/range {v3 .. v10}, Lwq/facemask/EncoderMaskOverlay$Worker;-><init>(Ljava/lang/String;IIIZII)V

    sput-object v13, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 224
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    const-string v4, "facemask-overlay"

    invoke-virtual {v3, v4}, Lwq/facemask/EncoderMaskOverlay$Worker;->setName(Ljava/lang/String;)V

    .line 225
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {v3, v12}, Lwq/facemask/EncoderMaskOverlay$Worker;->setDaemon(Z)V

    .line 226
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {v3}, Lwq/facemask/EncoderMaskOverlay$Worker;->start()V

    .line 227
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

    .line 228
    const-string v2, " capture="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_1ab

    const-string v0, "encoder"

    goto :goto_1ad

    :cond_1ab
    const-string v0, "preview"

    :goto_1ad
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 229
    const-string v1, " mirror="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, p3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 227
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 230
    return-void

    .line 207
    :cond_1c5
    :goto_1c5
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 208
    return-void

    .line 200
    :catchall_1c8
    move-exception v0

    move-object v1, v0

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "gl "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 202
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 204
    return-void

    .line 163
    :cond_1f0
    :goto_1f0
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 164
    return-void
.end method

.method private static draw(F)V
    .registers 23

    .line 796
    const/16 v0, 0x8

    new-array v1, v0, [I

    .line 797
    const v0, 0x8b8d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 798
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v3

    .line 799
    const v0, 0x8894

    const/4 v4, 0x2

    invoke-static {v0, v1, v4}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 800
    const v0, 0x80c9

    const/4 v5, 0x3

    invoke-static {v0, v1, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 801
    const v0, 0x80c8

    const/4 v6, 0x4

    invoke-static {v0, v1, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 802
    const v0, 0x80cb

    const/4 v7, 0x5

    invoke-static {v0, v1, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 803
    const v0, 0x80ca

    const/4 v8, 0x6

    invoke-static {v0, v1, v8}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 804
    const/16 v9, 0xbe2

    invoke-static {v9}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v10

    .line 805
    const/16 v11, 0xb71

    invoke-static {v11}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v12

    .line 806
    const/16 v13, 0xc11

    invoke-static {v13}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v14

    .line 807
    const/16 v15, 0xb44

    invoke-static {v15}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v8

    .line 808
    const/16 v5, 0xb90

    invoke-static {v5}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v4

    .line 811
    const v6, 0x8892

    :try_start_53
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 812
    invoke-static {v11}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 813
    invoke-static {v13}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 814
    invoke-static {v15}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 815
    invoke-static {v5}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 816
    invoke-static {v9}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 817
    nop

    .line 818
    nop

    .line 817
    const/16 v0, 0x303

    const/16 v5, 0x302

    const/4 v15, 0x1

    invoke-static {v5, v0, v15, v0}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 819
    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v5, 0xde1

    invoke-static {v5, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 820
    sget v0, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 821
    sget v0, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    move/from16 v5, p0

    invoke-static {v0, v5}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 822
    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 824
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 825
    sget v16, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    sget-object v21, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    const/16 v17, 0x2

    const/16 v18, 0x1406

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v16 .. v21}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 826
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 827
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->uvs:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 828
    sget v16, Lwq/facemask/EncoderMaskOverlay;->aUv:I

    sget-object v21, Lwq/facemask/EncoderMaskOverlay;->uvs:Ljava/nio/FloatBuffer;

    const/16 v17, 0x2

    const/16 v18, 0x1406

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v16 .. v21}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 829
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aUv:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 830
    const/4 v5, 0x4

    invoke-static {v7, v2, v5}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 831
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 832
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aUv:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V
    :try_end_c7
    .catchall {:try_start_53 .. :try_end_c7} :catchall_f8

    .line 833
    nop

    .line 834
    const/4 v5, 0x2

    aget v0, v1, v5

    invoke-static {v6, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 835
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 836
    aget v0, v1, v2

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 837
    const/4 v2, 0x3

    aget v0, v1, v2

    const/4 v2, 0x4

    aget v2, v1, v2

    aget v3, v1, v7

    const/4 v5, 0x6

    aget v1, v1, v5

    invoke-static {v0, v2, v3, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 838
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 839
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 840
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 841
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 842
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 844
    return-void

    .line 833
    :catchall_f8
    move-exception v0

    .line 834
    const/4 v5, 0x2

    aget v5, v1, v5

    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 835
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 836
    aget v2, v1, v2

    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 837
    const/4 v2, 0x3

    aget v2, v1, v2

    const/4 v3, 0x4

    aget v3, v1, v3

    aget v5, v1, v7

    const/4 v6, 0x6

    aget v1, v1, v6

    invoke-static {v2, v3, v5, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 838
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 839
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 840
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 841
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 842
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 843
    throw v0
.end method

.method private static drawCapture(ILjava/nio/ByteBuffer;)V
    .registers 28

    .line 690
    const/16 v0, 0xa

    new-array v1, v0, [I

    .line 691
    const v0, 0x8b8d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 692
    const v0, 0x84e0

    const/4 v3, 0x1

    invoke-static {v0, v1, v3}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 693
    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 694
    const v4, 0x8069

    const/4 v5, 0x2

    invoke-static {v4, v1, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 695
    const v4, 0x8d67

    const/4 v6, 0x3

    invoke-static {v4, v1, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 696
    const v4, 0x8ca6

    const/4 v7, 0x4

    invoke-static {v4, v1, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 697
    const/16 v4, 0xba2

    const/4 v8, 0x5

    invoke-static {v4, v1, v8}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 698
    const/16 v4, 0xbe2

    invoke-static {v4}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v9

    .line 699
    const/16 v10, 0xb71

    invoke-static {v10}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v11

    .line 700
    const/16 v12, 0xc11

    invoke-static {v12}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v13

    .line 701
    const/16 v14, 0xb44

    invoke-static {v14}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v15

    .line 702
    const/16 v6, 0xb90

    invoke-static {v6}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v5

    .line 705
    const/16 v16, 0x8

    const/16 v17, 0x7

    const/16 v18, 0x6

    const v7, 0x8d65

    const v8, 0x8d40

    :try_start_5d
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    invoke-static {v8, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 706
    sget v3, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v8, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    invoke-static {v2, v2, v3, v8}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 707
    invoke-static {v4}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 708
    invoke-static {v10}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 709
    invoke-static {v12}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 710
    invoke-static {v14}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 711
    invoke-static {v6}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 712
    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-static {v8, v8, v8, v3}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 713
    const/16 v3, 0x4000

    invoke-static {v3}, Landroid/opengl/GLES20;->glClear(I)V

    .line 715
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 716
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 717
    move/from16 v0, p0

    invoke-static {v7, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 718
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capTex:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 719
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capMvp:I

    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->capMvpData:[F

    const/4 v8, 0x1

    invoke-static {v0, v8, v2, v3, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 720
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capSt:I

    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->capStData:[F

    invoke-static {v0, v8, v2, v3, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 721
    const v0, 0x8892

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 722
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 723
    sget v19, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    sget-object v24, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    const/16 v20, 0x3

    const/16 v21, 0x1406

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v19 .. v24}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 724
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 725
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 726
    sget v19, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    sget-object v24, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    const/16 v20, 0x2

    const/16 v21, 0x1406

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v19 .. v24}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 727
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 728
    const/4 v3, 0x4

    const/4 v8, 0x5

    invoke-static {v8, v2, v3}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 729
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 730
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 732
    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 733
    sget v21, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v22, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 734
    nop

    .line 733
    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v23, 0x1908

    const/16 v24, 0x1401

    move-object/from16 v25, p1

    invoke-static/range {v19 .. v25}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V
    :try_end_102
    .catchall {:try_start_5d .. :try_end_102} :catchall_143

    .line 735
    nop

    .line 736
    const/4 v3, 0x4

    aget v0, v1, v3

    const v3, 0x8d40

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 737
    const/4 v3, 0x5

    aget v0, v1, v3

    aget v3, v1, v18

    aget v8, v1, v17

    aget v6, v1, v16

    invoke-static {v0, v3, v8, v6}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 738
    const/4 v3, 0x2

    aget v0, v1, v3

    const/16 v3, 0xde1

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 739
    const/4 v3, 0x3

    aget v0, v1, v3

    invoke-static {v7, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 740
    const/4 v3, 0x1

    aget v0, v1, v3

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 741
    aget v0, v1, v2

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 742
    invoke-static {v4, v9}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 743
    invoke-static {v10, v11}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 744
    invoke-static {v12, v13}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 745
    invoke-static {v14, v15}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 746
    const/16 v1, 0xb90

    invoke-static {v1, v5}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 748
    return-void

    .line 735
    :catchall_143
    move-exception v0

    .line 736
    const/4 v3, 0x4

    aget v3, v1, v3

    const v6, 0x8d40

    invoke-static {v6, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 737
    const/4 v3, 0x5

    aget v3, v1, v3

    aget v6, v1, v18

    aget v8, v1, v17

    aget v14, v1, v16

    invoke-static {v3, v6, v8, v14}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 738
    const/4 v3, 0x2

    aget v3, v1, v3

    const/16 v6, 0xde1

    invoke-static {v6, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 739
    const/4 v3, 0x3

    aget v3, v1, v3

    invoke-static {v7, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 740
    const/4 v3, 0x1

    aget v3, v1, v3

    invoke-static {v3}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 741
    aget v1, v1, v2

    invoke-static {v1}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 742
    invoke-static {v4, v9}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 743
    invoke-static {v10, v11}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 744
    invoke-static {v12, v13}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 745
    const/16 v1, 0xb44

    invoke-static {v1, v15}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 746
    const/16 v1, 0xb90

    invoke-static {v1, v5}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 747
    throw v0
.end method

.method private static failHeadless(Ljava/lang/Throwable;)V
    .registers 3

    .line 751
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-eqz v0, :cond_31

    .line 752
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 753
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 754
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "capture "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 755
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 756
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 758
    :cond_31
    return-void
.end method

.method private static fillEmpty(Ljava/nio/ByteBuffer;I)V
    .registers 5

    .line 1240
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 1241
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_5
    mul-int/lit8 v2, p1, 0x4

    if-lt v1, v2, :cond_d

    .line 1244
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 1245
    return-void

    .line 1242
    :cond_d
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 1241
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method

.method private static floatBuffer([F)Ljava/nio/FloatBuffer;
    .registers 3

    .line 569
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 570
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 569
    nop

    .line 571
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 572
    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 573
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 574
    return-object v0
.end method

.method private static initCapture()Z
    .registers 14

    .line 501
    const v0, 0x8b31

    const-string v1, "attribute vec3 aPos;\nattribute vec2 aUv;\nuniform mat4 uMvp;\nuniform mat4 uSt;\nvarying vec2 vUv;\nvoid main() {\n  vec4 t = uSt * vec4(aUv, 0.0, 1.0);\n  vUv = vec2(t.x, 1.0 - t.y);\n  gl_Position = uMvp * vec4(aPos, 1.0);\n}\n"

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v0

    .line 502
    const v1, 0x8b30

    const-string v2, "#extension GL_OES_EGL_image_external : require\nprecision highp float;\nuniform samplerExternalOES uTex;\nvarying vec2 vUv;\nvoid main() {\n  gl_FragColor = texture2D(uTex, vUv);\n}\n"

    invoke-static {v1, v2}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v1

    .line 503
    const/4 v2, 0x0

    if-eqz v0, :cond_16e

    if-nez v1, :cond_19

    goto/16 :goto_16e

    .line 506
    :cond_19
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v3

    sput v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    .line 507
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 508
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 509
    sget v3, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v3}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 510
    const/4 v3, 0x1

    new-array v4, v3, [I

    .line 511
    sget v5, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const v6, 0x8b82

    invoke-static {v5, v6, v4, v2}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 512
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 513
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 514
    aget v0, v4, v2

    if-nez v0, :cond_63

    .line 515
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

    .line 516
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 517
    sput v2, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    .line 518
    return v2

    .line 520
    :cond_63
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "aPos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capPos:I

    .line 521
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "aUv"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capUv:I

    .line 522
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "uMvp"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capMvp:I

    .line 523
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "uSt"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capSt:I

    .line 524
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    const-string v1, "uTex"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capTex:I

    .line 526
    new-array v0, v3, [I

    .line 527
    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 528
    aget v0, v0, v2

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    .line 529
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 530
    const/16 v0, 0x2801

    const/16 v4, 0x2601

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 531
    const/16 v0, 0x2800

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 532
    const/16 v0, 0x2802

    const v4, 0x812f

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 533
    const/16 v0, 0x2803

    invoke-static {v1, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 534
    nop

    .line 535
    sget v8, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v9, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    .line 534
    const/16 v5, 0xde1

    const/4 v6, 0x0

    const/16 v7, 0x1908

    const/4 v10, 0x0

    const/16 v11, 0x1908

    const/16 v12, 0x1401

    const/4 v13, 0x0

    invoke-static/range {v5 .. v13}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 536
    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 538
    new-array v0, v3, [I

    .line 539
    invoke-static {v3, v0, v2}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 540
    aget v0, v0, v2

    sput v0, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    .line 541
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    const v4, 0x8d40

    invoke-static {v4, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 542
    nop

    .line 543
    sget v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    .line 542
    const v5, 0x8ce0

    invoke-static {v4, v5, v1, v0, v2}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 544
    invoke-static {v4}, Landroid/opengl/GLES20;->glCheckFramebufferStatus(I)I

    move-result v0

    .line 545
    invoke-static {v4, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 546
    const v1, 0x8cd5

    if-eq v0, v1, :cond_111

    .line 547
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

    .line 548
    return v2

    .line 551
    :cond_111
    nop

    .line 552
    const/16 v0, 0xc

    new-array v0, v0, [F

    fill-array-data v0, :array_170

    .line 551
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    .line 553
    const/16 v0, 0x20

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 554
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 553
    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    .line 556
    const/4 v0, 0x3

    new-array v0, v0, [Lwq/facemask/EncoderMaskOverlay$Capture;

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    .line 557
    sget v0, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v1, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    mul-int v0, v0, v1

    mul-int/lit8 v0, v0, 0x4

    .line 558
    const/4 v1, 0x0

    :goto_141
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v4, v4

    if-lt v1, v4, :cond_147

    .line 565
    return v3

    .line 559
    :cond_147
    new-instance v4, Lwq/facemask/EncoderMaskOverlay$Capture;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lwq/facemask/EncoderMaskOverlay$Capture;-><init>(Lwq/facemask/EncoderMaskOverlay$Capture;)V

    .line 560
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    iput-object v5, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->buffer:Ljava/nio/ByteBuffer;

    .line 561
    sget v5, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->captureSize:I

    mul-int v5, v5, v6

    new-array v5, v5, [I

    iput-object v5, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->pixels:[I

    .line 562
    iput v2, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 563
    sget-object v5, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    aput-object v4, v5, v1

    .line 558
    add-int/lit8 v1, v1, 0x1

    goto :goto_141

    .line 504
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
    .registers 8

    .line 459
    const v0, 0x8b31

    const-string v1, "attribute vec2 aPos;\nattribute vec2 aUv;\nvarying vec2 vUv;\nvoid main() {\n  vUv = aUv;\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v0

    .line 460
    const v1, 0x8b30

    const-string v2, "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

    invoke-static {v1, v2}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v1

    .line 461
    if-eqz v0, :cond_f2

    if-eqz v1, :cond_f2

    .line 464
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 465
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 466
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 467
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 468
    const/4 v2, 0x1

    new-array v3, v2, [I

    .line 469
    sget v4, Lwq/facemask/EncoderMaskOverlay;->program:I

    const v5, 0x8b82

    const/4 v6, 0x0

    invoke-static {v4, v5, v3, v6}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 470
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 471
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 472
    aget v0, v3, v6

    if-eqz v0, :cond_d0

    .line 478
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "aPos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    .line 479
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "aUv"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->aUv:I

    .line 480
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uTex"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    .line 481
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uAlpha"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    .line 483
    new-array v0, v2, [I

    .line 484
    invoke-static {v2, v0, v6}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 485
    aget v0, v0, v6

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 486
    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 487
    const/16 v0, 0x2801

    const/16 v3, 0x2601

    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 488
    const/16 v0, 0x2800

    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 489
    const/16 v0, 0x2802

    const v3, 0x812f

    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 490
    const/16 v0, 0x2803

    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 491
    invoke-static {v1, v6}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 493
    const/16 v0, 0x8

    new-array v1, v0, [F

    fill-array-data v1, :array_fa

    invoke-static {v1}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 494
    const/4 v1, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz p0, :cond_aa

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_ab

    :cond_aa
    const/4 v4, 0x0

    .line 495
    :goto_ab
    if-eqz p0, :cond_af

    const/4 p0, 0x0

    goto :goto_b1

    :cond_af
    const/high16 p0, 0x3f800000    # 1.0f

    .line 497
    :goto_b1
    new-array v0, v0, [F

    aput v4, v0, v6

    aput v3, v0, v2

    const/4 v2, 0x2

    aput p0, v0, v2

    const/4 v2, 0x3

    aput v3, v0, v2

    const/4 v2, 0x4

    aput v4, v0, v2

    const/4 v2, 0x5

    aput v1, v0, v2

    const/4 v2, 0x6

    aput p0, v0, v2

    const/4 p0, 0x7

    aput v1, v0, p0

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->uvs:Ljava/nio/FloatBuffer;

    .line 498
    return-void

    .line 473
    :cond_d0
    sget p0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {p0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object p0

    .line 474
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 475
    sput v6, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 476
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

    .line 462
    :cond_f2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "shader compile failed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :array_fa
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

    .line 415
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return v0
.end method

.method public static isReady()Z
    .registers 7

    .line 393
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_a

    .line 394
    return v2

    .line 396
    :cond_a
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->encoderTracking:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    .line 401
    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    cmp-long v0, v5, v3

    if-nez v0, :cond_2a

    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    cmp-long v0, v5, v3

    if-lez v0, :cond_2a

    .line 402
    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    cmp-long v0, v5, v3

    if-lez v0, :cond_2a

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2a

    .line 401
    return v2

    :cond_2a
    return v1

    .line 409
    :cond_2b
    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    cmp-long v0, v5, v3

    if-nez v0, :cond_46

    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    cmp-long v0, v5, v3

    if-lez v0, :cond_46

    .line 410
    invoke-static {}, Lwq/facemask/MaskPose;->drawablePublished()I

    move-result v0

    if-nez v0, :cond_46

    .line 411
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_46

    .line 409
    return v2

    :cond_46
    return v1
.end method

.method public static onFrame(Ljava/lang/Object;)V
    .registers 8

    .line 239
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    if-eqz v0, :cond_cb

    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-nez v0, :cond_a

    goto/16 :goto_cb

    .line 242
    :cond_a
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-eqz v0, :cond_14

    if-eqz p0, :cond_14

    .line 243
    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->capture(Ljava/lang/Object;)V

    goto :goto_27

    .line 244
    :cond_14
    sget-boolean p0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    if-nez p0, :cond_27

    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-nez p0, :cond_27

    .line 247
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    goto :goto_28

    .line 244
    :cond_27
    :goto_27
    nop

    .line 249
    :goto_28
    nop

    .line 250
    nop

    .line 251
    nop

    .line 252
    nop

    .line 253
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 254
    :try_start_2f
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_45

    .line 255
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 256
    sget v4, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 257
    sget v5, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 258
    sget-boolean v6, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 259
    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 260
    sput v1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    move-object v2, v0

    move v1, v4

    goto :goto_47

    .line 254
    :cond_45
    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 253
    :goto_47
    monitor-exit p0
    :try_end_48
    .catchall {:try_start_2f .. :try_end_48} :catchall_c8

    .line 263
    if-eqz v2, :cond_81

    sget p0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-eq v1, p0, :cond_81

    .line 265
    :try_start_4e
    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->upload(Ljava/nio/ByteBuffer;)V

    .line 266
    sput v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 267
    sput v5, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 268
    sput-boolean v6, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z
    :try_end_57
    .catchall {:try_start_4e .. :try_end_57} :catchall_58

    .line 269
    goto :goto_81

    :catchall_58
    move-exception p0

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "upload "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 271
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 272
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 273
    return-void

    .line 280
    :cond_81
    :goto_81
    sget p0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-ltz p0, :cond_c7

    sget p0, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    const v0, 0x3b449ba6    # 0.003f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_c7

    sget-boolean p0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    if-eqz p0, :cond_c7

    .line 282
    :try_start_92
    sget p0, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    invoke-static {p0}, Lwq/facemask/EncoderMaskOverlay;->draw(F)V

    .line 283
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const-wide/16 v4, 0x1

    add-long/2addr v0, v4

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    :try_end_9e
    .catchall {:try_start_92 .. :try_end_9e} :catchall_9f

    .line 284
    goto :goto_c7

    :catchall_9f
    move-exception p0

    .line 285
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "draw "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 286
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 287
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 290
    :cond_c7
    :goto_c7
    return-void

    .line 253
    :catchall_c8
    move-exception v0

    :try_start_c9
    monitor-exit p0
    :try_end_ca
    .catchall {:try_start_c9 .. :try_end_ca} :catchall_c8

    throw v0

    .line 240
    :cond_cb
    :goto_cb
    return-void
.end method

.method private static publish(Ljava/nio/ByteBuffer;IFZ)V
    .registers 5

    .line 883
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 884
    :try_start_3
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 885
    sput p1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 886
    sput p2, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 887
    sput-boolean p3, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 888
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 883
    monitor-exit v0

    .line 890
    return-void

    .line 883
    :catchall_12
    move-exception p0

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw p0
.end method

.method private static readSnapshot(Ljava/lang/Object;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 663
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 664
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->snapshotClass:Ljava/lang/Class;

    if-eq v1, v0, :cond_2a

    .line 665
    const-string v1, "textureId"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    .line 666
    const-string v1, "stMatrix"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fStMatrix:Ljava/lang/reflect/Field;

    .line 667
    const-string v1, "mvpMatrix"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fMvpMatrix:Ljava/lang/reflect/Field;

    .line 668
    const-string v1, "textureCoords"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->fTextureCoords:Ljava/lang/reflect/Field;

    .line 669
    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->snapshotClass:Ljava/lang/Class;

    .line 671
    :cond_2a
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    .line 672
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->fStMatrix:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 673
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->fMvpMatrix:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    .line 674
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->fTextureCoords:Ljava/lang/reflect/Field;

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    .line 675
    if-eqz v1, :cond_68

    if-eqz v2, :cond_68

    if-eqz p0, :cond_68

    array-length v3, p0

    const/16 v4, 0x8

    if-lt v3, v4, :cond_68

    .line 678
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v3}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 679
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    const/4 v5, 0x0

    invoke-virtual {v3, p0, v5, v4}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    .line 680
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p0, v5}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 681
    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->capMvpData:[F

    .line 682
    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->capStData:[F

    .line 683
    return v0

    .line 676
    :cond_68
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "empty frame snapshot"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static release()V
    .registers 10

    .line 294
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 295
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->headless:Z

    .line 296
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    .line 297
    sget v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    sput v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 298
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 299
    const/4 v3, 0x0

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 300
    if-eqz v1, :cond_28

    .line 301
    invoke-static {v1, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 302
    invoke-virtual {v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 304
    const-wide/16 v4, 0x320

    :try_start_1c
    invoke-virtual {v1, v4, v5}, Lwq/facemask/EncoderMaskOverlay$Worker;->join(J)V
    :try_end_1f
    .catch Ljava/lang/InterruptedException; {:try_start_1c .. :try_end_1f} :catch_20

    .line 305
    goto :goto_28

    :catch_20
    move-exception v1

    .line 306
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 313
    :cond_28
    :goto_28
    invoke-static {}, Lwq/facemask/MaskPose;->releaseEncoder()V

    .line 314
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 315
    :try_start_2e
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 316
    const/4 v4, -0x1

    sput v4, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 317
    const/4 v5, 0x0

    sput v5, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 318
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 314
    monitor-exit v1
    :try_end_39
    .catchall {:try_start_2e .. :try_end_39} :catchall_bc

    .line 320
    sget-object v6, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v6

    .line 321
    :try_start_3c
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    if-eqz v1, :cond_50

    .line 322
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v7, v1

    const/4 v8, 0x0

    :goto_44
    if-lt v8, v7, :cond_47

    goto :goto_50

    :cond_47
    aget-object v9, v1, v8

    .line 323
    if-eqz v9, :cond_4d

    .line 324
    iput v0, v9, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 322
    :cond_4d
    add-int/lit8 v8, v8, 0x1

    goto :goto_44

    .line 328
    :cond_50
    :goto_50
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 320
    monitor-exit v6
    :try_end_56
    .catchall {:try_start_3c .. :try_end_56} :catchall_b9

    .line 330
    sput v4, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 331
    sput v5, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 332
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 334
    :try_start_5c
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz v1, :cond_69

    .line 335
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 337
    :cond_69
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    if-eqz v1, :cond_76

    .line 338
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 340
    :cond_76
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v1, :cond_7f

    .line 341
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 343
    :cond_7f
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    if-eqz v1, :cond_88

    .line 344
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 346
    :cond_88
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    if-eqz v1, :cond_98

    .line 347
    sget v1, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v2, v1, v0}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V
    :try_end_95
    .catchall {:try_start_5c .. :try_end_95} :catchall_96

    goto :goto_97

    .line 349
    :catchall_96
    move-exception v1

    :goto_97
    nop

    .line 351
    :cond_98
    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 352
    sput v0, Lwq/facemask/EncoderMaskOverlay;->capTexture:I

    .line 353
    sput v0, Lwq/facemask/EncoderMaskOverlay;->capFbo:I

    .line 354
    sput v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 355
    sput v0, Lwq/facemask/EncoderMaskOverlay;->capProgram:I

    .line 356
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 357
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 358
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->uvs:Ljava/nio/FloatBuffer;

    .line 359
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->capQuad:Ljava/nio/FloatBuffer;

    .line 360
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->capUvBuffer:Ljava/nio/FloatBuffer;

    .line 361
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    .line 362
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->snapshotClass:Ljava/lang/Class;

    .line 363
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fTextureId:Ljava/lang/reflect/Field;

    .line 364
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fStMatrix:Ljava/lang/reflect/Field;

    .line 365
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fMvpMatrix:Ljava/lang/reflect/Field;

    .line 366
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->fTextureCoords:Ljava/lang/reflect/Field;

    .line 367
    return-void

    .line 320
    :catchall_b9
    move-exception v0

    :try_start_ba
    monitor-exit v6
    :try_end_bb
    .catchall {:try_start_ba .. :try_end_bb} :catchall_b9

    throw v0

    .line 314
    :catchall_bc
    move-exception v0

    :try_start_bd
    monitor-exit v1
    :try_end_be
    .catchall {:try_start_bd .. :try_end_be} :catchall_bc

    throw v0
.end method

.method private static releaseCapture(Lwq/facemask/EncoderMaskOverlay$Capture;)V
    .registers 3

    .line 1231
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1232
    if-eqz p0, :cond_8

    .line 1233
    const/4 v1, 0x0

    :try_start_6
    iput v1, p0, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 1235
    :cond_8
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 1231
    monitor-exit v0

    .line 1237
    return-void

    .line 1231
    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_f

    throw p0
.end method

.method private static reserveCapture()Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 6

    .line 645
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 646
    :try_start_3
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 647
    monitor-exit v0

    return-object v2

    .line 649
    :cond_a
    const/4 v1, 0x0

    :goto_b
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v3, v3

    if-lt v1, v3, :cond_12

    .line 658
    monitor-exit v0

    return-object v2

    .line 650
    :cond_12
    sget v3, Lwq/facemask/EncoderMaskOverlay;->captureCursor:I

    add-int/2addr v3, v1

    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v4, v4

    rem-int/2addr v3, v4

    .line 651
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    aget-object v4, v4, v3

    .line 652
    if-eqz v4, :cond_2f

    iget v5, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    if-nez v5, :cond_2f

    .line 653
    const/4 v1, 0x1

    iput v1, v4, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 654
    add-int/2addr v3, v1

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->captures:[Lwq/facemask/EncoderMaskOverlay$Capture;

    array-length v1, v1

    rem-int/2addr v3, v1

    sput v3, Lwq/facemask/EncoderMaskOverlay;->captureCursor:I

    .line 655
    monitor-exit v0

    return-object v4

    .line 649
    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 645
    :catchall_32
    move-exception v1

    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_32

    throw v1
.end method

.method public static resetStats()V
    .registers 3

    .line 371
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    .line 372
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    .line 373
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    .line 374
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    .line 375
    const/4 v2, 0x0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    .line 376
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    .line 377
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    .line 378
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->processedFrames:J

    .line 379
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 380
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->lastCaptureMs:J

    .line 381
    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->encoderTracking:Z

    .line 382
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->wantCapture:Z

    .line 383
    sput v2, Lwq/facemask/EncoderMaskOverlay;->skipFrames:I

    .line 384
    return-void
.end method

.method private static scaleRgba([III[III)V
    .registers 23

    .line 862
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    const/4 v6, 0x0

    if-ne v1, v4, :cond_17

    if-ne v2, v5, :cond_17

    .line 863
    mul-int v1, v1, v2

    invoke-static {v0, v6, v3, v6, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 864
    return-void

    .line 866
    :cond_17
    shl-int/lit8 v7, v2, 0x10

    const/4 v8, 0x1

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v9

    div-int/2addr v7, v9

    .line 867
    shl-int/lit8 v9, v1, 0x10

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v10

    div-int/2addr v9, v10

    .line 868
    nop

    .line 869
    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_29
    if-lt v10, v5, :cond_2c

    .line 879
    return-void

    .line 870
    :cond_2c
    add-int/lit8 v12, v2, -0x1

    shr-int/lit8 v13, v11, 0x10

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    mul-int v12, v12, v1

    .line 871
    mul-int v13, v10, v4

    .line 872
    nop

    .line 873
    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_3b
    if-lt v14, v4, :cond_41

    .line 877
    add-int/2addr v11, v7

    .line 869
    add-int/lit8 v10, v10, 0x1

    goto :goto_29

    .line 874
    :cond_41
    add-int v16, v13, v14

    add-int/lit8 v6, v1, -0x1

    shr-int/lit8 v8, v15, 0x10

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    add-int/2addr v6, v12

    aget v6, v0, v6

    aput v6, v3, v16

    .line 875
    add-int/2addr v15, v9

    .line 873
    add-int/lit8 v14, v14, 0x1

    const/4 v6, 0x0

    const/4 v8, 0x1

    goto :goto_3b
.end method

.method private static setEnabled(IZ)V
    .registers 2

    .line 847
    if-eqz p1, :cond_6

    .line 848
    invoke-static {p0}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 849
    goto :goto_9

    .line 850
    :cond_6
    invoke-static {p0}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 852
    :goto_9
    return-void
.end method

.method public static stats()Ljava/lang/String;
    .registers 6

    .line 419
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

    .line 420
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

    .line 421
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

    .line 422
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

    .line 423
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

    .line 419
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 424
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->captureReady:Z

    const-wide/16 v2, 0x0

    if-nez v1, :cond_8a

    sget-wide v4, Lwq/facemask/EncoderMaskOverlay;->capturedFrames:J

    cmp-long v1, v4, v2

    if-lez v1, :cond_af

    .line 425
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

    .line 427
    :cond_af
    sget-wide v4, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    cmp-long v1, v4, v2

    if-lez v1, :cond_ce

    .line 428
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " dropped="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lwq/facemask/EncoderMaskOverlay;->droppedCaptures:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 430
    :cond_ce
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    const-string v2, "ms"

    if-lez v1, :cond_f1

    .line 431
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

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 433
    :cond_f1
    invoke-static {}, Lwq/facemask/AudioSync;->leadMs()I

    move-result v1

    .line 434
    if-ltz v1, :cond_112

    .line 435
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " sync="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 437
    :cond_112
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_133

    .line 438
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

    .line 440
    :cond_133
    return-object v0
.end method

.method private static takeCapture(J)Lwq/facemask/EncoderMaskOverlay$Capture;
    .registers 11

    .line 1209
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1210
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

    .line 1217
    :try_start_13
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->CAP_LOCK:Ljava/lang/Object;

    invoke-virtual {v1, p0, p1}, Ljava/lang/Object;->wait(J)V
    :try_end_18
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_18} :catch_19
    .catchall {:try_start_13 .. :try_end_18} :catchall_48

    goto :goto_1a

    .line 1218
    :catch_19
    move-exception p0

    :goto_1a
    nop

    .line 1220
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

    .line 1226
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 1220
    :cond_2a
    aget-object v1, p0, v2

    .line 1221
    if-eqz v1, :cond_36

    iget v3, v1, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    if-ne v3, v6, :cond_36

    .line 1222
    iput v5, v1, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 1223
    monitor-exit v0

    return-object v1

    .line 1220
    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 1210
    :cond_39
    aget-object v7, v1, v4

    .line 1211
    if-eqz v7, :cond_45

    iget v8, v7, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    if-ne v8, v6, :cond_45

    .line 1212
    iput v5, v7, Lwq/facemask/EncoderMaskOverlay$Capture;->state:I

    .line 1213
    monitor-exit v0

    return-object v7

    .line 1210
    :cond_45
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 1209
    :catchall_48
    move-exception p0

    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_1b .. :try_end_4a} :catchall_48

    throw p0
.end method

.method private static unbindTextureUnit0([I)V
    .registers 3

    .line 773
    const/4 v0, 0x1

    aget v0, p0, v0

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 774
    const/4 v0, 0x0

    aget p0, p0, v0

    invoke-static {p0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 775
    return-void
.end method

.method private static upload(Ljava/nio/ByteBuffer;)V
    .registers 12

    .line 778
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v0

    .line 780
    const/4 v1, 0x0

    :try_start_5
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 781
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v2, 0xde1

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 782
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    if-nez v1, :cond_2a

    .line 783
    nop

    .line 784
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 783
    const/16 v2, 0xde1

    const/4 v3, 0x0

    const/16 v4, 0x1908

    const/4 v7, 0x0

    const/16 v8, 0x1908

    const/16 v9, 0x1401

    move-object v10, p0

    invoke-static/range {v2 .. v10}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 785
    const/4 p0, 0x1

    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 786
    goto :goto_3d

    .line 787
    :cond_2a
    nop

    .line 788
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 787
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

    .line 790
    nop

    .line 791
    :goto_3d
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 793
    return-void

    .line 790
    :catchall_41
    move-exception p0

    .line 791
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 792
    throw p0
.end method
