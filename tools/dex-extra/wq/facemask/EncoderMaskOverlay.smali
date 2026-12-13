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

    .line 883
    invoke-static {p0, p1}, Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method static synthetic access$5(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 5

    .line 644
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

    .line 515
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 516
    const v1, 0x84e0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 517
    const v1, 0x84c0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 518
    const v1, 0x8069

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 519
    return-object v0
.end method

.method private static cfgInt(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 7

    .line 439
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 441
    :try_start_13
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 442
    array-length v0, p0

    const/4 v1, 0x0

    :goto_1b
    if-lt v1, v0, :cond_1e

    .line 448
    goto :goto_40

    .line 442
    :cond_1e
    aget-object v2, p0, v1

    .line 443
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 444
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 445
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

    .line 442
    :cond_3c
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 448
    :catchall_3f
    move-exception p0

    .line 450
    :goto_40
    return p2
.end method

.method private static compile(ILjava/lang/String;)I
    .registers 4

    .line 501
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 502
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 503
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 504
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 505
    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 506
    aget p1, p1, v1

    if-nez p1, :cond_32

    .line 507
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

    .line 508
    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 509
    return v1

    .line 511
    :cond_32
    return p0
.end method

.method public static configure(IILjava/lang/String;)V
    .registers 9

    .line 126
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 127
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->release()V

    .line 128
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 129
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->resetStats()V

    .line 130
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 131
    sput p0, Lwq/facemask/EncoderMaskOverlay;->videoW:I

    .line 132
    sput p1, Lwq/facemask/EncoderMaskOverlay;->videoH:I

    .line 133
    const/4 v0, 0x0

    if-lez p0, :cond_14e

    if-lez p1, :cond_14e

    if-eqz p2, :cond_14e

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_21

    goto/16 :goto_14e

    .line 141
    :cond_21
    sub-int v1, p0, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    div-int/lit8 v2, p0, 0x32

    const/4 v3, 0x4

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const-string v3, "overlay: "

    const-string v4, "x"

    if-le v1, v2, :cond_62

    .line 142
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "non-square "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 143
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 144
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 145
    return-void

    .line 147
    :cond_62
    const-string v1, "ovTex"

    invoke-static {p2, v1, v0}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 148
    const/16 v2, 0xc0

    const/16 v5, 0x1c0

    if-lt v1, v2, :cond_81

    .line 149
    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    div-int/lit8 v2, v2, 0x8

    mul-int/lit8 v2, v2, 0x8

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 150
    goto :goto_97

    .line 155
    :cond_81
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    div-int/lit8 v1, v1, 0x8

    mul-int/lit8 v1, v1, 0x8

    const/16 v2, 0x100

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 157
    :goto_97
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    div-int/lit8 v1, v1, 0x8

    mul-int/lit8 v1, v1, 0x8

    const/16 v2, 0x80

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 158
    const-string v1, "ovRefresh"

    invoke-static {p2, v1, v0}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    const/16 v2, 0x64

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 160
    :try_start_b5
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->initGl()V
    :try_end_b8
    .catchall {:try_start_b5 .. :try_end_b8} :catchall_127

    .line 161
    nop

    .line 167
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v2, :cond_124

    sget v2, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-nez v2, :cond_c2

    goto :goto_124

    .line 171
    :cond_c2
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 172
    sget v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v2, v0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 177
    new-instance v3, Lwq/facemask/EncoderMaskOverlay$Worker;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {v5, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p2, ";detector=skin"

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    invoke-direct {v3, p2, v5, v2, v1}, Lwq/facemask/EncoderMaskOverlay$Worker;-><init>(Ljava/lang/String;III)V

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 178
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    const-string v1, "facemask-overlay"

    invoke-virtual {p2, v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->setName(Ljava/lang/String;)V

    .line 179
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {p2, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->setDaemon(Z)V

    .line 180
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {p2}, Lwq/facemask/EncoderMaskOverlay$Worker;->start()V

    .line 181
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "overlay: surface "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " tex="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 182
    const-string p1, " poses=preview"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 181
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 183
    return-void

    .line 168
    :cond_124
    :goto_124
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 169
    return-void

    .line 161
    :catchall_127
    move-exception p0

    .line 162
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "gl "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 163
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 164
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 165
    return-void

    .line 134
    :cond_14e
    :goto_14e
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 135
    return-void
.end method

.method private static draw(F[F[F)V
    .registers 25

    .line 588
    invoke-static/range {p1 .. p2}, Lwq/facemask/EncoderMaskOverlay;->setWarp([F[F)V

    .line 589
    const/16 v0, 0x8

    new-array v1, v0, [I

    .line 590
    const v0, 0x8b8d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 591
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v3

    .line 592
    const v0, 0x8894

    const/4 v4, 0x2

    invoke-static {v0, v1, v4}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 593
    const v0, 0x80c9

    const/4 v5, 0x3

    invoke-static {v0, v1, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 594
    const v0, 0x80c8

    const/4 v6, 0x4

    invoke-static {v0, v1, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 595
    const v0, 0x80cb

    const/4 v7, 0x5

    invoke-static {v0, v1, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 596
    const v0, 0x80ca

    const/4 v8, 0x6

    invoke-static {v0, v1, v8}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 597
    const/16 v9, 0xbe2

    invoke-static {v9}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v10

    .line 598
    const/16 v11, 0xb71

    invoke-static {v11}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v12

    .line 599
    const/16 v13, 0xc11

    invoke-static {v13}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v14

    .line 600
    const/16 v15, 0xb44

    invoke-static {v15}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v8

    .line 601
    const/16 v5, 0xb90

    invoke-static {v5}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v4

    .line 604
    const v6, 0x8892

    :try_start_56
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 605
    invoke-static {v11}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 606
    invoke-static {v13}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 607
    invoke-static {v15}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 608
    invoke-static {v5}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 609
    invoke-static {v9}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 610
    nop

    .line 611
    nop

    .line 610
    const/4 v0, 0x1

    const/16 v5, 0x303

    const/16 v15, 0x302

    invoke-static {v15, v5, v0, v5}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 612
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v15, 0xde1

    invoke-static {v15, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 613
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    invoke-static {v5, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 614
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    move/from16 v15, p0

    invoke-static {v5, v15}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 615
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    sget-object v15, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    invoke-static {v5, v0, v2, v15, v2}, Landroid/opengl/GLES20;->glUniformMatrix3fv(IIZ[FI)V

    .line 616
    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 618
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/FloatBuffer;

    .line 619
    sget v16, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    sget-object v21, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    const/16 v17, 0x2

    const/16 v18, 0x1406

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v16 .. v21}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 620
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 621
    const/4 v5, 0x4

    invoke-static {v7, v2, v5}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 622
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V
    :try_end_b6
    .catchall {:try_start_56 .. :try_end_b6} :catchall_e7

    .line 623
    nop

    .line 624
    const/4 v5, 0x2

    aget v0, v1, v5

    invoke-static {v6, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 625
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 626
    aget v0, v1, v2

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 627
    const/4 v2, 0x3

    aget v0, v1, v2

    const/4 v2, 0x4

    aget v2, v1, v2

    aget v3, v1, v7

    const/4 v5, 0x6

    aget v1, v1, v5

    invoke-static {v0, v2, v3, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 628
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 629
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 630
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 631
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 632
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 634
    return-void

    .line 623
    :catchall_e7
    move-exception v0

    .line 624
    const/4 v5, 0x2

    aget v5, v1, v5

    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 625
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 626
    aget v2, v1, v2

    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 627
    const/4 v2, 0x3

    aget v2, v1, v2

    const/4 v3, 0x4

    aget v3, v1, v3

    aget v5, v1, v7

    const/4 v6, 0x6

    aget v1, v1, v6

    invoke-static {v2, v3, v5, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 628
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 629
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 630
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 631
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 632
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 633
    throw v0
.end method

.method private static fillEmpty(Ljava/nio/ByteBuffer;I)V
    .registers 5

    .line 884
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 885
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_8
    mul-int/lit8 v2, p1, 0x4

    if-lt v1, v2, :cond_13

    .line 888
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    .line 889
    return-void

    .line 886
    :cond_13
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 885
    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method

.method private static floatBuffer([F)Ljava/nio/FloatBuffer;
    .registers 3

    .line 492
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 493
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 492
    nop

    .line 494
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 495
    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 496
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/FloatBuffer;

    .line 497
    return-object v0
.end method

.method private static initGl()V
    .registers 7

    .line 454
    const v0, 0x8b31

    const-string v1, "attribute vec2 aPos;\nuniform mat3 uWarp;\nvarying vec2 vUv;\nvoid main() {\n  vec2 q = vec2(aPos.x * 0.5 + 0.5, 0.5 - aPos.y * 0.5);\n  vec2 p = (uWarp * vec3(q, 1.0)).xy;\n  vUv = vec2(p.x, p.y);\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v0

    .line 455
    const v1, 0x8b30

    const-string v2, "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

    invoke-static {v1, v2}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v1

    .line 456
    if-eqz v0, :cond_c5

    if-eqz v1, :cond_c5

    .line 459
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 460
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 461
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 462
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 463
    const/4 v2, 0x1

    new-array v3, v2, [I

    .line 464
    sget v4, Lwq/facemask/EncoderMaskOverlay;->program:I

    const v5, 0x8b82

    const/4 v6, 0x0

    invoke-static {v4, v5, v3, v6}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 465
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 466
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 467
    aget v0, v3, v6

    if-eqz v0, :cond_a3

    .line 473
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "aPos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    .line 474
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uTex"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    .line 475
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uAlpha"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    .line 476
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uWarp"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    .line 478
    new-array v0, v2, [I

    .line 479
    invoke-static {v2, v0, v6}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 480
    aget v0, v0, v6

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 481
    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 482
    const/16 v0, 0x2801

    const/16 v2, 0x2601

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 483
    const/16 v0, 0x2800

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 484
    const/16 v0, 0x2802

    const v2, 0x812f

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 485
    const/16 v0, 0x2803

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 486
    invoke-static {v1, v6}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 488
    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_ce

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 489
    return-void

    .line 468
    :cond_a3
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v0

    .line 469
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 470
    sput v6, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 471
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

    .line 457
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

    .line 408
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return v0
.end method

.method public static isReady()Z
    .registers 5

    .line 404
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

    .line 191
    sget-boolean p0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    if-eqz p0, :cond_128

    sget p0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz p0, :cond_128

    sget-boolean p0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-nez p0, :cond_e

    goto/16 :goto_128

    .line 194
    :cond_e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 195
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 197
    nop

    .line 198
    nop

    .line 199
    nop

    .line 200
    nop

    .line 201
    nop

    .line 202
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 203
    :try_start_1c
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    const/4 v3, -0x1

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v2, :cond_3b

    .line 204
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 205
    sget v8, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 206
    sget v9, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 207
    sget-boolean v10, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 208
    new-array v11, v4, [F

    .line 209
    sget-object v12, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v12, v7, v11, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 210
    sput-object v6, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 211
    sput v3, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    move-object v6, v2

    move v3, v8

    goto :goto_3e

    .line 203
    :cond_3b
    move-object v11, v6

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 202
    :goto_3e
    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_1c .. :try_end_3f} :catchall_125

    .line 214
    if-eqz v6, :cond_7f

    sget p0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-eq v3, p0, :cond_7f

    .line 216
    :try_start_45
    invoke-static {v6}, Lwq/facemask/EncoderMaskOverlay;->upload(Ljava/nio/ByteBuffer;)V

    .line 217
    sput v3, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 218
    sput v9, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 219
    sput-boolean v10, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 220
    if-eqz v11, :cond_7f

    .line 221
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v11, v7, p0, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_55
    .catchall {:try_start_45 .. :try_end_55} :catchall_56

    .line 223
    goto :goto_7f

    :catchall_56
    move-exception p0

    .line 224
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "upload "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 225
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 226
    sput-boolean v7, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 227
    return-void

    .line 233
    :cond_7f
    :goto_7f
    sget-wide v2, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    const-wide/16 v8, 0x0

    cmp-long p0, v2, v8

    if-eqz p0, :cond_89

    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 234
    :cond_89
    nop

    .line 236
    const/4 p0, 0x1

    :try_start_8b
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    invoke-static {v0, v1, v2}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v0
    :try_end_91
    .catchall {:try_start_8b .. :try_end_91} :catchall_b8

    .line 237
    if-ne v0, p0, :cond_bb

    .line 240
    :try_start_93
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v1, v1

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 241
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    aget v3, v2, v7

    mul-float v3, v3, v1

    aput v3, v2, v7

    .line 242
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    aget v3, v2, p0

    mul-float v3, v3, v1

    aput v3, v2, p0

    .line 243
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    const/4 v3, 0x2

    aget v4, v2, v3

    mul-float v4, v4, v1

    aput v4, v2, v3
    :try_end_b5
    .catchall {:try_start_93 .. :try_end_b5} :catchall_b6

    goto :goto_ba

    .line 245
    :catchall_b6
    move-exception v1

    goto :goto_ba

    :catchall_b8
    move-exception v0

    const/4 v0, 0x0

    :goto_ba
    nop

    .line 247
    :cond_bb
    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-ltz v1, :cond_124

    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    const v2, 0x3b449ba6    # 0.003f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_124

    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    if-eqz v1, :cond_124

    .line 248
    if-ne v0, p0, :cond_124

    .line 250
    :try_start_ce
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    const/4 v0, 0x6

    aget p0, p0, v0

    .line 251
    cmpg-float v0, p0, v5

    if-gez v0, :cond_d9

    .line 252
    nop

    .line 253
    goto :goto_e1

    :cond_d9
    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v0, p0, v5

    if-lez v0, :cond_e0

    .line 254
    goto :goto_e1

    .line 253
    :cond_e0
    move v5, p0

    .line 256
    :goto_e1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 257
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    invoke-static {v5, p0, v2}, Lwq/facemask/EncoderMaskOverlay;->draw(F[F[F)V

    .line 258
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    long-to-int p0, v2

    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 259
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    :try_end_fb
    .catchall {:try_start_ce .. :try_end_fb} :catchall_fc

    .line 260
    goto :goto_124

    :catchall_fc
    move-exception p0

    .line 261
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "draw "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 262
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "overlay: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 263
    sput-boolean v7, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 266
    :cond_124
    :goto_124
    return-void

    .line 202
    :catchall_125
    move-exception v0

    :try_start_126
    monitor-exit p0
    :try_end_127
    .catchall {:try_start_126 .. :try_end_127} :catchall_125

    throw v0

    .line 192
    :cond_128
    :goto_128
    return-void
.end method

.method private static publish(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 6

    .line 646
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 647
    :try_start_3
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 648
    sput p1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 649
    sput p2, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 650
    sput-boolean p3, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 651
    if-eqz p4, :cond_15

    .line 652
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x7

    const/4 p2, 0x0

    invoke-static {p4, p2, p0, p2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 653
    goto :goto_1b

    .line 654
    :cond_15
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x0

    invoke-static {p0, p1}, Ljava/util/Arrays;->fill([FF)V

    .line 656
    :goto_1b
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 646
    monitor-exit v0

    .line 658
    return-void

    .line 646
    :catchall_22
    move-exception p0

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_22

    throw p0
.end method

.method public static release()V
    .registers 7

    .line 341
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 342
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 343
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    .line 344
    sget v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v2, v1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 345
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 346
    const/4 v3, 0x0

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 347
    if-eqz v2, :cond_28

    .line 348
    invoke-static {v2, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 349
    invoke-virtual {v2}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 351
    const-wide/16 v4, 0x320

    :try_start_1c
    invoke-virtual {v2, v4, v5}, Lwq/facemask/EncoderMaskOverlay$Worker;->join(J)V
    :try_end_1f
    .catch Ljava/lang/InterruptedException; {:try_start_1c .. :try_end_1f} :catch_20

    .line 352
    goto :goto_28

    :catch_20
    move-exception v2

    .line 353
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 356
    :cond_28
    :goto_28
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 357
    :try_start_2b
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 358
    const/4 v4, -0x1

    sput v4, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 359
    const/4 v5, 0x0

    sput v5, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 360
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 361
    sget-object v6, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/lang/Object;->notifyAll()V

    .line 356
    monitor-exit v2
    :try_end_3b
    .catchall {:try_start_2b .. :try_end_3b} :catchall_71

    .line 363
    sput v4, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 364
    sput v5, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 365
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 366
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v2, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 367
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v2, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 369
    :try_start_4b
    sget v2, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz v2, :cond_58

    .line 370
    sget v2, Lwq/facemask/EncoderMaskOverlay;->texture:I

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 372
    :cond_58
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v1, :cond_64

    .line 373
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V
    :try_end_61
    .catchall {:try_start_4b .. :try_end_61} :catchall_62

    goto :goto_63

    .line 375
    :catchall_62
    move-exception v1

    :goto_63
    nop

    .line 377
    :cond_64
    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 378
    sput v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 379
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 380
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 381
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 382
    return-void

    .line 356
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

    .line 278
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 279
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 280
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    .line 281
    sget v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v2, v1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 282
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 283
    if-eqz v1, :cond_17

    .line 285
    invoke-static {v1, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 286
    invoke-virtual {v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 288
    :cond_17
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 289
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 290
    const/4 v2, 0x0

    :try_start_1e
    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 291
    const/4 v2, -0x1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 292
    const/4 v3, 0x0

    sput v3, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 293
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 294
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->notifyAll()V

    .line 289
    monitor-exit v1
    :try_end_2e
    .catchall {:try_start_1e .. :try_end_2e} :catchall_3f

    .line 296
    sput v2, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 297
    sput v3, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 298
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 299
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([FF)V

    .line 300
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([FF)V

    .line 301
    return-void

    .line 289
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

    .line 386
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    .line 387
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    .line 388
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    .line 389
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    .line 390
    const/4 v2, 0x0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    .line 391
    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 392
    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    .line 393
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 394
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    .line 395
    return-void
.end method

.method public static setCameraAllowed(Z)V
    .registers 5

    .line 312
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-ne v0, p0, :cond_5

    .line 313
    return-void

    .line 315
    :cond_5
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 316
    if-nez p0, :cond_35

    .line 317
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 318
    const/4 v0, 0x0

    :try_start_d
    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 319
    const/4 v0, -0x1

    sput v0, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 320
    const/4 v1, 0x0

    sput v1, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 321
    const/4 v2, 0x0

    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 322
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notifyAll()V

    .line 317
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_d .. :try_end_1e} :catchall_32

    .line 324
    sput v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 325
    sput v1, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 326
    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 327
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {p0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 330
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 331
    const-string p0, "overlay: camera gate closed"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 332
    goto :goto_41

    .line 317
    :catchall_32
    move-exception v0

    :try_start_33
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw v0

    .line 333
    :cond_35
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 334
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 335
    const-string p0, "overlay: camera gate open"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 337
    :goto_41
    return-void
.end method

.method private static setEnabled(IZ)V
    .registers 2

    .line 637
    if-eqz p1, :cond_6

    .line 638
    invoke-static {p0}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 639
    goto :goto_9

    .line 640
    :cond_6
    invoke-static {p0}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 642
    :goto_9
    return-void
.end method

.method private static setWarp([F[F)V
    .registers 13

    .line 552
    const/4 v0, 0x2

    aget v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_c

    aget v1, p0, v0

    goto :goto_e

    :cond_c
    const/high16 v1, 0x3f800000    # 1.0f

    .line 553
    :goto_e
    aget v3, p1, v0

    cmpl-float v3, v3, v2

    if-lez v3, :cond_17

    aget v3, p1, v0

    goto :goto_19

    :cond_17
    const/high16 v3, 0x3f800000    # 1.0f

    .line 556
    :goto_19
    div-float/2addr v1, v3

    .line 557
    const/high16 v3, 0x3e800000    # 0.25f

    cmpg-float v4, v1, v3

    if-gez v4, :cond_24

    .line 558
    nop

    .line 559
    const/high16 v1, 0x3e800000    # 0.25f

    goto :goto_2c

    :cond_24
    const/high16 v3, 0x40800000    # 4.0f

    cmpl-float v4, v1, v3

    if-lez v4, :cond_2c

    .line 560
    const/high16 v1, 0x40800000    # 4.0f

    .line 563
    :cond_2c
    :goto_2c
    const/4 v3, 0x3

    aget v4, p0, v3

    aget v5, p1, v3

    sub-float/2addr v4, v5

    .line 564
    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 565
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 566
    const/4 v5, 0x0

    aget v7, p0, v5

    sget v8, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v8, v8

    div-float/2addr v7, v8

    .line 567
    const/4 v8, 0x1

    aget p0, p0, v8

    sget v9, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v9, v9

    div-float/2addr p0, v9

    .line 568
    aget v9, p1, v5

    sget v10, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v10, v10

    div-float/2addr v9, v10

    .line 569
    aget p1, p1, v8

    sget v10, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v10, v10

    div-float/2addr p1, v10

    .line 570
    mul-float v6, v6, v1

    .line 571
    neg-float v10, v1

    mul-float v10, v10, v4

    .line 572
    mul-float v1, v1, v4

    .line 573
    nop

    .line 576
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v6, v4, v5

    .line 577
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v1, v4, v8

    .line 578
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v5, 0x0

    aput v5, v4, v0

    .line 579
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v10, v0, v3

    .line 580
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v3, 0x4

    aput v6, v0, v3

    .line 581
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v3, 0x5

    aput v5, v0, v3

    .line 582
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    mul-float v3, v6, v9

    mul-float v10, v10, p1

    add-float/2addr v3, v10

    sub-float/2addr v7, v3

    const/4 v3, 0x6

    aput v7, v0, v3

    .line 583
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    mul-float v1, v1, v9

    mul-float v6, v6, p1

    add-float/2addr v1, v6

    sub-float/2addr p0, v1

    const/4 p1, 0x7

    aput p0, v0, p1

    .line 584
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/16 p1, 0x8

    aput v2, p0, p1

    .line 585
    return-void
.end method

.method public static stats()Ljava/lang/String;
    .registers 9

    .line 412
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

    .line 413
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-eqz v1, :cond_1b

    const-string v1, ""

    goto :goto_1d

    :cond_1b
    const-string v1, " camera=off"

    :goto_1d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 414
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

    .line 415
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

    .line 416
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

    .line 412
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 417
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    const-string v2, "ms"

    if-lez v1, :cond_9c

    .line 418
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

    .line 420
    :cond_9c
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    if-lez v1, :cond_bd

    .line 421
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

    .line 423
    :cond_bd
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    sub-long/2addr v3, v5

    .line 424
    const-wide/16 v5, 0x3e8

    cmp-long v1, v3, v5

    if-lez v1, :cond_f5

    .line 425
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

    .line 426
    const-string v1, " drawHz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v7, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    mul-long v7, v7, v5

    div-long/2addr v7, v3

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 425
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 428
    :cond_f5
    invoke-static {}, Lwq/facemask/AudioSync;->leadMs()I

    move-result v1

    .line 429
    if-ltz v1, :cond_116

    .line 430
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

    .line 432
    :cond_116
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_137

    .line 433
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

    .line 435
    :cond_137
    return-object v0
.end method

.method private static unbindTextureUnit0([I)V
    .registers 3

    .line 523
    const/4 v0, 0x1

    aget v0, p0, v0

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 524
    const/4 v0, 0x0

    aget p0, p0, v0

    invoke-static {p0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 525
    return-void
.end method

.method private static upload(Ljava/nio/ByteBuffer;)V
    .registers 12

    .line 528
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v0

    .line 530
    const/4 v1, 0x0

    :try_start_5
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    .line 531
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v2, 0xde1

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 532
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    if-nez v1, :cond_2d

    .line 533
    nop

    .line 534
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 533
    const/16 v2, 0xde1

    const/4 v3, 0x0

    const/16 v4, 0x1908

    const/4 v7, 0x0

    const/16 v8, 0x1908

    const/16 v9, 0x1401

    move-object v10, p0

    invoke-static/range {v2 .. v10}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 535
    const/4 p0, 0x1

    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 536
    goto :goto_40

    .line 537
    :cond_2d
    nop

    .line 538
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 537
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

    .line 540
    nop

    .line 541
    :goto_40
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 543
    return-void

    .line 540
    :catchall_44
    move-exception p0

    .line 541
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 542
    throw p0
.end method
