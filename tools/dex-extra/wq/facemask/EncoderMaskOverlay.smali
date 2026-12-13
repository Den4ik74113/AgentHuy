.class public final Lwq/facemask/EncoderMaskOverlay;
.super Ljava/lang/Object;
.source "EncoderMaskOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwq/facemask/EncoderMaskOverlay$Worker;
    }
.end annotation


# static fields
.field private static final FRAGMENT:Ljava/lang/String; = "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

.field private static final FRAME_MS:J = 0x21L

.field private static final LOCK:Ljava/lang/Object;

.field private static final VERTEX:Ljava/lang/String; = "attribute vec2 aPos;\nuniform mat3 uWarp;\nvarying vec2 vUv;\nvoid main() {\n  vec2 q = vec2(aPos.x * 0.5 + 0.5, 0.5 - aPos.y * 0.5);\n  vec2 p = (uWarp * vec3(q, 1.0)).xy;\n  vUv = vec2(p.x, p.y);\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

.field private static aPos:I

.field private static volatile cameraAllowed:Z

.field private static final drawPose:[F

.field private static volatile drawnFrames:J

.field private static volatile emptyPoses:J

.field private static volatile enabled:Z

.field private static volatile error:Ljava/lang/String;

.field private static volatile generation:I

.field private static volatile lastDrawMs:I

.field private static volatile lastRenderMs:I

.field private static volatile latestFrameMs:J

.field private static volatile previewSeen:Z

.field private static program:I

.field private static quad:Ljava/nio/FloatBuffer;

.field private static ready:Ljava/nio/ByteBuffer;

.field private static readyAlpha:F

.field private static final readyPose:[F

.field private static readyVersion:I

.field private static readyVisible:Z

.field private static volatile renderedPoses:J

.field private static volatile statsStartMs:J

.field private static texAllocated:Z

.field private static texSize:I

.field private static texture:I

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

.field private static final warp:[F

.field private static volatile worker:Lwq/facemask/EncoderMaskOverlay$Worker;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 29
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    .line 70
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 71
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 83
    const/4 v0, -0x1

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 86
    const/4 v1, 0x7

    new-array v2, v1, [F

    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    .line 87
    new-array v2, v1, [F

    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    .line 88
    const/16 v2, 0x9

    new-array v2, v2, [F

    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    .line 109
    sput v0, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 112
    new-array v0, v1, [F

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    return-void
.end method

.method static synthetic access$0()I
    .registers 1

    .line 72
    sget v0, Lwq/facemask/EncoderMaskOverlay;->generation:I

    return v0
.end method

.method static synthetic access$1()Z
    .registers 1

    .line 70
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    return v0
.end method

.method static synthetic access$10(J)V
    .registers 2

    .line 102
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    return-void
.end method

.method static synthetic access$11()J
    .registers 2

    .line 100
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    return-wide v0
.end method

.method static synthetic access$12(Ljava/lang/String;)V
    .registers 1

    .line 71
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$13()Ljava/lang/String;
    .registers 1

    .line 71
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$14(Z)V
    .registers 1

    .line 63
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return-void
.end method

.method static synthetic access$15()Ljava/lang/Object;
    .registers 1

    .line 29
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$2(Z)V
    .registers 1

    .line 97
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    return-void
.end method

.method static synthetic access$3()J
    .registers 2

    .line 98
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    return-wide v0
.end method

.method static synthetic access$4(Ljava/nio/ByteBuffer;I)V
    .registers 2

    .line 878
    invoke-static {p0, p1}, Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method static synthetic access$5(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 5

    .line 639
    invoke-static {p0, p1, p2, p3, p4}, Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V

    return-void
.end method

.method static synthetic access$6(J)V
    .registers 2

    .line 103
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    return-void
.end method

.method static synthetic access$7()I
    .registers 1

    .line 104
    sget v0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return v0
.end method

.method static synthetic access$8(I)V
    .registers 1

    .line 104
    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return-void
.end method

.method static synthetic access$9(J)V
    .registers 2

    .line 101
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    return-void
.end method

.method private static bindTextureUnit0()[I
    .registers 3

    .line 510
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 511
    const v1, 0x84e0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 512
    const v1, 0x84c0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 513
    const v1, 0x8069

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 514
    return-object v0
.end method

.method private static cfgInt(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 7

    .line 434
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 436
    :try_start_13
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 437
    array-length v0, p0

    const/4 v1, 0x0

    :goto_1b
    if-lt v1, v0, :cond_1e

    .line 443
    goto :goto_40

    .line 437
    :cond_1e
    aget-object v2, p0, v1

    .line 438
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 439
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 440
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

    .line 437
    :cond_3c
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 443
    :catchall_3f
    move-exception p0

    .line 445
    :goto_40
    return p2
.end method

.method private static compile(ILjava/lang/String;)I
    .registers 4

    .line 496
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 497
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 498
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 499
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 500
    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 501
    aget p1, p1, v1

    if-nez p1, :cond_32

    .line 502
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

    .line 503
    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 504
    return v1

    .line 506
    :cond_32
    return p0
.end method

.method public static configure(IILjava/lang/String;)V
    .registers 10

    .line 122
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->release()V

    .line 123
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->resetStats()V

    .line 124
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 125
    const-string v1, ""

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 126
    sput p0, Lwq/facemask/EncoderMaskOverlay;->videoW:I

    .line 127
    sput p1, Lwq/facemask/EncoderMaskOverlay;->videoH:I

    .line 128
    const/4 v1, 0x0

    if-lez p0, :cond_14c

    if-lez p1, :cond_14c

    if-eqz p2, :cond_14c

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_20

    goto/16 :goto_14c

    .line 136
    :cond_20
    sub-int v2, p0, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    div-int/lit8 v3, p0, 0x32

    const/4 v4, 0x4

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const-string v4, "overlay: "

    const-string v5, "x"

    if-le v2, v3, :cond_61

    .line 137
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "non-square "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 138
    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 139
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 140
    return-void

    .line 142
    :cond_61
    const-string v2, "ovTex"

    invoke-static {p2, v2, v1}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    .line 143
    const/16 v3, 0xc0

    const/16 v6, 0x1c0

    if-lt v2, v3, :cond_80

    .line 144
    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v3

    div-int/lit8 v3, v3, 0x8

    mul-int/lit8 v3, v3, 0x8

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 145
    goto :goto_96

    .line 150
    :cond_80
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    div-int/lit8 v2, v2, 0x8

    mul-int/lit8 v2, v2, 0x8

    const/16 v3, 0x100

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 152
    :goto_96
    sget v2, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    div-int/lit8 v2, v2, 0x8

    mul-int/lit8 v2, v2, 0x8

    const/16 v3, 0x80

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 153
    const-string v2, "ovRefresh"

    invoke-static {p2, v2, v1}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    const/16 v3, 0x64

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 155
    :try_start_b4
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->initGl()V
    :try_end_b7
    .catchall {:try_start_b4 .. :try_end_b7} :catchall_125

    .line 156
    nop

    .line 162
    sget v3, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v3, :cond_122

    sget v3, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-nez v3, :cond_c1

    goto :goto_122

    .line 166
    :cond_c1
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 167
    sget v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v1, v0

    sput v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 172
    new-instance v3, Lwq/facemask/EncoderMaskOverlay$Worker;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v4, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, ";detector=skin"

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget v4, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    invoke-direct {v3, p2, v4, v1, v2}, Lwq/facemask/EncoderMaskOverlay$Worker;-><init>(Ljava/lang/String;III)V

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 173
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    const-string v1, "facemask-overlay"

    invoke-virtual {p2, v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->setName(Ljava/lang/String;)V

    .line 174
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {p2, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->setDaemon(Z)V

    .line 175
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {p2}, Lwq/facemask/EncoderMaskOverlay$Worker;->start()V

    .line 176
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

    .line 177
    const-string p1, " poses=preview"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 176
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 178
    return-void

    .line 163
    :cond_122
    :goto_122
    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 164
    return-void

    .line 156
    :catchall_125
    move-exception p0

    .line 157
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "gl "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 158
    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 159
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 160
    return-void

    .line 129
    :cond_14c
    :goto_14c
    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 130
    return-void
.end method

.method private static draw(F[F[F)V
    .registers 25

    .line 583
    invoke-static/range {p1 .. p2}, Lwq/facemask/EncoderMaskOverlay;->setWarp([F[F)V

    .line 584
    const/16 v0, 0x8

    new-array v1, v0, [I

    .line 585
    const v0, 0x8b8d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 586
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v3

    .line 587
    const v0, 0x8894

    const/4 v4, 0x2

    invoke-static {v0, v1, v4}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 588
    const v0, 0x80c9

    const/4 v5, 0x3

    invoke-static {v0, v1, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 589
    const v0, 0x80c8

    const/4 v6, 0x4

    invoke-static {v0, v1, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 590
    const v0, 0x80cb

    const/4 v7, 0x5

    invoke-static {v0, v1, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 591
    const v0, 0x80ca

    const/4 v8, 0x6

    invoke-static {v0, v1, v8}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 592
    const/16 v9, 0xbe2

    invoke-static {v9}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v10

    .line 593
    const/16 v11, 0xb71

    invoke-static {v11}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v12

    .line 594
    const/16 v13, 0xc11

    invoke-static {v13}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v14

    .line 595
    const/16 v15, 0xb44

    invoke-static {v15}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v8

    .line 596
    const/16 v5, 0xb90

    invoke-static {v5}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v4

    .line 599
    const v6, 0x8892

    :try_start_56
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 600
    invoke-static {v11}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 601
    invoke-static {v13}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 602
    invoke-static {v15}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 603
    invoke-static {v5}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 604
    invoke-static {v9}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 605
    nop

    .line 606
    nop

    .line 605
    const/4 v0, 0x1

    const/16 v5, 0x303

    const/16 v15, 0x302

    invoke-static {v15, v5, v0, v5}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 607
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v15, 0xde1

    invoke-static {v15, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 608
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    invoke-static {v5, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 609
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    move/from16 v15, p0

    invoke-static {v5, v15}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 610
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    sget-object v15, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    invoke-static {v5, v0, v2, v15, v2}, Landroid/opengl/GLES20;->glUniformMatrix3fv(IIZ[FI)V

    .line 611
    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 613
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/FloatBuffer;

    .line 614
    sget v16, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    sget-object v21, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    const/16 v17, 0x2

    const/16 v18, 0x1406

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v16 .. v21}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 615
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 616
    const/4 v5, 0x4

    invoke-static {v7, v2, v5}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 617
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V
    :try_end_b6
    .catchall {:try_start_56 .. :try_end_b6} :catchall_e7

    .line 618
    nop

    .line 619
    const/4 v5, 0x2

    aget v0, v1, v5

    invoke-static {v6, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 620
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 621
    aget v0, v1, v2

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 622
    const/4 v2, 0x3

    aget v0, v1, v2

    const/4 v2, 0x4

    aget v2, v1, v2

    aget v3, v1, v7

    const/4 v5, 0x6

    aget v1, v1, v5

    invoke-static {v0, v2, v3, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 623
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 624
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 625
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 626
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 627
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 629
    return-void

    .line 618
    :catchall_e7
    move-exception v0

    .line 619
    const/4 v5, 0x2

    aget v5, v1, v5

    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 620
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 621
    aget v2, v1, v2

    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 622
    const/4 v2, 0x3

    aget v2, v1, v2

    const/4 v3, 0x4

    aget v3, v1, v3

    aget v5, v1, v7

    const/4 v6, 0x6

    aget v1, v1, v6

    invoke-static {v2, v3, v5, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 623
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 624
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 625
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 626
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 627
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 628
    throw v0
.end method

.method private static fillEmpty(Ljava/nio/ByteBuffer;I)V
    .registers 5

    .line 879
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 880
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_8
    mul-int/lit8 v2, p1, 0x4

    if-lt v1, v2, :cond_13

    .line 883
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    .line 884
    return-void

    .line 881
    :cond_13
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 880
    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method

.method private static floatBuffer([F)Ljava/nio/FloatBuffer;
    .registers 3

    .line 487
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 488
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 487
    nop

    .line 489
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 490
    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 491
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/FloatBuffer;

    .line 492
    return-object v0
.end method

.method private static initGl()V
    .registers 7

    .line 449
    const v0, 0x8b31

    const-string v1, "attribute vec2 aPos;\nuniform mat3 uWarp;\nvarying vec2 vUv;\nvoid main() {\n  vec2 q = vec2(aPos.x * 0.5 + 0.5, 0.5 - aPos.y * 0.5);\n  vec2 p = (uWarp * vec3(q, 1.0)).xy;\n  vUv = vec2(p.x, p.y);\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v0

    .line 450
    const v1, 0x8b30

    const-string v2, "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

    invoke-static {v1, v2}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v1

    .line 451
    if-eqz v0, :cond_c5

    if-eqz v1, :cond_c5

    .line 454
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 455
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 456
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 457
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 458
    const/4 v2, 0x1

    new-array v3, v2, [I

    .line 459
    sget v4, Lwq/facemask/EncoderMaskOverlay;->program:I

    const v5, 0x8b82

    const/4 v6, 0x0

    invoke-static {v4, v5, v3, v6}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 460
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 461
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 462
    aget v0, v3, v6

    if-eqz v0, :cond_a3

    .line 468
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "aPos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    .line 469
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uTex"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    .line 470
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uAlpha"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    .line 471
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uWarp"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    .line 473
    new-array v0, v2, [I

    .line 474
    invoke-static {v2, v0, v6}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 475
    aget v0, v0, v6

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 476
    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 477
    const/16 v0, 0x2801

    const/16 v2, 0x2601

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 478
    const/16 v0, 0x2800

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 479
    const/16 v0, 0x2802

    const v2, 0x812f

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 480
    const/16 v0, 0x2803

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 481
    invoke-static {v1, v6}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 483
    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_ce

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 484
    return-void

    .line 463
    :cond_a3
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v0

    .line 464
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 465
    sput v6, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 466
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

    .line 452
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

    .line 403
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return v0
.end method

.method public static isReady()Z
    .registers 5

    .line 399
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_16

    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    if-eqz v0, :cond_14

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_16

    :cond_14
    const/4 v0, 0x0

    return v0

    :cond_16
    const/4 v0, 0x1

    return v0
.end method

.method public static onFrame(Ljava/lang/Object;)V
    .registers 14

    .line 186
    sget-boolean p0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    if-eqz p0, :cond_128

    sget p0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz p0, :cond_128

    sget-boolean p0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-nez p0, :cond_e

    goto/16 :goto_128

    .line 189
    :cond_e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 190
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 192
    nop

    .line 193
    nop

    .line 194
    nop

    .line 195
    nop

    .line 196
    nop

    .line 197
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 198
    :try_start_1c
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    const/4 v3, -0x1

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v2, :cond_3b

    .line 199
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 200
    sget v8, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 201
    sget v9, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 202
    sget-boolean v10, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 203
    new-array v11, v4, [F

    .line 204
    sget-object v12, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v12, v7, v11, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 205
    sput-object v6, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 206
    sput v3, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    move-object v6, v2

    move v3, v8

    goto :goto_3e

    .line 198
    :cond_3b
    move-object v11, v6

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 197
    :goto_3e
    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_1c .. :try_end_3f} :catchall_125

    .line 209
    if-eqz v6, :cond_7f

    sget p0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-eq v3, p0, :cond_7f

    .line 211
    :try_start_45
    invoke-static {v6}, Lwq/facemask/EncoderMaskOverlay;->upload(Ljava/nio/ByteBuffer;)V

    .line 212
    sput v3, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 213
    sput v9, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 214
    sput-boolean v10, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 215
    if-eqz v11, :cond_7f

    .line 216
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v11, v7, p0, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_55
    .catchall {:try_start_45 .. :try_end_55} :catchall_56

    .line 218
    goto :goto_7f

    :catchall_56
    move-exception p0

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "upload "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 220
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 221
    sput-boolean v7, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 222
    return-void

    .line 228
    :cond_7f
    :goto_7f
    sget-wide v2, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    const-wide/16 v8, 0x0

    cmp-long p0, v2, v8

    if-eqz p0, :cond_89

    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 229
    :cond_89
    nop

    .line 231
    const/4 p0, 0x1

    :try_start_8b
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    invoke-static {v0, v1, v2}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v0
    :try_end_91
    .catchall {:try_start_8b .. :try_end_91} :catchall_b8

    .line 232
    if-ne v0, p0, :cond_bb

    .line 235
    :try_start_93
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v1, v1

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 236
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    aget v3, v2, v7

    mul-float v3, v3, v1

    aput v3, v2, v7

    .line 237
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    aget v3, v2, p0

    mul-float v3, v3, v1

    aput v3, v2, p0

    .line 238
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    const/4 v3, 0x2

    aget v4, v2, v3

    mul-float v4, v4, v1

    aput v4, v2, v3
    :try_end_b5
    .catchall {:try_start_93 .. :try_end_b5} :catchall_b6

    goto :goto_ba

    .line 240
    :catchall_b6
    move-exception v1

    goto :goto_ba

    :catchall_b8
    move-exception v0

    const/4 v0, 0x0

    :goto_ba
    nop

    .line 242
    :cond_bb
    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-ltz v1, :cond_124

    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    const v2, 0x3b449ba6    # 0.003f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_124

    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    if-eqz v1, :cond_124

    .line 243
    if-ne v0, p0, :cond_124

    .line 245
    :try_start_ce
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    const/4 v0, 0x6

    aget p0, p0, v0

    .line 246
    cmpg-float v0, p0, v5

    if-gez v0, :cond_d9

    .line 247
    nop

    .line 248
    goto :goto_e1

    :cond_d9
    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v0, p0, v5

    if-lez v0, :cond_e0

    .line 249
    goto :goto_e1

    .line 248
    :cond_e0
    move v5, p0

    .line 251
    :goto_e1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 252
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    invoke-static {v5, p0, v2}, Lwq/facemask/EncoderMaskOverlay;->draw(F[F[F)V

    .line 253
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    long-to-int p0, v2

    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 254
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    :try_end_fb
    .catchall {:try_start_ce .. :try_end_fb} :catchall_fc

    .line 255
    goto :goto_124

    :catchall_fc
    move-exception p0

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "draw "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 257
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 258
    sput-boolean v7, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 261
    :cond_124
    :goto_124
    return-void

    .line 197
    :catchall_125
    move-exception v0

    :try_start_126
    monitor-exit p0
    :try_end_127
    .catchall {:try_start_126 .. :try_end_127} :catchall_125

    throw v0

    .line 187
    :cond_128
    :goto_128
    return-void
.end method

.method private static publish(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 6

    .line 641
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 642
    :try_start_3
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 643
    sput p1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 644
    sput p2, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 645
    sput-boolean p3, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 646
    if-eqz p4, :cond_15

    .line 647
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x7

    const/4 p2, 0x0

    invoke-static {p4, p2, p0, p2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 648
    goto :goto_1b

    .line 649
    :cond_15
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x0

    invoke-static {p0, p1}, Ljava/util/Arrays;->fill([FF)V

    .line 651
    :goto_1b
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 641
    monitor-exit v0

    .line 653
    return-void

    .line 641
    :catchall_22
    move-exception p0

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_22

    throw p0
.end method

.method public static release()V
    .registers 7

    .line 336
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 337
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 338
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    .line 339
    sget v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v2, v1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 340
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 341
    const/4 v3, 0x0

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 342
    if-eqz v2, :cond_28

    .line 343
    invoke-static {v2, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 344
    invoke-virtual {v2}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 346
    const-wide/16 v4, 0x320

    :try_start_1c
    invoke-virtual {v2, v4, v5}, Lwq/facemask/EncoderMaskOverlay$Worker;->join(J)V
    :try_end_1f
    .catch Ljava/lang/InterruptedException; {:try_start_1c .. :try_end_1f} :catch_20

    .line 347
    goto :goto_28

    :catch_20
    move-exception v2

    .line 348
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 351
    :cond_28
    :goto_28
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 352
    :try_start_2b
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 353
    const/4 v4, -0x1

    sput v4, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 354
    const/4 v5, 0x0

    sput v5, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 355
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 356
    sget-object v6, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/lang/Object;->notifyAll()V

    .line 351
    monitor-exit v2
    :try_end_3b
    .catchall {:try_start_2b .. :try_end_3b} :catchall_71

    .line 358
    sput v4, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 359
    sput v5, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 360
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 361
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v2, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 362
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v2, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 364
    :try_start_4b
    sget v2, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz v2, :cond_58

    .line 365
    sget v2, Lwq/facemask/EncoderMaskOverlay;->texture:I

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 367
    :cond_58
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v1, :cond_64

    .line 368
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V
    :try_end_61
    .catchall {:try_start_4b .. :try_end_61} :catchall_62

    goto :goto_63

    .line 370
    :catchall_62
    move-exception v1

    :goto_63
    nop

    .line 372
    :cond_64
    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 373
    sput v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 374
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 375
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 376
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 377
    return-void

    .line 351
    :catchall_71
    move-exception v0

    :try_start_72
    monitor-exit v2
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_71

    throw v0
.end method

.method public static reset()V
    .registers 5

    .line 273
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 274
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 275
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    .line 276
    sget v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v2, v1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 277
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 278
    if-eqz v1, :cond_17

    .line 280
    invoke-static {v1, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 281
    invoke-virtual {v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 283
    :cond_17
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 284
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 285
    const/4 v2, 0x0

    :try_start_1e
    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 286
    const/4 v2, -0x1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 287
    const/4 v3, 0x0

    sput v3, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 288
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 289
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->notifyAll()V

    .line 284
    monitor-exit v1
    :try_end_2e
    .catchall {:try_start_1e .. :try_end_2e} :catchall_3f

    .line 291
    sput v2, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 292
    sput v3, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 293
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 294
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([FF)V

    .line 295
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([FF)V

    .line 296
    return-void

    .line 284
    :catchall_3f
    move-exception v0

    :try_start_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    throw v0
.end method

.method public static resetStats()V
    .registers 3

    .line 381
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    .line 382
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    .line 383
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    .line 384
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    .line 385
    const/4 v2, 0x0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    .line 386
    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 387
    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    .line 388
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 389
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    .line 390
    return-void
.end method

.method public static setCameraAllowed(Z)V
    .registers 5

    .line 307
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-ne v0, p0, :cond_5

    .line 308
    return-void

    .line 310
    :cond_5
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 311
    if-nez p0, :cond_35

    .line 312
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 313
    const/4 v0, 0x0

    :try_start_d
    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 314
    const/4 v0, -0x1

    sput v0, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 315
    const/4 v1, 0x0

    sput v1, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 316
    const/4 v2, 0x0

    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 317
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notifyAll()V

    .line 312
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_d .. :try_end_1e} :catchall_32

    .line 319
    sput v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 320
    sput v1, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 321
    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 322
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {p0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 325
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 326
    const-string p0, "overlay: camera gate closed"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 327
    goto :goto_41

    .line 312
    :catchall_32
    move-exception v0

    :try_start_33
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw v0

    .line 328
    :cond_35
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 329
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 330
    const-string p0, "overlay: camera gate open"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 332
    :goto_41
    return-void
.end method

.method private static setEnabled(IZ)V
    .registers 2

    .line 632
    if-eqz p1, :cond_6

    .line 633
    invoke-static {p0}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 634
    goto :goto_9

    .line 635
    :cond_6
    invoke-static {p0}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 637
    :goto_9
    return-void
.end method

.method private static setWarp([F[F)V
    .registers 13

    .line 547
    const/4 v0, 0x2

    aget v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_c

    aget v1, p0, v0

    goto :goto_e

    :cond_c
    const/high16 v1, 0x3f800000    # 1.0f

    .line 548
    :goto_e
    aget v3, p1, v0

    cmpl-float v3, v3, v2

    if-lez v3, :cond_17

    aget v3, p1, v0

    goto :goto_19

    :cond_17
    const/high16 v3, 0x3f800000    # 1.0f

    .line 551
    :goto_19
    div-float/2addr v1, v3

    .line 552
    const/high16 v3, 0x3e800000    # 0.25f

    cmpg-float v4, v1, v3

    if-gez v4, :cond_24

    .line 553
    nop

    .line 554
    const/high16 v1, 0x3e800000    # 0.25f

    goto :goto_2c

    :cond_24
    const/high16 v3, 0x40800000    # 4.0f

    cmpl-float v4, v1, v3

    if-lez v4, :cond_2c

    .line 555
    const/high16 v1, 0x40800000    # 4.0f

    .line 558
    :cond_2c
    :goto_2c
    const/4 v3, 0x3

    aget v4, p0, v3

    aget v5, p1, v3

    sub-float/2addr v4, v5

    .line 559
    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 560
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 561
    const/4 v5, 0x0

    aget v7, p0, v5

    sget v8, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v8, v8

    div-float/2addr v7, v8

    .line 562
    const/4 v8, 0x1

    aget p0, p0, v8

    sget v9, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v9, v9

    div-float/2addr p0, v9

    .line 563
    aget v9, p1, v5

    sget v10, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v10, v10

    div-float/2addr v9, v10

    .line 564
    aget p1, p1, v8

    sget v10, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v10, v10

    div-float/2addr p1, v10

    .line 565
    mul-float v6, v6, v1

    .line 566
    neg-float v10, v1

    mul-float v10, v10, v4

    .line 567
    mul-float v1, v1, v4

    .line 568
    nop

    .line 571
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v6, v4, v5

    .line 572
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v1, v4, v8

    .line 573
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v5, 0x0

    aput v5, v4, v0

    .line 574
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v10, v0, v3

    .line 575
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v3, 0x4

    aput v6, v0, v3

    .line 576
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v3, 0x5

    aput v5, v0, v3

    .line 577
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    mul-float v3, v6, v9

    mul-float v10, v10, p1

    add-float/2addr v3, v10

    sub-float/2addr v7, v3

    const/4 v3, 0x6

    aput v7, v0, v3

    .line 578
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    mul-float v1, v1, v9

    mul-float v6, v6, p1

    add-float/2addr v1, v6

    sub-float/2addr p0, v1

    const/4 p1, 0x7

    aput p0, v0, p1

    .line 579
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/16 p1, 0x8

    aput v2, p0, p1

    .line 580
    return-void
.end method

.method public static stats()Ljava/lang/String;
    .registers 9

    .line 407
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

    .line 408
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-eqz v1, :cond_1b

    const-string v1, ""

    goto :goto_1d

    :cond_1b
    const-string v1, " camera=off"

    :goto_1d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 409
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

    .line 410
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

    .line 411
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

    .line 407
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 412
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    const-string v2, "ms"

    if-lez v1, :cond_9c

    .line 413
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

    .line 415
    :cond_9c
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    if-lez v1, :cond_bd

    .line 416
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

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 418
    :cond_bd
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    sub-long/2addr v3, v5

    .line 419
    const-wide/16 v5, 0x3e8

    cmp-long v1, v3, v5

    if-lez v1, :cond_f5

    .line 420
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, " poseHz="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v7, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    mul-long v7, v7, v5

    div-long/2addr v7, v3

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 421
    const-string v1, " drawHz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v7, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    mul-long v7, v7, v5

    div-long/2addr v7, v3

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 420
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 423
    :cond_f5
    invoke-static {}, Lwq/facemask/AudioSync;->leadMs()I

    move-result v1

    .line 424
    if-ltz v1, :cond_116

    .line 425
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

    .line 427
    :cond_116
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_137

    .line 428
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

    .line 430
    :cond_137
    return-object v0
.end method

.method private static unbindTextureUnit0([I)V
    .registers 3

    .line 518
    const/4 v0, 0x1

    aget v0, p0, v0

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 519
    const/4 v0, 0x0

    aget p0, p0, v0

    invoke-static {p0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 520
    return-void
.end method

.method private static upload(Ljava/nio/ByteBuffer;)V
    .registers 12

    .line 523
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v0

    .line 525
    const/4 v1, 0x0

    :try_start_5
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    .line 526
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v2, 0xde1

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 527
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    if-nez v1, :cond_2d

    .line 528
    nop

    .line 529
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 528
    const/16 v2, 0xde1

    const/4 v3, 0x0

    const/16 v4, 0x1908

    const/4 v7, 0x0

    const/16 v8, 0x1908

    const/16 v9, 0x1401

    move-object v10, p0

    invoke-static/range {v2 .. v10}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 530
    const/4 p0, 0x1

    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 531
    goto :goto_40

    .line 532
    :cond_2d
    nop

    .line 533
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 532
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

    .line 535
    nop

    .line 536
    :goto_40
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 538
    return-void

    .line 535
    :catchall_44
    move-exception p0

    .line 536
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 537
    throw p0
.end method
