.class public Lcom/igrs/opengl/util/GlesUtil;
.super Ljava/lang/Object;
.source "GlesUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bindFrameRender(IIII)V
    .locals 2

    const v0, 0x8d40

    .line 226
    invoke-static {v0, p0}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    const p0, 0x8d41

    .line 227
    invoke-static {p0, p1}, Landroid/opengl/GLES30;->glBindRenderbuffer(II)V

    const v1, 0x81a5

    .line 228
    invoke-static {p0, v1, p2, p3}, Landroid/opengl/GLES30;->glRenderbufferStorage(IIII)V

    const p2, 0x8d00

    .line 229
    invoke-static {v0, p2, p0, p1}, Landroid/opengl/GLES30;->glFramebufferRenderbuffer(IIII)V

    const/4 p1, 0x0

    .line 230
    invoke-static {p0, p1}, Landroid/opengl/GLES30;->glBindRenderbuffer(II)V

    .line 231
    invoke-static {v0, p1}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    return-void
.end method

.method public static bindFrameTexture(II)V
    .locals 3

    const v0, 0x8d40

    .line 217
    invoke-static {v0, p0}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    const/16 p0, 0xde1

    .line 218
    invoke-static {p0, p1}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const v1, 0x8ce0

    const/4 v2, 0x0

    .line 219
    invoke-static {v0, v1, p0, p1, v2}, Landroid/opengl/GLES30;->glFramebufferTexture2D(IIIII)V

    .line 220
    invoke-static {p0, v2}, Landroid/opengl/GLES30;->glBindTexture(II)V

    .line 221
    invoke-static {v0, v2}, Landroid/opengl/GLES30;->glBindFramebuffer(II)V

    .line 222
    invoke-static {}, Lcom/igrs/opengl/util/GlesUtil;->checkError()V

    return-void
.end method

.method public static checkError()V
    .locals 2

    .line 68
    invoke-static {}, Landroid/opengl/GLES30;->glGetError()I

    move-result v0

    if-eqz v0, :cond_0

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "createOutputTexture: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/opengl/GLES30;->glGetError()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static checkFrameBufferError()V
    .locals 4

    const v0, 0x8d40

    .line 60
    invoke-static {v0}, Landroid/opengl/GLES30;->glCheckFramebufferStatus(I)I

    move-result v0

    const v1, 0x8cd5

    if-ne v0, v1, :cond_0

    return-void

    .line 62
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "checkFrameBuffer error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 63
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "status:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", hex:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static createCameraTexture()I
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 126
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    aget v0, v1, v2

    const v3, 0x8d65

    .line 127
    invoke-static {v3, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v0, 0x2801

    const v4, 0x46180400    # 9729.0f

    .line 128
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v0, 0x2800

    .line 129
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v0, 0x2802

    const v4, 0x812f

    .line 130
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 v0, 0x2803

    .line 131
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 132
    invoke-static {v3, v2}, Landroid/opengl/GLES30;->glBindTexture(II)V

    aget v0, v1, v2

    return v0
.end method

.method public static createFrameBuffer()I
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 91
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES30;->glGenFramebuffers(I[II)V

    .line 92
    invoke-static {}, Lcom/igrs/opengl/util/GlesUtil;->checkError()V

    aget v0, v1, v2

    return v0
.end method

.method public static createFrameTexture(II)I
    .locals 13

    const/4 v0, -0x1

    if-lez p0, :cond_2

    if-gtz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    new-array v2, v1, [I

    const/4 v3, 0x0

    .line 155
    invoke-static {v1, v2, v3}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    aget v1, v2, v3

    if-nez v1, :cond_1

    const-string p0, "createFrameTexture: glGenTextures is 0"

    .line 157
    invoke-static {p0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return v0

    :cond_1
    const/16 v0, 0xde1

    .line 161
    invoke-static {v0, v1}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v4, 0xde1

    const/4 v5, 0x0

    const/16 v6, 0x1908

    const/4 v9, 0x0

    const/16 v10, 0x1908

    const/16 v11, 0x1401

    const/4 v12, 0x0

    move v7, p0

    move v8, p1

    .line 163
    invoke-static/range {v4 .. v12}, Landroid/opengl/GLES30;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    const/16 p0, 0x2802

    const p1, 0x812f

    .line 165
    invoke-static {v0, p0, p1}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 p0, 0x2803

    .line 167
    invoke-static {v0, p0, p1}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 p0, 0x2801

    const/16 p1, 0x2600

    .line 169
    invoke-static {v0, p0, p1}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    const/16 p0, 0x2800

    .line 171
    invoke-static {v0, p0, p1}, Landroid/opengl/GLES30;->glTexParameteri(III)V

    .line 172
    invoke-static {}, Lcom/igrs/opengl/util/GlesUtil;->checkError()V

    aget p0, v2, v3

    return p0

    :cond_2
    :goto_0
    const-string p0, "createOutputTexture: width or height is 0"

    .line 151
    invoke-static {p0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return v0
.end method

.method public static createImageTexture(Landroid/graphics/Bitmap;)I
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 104
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    new-array v2, v1, [I

    .line 108
    invoke-static {v1, v2, v0}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    aget v1, v2, v0

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/16 v3, 0xde1

    .line 113
    invoke-static {v3, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v1, 0x2801

    const v4, 0x46180400    # 9729.0f

    .line 116
    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v1, 0x2800

    .line 117
    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v1, 0x2802

    const v4, 0x812f

    .line 118
    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v1, 0x2803

    .line 119
    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 120
    invoke-static {v3, v0, p0, v0}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    aget p0, v2, v0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method public static createPixelsBuffer(II)I
    .locals 1

    const/4 p0, 0x1

    new-array p1, p0, [I

    const/4 v0, 0x0

    .line 75
    invoke-static {p0, p1, v0}, Landroid/opengl/GLES30;->glGenBuffers(I[II)V

    .line 76
    invoke-static {}, Lcom/igrs/opengl/util/GlesUtil;->checkError()V

    aget p0, p1, v0

    return p0
.end method

.method public static createPixelsBuffers([III)V
    .locals 6

    .line 81
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/opengl/GLES30;->glGenBuffers(I[II)V

    move v0, v1

    .line 82
    :goto_0
    array-length v2, p0

    const v3, 0x88eb

    if-ge v0, v2, :cond_0

    .line 83
    aget v2, p0, v0

    invoke-static {v3, v2}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    mul-int v2, p1, p2

    mul-int/lit8 v2, v2, 0x4

    const/4 v4, 0x0

    const v5, 0x88e9

    .line 84
    invoke-static {v3, v2, v4, v5}, Landroid/opengl/GLES30;->glBufferData(IILjava/nio/Buffer;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 86
    :cond_0
    invoke-static {v3, v1}, Landroid/opengl/GLES30;->glBindBuffer(II)V

    return-void
.end method

.method public static createProgram(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    const v0, 0x8b31

    .line 25
    invoke-static {v0, p0}, Lcom/igrs/opengl/util/GlesUtil;->loadShader(ILjava/lang/String;)I

    move-result p0

    const v0, 0x8b30

    .line 26
    invoke-static {v0, p1}, Lcom/igrs/opengl/util/GlesUtil;->loadShader(ILjava/lang/String;)I

    move-result p1

    .line 27
    invoke-static {}, Landroid/opengl/GLES30;->glCreateProgram()I

    move-result v0

    .line 28
    invoke-static {v0, p0}, Landroid/opengl/GLES30;->glAttachShader(II)V

    .line 29
    invoke-static {v0, p1}, Landroid/opengl/GLES30;->glAttachShader(II)V

    .line 30
    invoke-static {v0}, Landroid/opengl/GLES30;->glLinkProgram(I)V

    const/4 v1, 0x1

    new-array v2, v1, [I

    const v3, 0x8b82

    const/4 v4, 0x0

    .line 32
    invoke-static {v0, v3, v2, v4}, Landroid/opengl/GLES30;->glGetProgramiv(II[II)V

    aget v2, v2, v4

    if-eq v2, v1, :cond_0

    const-string p0, "createProgam: link error"

    .line 34
    invoke-static {p0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 35
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "createProgam: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/opengl/GLES30;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 36
    invoke-static {v0}, Landroid/opengl/GLES30;->glDeleteProgram(I)V

    return v4

    .line 39
    :cond_0
    invoke-static {p0}, Landroid/opengl/GLES30;->glDeleteShader(I)V

    .line 40
    invoke-static {p1}, Landroid/opengl/GLES30;->glDeleteShader(I)V

    return v0
.end method

.method public static createRenderBuffer()I
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 98
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES30;->glGenRenderbuffers(I[II)V

    .line 99
    invoke-static {}, Lcom/igrs/opengl/util/GlesUtil;->checkError()V

    aget v0, v1, v2

    return v0
.end method

.method public static createTexture()I
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 139
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    const v0, 0x84c0

    .line 140
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    aget v0, v1, v2

    const v3, 0x8d65

    .line 141
    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v0, 0x2802

    const v4, 0x812f

    .line 142
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2803

    .line 143
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2801

    const/16 v4, 0x2600

    .line 144
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2800

    .line 145
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    aget v0, v1, v2

    return v0
.end method

.method public static loadBitmapTexture(Landroid/content/Context;I)I
    .locals 0

    .line 206
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_0

    const-string p0, "loadBitmapTexture:bitmap is null"

    .line 208
    invoke-static {p0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0

    .line 211
    :cond_0
    invoke-static {p0}, Lcom/igrs/opengl/util/GlesUtil;->loadBitmapTexture(Landroid/graphics/Bitmap;)I

    move-result p1

    .line 212
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    return p1
.end method

.method public static loadBitmapTexture(Landroid/graphics/Bitmap;)I
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 179
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES30;->glGenTextures(I[II)V

    aget v0, v1, v2

    if-eqz v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v3, 0xde1

    .line 186
    invoke-static {v3, v0}, Landroid/opengl/GLES30;->glBindTexture(II)V

    const/16 v0, 0x2801

    const/high16 v4, 0x46180000    # 9728.0f

    .line 188
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v0, 0x2800

    const v4, 0x46180400    # 9729.0f

    .line 190
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v0, 0x2802

    const v4, 0x47012f00    # 33071.0f

    .line 192
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    const/16 v0, 0x2803

    .line 194
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES30;->glTexParameterf(IIF)V

    if-eqz p0, :cond_1

    .line 197
    invoke-static {v3, v2, p0, v2}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 200
    :cond_1
    invoke-static {v3}, Landroid/opengl/GLES30;->glGenerateMipmap(I)V

    .line 201
    invoke-static {v3, v2}, Landroid/opengl/GLES30;->glBindTexture(II)V

    aget p0, v1, v2

    return p0

    .line 181
    :cond_2
    :goto_0
    invoke-static {}, Landroid/opengl/GLES30;->glGetError()I

    move-result p0

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "!!!!!!!!loadBitmapTexture: glGenTextures is 0, err="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0
.end method

.method public static loadShader(ILjava/lang/String;)I
    .locals 2

    .line 45
    invoke-static {p0}, Landroid/opengl/GLES30;->glCreateShader(I)I

    move-result p0

    .line 46
    invoke-static {p0, p1}, Landroid/opengl/GLES30;->glShaderSource(ILjava/lang/String;)V

    .line 47
    invoke-static {p0}, Landroid/opengl/GLES30;->glCompileShader(I)V

    const/4 p1, 0x1

    new-array p1, p1, [I

    const v0, 0x8b81

    const/4 v1, 0x0

    .line 49
    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES30;->glGetShaderiv(II[II)V

    aget p1, p1, v1

    if-nez p1, :cond_0

    const-string p1, "loadShader: compiler error"

    .line 51
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 52
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "loadShader: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/opengl/GLES30;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 53
    invoke-static {p0}, Landroid/opengl/GLES30;->glDeleteShader(I)V

    return v1

    :cond_0
    return p0
.end method
