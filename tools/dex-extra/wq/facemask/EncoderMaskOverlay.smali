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

.field private static final LOOKAHEAD_MS:J = 0x12L

.field private static final VERTEX:Ljava/lang/String; = "attribute vec2 aPos;\nattribute vec2 aUv;\nvarying vec2 vUv;\nvoid main() {\n  vUv = aUv;\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

.field private static aPos:I

.field private static aUv:I

.field private static volatile drawnFrames:J

.field private static volatile emptyPoses:J

.field private static enabled:Z

.field private static volatile error:Ljava/lang/String;

.field private static volatile generation:I

.field private static volatile lastRenderMs:I

.field private static program:I

.field private static quad:Ljava/nio/FloatBuffer;

.field private static ready:Ljava/nio/ByteBuffer;

.field private static readyAlpha:F

.field private static readyVersion:I

.field private static volatile renderedPoses:J

.field private static texAllocated:Z

.field private static texSize:I

.field private static texture:I

.field private static uAlpha:I

.field private static uTex:I

.field private static uploadedAlpha:F

.field private static uploadedVersion:I

.field private static uvs:Ljava/nio/FloatBuffer;

.field private static videoH:I

.field private static videoW:I

.field private static worker:Lwq/facemask/EncoderMaskOverlay$Worker;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 28
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    .line 55
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 67
    const/4 v0, -0x1

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 79
    sput v0, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 80
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    return-void
.end method

.method static synthetic access$0()Ljava/lang/Object;
    .registers 1

    .line 28
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1()I
    .registers 1

    .line 56
    sget v0, Lwq/facemask/EncoderMaskOverlay;->generation:I

    return v0
.end method

.method static synthetic access$2(Ljava/nio/ByteBuffer;IF)V
    .registers 3

    .line 416
    invoke-static {p0, p1, p2}, Lwq/facemask/EncoderMaskOverlay;->publish(Ljava/nio/ByteBuffer;IF)V

    return-void
.end method

.method static synthetic access$3(J)V
    .registers 2

    .line 75
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    return-void
.end method

.method static synthetic access$4(I)V
    .registers 1

    .line 76
    sput p0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return-void
.end method

.method static synthetic access$5(J)V
    .registers 2

    .line 74
    sput-wide p0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    return-void
.end method

.method static synthetic access$6()I
    .registers 1

    .line 76
    sget v0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    return v0
.end method

.method static synthetic access$7(Ljava/lang/String;)V
    .registers 1

    .line 55
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$8()Ljava/lang/String;
    .registers 1

    .line 55
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    return-object v0
.end method

.method private static bindTextureUnit0()[I
    .registers 3

    .line 327
    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 328
    const v1, 0x84e0

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 329
    const v1, 0x84c0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 330
    const v1, 0x8069

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 331
    return-object v0
.end method

.method private static compile(ILjava/lang/String;)I
    .registers 4

    .line 313
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    .line 314
    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 315
    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 316
    const/4 p1, 0x1

    new-array p1, p1, [I

    .line 317
    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 318
    aget p1, p1, v1

    if-nez p1, :cond_32

    .line 319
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

    .line 320
    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 321
    return v1

    .line 323
    :cond_32
    return p0
.end method

.method public static configure(IILjava/lang/String;Z)V
    .registers 9

    .line 90
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->release()V

    .line 91
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->resetStats()V

    .line 92
    const-string v0, ""

    sput-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 93
    sput p0, Lwq/facemask/EncoderMaskOverlay;->videoW:I

    .line 94
    sput p1, Lwq/facemask/EncoderMaskOverlay;->videoH:I

    .line 95
    const/4 v0, 0x0

    if-lez p0, :cond_fe

    if-lez p1, :cond_fe

    if-eqz p2, :cond_fe

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1d

    goto/16 :goto_fe

    .line 103
    :cond_1d
    sub-int v1, p0, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    div-int/lit8 v2, p0, 0x32

    const/4 v3, 0x4

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const-string v3, "overlay: "

    const-string v4, "x"

    if-le v1, v2, :cond_5e

    .line 104
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "non-square "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 105
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 106
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 107
    return-void

    .line 113
    :cond_5e
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    div-int/lit8 v1, v1, 0x8

    mul-int/lit8 v1, v1, 0x8

    const/16 v2, 0x100

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v2, 0x1c0

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    sput v1, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    .line 115
    :try_start_76
    invoke-static {p3}, Lwq/facemask/EncoderMaskOverlay;->initGl(Z)V
    :try_end_79
    .catchall {:try_start_76 .. :try_end_79} :catchall_d7

    .line 116
    nop

    .line 122
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v1, :cond_d4

    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-nez v1, :cond_83

    goto :goto_d4

    .line 126
    :cond_83
    const/4 v0, 0x1

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 127
    sget v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    add-int/2addr v1, v0

    sput v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 128
    new-instance v2, Lwq/facemask/EncoderMaskOverlay$Worker;

    sget v3, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    invoke-direct {v2, p2, v3, v1}, Lwq/facemask/EncoderMaskOverlay$Worker;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 129
    const-string p2, "facemask-overlay"

    invoke-virtual {v2, p2}, Lwq/facemask/EncoderMaskOverlay$Worker;->setName(Ljava/lang/String;)V

    .line 130
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {p2, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->setDaemon(Z)V

    .line 131
    sget-object p2, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    invoke-virtual {p2}, Lwq/facemask/EncoderMaskOverlay$Worker;->start()V

    .line 132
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

    .line 133
    const-string p1, " mirror="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 132
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 134
    return-void

    .line 123
    :cond_d4
    :goto_d4
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 124
    return-void

    .line 116
    :catchall_d7
    move-exception p0

    .line 117
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "gl "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 118
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 119
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 120
    return-void

    .line 96
    :cond_fe
    :goto_fe
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 97
    return-void
.end method

.method private static draw(F)V
    .registers 23

    .line 358
    const/16 v0, 0x8

    new-array v1, v0, [I

    .line 359
    const v0, 0x8b8d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 360
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v3

    .line 361
    const v0, 0x8894

    const/4 v4, 0x2

    invoke-static {v0, v1, v4}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 362
    const v0, 0x80c9

    const/4 v5, 0x3

    invoke-static {v0, v1, v5}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 363
    const v0, 0x80c8

    const/4 v6, 0x4

    invoke-static {v0, v1, v6}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 364
    const v0, 0x80cb

    const/4 v7, 0x5

    invoke-static {v0, v1, v7}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 365
    const v0, 0x80ca

    const/4 v8, 0x6

    invoke-static {v0, v1, v8}, Landroid/opengl/GLES20;->glGetIntegerv(I[II)V

    .line 366
    const/16 v9, 0xbe2

    invoke-static {v9}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v10

    .line 367
    const/16 v11, 0xb71

    invoke-static {v11}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v12

    .line 368
    const/16 v13, 0xc11

    invoke-static {v13}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v14

    .line 369
    const/16 v15, 0xb44

    invoke-static {v15}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v8

    .line 370
    const/16 v5, 0xb90

    invoke-static {v5}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v4

    .line 373
    const v6, 0x8892

    :try_start_53
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 374
    invoke-static {v11}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 375
    invoke-static {v13}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 376
    invoke-static {v15}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 377
    invoke-static {v5}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 378
    invoke-static {v9}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 379
    nop

    .line 380
    nop

    .line 379
    const/16 v0, 0x303

    const/16 v5, 0x302

    const/4 v15, 0x1

    invoke-static {v5, v0, v15, v0}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 381
    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v5, 0xde1

    invoke-static {v5, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 382
    sget v0, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 383
    sget v0, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    move/from16 v5, p0

    invoke-static {v0, v5}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 384
    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 386
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/FloatBuffer;

    .line 387
    sget v16, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    const/16 v17, 0x2

    const/16 v18, 0x1406

    const/16 v19, 0x0

    const/16 v20, 0x0

    sget-object v21, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    invoke-static/range {v16 .. v21}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 388
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 389
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->uvs:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v0

    check-cast v0, Ljava/nio/FloatBuffer;

    .line 390
    sget v16, Lwq/facemask/EncoderMaskOverlay;->aUv:I

    const/16 v17, 0x2

    const/16 v18, 0x1406

    const/16 v19, 0x0

    const/16 v20, 0x0

    sget-object v21, Lwq/facemask/EncoderMaskOverlay;->uvs:Ljava/nio/FloatBuffer;

    invoke-static/range {v16 .. v21}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 391
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aUv:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 392
    const/4 v5, 0x4

    invoke-static {v7, v2, v5}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 393
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 394
    sget v0, Lwq/facemask/EncoderMaskOverlay;->aUv:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V
    :try_end_cd
    .catchall {:try_start_53 .. :try_end_cd} :catchall_fe

    .line 395
    nop

    .line 396
    const/4 v5, 0x2

    aget v0, v1, v5

    invoke-static {v6, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 397
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 398
    aget v0, v1, v2

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 399
    const/4 v2, 0x3

    aget v0, v1, v2

    const/4 v2, 0x4

    aget v2, v1, v2

    aget v3, v1, v7

    const/4 v5, 0x6

    aget v1, v1, v5

    invoke-static {v0, v2, v3, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 400
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 401
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 402
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 403
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 404
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 406
    return-void

    .line 395
    :catchall_fe
    move-exception v0

    .line 396
    const/4 v5, 0x2

    aget v5, v1, v5

    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 397
    invoke-static {v3}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 398
    aget v2, v1, v2

    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 399
    const/4 v2, 0x3

    aget v2, v1, v2

    const/4 v3, 0x4

    aget v3, v1, v3

    aget v5, v1, v7

    const/4 v6, 0x6

    aget v1, v1, v6

    invoke-static {v2, v3, v5, v1}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 400
    invoke-static {v9, v10}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 401
    invoke-static {v11, v12}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 402
    invoke-static {v13, v14}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 403
    const/16 v1, 0xb44

    invoke-static {v1, v8}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 404
    const/16 v1, 0xb90

    invoke-static {v1, v4}, Lwq/facemask/EncoderMaskOverlay;->setEnabled(IZ)V

    .line 405
    throw v0
.end method

.method private static floatBuffer([F)Ljava/nio/FloatBuffer;
    .registers 3

    .line 304
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 305
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 304
    nop

    .line 306
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 307
    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 308
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/FloatBuffer;

    .line 309
    return-object v0
.end method

.method private static initGl(Z)V
    .registers 8

    .line 262
    const v0, 0x8b31

    const-string v1, "attribute vec2 aPos;\nattribute vec2 aUv;\nvarying vec2 vUv;\nvoid main() {\n  vUv = aUv;\n  gl_Position = vec4(aPos, 0.0, 1.0);\n}\n"

    invoke-static {v0, v1}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v0

    .line 263
    const v1, 0x8b30

    const-string v2, "precision mediump float;\nuniform sampler2D uTex;\nuniform float uAlpha;\nvarying vec2 vUv;\nvoid main() {\n  vec4 c = texture2D(uTex, vUv);\n  gl_FragColor = vec4(c.rgb, c.a * uAlpha);\n}\n"

    invoke-static {v1, v2}, Lwq/facemask/EncoderMaskOverlay;->compile(ILjava/lang/String;)I

    move-result v1

    .line 264
    if-eqz v0, :cond_ee

    if-eqz v1, :cond_ee

    .line 267
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    sput v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 268
    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 269
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 270
    sget v2, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 271
    const/4 v2, 0x1

    new-array v3, v2, [I

    .line 272
    sget v4, Lwq/facemask/EncoderMaskOverlay;->program:I

    const v5, 0x8b82

    const/4 v6, 0x0

    invoke-static {v4, v5, v3, v6}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 273
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 274
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 275
    aget v0, v3, v6

    if-eqz v0, :cond_cc

    .line 281
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "aPos"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->aPos:I

    .line 282
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "aUv"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->aUv:I

    .line 283
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uTex"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uTex:I

    .line 284
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    const-string v1, "uAlpha"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->uAlpha:I

    .line 286
    new-array v0, v2, [I

    .line 287
    invoke-static {v2, v0, v6}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 288
    aget v0, v0, v6

    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 289
    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 290
    const/16 v0, 0x2801

    const/16 v3, 0x2601

    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 291
    const/16 v0, 0x2800

    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 292
    const/16 v0, 0x2802

    const v3, 0x812f

    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 293
    const/16 v0, 0x2803

    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 294
    invoke-static {v1, v6}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 296
    const/16 v0, 0x8

    new-array v1, v0, [F

    fill-array-data v1, :array_f6

    invoke-static {v1}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 297
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    if-eqz p0, :cond_a6

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_a7

    :cond_a6
    const/4 v4, 0x0

    .line 298
    :goto_a7
    if-eqz p0, :cond_ab

    const/4 p0, 0x0

    goto :goto_ad

    :cond_ab
    const/high16 p0, 0x3f800000    # 1.0f

    .line 300
    :goto_ad
    new-array v0, v0, [F

    aput v4, v0, v6

    aput v1, v0, v2

    const/4 v2, 0x2

    aput p0, v0, v2

    const/4 v2, 0x3

    aput v1, v0, v2

    const/4 v1, 0x4

    aput v4, v0, v1

    const/4 v1, 0x5

    aput v3, v0, v1

    const/4 v1, 0x6

    aput p0, v0, v1

    const/4 p0, 0x7

    aput v3, v0, p0

    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->floatBuffer([F)Ljava/nio/FloatBuffer;

    move-result-object p0

    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->uvs:Ljava/nio/FloatBuffer;

    .line 301
    return-void

    .line 276
    :cond_cc
    sget p0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {p0}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object p0

    .line 277
    sget v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 278
    sput v6, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 279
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

    .line 265
    :cond_ee
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "shader compile failed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :array_f6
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

    .line 244
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    return v0
.end method

.method public static isReady()Z
    .registers 6

    .line 230
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_a

    .line 231
    return v2

    .line 238
    :cond_a
    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    cmp-long v5, v0, v3

    if-nez v5, :cond_25

    sget-wide v0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    cmp-long v5, v0, v3

    if-lez v5, :cond_25

    .line 239
    invoke-static {}, Lwq/facemask/MaskPose;->drawablePublished()I

    move-result v0

    if-nez v0, :cond_25

    .line 240
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_25

    .line 238
    return v2

    :cond_25
    const/4 v0, 0x0

    return v0
.end method

.method public static onFrame()V
    .registers 6

    .line 138
    sget-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    if-eqz v0, :cond_a0

    sget v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-nez v0, :cond_a

    goto/16 :goto_a0

    .line 141
    :cond_a
    nop

    .line 142
    nop

    .line 143
    nop

    .line 144
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 145
    :try_start_10
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_21

    .line 146
    nop

    .line 147
    sget v4, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 148
    sget v5, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 149
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 150
    sput v2, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    move v2, v4

    goto :goto_23

    .line 145
    :cond_21
    const/4 v5, 0x0

    move-object v1, v3

    .line 144
    :goto_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_10 .. :try_end_24} :catchall_9d

    .line 153
    const/4 v0, 0x0

    if-eqz v1, :cond_5c

    sget v3, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-eq v2, v3, :cond_5c

    .line 155
    :try_start_2b
    invoke-static {v1}, Lwq/facemask/EncoderMaskOverlay;->upload(Ljava/nio/ByteBuffer;)V

    .line 156
    sput v2, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 157
    sput v5, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F
    :try_end_32
    .catchall {:try_start_2b .. :try_end_32} :catchall_33

    .line 158
    goto :goto_5c

    :catchall_33
    move-exception v1

    .line 159
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "upload "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 160
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "overlay: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 161
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 162
    return-void

    .line 165
    :cond_5c
    :goto_5c
    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    if-ltz v1, :cond_9c

    sget v1, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    const v2, 0x3b449ba6    # 0.003f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_9c

    .line 167
    :try_start_69
    invoke-static {v1}, Lwq/facemask/EncoderMaskOverlay;->draw(F)V

    .line 168
    sget-wide v1, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J
    :try_end_73
    .catchall {:try_start_69 .. :try_end_73} :catchall_74

    .line 169
    goto :goto_9c

    :catchall_74
    move-exception v1

    .line 170
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "draw "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    .line 171
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "overlay: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lwq/facemask/Diag;->log(Ljava/lang/String;)V

    .line 172
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 175
    :cond_9c
    :goto_9c
    return-void

    .line 144
    :catchall_9d
    move-exception v1

    :try_start_9e
    monitor-exit v0
    :try_end_9f
    .catchall {:try_start_9e .. :try_end_9f} :catchall_9d

    throw v1

    .line 139
    :cond_a0
    :goto_a0
    return-void
.end method

.method private static publish(Ljava/nio/ByteBuffer;IF)V
    .registers 4

    .line 417
    sget-object v0, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 418
    :try_start_3
    sput-object p0, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 419
    sput p1, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 420
    sput p2, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 421
    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 417
    monitor-exit v0

    .line 423
    return-void

    .line 417
    :catchall_e
    move-exception p0

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw p0
.end method

.method public static release()V
    .registers 6

    .line 179
    const/4 v0, 0x0

    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->enabled:Z

    .line 180
    sget v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    sput v1, Lwq/facemask/EncoderMaskOverlay;->generation:I

    .line 181
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 182
    const/4 v3, 0x0

    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->worker:Lwq/facemask/EncoderMaskOverlay$Worker;

    .line 183
    if-eqz v1, :cond_24

    .line 184
    invoke-static {v1, v0}, Lwq/facemask/EncoderMaskOverlay$Worker;->access$0(Lwq/facemask/EncoderMaskOverlay$Worker;Z)V

    .line 185
    invoke-virtual {v1}, Lwq/facemask/EncoderMaskOverlay$Worker;->interrupt()V

    .line 187
    const-wide/16 v4, 0x320

    :try_start_18
    invoke-virtual {v1, v4, v5}, Lwq/facemask/EncoderMaskOverlay$Worker;->join(J)V
    :try_end_1b
    .catch Ljava/lang/InterruptedException; {:try_start_18 .. :try_end_1b} :catch_1c

    .line 188
    goto :goto_24

    :catch_1c
    move-exception v1

    .line 189
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 192
    :cond_24
    :goto_24
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 193
    :try_start_27
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->ready:Ljava/nio/ByteBuffer;

    .line 194
    const/4 v4, -0x1

    sput v4, Lwq/facemask/EncoderMaskOverlay;->readyVersion:I

    .line 195
    const/4 v5, 0x0

    sput v5, Lwq/facemask/EncoderMaskOverlay;->readyAlpha:F

    .line 192
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_27 .. :try_end_30} :catchall_54

    .line 197
    sput v4, Lwq/facemask/EncoderMaskOverlay;->uploadedVersion:I

    .line 198
    sput v5, Lwq/facemask/EncoderMaskOverlay;->uploadedAlpha:F

    .line 200
    :try_start_34
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    if-eqz v1, :cond_3f

    .line 201
    new-array v4, v2, [I

    aput v1, v4, v0

    invoke-static {v2, v4, v0}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 203
    :cond_3f
    sget v1, Lwq/facemask/EncoderMaskOverlay;->program:I

    if-eqz v1, :cond_49

    .line 204
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V
    :try_end_46
    .catchall {:try_start_34 .. :try_end_46} :catchall_47

    goto :goto_48

    .line 206
    :catchall_47
    move-exception v1

    :goto_48
    nop

    .line 208
    :cond_49
    sput v0, Lwq/facemask/EncoderMaskOverlay;->texture:I

    .line 209
    sput v0, Lwq/facemask/EncoderMaskOverlay;->program:I

    .line 210
    sput-boolean v0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 211
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->quad:Ljava/nio/FloatBuffer;

    .line 212
    sput-object v3, Lwq/facemask/EncoderMaskOverlay;->uvs:Ljava/nio/FloatBuffer;

    .line 213
    return-void

    .line 192
    :catchall_54
    move-exception v0

    :try_start_55
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_54

    throw v0
.end method

.method public static resetStats()V
    .registers 2

    .line 217
    const-wide/16 v0, 0x0

    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    .line 218
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    .line 219
    sput-wide v0, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    .line 220
    const/4 v0, 0x0

    sput v0, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    .line 221
    return-void
.end method

.method private static setEnabled(IZ)V
    .registers 2

    .line 409
    if-eqz p1, :cond_6

    .line 410
    invoke-static {p0}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 411
    goto :goto_9

    .line 412
    :cond_6
    invoke-static {p0}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 414
    :goto_9
    return-void
.end method

.method public static stats()Ljava/lang/String;
    .registers 3

    .line 248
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

    .line 249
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

    .line 250
    const-string v1, " poses="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lwq/facemask/EncoderMaskOverlay;->renderedPoses:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " empty="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lwq/facemask/EncoderMaskOverlay;->emptyPoses:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 251
    const-string v1, " frames="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lwq/facemask/EncoderMaskOverlay;->drawnFrames:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 248
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 252
    sget v1, Lwq/facemask/EncoderMaskOverlay;->lastRenderMs:I

    if-lez v1, :cond_83

    .line 253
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

    const-string v1, "ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 255
    :cond_83
    sget-object v1, Lwq/facemask/EncoderMaskOverlay;->error:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_a4

    .line 256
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

    .line 258
    :cond_a4
    return-object v0
.end method

.method private static unbindTextureUnit0([I)V
    .registers 3

    .line 335
    const/4 v0, 0x1

    aget v0, p0, v0

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 336
    const/4 v0, 0x0

    aget p0, p0, v0

    invoke-static {p0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 337
    return-void
.end method

.method private static upload(Ljava/nio/ByteBuffer;)V
    .registers 12

    .line 340
    invoke-static {}, Lwq/facemask/EncoderMaskOverlay;->bindTextureUnit0()[I

    move-result-object v0

    .line 342
    const/4 v1, 0x0

    :try_start_5
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    .line 343
    sget v1, Lwq/facemask/EncoderMaskOverlay;->texture:I

    const/16 v2, 0xde1

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 344
    sget-boolean v1, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    if-nez v1, :cond_2b

    .line 345
    const/16 v2, 0xde1

    const/4 v3, 0x0

    const/16 v4, 0x1908

    .line 346
    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    const/4 v7, 0x0

    const/16 v8, 0x1908

    const/16 v9, 0x1401

    .line 345
    move v5, v6

    move-object v10, p0

    invoke-static/range {v2 .. v10}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 347
    const/4 p0, 0x1

    sput-boolean p0, Lwq/facemask/EncoderMaskOverlay;->texAllocated:Z

    .line 348
    goto :goto_3c

    .line 349
    :cond_2b
    const/16 v1, 0xde1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 350
    sget v6, Lwq/facemask/EncoderMaskOverlay;->texSize:I

    const/16 v7, 0x1908

    const/16 v8, 0x1401

    .line 349
    move v5, v6

    move-object v9, p0

    invoke-static/range {v1 .. v9}, Landroid/opengl/GLES20;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V
    :try_end_3b
    .catchall {:try_start_5 .. :try_end_3b} :catchall_40

    .line 352
    nop

    .line 353
    :goto_3c
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 355
    return-void

    .line 352
    :catchall_40
    move-exception p0

    .line 353
    invoke-static {v0}, Lwq/facemask/EncoderMaskOverlay;->unbindTextureUnit0([I)V

    .line 354
    throw p0
.end method
