.class public abstract Lcom/igrs/opengl/filter/AFilter;
.super Ljava/lang/Object;
.source "AFilter.java"


# static fields
.field public static DEBUG:Z = true

.field public static final OM:[F

.field private static final TAG:Ljava/lang/String; = "Filter"


# instance fields
.field private location_lock:Ljava/lang/Object;

.field protected mFlag:I

.field protected mHCoord:I

.field protected mHMatrix:I

.field protected mHPosition:I

.field protected mHTexture:I

.field protected mProgram:I

.field protected mTexBuffer:Ljava/nio/FloatBuffer;

.field protected mVerBuffer:Ljava/nio/FloatBuffer;

.field private matrix:[F

.field private textureId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    invoke-static {}, Lcom/igrs/opengl/util/MatrixUtils;->getOriginalMatrix()[F

    move-result-object v0

    sput-object v0, Lcom/igrs/opengl/filter/AFilter;->OM:[F

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput v0, p0, Lcom/igrs/opengl/filter/AFilter;->mFlag:I

    .line 62
    sget-object v1, Lcom/igrs/opengl/filter/AFilter;->OM:[F

    const/16 v2, 0x10

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/opengl/filter/AFilter;->matrix:[F

    .line 64
    iput v0, p0, Lcom/igrs/opengl/filter/AFilter;->textureId:I

    .line 161
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/igrs/opengl/filter/AFilter;->location_lock:Ljava/lang/Object;

    const/16 v1, 0x20

    .line 67
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 68
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 69
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v2

    iput-object v2, p0, Lcom/igrs/opengl/filter/AFilter;->mVerBuffer:Ljava/nio/FloatBuffer;

    const/16 v3, 0x8

    new-array v4, v3, [F

    .line 71
    fill-array-data v4, :array_0

    .line 77
    invoke-virtual {v2, v4}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 78
    iget-object v2, p0, Lcom/igrs/opengl/filter/AFilter;->mVerBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v2, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 79
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 80
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 81
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/opengl/filter/AFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    new-array v2, v3, [F

    .line 83
    fill-array-data v2, :array_1

    .line 89
    invoke-virtual {v1, v2}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 90
    iget-object v1, p0, Lcom/igrs/opengl/filter/AFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-void

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private checkEGLError()V
    .locals 4

    .line 246
    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result v0

    if-nez v0, :cond_1

    .line 252
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v0

    const/16 v1, 0x3000

    if-ne v0, v1, :cond_0

    return-void

    .line 254
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RsVideoShowView->checkEGLError->EGL error:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 255
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ": EGL14 error: 0x"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 248
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RsVideoShowView->checkEGLError->: glError 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 249
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "RsVideoShowView->checkEGLError->GLES20 error:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 250
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static glError(ILjava/lang/Object;)V
    .locals 2

    .line 198
    sget-boolean v0, Lcom/igrs/opengl/filter/AFilter;->DEBUG:Z

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "glError:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "---"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Filter"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static uCreateGlProgram(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    const v0, 0x8b31

    .line 205
    invoke-static {v0, p0}, Lcom/igrs/opengl/filter/AFilter;->uLoadShader(ILjava/lang/String;)I

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const v1, 0x8b30

    .line 207
    invoke-static {v1, p1}, Lcom/igrs/opengl/filter/AFilter;->uLoadShader(ILjava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    return v0

    .line 209
    :cond_1
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v1

    if-eqz v1, :cond_2

    .line 211
    invoke-static {v1, p0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 212
    invoke-static {v1, p1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 213
    invoke-static {v1}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    const/4 p0, 0x1

    new-array p1, p0, [I

    const v2, 0x8b82

    .line 215
    invoke-static {v1, v2, p1, v0}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    aget p1, p1, v0

    if-eq p1, p0, :cond_2

    .line 217
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Could not link program:"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/igrs/opengl/filter/AFilter;->glError(ILjava/lang/Object;)V

    .line 218
    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    return v0
.end method

.method public static uLoadShader(ILjava/lang/String;)I
    .locals 4

    .line 229
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result v0

    if-eqz v0, :cond_0

    .line 231
    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 232
    invoke-static {v0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    const/4 p1, 0x1

    new-array v1, p1, [I

    const v2, 0x8b81

    const/4 v3, 0x0

    .line 234
    invoke-static {v0, v2, v1, v3}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    aget v1, v1, v3

    if-nez v1, :cond_0

    .line 236
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not compile shader:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/igrs/opengl/filter/AFilter;->glError(ILjava/lang/Object;)V

    .line 237
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "GLES20 Error:"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/igrs/opengl/filter/AFilter;->glError(ILjava/lang/Object;)V

    .line 238
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    move v0, v3

    :cond_0
    return v0
.end method


# virtual methods
.method public final create()V
    .locals 0

    .line 94
    invoke-virtual {p0}, Lcom/igrs/opengl/filter/AFilter;->onCreate()V

    return-void
.end method

.method protected final createProgram(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 155
    invoke-static {p1, p2}, Lcom/igrs/opengl/filter/AFilter;->uCreateGlProgram(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/igrs/opengl/filter/AFilter;->mProgram:I

    const-string p2, "vPosition"

    .line 156
    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/igrs/opengl/filter/AFilter;->mHPosition:I

    .line 157
    iget p1, p0, Lcom/igrs/opengl/filter/AFilter;->mProgram:I

    const-string p2, "vCoord"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/igrs/opengl/filter/AFilter;->mHCoord:I

    .line 158
    iget p1, p0, Lcom/igrs/opengl/filter/AFilter;->mProgram:I

    const-string p2, "vMatrix"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/igrs/opengl/filter/AFilter;->mHMatrix:I

    .line 159
    iget p1, p0, Lcom/igrs/opengl/filter/AFilter;->mProgram:I

    const-string p2, "vTexture"

    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/igrs/opengl/filter/AFilter;->mHTexture:I

    return-void
.end method

.method public draw()V
    .locals 1

    .line 103
    :try_start_0
    iget v0, p0, Lcom/igrs/opengl/filter/AFilter;->mProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 104
    invoke-virtual {p0}, Lcom/igrs/opengl/filter/AFilter;->onSetExpandData()V

    .line 105
    invoke-virtual {p0}, Lcom/igrs/opengl/filter/AFilter;->onBindTexture()V

    .line 106
    invoke-virtual {p0}, Lcom/igrs/opengl/filter/AFilter;->onDraw()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 108
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public getFlag()I
    .locals 1

    .line 140
    iget v0, p0, Lcom/igrs/opengl/filter/AFilter;->mFlag:I

    return v0
.end method

.method public getMatrix()[F
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/igrs/opengl/filter/AFilter;->matrix:[F

    return-object v0
.end method

.method public getOutputTexture()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public final getTextureId()I
    .locals 1

    .line 128
    iget v0, p0, Lcom/igrs/opengl/filter/AFilter;->textureId:I

    return v0
.end method

.method protected onBindTexture()V
    .locals 2

    const v0, 0x84c0

    .line 114
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const/16 v0, 0xde1

    .line 115
    invoke-virtual {p0}, Lcom/igrs/opengl/filter/AFilter;->getTextureId()I

    move-result v1

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 116
    iget v0, p0, Lcom/igrs/opengl/filter/AFilter;->mHTexture:I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    return-void
.end method

.method protected abstract onCreate()V
.end method

.method protected onDraw()V
    .locals 8

    .line 174
    iget-object v0, p0, Lcom/igrs/opengl/filter/AFilter;->location_lock:Ljava/lang/Object;

    monitor-enter v0

    .line 175
    :try_start_0
    iget v1, p0, Lcom/igrs/opengl/filter/AFilter;->mHPosition:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 176
    invoke-direct {p0}, Lcom/igrs/opengl/filter/AFilter;->checkEGLError()V

    .line 177
    iget v2, p0, Lcom/igrs/opengl/filter/AFilter;->mHPosition:I

    const/4 v3, 0x2

    const/16 v4, 0x1406

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/igrs/opengl/filter/AFilter;->mVerBuffer:Ljava/nio/FloatBuffer;

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 178
    invoke-direct {p0}, Lcom/igrs/opengl/filter/AFilter;->checkEGLError()V

    .line 179
    iget v1, p0, Lcom/igrs/opengl/filter/AFilter;->mHCoord:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 180
    invoke-direct {p0}, Lcom/igrs/opengl/filter/AFilter;->checkEGLError()V

    .line 181
    iget v2, p0, Lcom/igrs/opengl/filter/AFilter;->mHCoord:I

    const/4 v3, 0x2

    const/16 v4, 0x1406

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/igrs/opengl/filter/AFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 182
    invoke-direct {p0}, Lcom/igrs/opengl/filter/AFilter;->checkEGLError()V

    const/4 v1, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x5

    .line 183
    invoke-static {v3, v1, v2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 184
    invoke-direct {p0}, Lcom/igrs/opengl/filter/AFilter;->checkEGLError()V

    .line 185
    iget v1, p0, Lcom/igrs/opengl/filter/AFilter;->mHPosition:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 186
    iget v1, p0, Lcom/igrs/opengl/filter/AFilter;->mHCoord:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 187
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method protected onSetExpandData()V
    .locals 4

    .line 194
    iget v0, p0, Lcom/igrs/opengl/filter/AFilter;->mHMatrix:I

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/igrs/opengl/filter/AFilter;->matrix:[F

    const/4 v3, 0x1

    invoke-static {v0, v3, v1, v2, v1}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    return-void
.end method

.method protected abstract onSizeChanged(II)V
.end method

.method public setCoordMatrix(Ljava/nio/FloatBuffer;)V
    .locals 2

    .line 163
    iget-object v0, p0, Lcom/igrs/opengl/filter/AFilter;->location_lock:Ljava/lang/Object;

    monitor-enter v0

    .line 164
    :try_start_0
    iget-object v1, p0, Lcom/igrs/opengl/filter/AFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v1}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 165
    iget-object v1, p0, Lcom/igrs/opengl/filter/AFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/FloatBuffer;->put(Ljava/nio/FloatBuffer;)Ljava/nio/FloatBuffer;

    .line 166
    iget-object p1, p0, Lcom/igrs/opengl/filter/AFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 167
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setFlag(I)V
    .locals 0

    .line 136
    iput p1, p0, Lcom/igrs/opengl/filter/AFilter;->mFlag:I

    return-void
.end method

.method public setMatrix([F)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/igrs/opengl/filter/AFilter;->matrix:[F

    return-void
.end method

.method public setRotationDegree(I)V
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/igrs/opengl/filter/AFilter;->matrix:[F

    int-to-float p1, p1

    invoke-static {v0, p1}, Lcom/igrs/opengl/util/MatrixUtils;->rotate([FF)[F

    return-void
.end method

.method public final setSize(II)V
    .locals 0

    .line 98
    invoke-virtual {p0, p1, p2}, Lcom/igrs/opengl/filter/AFilter;->onSizeChanged(II)V

    return-void
.end method

.method public final setTextureId(I)V
    .locals 0

    .line 132
    iput p1, p0, Lcom/igrs/opengl/filter/AFilter;->textureId:I

    return-void
.end method
