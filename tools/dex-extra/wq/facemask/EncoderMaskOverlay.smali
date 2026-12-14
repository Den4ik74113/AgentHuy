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

.field private static volatile frameTimeField:Ljava/lang/reflect/Field;

.field private static volatile frameTimeFieldTried:Z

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

    .line 120
    sput v0, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 123
    new-array v0, v1, [F

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    return-void
.end method

.method static synthetic access$100()I
    .registers 1

    .line 27
    sget v0, Lwq/facemask/EncoderMaskOverlay;->generation:I

    return v0
.end method

.method static synthetic access$1002(J)J
    .registers 2

    .line 27
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    return-wide p0
.end method

.method static synthetic access$1100()J
    .registers 2

    .line 27
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    return-wide v0
.end method

.method static synthetic access$1200()Ljava/lang/String;
    .registers 1

    .line 27
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1202(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 27
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1302(Z)Z
    .registers 1

    .line 27
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return p0
.end method

.method static synthetic access$1400()Ljava/lang/Object;
    .registers 1

    .line 27
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$200()Z
    .registers 1

    .line 27
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    return v0
.end method

.method static synthetic access$302(Z)Z
    .registers 1

    .line 27
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    return p0
.end method

.method static synthetic access$400()J
    .registers 2

    .line 27
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    return-wide v0
.end method

.method static synthetic access$500(Ljava/nio/ByteBuffer;I)V
    .registers 2

    .line 27
    invoke-static {p0, p1}, Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method static synthetic access$600(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 5

    .line 27
    invoke-static {p0, p1, p2, p3, p4}, Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V

    return-void
.end method

.method static synthetic access$702(J)J
    .registers 2

    .line 27
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    return-wide p0
.end method

.method static synthetic access$800()I
    .registers 1

    .line 27
    sget v0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return v0
.end method

.method static synthetic access$802(I)I
    .registers 1

    .line 27
    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return p0
.end method

.method static synthetic access$902(J)J
    .registers 2

    .line 27
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    return-wide p0
.end method

.method private static bindTextureUnit0()[I
    .registers 3

    .line 598
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 599
    const v1, 0x84e0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 600
    const v1, 0x84c0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 601
    const v1, 0x8069

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 602
    return-object v0
.end method

.method private static cfgInt(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 7

    .line 522
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 524
    :try_start_13
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 525
    array-length v0, p0

    const/4 v1, 0x0

    :goto_1b
    if-ge v1, v0, :cond_3e

    aget-object v2, p0, v1

    .line 526
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 527
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3b

    .line 528
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_39
    .catchall {:try_start_13 .. :try_end_39} :catchall_3f

    float-to-int p0, p0

    return p0

    .line 525
    :cond_3b
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 532
    :cond_3e
    goto :goto_40

    .line 531
    :catchall_3f
    move-exception p0

    .line 533
    :goto_40
    return p2
.end method

.method private static compile(ILjava/lang/String;)I
    .registers 4

    .line 584
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 585
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 586
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 587
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 588
    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 589
    aget p1, p1, v1

    if-nez p1, :cond_36

    .line 590
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "overlay: shader "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 591
    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 592
    return v1

    .line 594
    :cond_36
    return p0
.end method

.method public static configure(IILjava/lang/String;)V
    .registers 9

    .line 137
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 138
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->release()V

    .line 139
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 140
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->resetStats()V

    .line 141
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 142
    sput p0, Lwq/facemask/EncoderMaskOverlay;->videoW:I

    .line 143
    sput p1, Lwq/facemask/EncoderMaskOverlay;->videoH:I

    .line 144
    const/4 v0, 0x0

    if-lez p0, :cond_15f

    if-lez p1, :cond_15f

    if-eqz p2, :cond_15f

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_15f

    .line 152
    sub-int v1, p0, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    div-int/lit8 v2, p0, 0x32

    const/4 v3, 0x4

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const-string v3, "overlay: "

    const-string v4, "x"

    if-le v1, v2, :cond_68

    .line 153
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "non-square "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 154
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 155
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 156
    return-void

    .line 158
    :cond_68
    const-string v1, "ovTex"

    invoke-static {p2, v1, v0}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 159
    const/16 v2, 0xc0

    const/16 v5, 0x1c0

    if-lt v1, v2, :cond_87

    .line 160
    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    div-int/lit8 v2, v2, 0x8

    mul-int/lit8 v2, v2, 0x8

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    goto :goto_9d

    .line 166
    :cond_87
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

    .line 168
    :goto_9d
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    div-int/lit8 v1, v1, 0x8

    mul-int/lit8 v1, v1, 0x8

    const/16 v2, 0x80

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 169
    const-string v1, "ovRefresh"

    invoke-static {p2, v1, v0}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    const/16 v2, 0x64

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 171
    :try_start_bb
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->initGl()V
    :try_end_be
    .catchall {:try_start_bb .. :try_end_be} :catchall_130

    .line 177
    nop

    .line 178
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v2, :cond_12d

    sget v2, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz v2, :cond_12d

    .line 182
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 183
    sget v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v2, v0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 188
    new-instance v3, Lwq/facemask/EncoderMaskOverlay$Worker;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v5, ";detector=skin"

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    invoke-direct {v3, p2, v5, v2, v1}, Lwq/facemask/EncoderMaskOverlay$Worker;-><init>(Ljava/lang/String;III)V

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 189
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    const-string v1, "facemask-overlay"

    invoke-virtual {p2, v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->setName(Ljava/lang/String;)V

    .line 190
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {p2, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->setDaemon(Z)V

    .line 191
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {p2}, Lwq/facemask/EncoderMaskOverlay$Worker;->start()V

    .line 192
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "overlay: surface "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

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

    const-string p1, " poses=preview"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 194
    return-void

    .line 179
    :cond_12d
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 180
    return-void

    .line 172
    :catchall_130
    move-exception p0

    .line 173
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "gl "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 174
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 175
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 176
    return-void

    .line 145
    :cond_15f
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 146
    return-void
.end method

.method private static draw(F[F[F)V
    .registers 27

    .line 671
    invoke-static/range {p1 .. p2}, Lwq/facemask/EncoderMaskOverlay;->setWarp([F[F)V

    .line 672
    const/16 v0, 0x8

    new-array v1, v0, [I

    .line 673
    const v0, 0x8b8d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 674
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v3

    .line 675
    const v0, 0x8894

    const/4 v4, 0x2

    invoke-static {v0, v1, v4}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 676
    const v0, 0x80c9

    const/4 v5, 0x3

    invoke-static {v0, v1, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 677
    const v0, 0x80c8

    const/4 v6, 0x4

    invoke-static {v0, v1, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 678
    const v0, 0x80cb

    const/4 v7, 0x5

    invoke-static {v0, v1, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 679
    const v0, 0x80ca

    const/4 v8, 0x6

    invoke-static {v0, v1, v8}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 680
    const/16 v9, 0xbe2

    invoke-static {v9}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v10

    .line 681
    const/16 v11, 0xb71

    invoke-static {v11}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v12

    .line 682
    const/16 v13, 0xc11

    invoke-static {v13}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v14

    .line 683
    const/16 v15, 0xb44

    const/16 p1, 0x2

    invoke-static {v15}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v4

    .line 684
    const/16 p2, 0x3

    const/16 v5, 0xb90

    const/16 v16, 0x6

    invoke-static {v5}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v8

    .line 687
    const/16 v17, 0xb90

    const v5, 0x8892

    :try_start_5e
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 688
    invoke-static {v11}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 689
    invoke-static {v13}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 690
    invoke-static {v15}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 691
    invoke-static/range {v17 .. v17}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 692
    invoke-static {v9}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 693
    const/16 v0, 0x302

    const/4 v15, 0x1

    const/16 v13, 0x303

    invoke-static {v0, v13, v15, v13}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 695
    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v13, 0xde1

    invoke-static {v13, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 696
    sget v0, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 697
    sget v0, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    move/from16 v13, p0

    invoke-static {v0, v13}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 698
    sget v0, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    sget-object v13, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    invoke-static {v0, v15, v2, v13, v2}, Landroid/opengl/GLES20;->glUniformMatrix3fv(IIZ[FI)V

    .line 699
    invoke-static {v5, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 701
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/FloatBuffer;

    .line 702
    sget v18, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    sget-object v23, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    const/16 v19, 0x2

    const/16 v20, 0x1406

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v18 .. v23}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 703
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 704
    invoke-static {v7, v2, v6}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 705
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V
    :try_end_bb
    .catchall {:try_start_5e .. :try_end_bb} :catchall_ea

    .line 707
    aget v0, v1, p1

    invoke-static {v5, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 708
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 709
    aget v0, v1, v2

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 710
    aget v0, v1, p2

    aget v2, v1, v6

    aget v3, v1, v7

    aget v1, v1, v16

    invoke-static {v0, v2, v3, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 711
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 712
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 713
    const/16 v1, 0xc11

    invoke-static {v1, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 714
    const/16 v1, 0xb44

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 715
    const/16 v1, 0xb90

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 716
    nop

    .line 717
    return-void

    .line 707
    :catchall_ea
    move-exception v0

    aget v13, v1, p1

    invoke-static {v5, v13}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 708
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 709
    aget v2, v1, v2

    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 710
    aget v2, v1, p2

    aget v3, v1, v6

    aget v5, v1, v7

    aget v1, v1, v16

    invoke-static {v2, v3, v5, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 711
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 712
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 713
    const/16 v1, 0xc11

    invoke-static {v1, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 714
    const/16 v1, 0xb44

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 715
    const/16 v1, 0xb90

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 716
    throw v0
.end method

.method private static fillEmpty(Ljava/nio/ByteBuffer;I)V
    .registers 5

    .line 966
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 967
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_8
    mul-int/lit8 v2, p1, 0x4

    if-ge v1, v2, :cond_13

    .line 968
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    nop

    .line 967
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 970
    :cond_13
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    .line 971
    return-void
.end method

.method private static findFrameTimeField(Ljava/lang/Class;)Ljava/lang/reflect/Field;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 319
    const-class v0, Ljava/lang/Long;

    const-string v1, "timestampNs"

    const-string v2, "timestamp"

    const-string v3, "sourceTimestampNs"

    const-string v4, "sourceTimestamp"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 320
    const/4 v2, 0x0

    :goto_f
    const/4 v3, 0x4

    if-ge v2, v3, :cond_3d

    aget-object v3, v1, v2

    .line 322
    :try_start_14
    invoke-virtual {p0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 323
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    .line 324
    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;
    :try_end_1e
    .catchall {:try_start_14 .. :try_end_1e} :catchall_24

    if-eq v5, v6, :cond_23

    if-eq v5, v0, :cond_23

    .line 328
    goto :goto_25

    .line 325
    :cond_23
    return-object v4

    .line 327
    :catchall_24
    move-exception v4

    .line 330
    :goto_25
    :try_start_25
    invoke-virtual {p0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 331
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 332
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    .line 333
    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;
    :try_end_33
    .catchall {:try_start_25 .. :try_end_33} :catchall_39

    if-eq v4, v5, :cond_38

    if-eq v4, v0, :cond_38

    .line 337
    goto :goto_3a

    .line 334
    :cond_38
    return-object v3

    .line 336
    :catchall_39
    move-exception v3

    .line 320
    :goto_3a
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 339
    :cond_3d
    const/4 p0, 0x0

    return-object p0
.end method

.method private static floatBuffer([F)Ljava/nio/FloatBuffer;
    .registers 3

    .line 575
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 576
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 577
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 578
    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    nop

    .line 579
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/FloatBuffer;

    .line 580
    return-object v0
.end method

.method private static frameTimeMs(Ljava/lang/Object;J)J
    .registers 11

    .line 287
    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    .line 288
    return-wide v0

    .line 291
    :cond_5
    :try_start_5
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->frameTimeField:Ljava/lang/reflect/Field;

    .line 292
    if-nez v2, :cond_1a

    sget-boolean v3, Lwq/facemask/EncoderMaskOverlay;->frameTimeFieldTried:Z

    if-nez v3, :cond_1a

    .line 293
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->findFrameTimeField(Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 294
    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->frameTimeField:Ljava/lang/reflect/Field;

    .line 295
    const/4 v3, 0x1

    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->frameTimeFieldTried:Z

    .line 297
    :cond_1a
    if-nez v2, :cond_1d

    .line 298
    return-wide v0

    .line 300
    :cond_1d
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v2

    .line 301
    cmp-long p0, v2, v0

    if-gtz p0, :cond_26

    .line 302
    return-wide v0

    .line 304
    :cond_26
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    const-wide/32 v6, 0xf4240

    div-long/2addr v4, v6

    .line 305
    div-long/2addr v2, v6
    :try_end_2f
    .catchall {:try_start_5 .. :try_end_2f} :catchall_41

    sub-long v4, p1, v4

    add-long/2addr v2, v4

    .line 306
    sub-long/2addr p1, v2

    .line 309
    const-wide/16 v4, -0x50

    cmp-long p0, p1, v4

    if-ltz p0, :cond_40

    const-wide/16 v4, 0x1f4

    cmp-long p0, p1, v4

    if-gtz p0, :cond_40

    .line 312
    return-wide v2

    .line 310
    :cond_40
    return-wide v0

    .line 313
    :catchall_41
    move-exception p0

    .line 314
    return-wide v0
.end method

.method private static initGl()V
    .registers 7

    .line 537
    const v0, 0x8b31

    const-string v1, "attribute vec2 aPos;\nuniform mat3 uWarp;\nvarying vec2 vUv;\nvoid main() {\n  vec2 q = vec2(aPos.x * 0.5 + 0.5, 0.5 - aPos.y * 0.5);\n  vec2 p = (uWarp * vec3(q, 1.0)).xy;\n  vUv = vec2(p.x, p.y);\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v0

    .line 538
    const v1, 0x8b30

    const-string v2, "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

    invoke-static {v1, v2}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v1

    .line 539
    if-eqz v0, :cond_c9

    if-eqz v1, :cond_c9

    .line 542
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 543
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 544
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 545
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 546
    const/4 v2, 0x1

    new-array v3, v2, [I

    .line 547
    sget v4, Lwq/facemask/EncoderMaskOverlay;->program:I

    const v5, 0x8b82

    const/4 v6, 0x0

    invoke-static {v4, v5, v3, v6}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 548
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 549
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 550
    aget v0, v3, v6

    if-eqz v0, :cond_a3

    .line 556
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "aPos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    .line 557
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uTex"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    .line 558
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uAlpha"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    .line 559
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uWarp"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    .line 561
    new-array v0, v2, [I

    .line 562
    invoke-static {v2, v0, v6}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 563
    aget v0, v0, v6

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 564
    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 565
    const/16 v0, 0x2801

    const/16 v2, 0x2601

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 566
    const/16 v0, 0x2800

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 567
    const/16 v0, 0x2802

    const v2, 0x812f

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 568
    const/16 v0, 0x2803

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 569
    invoke-static {v1, v6}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 571
    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_d2

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 572
    return-void

    .line 551
    :cond_a3
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v0

    .line 552
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 553
    sput v6, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 554
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "link "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 540
    :cond_c9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "shader compile failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :array_d2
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

.method private static invalidateFrames()V
    .registers 5

    .line 409
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 410
    const/4 v1, 0x0

    :try_start_4
    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 411
    const/4 v1, -0x1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 412
    const/4 v2, 0x0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 413
    const/4 v3, 0x0

    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 414
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->notifyAll()V

    .line 415
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_23

    .line 416
    sput v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 417
    sput v2, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 418
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 419
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 420
    return-void

    .line 415
    :goto_21
    :try_start_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_23

    throw v1

    :catchall_23
    move-exception v1

    goto :goto_21
.end method

.method public static isEnabled()Z
    .registers 1

    .line 491
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return v0
.end method

.method public static isReady()Z
    .registers 5

    .line 487
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_16

    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_14

    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    if-eqz v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method

.method public static onFrame(Ljava/lang/Object;)V
    .registers 16

    .line 202
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 203
    invoke-static {p0, v0, v1}, Lwq/facemask/EncoderMaskOverlay;->frameTimeMs(Ljava/lang/Object;J)J

    move-result-wide v2

    .line 206
    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-nez p0, :cond_f

    move-wide v2, v0

    :cond_f
    sput-wide v2, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 207
    sget-boolean p0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    if-eqz p0, :cond_13f

    sget p0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz p0, :cond_13f

    sget-boolean p0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-eqz p0, :cond_13f

    .line 211
    nop

    .line 212
    nop

    .line 213
    nop

    .line 214
    nop

    .line 215
    nop

    .line 216
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 217
    :try_start_25
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    const/4 v3, -0x1

    const/4 v6, 0x7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    if-eqz v2, :cond_44

    .line 218
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 219
    sget v10, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 220
    sget v11, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 221
    sget-boolean v12, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 222
    new-array v13, v6, [F

    .line 223
    sget-object v14, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v14, v9, v13, v9, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 224
    sput-object v8, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 225
    sput v3, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    move-object v8, v2

    move v3, v10

    goto :goto_47

    .line 217
    :cond_44
    move-object v13, v8

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 227
    :goto_47
    monitor-exit p0
    :try_end_48
    .catchall {:try_start_25 .. :try_end_48} :catchall_13d

    .line 228
    if-eqz v8, :cond_90

    sget p0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-eq v3, p0, :cond_90

    .line 230
    :try_start_4e
    invoke-static {v8}, Lwq/facemask/EncoderMaskOverlay;->upload(Ljava/nio/ByteBuffer;)V

    .line 231
    sput v3, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 232
    sput v11, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 233
    sput-boolean v12, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 234
    if-eqz v13, :cond_5e

    .line 235
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v13, v9, p0, v9, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_5e
    .catchall {:try_start_4e .. :try_end_5e} :catchall_5f

    .line 242
    :cond_5e
    goto :goto_90

    .line 237
    :catchall_5f
    move-exception p0

    .line 238
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "upload "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 239
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "overlay: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 240
    sput-boolean v9, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 241
    return-void

    .line 247
    :cond_90
    :goto_90
    sget-wide v2, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    cmp-long p0, v2, v4

    if-eqz p0, :cond_98

    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 248
    :cond_98
    nop

    .line 250
    const/4 p0, 0x1

    :try_start_9a
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    invoke-static {v0, v1, v2}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v0
    :try_end_a0
    .catchall {:try_start_9a .. :try_end_a0} :catchall_c8

    .line 251
    if-ne v0, p0, :cond_c7

    .line 254
    :try_start_a2
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v1, v1

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 255
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    aget v3, v2, v9

    mul-float v3, v3, v1

    aput v3, v2, v9

    .line 256
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    aget v3, v2, p0

    mul-float v3, v3, v1

    aput v3, v2, p0

    .line 257
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    const/4 v3, 0x2

    aget v4, v2, v3

    mul-float v4, v4, v1

    aput v4, v2, v3
    :try_end_c4
    .catchall {:try_start_a2 .. :try_end_c4} :catchall_c5

    goto :goto_c7

    .line 259
    :catchall_c5
    move-exception v1

    goto :goto_ca

    .line 260
    :cond_c7
    :goto_c7
    goto :goto_ca

    .line 259
    :catchall_c8
    move-exception v0

    const/4 v0, 0x0

    .line 261
    :goto_ca
    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-ltz v1, :cond_13a

    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    const v2, 0x3b449ba6    # 0.003f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_13a

    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    if-eqz v1, :cond_13a

    if-ne v0, p0, :cond_13a

    .line 264
    :try_start_dd
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    const/4 v0, 0x6

    aget p0, p0, v0

    .line 265
    cmpg-float v0, p0, v7

    if-gez v0, :cond_e7

    .line 266
    goto :goto_ef

    .line 267
    :cond_e7
    const/high16 v7, 0x3f800000    # 1.0f

    cmpl-float v0, p0, v7

    if-lez v0, :cond_ee

    .line 268
    goto :goto_ef

    .line 267
    :cond_ee
    move v7, p0

    .line 270
    :goto_ef
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 271
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    invoke-static {v7, p0, v2}, Lwq/facemask/EncoderMaskOverlay;->draw(F[F[F)V

    .line 272
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    long-to-int p0, v2

    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 273
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    :try_end_109
    .catchall {:try_start_dd .. :try_end_109} :catchall_10a

    .line 278
    goto :goto_13a

    .line 274
    :catchall_10a
    move-exception p0

    .line 275
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "draw "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 276
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "overlay: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 277
    sput-boolean v9, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 280
    :cond_13a
    :goto_13a
    return-void

    .line 227
    :goto_13b
    :try_start_13b
    monitor-exit p0
    :try_end_13c
    .catchall {:try_start_13b .. :try_end_13c} :catchall_13d

    throw v0

    :catchall_13d
    move-exception v0

    goto :goto_13b

    .line 208
    :cond_13f
    return-void
.end method

.method private static publish(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 6

    .line 729
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 730
    :try_start_3
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 731
    sput p1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 732
    sput p2, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 733
    sput-boolean p3, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 734
    if-eqz p4, :cond_15

    .line 735
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x7

    const/4 p2, 0x0

    invoke-static {p4, p2, p0, p2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1b

    .line 737
    :cond_15
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x0

    invoke-static {p0, p1}, Ljava/util/Arrays;->fill([FF)V

    .line 739
    :goto_1b
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 740
    monitor-exit v0

    .line 741
    return-void

    .line 740
    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_24

    throw p0

    :catchall_24
    move-exception p0

    goto :goto_22
.end method

.method public static release()V
    .registers 7

    .line 424
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 425
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 426
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    .line 427
    sget v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v2, v1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 428
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 429
    const/4 v3, 0x0

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 430
    if-eqz v2, :cond_29

    .line 431
    # setter for: Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z
    invoke-static {v2, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$002(Lwq/facemask/EncoderMaskOverlay$Worker;Z)Z

    nop

    .line 432
    invoke-virtual {v2}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 434
    const-wide/16 v4, 0x320

    :try_start_1d
    invoke-virtual {v2, v4, v5}, Lwq/facemask/EncoderMaskOverlay$Worker;->join(J)V
    :try_end_20
    .catch Ljava/lang/InterruptedException; {:try_start_1d .. :try_end_20} :catch_21

    .line 437
    goto :goto_29

    .line 435
    :catch_21
    move-exception v2

    .line 436
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 439
    :cond_29
    :goto_29
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 440
    :try_start_2c
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 441
    const/4 v4, -0x1

    sput v4, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 442
    const/4 v5, 0x0

    sput v5, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 443
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 444
    sget-object v6, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/lang/Object;->notifyAll()V

    .line 445
    monitor-exit v2
    :try_end_3c
    .catchall {:try_start_2c .. :try_end_3c} :catchall_73

    .line 446
    sput v4, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 447
    sput v5, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 448
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 449
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v2, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 450
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v2, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 452
    :try_start_4c
    sget v2, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz v2, :cond_59

    .line 453
    sget v2, Lwq/facemask/EncoderMaskOverlay;->texture:I

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 455
    :cond_59
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v1, :cond_62

    .line 456
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V
    :try_end_62
    .catchall {:try_start_4c .. :try_end_62} :catchall_63

    .line 459
    :cond_62
    goto :goto_64

    .line 458
    :catchall_63
    move-exception v1

    .line 460
    :goto_64
    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 461
    sput v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 462
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 463
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 464
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 465
    return-void

    .line 445
    :goto_71
    :try_start_71
    monitor-exit v2
    :try_end_72
    .catchall {:try_start_71 .. :try_end_72} :catchall_73

    throw v0

    :catchall_73
    move-exception v0

    goto :goto_71
.end method

.method public static reset()V
    .registers 5

    .line 352
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 353
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 354
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    .line 355
    sget v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v2, v1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 356
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 357
    if-eqz v1, :cond_18

    .line 359
    # setter for: Lwq/facemask/EncoderMaskOverlay$Worker;->running:Z
    invoke-static {v1, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$002(Lwq/facemask/EncoderMaskOverlay$Worker;Z)Z

    nop

    .line 360
    invoke-virtual {v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 362
    :cond_18
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 363
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 364
    const/4 v2, 0x0

    :try_start_1f
    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 365
    const/4 v2, -0x1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 366
    const/4 v3, 0x0

    sput v3, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 367
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 368
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->notifyAll()V

    .line 369
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_1f .. :try_end_2f} :catchall_42

    .line 370
    sput v2, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 371
    sput v3, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 372
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 373
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([FF)V

    .line 374
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([FF)V

    .line 375
    return-void

    .line 369
    :goto_40
    :try_start_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_42

    throw v0

    :catchall_42
    move-exception v0

    goto :goto_40
.end method

.method public static resetStats()V
    .registers 3

    .line 469
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    .line 470
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    .line 471
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    .line 472
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    .line 473
    const/4 v2, 0x0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    .line 474
    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 475
    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    .line 476
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 477
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    .line 478
    return-void
.end method

.method public static setCameraAllowed(Z)V
    .registers 4

    .line 386
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-eq v0, p0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    .line 387
    :goto_7
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 388
    if-nez p0, :cond_17

    .line 389
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->invalidateFrames()V

    .line 392
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 393
    const-string p0, "overlay: camera gate closed"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    goto :goto_28

    .line 400
    :cond_17
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->invalidateFrames()V

    .line 401
    const-wide/16 v1, 0x0

    sput-wide v1, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 402
    if-eqz v0, :cond_23

    const-string p0, "overlay: camera gate open"

    goto :goto_25

    .line 403
    :cond_23
    const-string p0, "overlay: camera gate refreshed"

    .line 402
    :goto_25
    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 405
    :goto_28
    return-void
.end method

.method private static setEnabled(IZ)V
    .registers 2

    .line 720
    if-eqz p1, :cond_6

    .line 721
    invoke-static {p0}, Landroid/opengl/GLES20;->glEnable(I)V

    goto :goto_9

    .line 723
    :cond_6
    invoke-static {p0}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 725
    :goto_9
    return-void
.end method

.method private static setWarp([F[F)V
    .registers 13

    .line 635
    const/4 v0, 0x2

    aget v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_c

    aget v1, p0, v0

    goto :goto_e

    :cond_c
    const/high16 v1, 0x3f800000    # 1.0f

    .line 636
    :goto_e
    aget v3, p1, v0

    cmpl-float v3, v3, v2

    if-lez v3, :cond_17

    aget v3, p1, v0

    goto :goto_19

    :cond_17
    const/high16 v3, 0x3f800000    # 1.0f

    .line 639
    :goto_19
    div-float/2addr v1, v3

    .line 640
    const/high16 v3, 0x3e800000    # 0.25f

    cmpg-float v4, v1, v3

    if-gez v4, :cond_23

    .line 641
    const/high16 v1, 0x3e800000    # 0.25f

    goto :goto_2b

    .line 642
    :cond_23
    const/high16 v3, 0x40800000    # 4.0f

    cmpl-float v4, v1, v3

    if-lez v4, :cond_2b

    .line 643
    const/high16 v1, 0x40800000    # 4.0f

    .line 646
    :cond_2b
    :goto_2b
    const/4 v3, 0x3

    aget v4, p0, v3

    aget v5, p1, v3

    sub-float/2addr v4, v5

    .line 647
    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 648
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 649
    const/4 v5, 0x0

    aget v7, p0, v5

    sget v8, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v8, v8

    div-float/2addr v7, v8

    .line 650
    const/4 v8, 0x1

    aget p0, p0, v8

    sget v9, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v9, v9

    div-float/2addr p0, v9

    .line 651
    aget v9, p1, v5

    sget v10, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v10, v10

    div-float/2addr v9, v10

    .line 652
    aget p1, p1, v8

    sget v10, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v10, v10

    div-float/2addr p1, v10

    .line 653
    mul-float v6, v6, v1

    .line 654
    neg-float v10, v1

    mul-float v10, v10, v4

    .line 655
    mul-float v1, v1, v4

    .line 656
    nop

    .line 659
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v6, v4, v5

    .line 660
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v1, v4, v8

    .line 661
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v5, 0x0

    aput v5, v4, v0

    .line 662
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v10, v0, v3

    .line 663
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v3, 0x4

    aput v6, v0, v3

    .line 664
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/4 v3, 0x5

    aput v5, v0, v3

    .line 665
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    mul-float v3, v6, v9

    mul-float v10, v10, p1

    add-float/2addr v3, v10

    sub-float/2addr v7, v3

    const/4 v3, 0x6

    aput v7, v0, v3

    .line 666
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    mul-float v1, v1, v9

    mul-float v6, v6, p1

    add-float/2addr v1, v6

    sub-float/2addr p0, v1

    const/4 p1, 0x7

    aput p0, v0, p1

    .line 667
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    const/16 p1, 0x8

    aput v2, p0, p1

    .line 668
    return-void
.end method

.method public static stats()Ljava/lang/String;
    .registers 9

    .line 495
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "overlay "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    if-eqz v1, :cond_12

    const-string v1, "on"

    goto :goto_14

    :cond_12
    const-string v1, "off"

    :goto_14
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 496
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-eqz v1, :cond_1f

    const-string v1, ""

    goto :goto_21

    :cond_1f
    const-string v1, " camera=off"

    :goto_21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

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

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 500
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    const-string v2, "ms"

    if-lez v1, :cond_a0

    .line 501
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " render="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 503
    :cond_a0
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    if-lez v1, :cond_c1

    .line 504
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " draw="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 506
    :cond_c1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    sub-long/2addr v3, v5

    .line 507
    const-wide/16 v5, 0x3e8

    cmp-long v1, v3, v5

    if-lez v1, :cond_f9

    .line 508
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " poseHz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v7, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    mul-long v7, v7, v5

    div-long/2addr v7, v3

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " drawHz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v7, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    mul-long v7, v7, v5

    div-long/2addr v7, v3

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 511
    :cond_f9
    invoke-static {}, Lwq/facemask/AudioSync;->leadMs()I

    move-result v1

    .line 512
    if-ltz v1, :cond_11a

    .line 513
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " sync="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 515
    :cond_11a
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_13b

    .line 516
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " err="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 518
    :cond_13b
    return-object v0
.end method

.method private static unbindTextureUnit0([I)V
    .registers 3

    .line 606
    const/4 v0, 0x1

    aget v0, p0, v0

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 607
    const/4 v0, 0x0

    aget p0, p0, v0

    invoke-static {p0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 608
    return-void
.end method

.method private static upload(Ljava/nio/ByteBuffer;)V
    .registers 12

    .line 611
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v1

    .line 613
    const/4 v0, 0x0

    :try_start_5
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 614
    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v2, 0xde1

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 615
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    if-nez v0, :cond_2c

    .line 616
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    const/16 v8, 0x1908

    const/16 v9, 0x1401

    const/16 v2, 0xde1

    const/4 v3, 0x0

    const/16 v4, 0x1908

    const/4 v7, 0x0

    move-object v10, p0

    invoke-static/range {v2 .. v10}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 618
    const/4 p0, 0x1

    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    goto :goto_3d

    .line 620
    :cond_2c
    move-object v10, p0

    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    sget v7, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    const/16 v8, 0x1908

    const/16 v9, 0x1401

    const/16 v2, 0xde1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v10}, Landroid/opengl/GLES20;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V
    :try_end_3d
    .catchall {:try_start_5 .. :try_end_3d} :catchall_42

    .line 624
    :goto_3d
    invoke-static {v1}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 625
    nop

    .line 626
    return-void

    .line 624
    :catchall_42
    move-exception v0

    move-object p0, v0

    invoke-static {v1}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 625
    throw p0
.end method
