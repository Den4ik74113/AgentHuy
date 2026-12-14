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
.field private static final FLASH_FRAGMENT:Ljava/lang/String; = "precision mediump float;\nuniform float uAlpha;\nvoid main() {\n  gl_FragColor = vec4(1.0, 1.0, 1.0, uAlpha);\n}\n"

.field private static final FRAGMENT:Ljava/lang/String; = "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

.field private static final FRAME_MS:J = 0x21L

.field private static final LOCK:Ljava/lang/Object;

.field private static final VERTEX:Ljava/lang/String; = "attribute vec2 aPos;\nuniform mat3 uWarp;\nvarying vec2 vUv;\nvoid main() {\n  vec2 q = vec2(aPos.x * 0.5 + 0.5, 0.5 - aPos.y * 0.5);\n  vec2 p = (uWarp * vec3(q, 1.0)).xy;\n  vUv = vec2(p.x, p.y);\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

.field private static aPos:I

.field private static volatile activeConfig:Ljava/lang/String;

.field private static volatile cameraAllowed:Z

.field private static final drawPose:[F

.field private static volatile drawnFrames:J

.field private static volatile emptyPoses:J

.field private static volatile enabled:Z

.field private static volatile error:Ljava/lang/String;

.field private static flashAlpha:I

.field private static flashPos:I

.field private static flashProgram:I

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

    .line 78
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 79
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 95
    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->activeConfig:Ljava/lang/String;

    .line 96
    const/4 v0, -0x1

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 99
    const/4 v1, 0x7

    new-array v2, v1, [F

    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    .line 100
    new-array v2, v1, [F

    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    .line 101
    const/16 v2, 0x9

    new-array v2, v2, [F

    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    .line 133
    sput v0, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 136
    new-array v0, v1, [F

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    return-void
.end method

.method static synthetic access$0()I
    .registers 1

    .line 80
    sget v0, Lwq/facemask/EncoderMaskOverlay;->generation:I

    return v0
.end method

.method static synthetic access$1()Z
    .registers 1

    .line 78
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    return v0
.end method

.method static synthetic access$10(J)V
    .registers 2

    .line 126
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    return-void
.end method

.method static synthetic access$11()J
    .registers 2

    .line 124
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    return-wide v0
.end method

.method static synthetic access$12(Ljava/lang/String;)V
    .registers 1

    .line 79
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$13()Ljava/lang/String;
    .registers 1

    .line 79
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$14(Z)V
    .registers 1

    .line 71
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

    .line 110
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    return-void
.end method

.method static synthetic access$3()J
    .registers 2

    .line 111
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    return-wide v0
.end method

.method static synthetic access$4(Ljava/nio/ByteBuffer;I)V
    .registers 2

    .line 1100
    invoke-static {p0, p1}, Lwq/facemask/EncoderMaskOverlay;->fillEmpty(Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method static synthetic access$5(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 5

    .line 862
    invoke-static {p0, p1, p2, p3, p4}, Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IFZ[F)V

    return-void
.end method

.method static synthetic access$6(J)V
    .registers 2

    .line 127
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    return-void
.end method

.method static synthetic access$7()I
    .registers 1

    .line 128
    sget v0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return v0
.end method

.method static synthetic access$8(I)V
    .registers 1

    .line 128
    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return-void
.end method

.method static synthetic access$9(J)V
    .registers 2

    .line 125
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    return-void
.end method

.method private static bindTextureUnit0()[I
    .registers 3

    .line 686
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 687
    const v1, 0x84e0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 688
    const v1, 0x84c0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 689
    const v1, 0x8069

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 690
    return-object v0
.end method

.method private static cfgInt(Ljava/lang/String;Ljava/lang/String;I)I
    .registers 7

    .line 589
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, "="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 591
    :try_start_13
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 592
    array-length v0, p0

    const/4 v1, 0x0

    :goto_1b
    if-lt v1, v0, :cond_1e

    .line 598
    goto :goto_40

    .line 592
    :cond_1e
    aget-object v2, p0, v1

    .line 593
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 594
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 595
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

    .line 592
    :cond_3c
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 598
    :catchall_3f
    move-exception p0

    .line 600
    :goto_40
    return p2
.end method

.method private static compile(ILjava/lang/String;)I
    .registers 4

    .line 672
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 673
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 674
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 675
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 676
    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 677
    aget p1, p1, v1

    if-nez p1, :cond_32

    .line 678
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

    .line 679
    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 680
    return v1

    .line 682
    :cond_32
    return p0
.end method

.method public static configure(IILjava/lang/String;)V
    .registers 9

    .line 150
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 151
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->release()V

    .line 152
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 153
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->resetStats()V

    .line 154
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 155
    sput p0, Lwq/facemask/EncoderMaskOverlay;->videoW:I

    .line 156
    sput p1, Lwq/facemask/EncoderMaskOverlay;->videoH:I

    .line 157
    const/4 v0, 0x0

    if-lez p0, :cond_150

    if-lez p1, :cond_150

    if-eqz p2, :cond_150

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_21

    goto/16 :goto_150

    .line 165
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

    .line 166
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

    .line 167
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 168
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 169
    return-void

    .line 171
    :cond_62
    const-string v1, "ovTex"

    invoke-static {p2, v1, v0}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 172
    const/16 v2, 0xc0

    const/16 v5, 0x200

    if-lt v1, v2, :cond_81

    .line 173
    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    div-int/lit8 v2, v2, 0x8

    mul-int/lit8 v2, v2, 0x8

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 174
    goto :goto_97

    .line 179
    :cond_81
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    div-int/lit8 v1, v1, 0x8

    mul-int/lit8 v1, v1, 0x8

    const/16 v2, 0x140

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 181
    :goto_97
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    div-int/lit8 v1, v1, 0x8

    mul-int/lit8 v1, v1, 0x8

    const/16 v2, 0x80

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 182
    const-string v1, "ovRefresh"

    invoke-static {p2, v1, v0}, Lwq/facemask/EncoderMaskOverlay;->cfgInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    const/16 v2, 0x64

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 184
    :try_start_b5
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->initGl()V
    :try_end_b8
    .catchall {:try_start_b5 .. :try_end_b8} :catchall_129

    .line 185
    nop

    .line 191
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v2, :cond_126

    sget v2, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-nez v2, :cond_c2

    goto :goto_126

    .line 195
    :cond_c2
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 196
    sput-object p2, Lwq/facemask/EncoderMaskOverlay;->activeConfig:Ljava/lang/String;

    .line 197
    sget v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v2, v0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 202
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

    .line 203
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    const-string v1, "facemask-overlay"

    invoke-virtual {p2, v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->setName(Ljava/lang/String;)V

    .line 204
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {p2, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->setDaemon(Z)V

    .line 205
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {p2}, Lwq/facemask/EncoderMaskOverlay$Worker;->start()V

    .line 206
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

    .line 207
    const-string p1, " poses=preview"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 206
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 208
    return-void

    .line 192
    :cond_126
    :goto_126
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 193
    return-void

    .line 185
    :catchall_129
    move-exception p0

    .line 186
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "gl "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 187
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 188
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 189
    return-void

    .line 158
    :cond_150
    :goto_150
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 159
    return-void
.end method

.method private static draw(F[F[F)V
    .registers 25

    .line 759
    invoke-static/range {p1 .. p2}, Lwq/facemask/EncoderMaskOverlay;->setWarp([F[F)V

    .line 760
    const/16 v0, 0x8

    new-array v1, v0, [I

    .line 761
    const v0, 0x8b8d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 762
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v3

    .line 763
    const v0, 0x8894

    const/4 v4, 0x2

    invoke-static {v0, v1, v4}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 764
    const v0, 0x80c9

    const/4 v5, 0x3

    invoke-static {v0, v1, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 765
    const v0, 0x80c8

    const/4 v6, 0x4

    invoke-static {v0, v1, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 766
    const v0, 0x80cb

    const/4 v7, 0x5

    invoke-static {v0, v1, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 767
    const v0, 0x80ca

    const/4 v8, 0x6

    invoke-static {v0, v1, v8}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 768
    const/16 v9, 0xbe2

    invoke-static {v9}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v10

    .line 769
    const/16 v11, 0xb71

    invoke-static {v11}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v12

    .line 770
    const/16 v13, 0xc11

    invoke-static {v13}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v14

    .line 771
    const/16 v15, 0xb44

    invoke-static {v15}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v8

    .line 772
    const/16 v5, 0xb90

    invoke-static {v5}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v4

    .line 775
    const v6, 0x8892

    :try_start_56
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 776
    invoke-static {v11}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 777
    invoke-static {v13}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 778
    invoke-static {v15}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 779
    invoke-static {v5}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 780
    invoke-static {v9}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 781
    nop

    .line 782
    nop

    .line 781
    const/4 v0, 0x1

    const/16 v5, 0x303

    const/16 v15, 0x302

    invoke-static {v15, v5, v0, v5}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 783
    sget v5, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v15, 0xde1

    invoke-static {v15, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 784
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    invoke-static {v5, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 785
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    move/from16 v15, p0

    invoke-static {v5, v15}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 786
    sget v5, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    sget-object v15, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    invoke-static {v5, v0, v2, v15, v2}, Landroid/opengl/GLES20;->glUniformMatrix3fv(IIZ[FI)V

    .line 787
    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 789
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/FloatBuffer;

    .line 790
    sget v16, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    const/16 v17, 0x2

    const/16 v18, 0x1406

    const/16 v19, 0x0

    const/16 v20, 0x0

    sget-object v21, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    invoke-static/range {v16 .. v21}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 791
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 792
    const/4 v5, 0x4

    invoke-static {v7, v2, v5}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 793
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V
    :try_end_b6
    .catchall {:try_start_56 .. :try_end_b6} :catchall_e7

    .line 794
    nop

    .line 795
    const/4 v5, 0x2

    aget v0, v1, v5

    invoke-static {v6, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 796
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 797
    aget v0, v1, v2

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 798
    const/4 v2, 0x3

    aget v0, v1, v2

    const/4 v2, 0x4

    aget v2, v1, v2

    aget v3, v1, v7

    const/4 v5, 0x6

    aget v1, v1, v5

    invoke-static {v0, v2, v3, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 799
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 800
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 801
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 802
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 803
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 805
    return-void

    .line 794
    :catchall_e7
    move-exception v0

    .line 795
    const/4 v5, 0x2

    aget v5, v1, v5

    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 796
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 797
    aget v2, v1, v2

    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 798
    const/4 v2, 0x3

    aget v2, v1, v2

    const/4 v3, 0x4

    aget v3, v1, v3

    aget v5, v1, v7

    const/4 v6, 0x6

    aget v1, v1, v6

    invoke-static {v2, v3, v5, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 799
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 800
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 801
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 802
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 803
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 804
    throw v0
.end method

.method private static drawFlash(F)V
    .registers 24

    .line 813
    const/4 v1, 0x3

    new-array v2, v1, [I

    .line 814
    const/4 v0, 0x4

    new-array v3, v0, [I

    .line 815
    const v4, 0x8b8d

    const/4 v5, 0x0

    invoke-static {v4, v2, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 816
    const v4, 0x8894

    const/4 v6, 0x1

    invoke-static {v4, v2, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 817
    const v4, 0x80c9

    invoke-static {v4, v3, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 818
    const v4, 0x80c8

    invoke-static {v4, v3, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 819
    const v4, 0x80cb

    const/4 v7, 0x2

    invoke-static {v4, v3, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 820
    const v4, 0x80ca

    invoke-static {v4, v3, v1}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 821
    const/16 v4, 0xbe2

    invoke-static {v4}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v8

    .line 822
    const/16 v9, 0xb71

    invoke-static {v9}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v10

    .line 823
    const/16 v11, 0xc11

    invoke-static {v11}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v12

    .line 824
    const/16 v13, 0xb44

    invoke-static {v13}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v14

    .line 825
    const/16 v15, 0xb90

    invoke-static {v15}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v1

    .line 827
    const v7, 0x8892

    :try_start_4e
    sget v16, Lwq/facemask/EncoderMaskOverlay;->flashProgram:I

    invoke-static/range {v16 .. v16}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 828
    invoke-static {v9}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 829
    invoke-static {v11}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 830
    invoke-static {v13}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 831
    invoke-static {v15}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 832
    invoke-static {v4}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 833
    nop

    .line 834
    nop

    .line 833
    const/16 v15, 0x303

    const/16 v13, 0x302

    invoke-static {v13, v15, v6, v15}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 835
    sget v13, Lwq/facemask/EncoderMaskOverlay;->flashAlpha:I

    move/from16 v15, p0

    invoke-static {v13, v15}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 836
    invoke-static {v7, v5}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 837
    sget-object v13, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    invoke-virtual {v13, v5}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v13

    check-cast v13, Ljava/nio/FloatBuffer;

    .line 838
    sget v17, Lwq/facemask/EncoderMaskOverlay;->flashPos:I

    const/16 v18, 0x2

    const/16 v19, 0x1406

    const/16 v20, 0x0

    const/16 v21, 0x0

    sget-object v22, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    invoke-static/range {v17 .. v22}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 839
    sget v13, Lwq/facemask/EncoderMaskOverlay;->flashPos:I

    invoke-static {v13}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 840
    const/4 v13, 0x5

    invoke-static {v13, v5, v0}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 841
    sget v0, Lwq/facemask/EncoderMaskOverlay;->flashPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V
    :try_end_9a
    .catchall {:try_start_4e .. :try_end_9a} :catchall_c6

    .line 842
    nop

    .line 843
    aget v0, v2, v6

    invoke-static {v7, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 844
    aget v0, v2, v5

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 845
    aget v0, v3, v5

    aget v2, v3, v6

    const/4 v5, 0x2

    aget v5, v3, v5

    const/4 v6, 0x3

    aget v3, v3, v6

    invoke-static {v0, v2, v5, v3}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 846
    invoke-static {v4, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 847
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 848
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 849
    const/16 v2, 0xb44

    invoke-static {v2, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 850
    const/16 v2, 0xb90

    invoke-static {v2, v1}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 852
    return-void

    .line 842
    :catchall_c6
    move-exception v0

    .line 843
    aget v13, v2, v6

    invoke-static {v7, v13}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 844
    aget v2, v2, v5

    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 845
    aget v2, v3, v5

    aget v5, v3, v6

    const/4 v6, 0x2

    aget v6, v3, v6

    const/4 v7, 0x3

    aget v3, v3, v7

    invoke-static {v2, v5, v6, v3}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 846
    invoke-static {v4, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 847
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 848
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 849
    const/16 v2, 0xb44

    invoke-static {v2, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 850
    const/16 v2, 0xb90

    invoke-static {v2, v1}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 851
    throw v0
.end method

.method private static fillEmpty(Ljava/nio/ByteBuffer;I)V
    .registers 5

    .line 1101
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 1102
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_8
    mul-int/lit8 v2, p1, 0x4

    if-lt v1, v2, :cond_13

    .line 1105
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    .line 1106
    return-void

    .line 1103
    :cond_13
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 1102
    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method

.method private static findFrameTimeField(Ljava/lang/Class;)Ljava/lang/reflect/Field;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 347
    const-string v0, "timestampNs"

    const-string v1, "timestamp"

    const-string v2, "sourceTimestampNs"

    const-string v3, "sourceTimestamp"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 348
    const/4 v1, 0x0

    :goto_d
    const/4 v2, 0x4

    if-lt v1, v2, :cond_12

    .line 367
    const/4 p0, 0x0

    return-object p0

    .line 348
    :cond_12
    aget-object v2, v0, v1

    .line 350
    :try_start_14
    invoke-virtual {p0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 351
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    .line 352
    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v4, v5, :cond_24

    const-class v5, Ljava/lang/Long;
    :try_end_22
    .catchall {:try_start_14 .. :try_end_22} :catchall_25

    if-ne v4, v5, :cond_26

    .line 353
    :cond_24
    return-object v3

    .line 355
    :catchall_25
    move-exception v3

    .line 358
    :cond_26
    :try_start_26
    invoke-virtual {p0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 359
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 360
    invoke-virtual {v2}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v3

    .line 361
    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v3, v4, :cond_3a

    const-class v4, Ljava/lang/Long;
    :try_end_38
    .catchall {:try_start_26 .. :try_end_38} :catchall_3b

    if-ne v3, v4, :cond_3c

    .line 362
    :cond_3a
    return-object v2

    .line 364
    :catchall_3b
    move-exception v2

    .line 348
    :cond_3c
    add-int/lit8 v1, v1, 0x1

    goto :goto_d
.end method

.method private static floatBuffer([F)Ljava/nio/FloatBuffer;
    .registers 3

    .line 663
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 664
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 663
    nop

    .line 665
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 666
    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 667
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/FloatBuffer;

    .line 668
    return-object v0
.end method

.method private static frameTimeMs(Ljava/lang/Object;J)J
    .registers 11

    .line 315
    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    .line 316
    return-wide v0

    .line 319
    :cond_5
    :try_start_5
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->frameTimeField:Ljava/lang/reflect/Field;

    .line 320
    if-nez v2, :cond_1a

    sget-boolean v3, Lwq/facemask/EncoderMaskOverlay;->frameTimeFieldTried:Z

    if-nez v3, :cond_1a

    .line 321
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->findFrameTimeField(Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 322
    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->frameTimeField:Ljava/lang/reflect/Field;

    .line 323
    const/4 v3, 0x1

    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->frameTimeFieldTried:Z

    .line 325
    :cond_1a
    if-nez v2, :cond_1d

    .line 326
    return-wide v0

    .line 328
    :cond_1d
    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v2

    .line 329
    cmp-long p0, v2, v0

    if-gtz p0, :cond_26

    .line 330
    return-wide v0

    .line 332
    :cond_26
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    const-wide/32 v6, 0xf4240

    div-long/2addr v4, v6

    .line 333
    div-long/2addr v2, v6
    :try_end_2f
    .catchall {:try_start_5 .. :try_end_2f} :catchall_42

    sub-long v4, p1, v4

    add-long/2addr v2, v4

    .line 334
    sub-long/2addr p1, v2

    .line 337
    const-wide/16 v4, -0x50

    cmp-long p0, p1, v4

    if-ltz p0, :cond_41

    const-wide/16 v4, 0x1f4

    cmp-long p0, p1, v4

    if-lez p0, :cond_40

    goto :goto_41

    .line 340
    :cond_40
    return-wide v2

    .line 338
    :cond_41
    :goto_41
    return-wide v0

    .line 341
    :catchall_42
    move-exception p0

    .line 342
    return-wide v0
.end method

.method private static initGl()V
    .registers 11

    .line 604
    const v0, 0x8b31

    const-string v1, "attribute vec2 aPos;\nuniform mat3 uWarp;\nvarying vec2 vUv;\nvoid main() {\n  vec2 q = vec2(aPos.x * 0.5 + 0.5, 0.5 - aPos.y * 0.5);\n  vec2 p = (uWarp * vec3(q, 1.0)).xy;\n  vUv = vec2(p.x, p.y);\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v2

    .line 605
    const-string v3, "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

    const v4, 0x8b30

    invoke-static {v4, v3}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v3

    .line 606
    if-eqz v2, :cond_109

    if-eqz v3, :cond_109

    .line 609
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v5

    sput v5, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 610
    invoke-static {v5, v2}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 611
    sget v5, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v5, v3}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 612
    sget v5, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v5}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 613
    const/4 v5, 0x1

    new-array v6, v5, [I

    .line 614
    sget v7, Lwq/facemask/EncoderMaskOverlay;->program:I

    const v8, 0x8b82

    const/4 v9, 0x0

    invoke-static {v7, v8, v6, v9}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 615
    invoke-static {v2}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 616
    invoke-static {v3}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 617
    aget v2, v6, v9

    if-eqz v2, :cond_e7

    .line 623
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v3, "aPos"

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    .line 624
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v7, "uTex"

    invoke-static {v2, v7}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    .line 625
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v7, "uAlpha"

    invoke-static {v2, v7}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    .line 626
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v10, "uWarp"

    invoke-static {v2, v10}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->uWarp:I

    .line 628
    new-array v2, v5, [I

    .line 629
    invoke-static {v5, v2, v9}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 630
    aget v2, v2, v9

    sput v2, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 631
    const/16 v5, 0xde1

    invoke-static {v5, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 632
    const/16 v2, 0x2801

    const/16 v10, 0x2601

    invoke-static {v5, v2, v10}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 633
    const/16 v2, 0x2800

    invoke-static {v5, v2, v10}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 634
    const/16 v2, 0x2802

    const v10, 0x812f

    invoke-static {v5, v2, v10}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 635
    const/16 v2, 0x2803

    invoke-static {v5, v2, v10}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 636
    invoke-static {v5, v9}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 638
    const/16 v2, 0x8

    new-array v2, v2, [F

    fill-array-data v2, :array_112

    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v2

    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 642
    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v0

    .line 643
    const-string v1, "precision mediump float;\nuniform float uAlpha;\nvoid main() {\n  gl_FragColor = vec4(1.0, 1.0, 1.0, uAlpha);\n}\n"

    invoke-static {v4, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v1

    .line 644
    if-eqz v0, :cond_e6

    if-eqz v1, :cond_e6

    .line 645
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->flashProgram:I

    .line 646
    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 647
    sget v2, Lwq/facemask/EncoderMaskOverlay;->flashProgram:I

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 648
    sget v2, Lwq/facemask/EncoderMaskOverlay;->flashProgram:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 649
    sget v2, Lwq/facemask/EncoderMaskOverlay;->flashProgram:I

    invoke-static {v2, v8, v6, v9}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 650
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 651
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 652
    aget v0, v6, v9

    if-nez v0, :cond_d6

    .line 653
    sget v0, Lwq/facemask/EncoderMaskOverlay;->flashProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 654
    sput v9, Lwq/facemask/EncoderMaskOverlay;->flashProgram:I

    .line 655
    goto :goto_e6

    .line 656
    :cond_d6
    sget v0, Lwq/facemask/EncoderMaskOverlay;->flashProgram:I

    invoke-static {v0, v3}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->flashPos:I

    .line 657
    sget v0, Lwq/facemask/EncoderMaskOverlay;->flashProgram:I

    invoke-static {v0, v7}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->flashAlpha:I

    .line 660
    :cond_e6
    :goto_e6
    return-void

    .line 618
    :cond_e7
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v0

    .line 619
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 620
    sput v9, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 621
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

    .line 607
    :cond_109
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "shader compile failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :array_112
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
    .registers 4

    .line 469
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 470
    const/4 v1, 0x0

    :try_start_4
    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 471
    const/4 v1, -0x1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 472
    const/4 v2, 0x0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 473
    const/4 v3, 0x0

    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 474
    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 469
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_1f

    .line 476
    sput v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 477
    sput v2, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 478
    sput-boolean v3, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 479
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 480
    return-void

    .line 469
    :catchall_1f
    move-exception v1

    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    throw v1
.end method

.method public static isEnabled()Z
    .registers 1

    .line 558
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return v0
.end method

.method public static isReady()Z
    .registers 5

    .line 554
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

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public static onFrame(Ljava/lang/Object;)V
    .registers 17

    .line 216
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 217
    move-object/from16 v0, p0

    invoke-static {v0, v1, v2}, Lwq/facemask/EncoderMaskOverlay;->frameTimeMs(Ljava/lang/Object;J)J

    move-result-wide v3

    .line 220
    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-eqz v0, :cond_11

    goto :goto_12

    :cond_11
    move-wide v3, v1

    :goto_12
    sput-wide v3, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 221
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-nez v0, :cond_19

    .line 222
    return-void

    .line 226
    :cond_19
    invoke-static {}, Lwq/facemask/TrackSignals;->flashAlpha()F

    move-result v0

    .line 227
    const v3, 0x3b449ba6    # 0.003f

    const/4 v4, 0x0

    cmpl-float v7, v0, v3

    if-lez v7, :cond_43

    sget v7, Lwq/facemask/EncoderMaskOverlay;->flashProgram:I

    if-eqz v7, :cond_43

    .line 229
    :try_start_29
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->drawFlash(F)V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    .line 230
    goto :goto_43

    :catchall_2d
    move-exception v0

    move-object v7, v0

    .line 231
    sput v4, Lwq/facemask/EncoderMaskOverlay;->flashProgram:I

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, "overlay: flash "

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 235
    :cond_43
    :goto_43
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    if-eqz v0, :cond_153

    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-nez v0, :cond_4d

    goto/16 :goto_153

    .line 239
    :cond_4d
    nop

    .line 240
    nop

    .line 241
    nop

    .line 242
    nop

    .line 243
    nop

    .line 244
    sget-object v7, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v7

    .line 245
    :try_start_55
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    const/4 v8, -0x1

    const/4 v9, 0x7

    const/4 v11, 0x0

    if-eqz v0, :cond_71

    .line 246
    nop

    .line 247
    sget v12, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 248
    sget v13, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 249
    sget-boolean v14, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 250
    new-array v15, v9, [F

    .line 251
    sget-object v10, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v10, v4, v15, v4, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 252
    sput-object v11, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 253
    sput v8, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    move v8, v12

    move-object v11, v15

    goto :goto_74

    .line 245
    :cond_71
    move-object v0, v11

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 244
    :goto_74
    monitor-exit v7
    :try_end_75
    .catchall {:try_start_55 .. :try_end_75} :catchall_150

    .line 256
    if-eqz v0, :cond_b5

    sget v7, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-eq v8, v7, :cond_b5

    .line 258
    :try_start_7b
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->upload(Ljava/nio/ByteBuffer;)V

    .line 259
    sput v8, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 260
    sput v13, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 261
    sput-boolean v14, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 262
    if-eqz v11, :cond_b5

    .line 263
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v11, v4, v0, v4, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_8b
    .catchall {:try_start_7b .. :try_end_8b} :catchall_8c

    .line 265
    goto :goto_b5

    :catchall_8c
    move-exception v0

    .line 266
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "upload "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "overlay: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 268
    sput-boolean v4, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 269
    return-void

    .line 275
    :cond_b5
    :goto_b5
    sget-wide v7, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    cmp-long v0, v7, v5

    if-eqz v0, :cond_bd

    sget-wide v1, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 276
    :cond_bd
    nop

    .line 278
    const/4 v5, 0x1

    :try_start_bf
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    invoke-static {v1, v2, v0}, Lwq/facemask/MaskPose;->sample(J[F)I

    move-result v1
    :try_end_c5
    .catchall {:try_start_bf .. :try_end_c5} :catchall_e6

    .line 279
    if-ne v1, v5, :cond_e9

    .line 282
    :try_start_c7
    sget v2, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v2, v2

    invoke-static {}, Lwq/facemask/MaskPose;->sourceSize()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v2, v6

    .line 283
    aget v6, v0, v4

    mul-float v6, v6, v2

    aput v6, v0, v4

    .line 284
    aget v6, v0, v5

    mul-float v6, v6, v2

    aput v6, v0, v5

    .line 285
    const/4 v6, 0x2

    aget v7, v0, v6

    mul-float v7, v7, v2

    aput v7, v0, v6
    :try_end_e3
    .catchall {:try_start_c7 .. :try_end_e3} :catchall_e4

    goto :goto_e8

    .line 287
    :catchall_e4
    move-exception v0

    goto :goto_e8

    :catchall_e6
    move-exception v0

    const/4 v1, 0x0

    :goto_e8
    nop

    .line 289
    :cond_e9
    sget v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-ltz v0, :cond_14f

    sget v0, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_14f

    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    if-eqz v0, :cond_14f

    .line 290
    if-ne v1, v5, :cond_14f

    .line 292
    :try_start_f9
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->drawPose:[F

    const/4 v1, 0x6

    aget v1, v0, v1

    .line 293
    const/4 v2, 0x0

    cmpg-float v3, v1, v2

    if-gez v3, :cond_106

    .line 294
    nop

    .line 295
    const/4 v10, 0x0

    goto :goto_10e

    :cond_106
    const/high16 v10, 0x3f800000    # 1.0f

    cmpl-float v2, v1, v10

    if-lez v2, :cond_10d

    .line 296
    goto :goto_10e

    .line 295
    :cond_10d
    move v10, v1

    .line 298
    :goto_10e
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 299
    sget-object v3, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v10, v3, v0}, Lwq/facemask/EncoderMaskOverlay;->draw(F[F[F)V

    .line 300
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v1

    long-to-int v0, v5

    sput v0, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 301
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    :try_end_126
    .catchall {:try_start_f9 .. :try_end_126} :catchall_127

    .line 302
    goto :goto_14f

    :catchall_127
    move-exception v0

    .line 303
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "draw "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "overlay: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 305
    sput-boolean v4, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 308
    :cond_14f
    :goto_14f
    return-void

    .line 244
    :catchall_150
    move-exception v0

    :try_start_151
    monitor-exit v7
    :try_end_152
    .catchall {:try_start_151 .. :try_end_152} :catchall_150

    throw v0

    .line 236
    :cond_153
    :goto_153
    return-void
.end method

.method private static publish(Ljava/nio/ByteBuffer;IFZ[F)V
    .registers 6

    .line 864
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 865
    :try_start_3
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 866
    sput p1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 867
    sput p2, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 868
    sput-boolean p3, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 869
    if-eqz p4, :cond_15

    .line 870
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x7

    const/4 p2, 0x0

    invoke-static {p4, p2, p0, p2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 871
    goto :goto_1b

    .line 872
    :cond_15
    sget-object p0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    const/4 p1, 0x0

    invoke-static {p0, p1}, Ljava/util/Arrays;->fill([FF)V

    .line 874
    :goto_1b
    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 864
    monitor-exit v0

    .line 876
    return-void

    .line 864
    :catchall_20
    move-exception p0

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_20

    throw p0
.end method

.method public static release()V
    .registers 6

    .line 484
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 485
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 486
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    .line 487
    const-string v2, ""

    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->activeConfig:Ljava/lang/String;

    .line 488
    sget v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v2, v1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 489
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 490
    const/4 v3, 0x0

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 491
    if-eqz v2, :cond_2c

    .line 492
    invoke-static {v2, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 493
    invoke-virtual {v2}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 495
    const-wide/16 v4, 0x320

    :try_start_20
    invoke-virtual {v2, v4, v5}, Lwq/facemask/EncoderMaskOverlay$Worker;->join(J)V
    :try_end_23
    .catch Ljava/lang/InterruptedException; {:try_start_20 .. :try_end_23} :catch_24

    .line 496
    goto :goto_2c

    :catch_24
    move-exception v2

    .line 497
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 500
    :cond_2c
    :goto_2c
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 501
    :try_start_2f
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 502
    const/4 v4, -0x1

    sput v4, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 503
    const/4 v5, 0x0

    sput v5, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 504
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 505
    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 500
    monitor-exit v2
    :try_end_3d
    .catchall {:try_start_2f .. :try_end_3d} :catchall_7c

    .line 507
    sput v4, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 508
    sput v5, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 509
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 510
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v2, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 511
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v2, v5}, Ljava/util/Arrays;->fill([FF)V

    .line 513
    :try_start_4d
    sget v2, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz v2, :cond_58

    .line 514
    new-array v4, v1, [I

    aput v2, v4, v0

    invoke-static {v1, v4, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 516
    :cond_58
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v1, :cond_5f

    .line 517
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 519
    :cond_5f
    sget v1, Lwq/facemask/EncoderMaskOverlay;->flashProgram:I

    if-eqz v1, :cond_69

    .line 520
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V
    :try_end_66
    .catchall {:try_start_4d .. :try_end_66} :catchall_67

    goto :goto_68

    .line 522
    :catchall_67
    move-exception v1

    :goto_68
    nop

    .line 524
    :cond_69
    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 525
    sput v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 526
    sput v0, Lwq/facemask/EncoderMaskOverlay;->flashProgram:I

    .line 527
    sput v0, Lwq/facemask/EncoderMaskOverlay;->flashPos:I

    .line 528
    sput v0, Lwq/facemask/EncoderMaskOverlay;->flashAlpha:I

    .line 529
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 530
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 531
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 532
    return-void

    .line 500
    :catchall_7c
    move-exception v0

    :try_start_7d
    monitor-exit v2
    :try_end_7e
    .catchall {:try_start_7d .. :try_end_7e} :catchall_7c

    throw v0
.end method

.method public static reset()V
    .registers 4

    .line 380
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 381
    const/4 v1, 0x1

    sput-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 382
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    .line 383
    const-string v2, ""

    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->activeConfig:Ljava/lang/String;

    .line 384
    sget v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v2, v1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 385
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 386
    if-eqz v1, :cond_1b

    .line 388
    invoke-static {v1, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 389
    invoke-virtual {v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 391
    :cond_1b
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 392
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 393
    const/4 v2, 0x0

    :try_start_22
    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 394
    const/4 v2, -0x1

    sput v2, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 395
    const/4 v3, 0x0

    sput v3, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 396
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->readyVisible:Z

    .line 397
    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 392
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_22 .. :try_end_30} :catchall_41

    .line 399
    sput v2, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 400
    sput v3, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 401
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVisible:Z

    .line 402
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->uploadedPose:[F

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([FF)V

    .line 403
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->readyPose:[F

    invoke-static {v0, v3}, Ljava/util/Arrays;->fill([FF)V

    .line 404
    return-void

    .line 392
    :catchall_41
    move-exception v0

    :try_start_42
    monitor-exit v1
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_41

    throw v0
.end method

.method public static resetStats()V
    .registers 3

    .line 536
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    .line 537
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    .line 538
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->visiblePoses:J

    .line 539
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    .line 540
    const/4 v2, 0x0

    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    .line 541
    sput v2, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    .line 542
    sput-boolean v2, Lwq/facemask/EncoderMaskOverlay;->previewSeen:Z

    .line 543
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 544
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    .line 545
    return-void
.end method

.method public static setCameraAllowed(Z)V
    .registers 4

    .line 446
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    xor-int/2addr v0, p0

    .line 447
    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    .line 448
    if-nez p0, :cond_13

    .line 449
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->invalidateFrames()V

    .line 452
    invoke-static {}, Lwq/facemask/MaskPose;->clear()V

    .line 453
    const-string p0, "overlay: camera gate closed"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 454
    goto :goto_24

    .line 460
    :cond_13
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->invalidateFrames()V

    .line 461
    const-wide/16 v1, 0x0

    sput-wide v1, Lwq/facemask/EncoderMaskOverlay;->latestFrameMs:J

    .line 462
    if-eqz v0, :cond_1f

    const-string p0, "overlay: camera gate open"

    goto :goto_21

    .line 463
    :cond_1f
    const-string p0, "overlay: camera gate refreshed"

    .line 462
    :goto_21
    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 465
    :goto_24
    return-void
.end method

.method public static setConfig(Ljava/lang/String;)V
    .registers 7

    .line 415
    if-eqz p0, :cond_5c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_5c

    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    if-nez v0, :cond_d

    goto :goto_5c

    .line 418
    :cond_d
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->activeConfig:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 419
    return-void

    .line 421
    :cond_16
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->activeConfig:Ljava/lang/String;

    .line 422
    sget v0, Lwq/facemask/EncoderMaskOverlay;->generation:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 423
    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 424
    const/4 v3, 0x0

    if-eqz v2, :cond_29

    .line 425
    invoke-static {v2, v3}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 426
    invoke-virtual {v2}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 428
    :cond_29
    new-instance v4, Lwq/facemask/EncoderMaskOverlay$Worker;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v5, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p0, ";detector=skin"

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget v5, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 429
    if-eqz v2, :cond_46

    # getter for: Lwq/facemask/EncoderMaskOverlay$Worker;->refreshMs:I
    invoke-static {v2}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$1(Lwq/facemask/EncoderMaskOverlay$Worker;)I

    move-result v3

    .line 428
    :cond_46
    invoke-direct {v4, p0, v5, v0, v3}, Lwq/facemask/EncoderMaskOverlay$Worker;-><init>(Ljava/lang/String;III)V

    .line 430
    const-string p0, "facemask-overlay"

    invoke-virtual {v4, p0}, Lwq/facemask/EncoderMaskOverlay$Worker;->setName(Ljava/lang/String;)V

    .line 431
    invoke-virtual {v4, v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->setDaemon(Z)V

    .line 432
    sput-object v4, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 433
    invoke-virtual {v4}, Lwq/facemask/EncoderMaskOverlay$Worker;->start()V

    .line 434
    const-string p0, "overlay: config updated"

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 435
    return-void

    .line 416
    :cond_5c
    :goto_5c
    return-void
.end method

.method private static setEnabled(IZ)V
    .registers 2

    .line 855
    if-eqz p1, :cond_6

    .line 856
    invoke-static {p0}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 857
    goto :goto_9

    .line 858
    :cond_6
    invoke-static {p0}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 860
    :goto_9
    return-void
.end method

.method private static setWarp([F[F)V
    .registers 14

    .line 723
    const/4 v0, 0x2

    aget v1, p0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v3, v1, v2

    if-lez v3, :cond_a

    goto :goto_c

    :cond_a
    const/high16 v1, 0x3f800000    # 1.0f

    .line 724
    :goto_c
    aget v3, p1, v0

    cmpl-float v4, v3, v2

    if-lez v4, :cond_13

    goto :goto_15

    :cond_13
    const/high16 v3, 0x3f800000    # 1.0f

    .line 727
    :goto_15
    div-float/2addr v1, v3

    .line 728
    const/high16 v3, 0x3e800000    # 0.25f

    cmpg-float v4, v1, v3

    if-gez v4, :cond_20

    .line 729
    nop

    .line 730
    const/high16 v1, 0x3e800000    # 0.25f

    goto :goto_28

    :cond_20
    const/high16 v3, 0x40800000    # 4.0f

    cmpl-float v4, v1, v3

    if-lez v4, :cond_28

    .line 731
    const/high16 v1, 0x40800000    # 4.0f

    .line 734
    :cond_28
    :goto_28
    const/4 v3, 0x3

    aget v4, p0, v3

    aget v5, p1, v3

    sub-float/2addr v4, v5

    .line 735
    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 736
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    .line 737
    const/4 v5, 0x0

    aget v7, p0, v5

    sget v8, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    int-to-float v9, v8

    div-float/2addr v7, v9

    .line 738
    const/4 v9, 0x1

    aget p0, p0, v9

    int-to-float v10, v8

    div-float/2addr p0, v10

    .line 739
    aget v10, p1, v5

    int-to-float v11, v8

    div-float/2addr v10, v11

    .line 740
    aget p1, p1, v9

    int-to-float v8, v8

    div-float/2addr p1, v8

    .line 741
    mul-float v6, v6, v1

    .line 742
    neg-float v8, v1

    mul-float v8, v8, v4

    .line 743
    mul-float v1, v1, v4

    .line 744
    nop

    .line 747
    sget-object v4, Lwq/facemask/EncoderMaskOverlay;->warp:[F

    aput v6, v4, v5

    .line 748
    aput v1, v4, v9

    .line 749
    const/4 v5, 0x0

    aput v5, v4, v0

    .line 750
    aput v8, v4, v3

    .line 751
    const/4 v0, 0x4

    aput v6, v4, v0

    .line 752
    const/4 v0, 0x5

    aput v5, v4, v0

    .line 753
    mul-float v0, v6, v10

    mul-float v8, v8, p1

    add-float/2addr v0, v8

    sub-float/2addr v7, v0

    const/4 v0, 0x6

    aput v7, v4, v0

    .line 754
    mul-float v1, v1, v10

    mul-float v6, v6, p1

    add-float/2addr v1, v6

    sub-float/2addr p0, v1

    const/4 p1, 0x7

    aput p0, v4, p1

    .line 755
    const/16 p0, 0x8

    aput v2, v4, p0

    .line 756
    return-void
.end method

.method public static stats()Ljava/lang/String;
    .registers 9

    .line 562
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

    .line 563
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->cameraAllowed:Z

    if-eqz v1, :cond_1b

    const-string v1, ""

    goto :goto_1d

    :cond_1b
    const-string v1, " camera=off"

    :goto_1d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 564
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

    .line 565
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

    .line 566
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

    .line 562
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 567
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    const-string v2, "ms"

    if-lez v1, :cond_9c

    .line 568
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

    .line 570
    :cond_9c
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastDrawMs:I

    if-lez v1, :cond_bd

    .line 571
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

    .line 573
    :cond_bd
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sget-wide v5, Lwq/facemask/EncoderMaskOverlay;->statsStartMs:J

    sub-long/2addr v3, v5

    .line 574
    const-wide/16 v5, 0x3e8

    cmp-long v1, v3, v5

    if-lez v1, :cond_f5

    .line 575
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

    .line 576
    const-string v1, " drawHz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v7, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    mul-long v7, v7, v5

    div-long/2addr v7, v3

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 575
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 578
    :cond_f5
    invoke-static {}, Lwq/facemask/AudioSync;->leadMs()I

    move-result v1

    .line 579
    if-ltz v1, :cond_116

    .line 580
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

    .line 582
    :cond_116
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_137

    .line 583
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

    .line 585
    :cond_137
    return-object v0
.end method

.method private static unbindTextureUnit0([I)V
    .registers 3

    .line 694
    const/4 v0, 0x1

    aget v0, p0, v0

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 695
    const/4 v0, 0x0

    aget p0, p0, v0

    invoke-static {p0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 696
    return-void
.end method

.method private static upload(Ljava/nio/ByteBuffer;)V
    .registers 12

    .line 699
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v0

    .line 701
    const/4 v1, 0x0

    :try_start_5
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    .line 702
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v2, 0xde1

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 703
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    if-nez v1, :cond_2b

    .line 704
    const/16 v2, 0xde1

    const/4 v3, 0x0

    const/16 v4, 0x1908

    .line 705
    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    const/4 v7, 0x0

    const/16 v8, 0x1908

    const/16 v9, 0x1401

    .line 704
    move v5, v6

    move-object v10, p0

    invoke-static/range {v2 .. v10}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 706
    const/4 p0, 0x1

    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 707
    goto :goto_3c

    .line 708
    :cond_2b
    const/16 v1, 0xde1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 709
    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    const/16 v7, 0x1908

    const/16 v8, 0x1401

    .line 708
    move v5, v6

    move-object v9, p0

    invoke-static/range {v1 .. v9}, Landroid/opengl/GLES20;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V
    :try_end_3b
    .catchall {:try_start_5 .. :try_end_3b} :catchall_40

    .line 711
    nop

    .line 712
    :goto_3c
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 714
    return-void

    .line 711
    :catchall_40
    move-exception p0

    .line 712
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 713
    throw p0
.end method
