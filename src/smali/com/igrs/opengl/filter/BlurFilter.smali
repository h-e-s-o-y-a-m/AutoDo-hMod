.class public Lcom/igrs/opengl/filter/BlurFilter;
.super Lcom/igrs/opengl/filter/AFilter;
.source "BlurFilter.java"


# instance fields
.field private aPositionHandle:I

.field private aTextureCoordHandle:I

.field private blurRadius:I

.field private blurRadiusHandle:I

.field private final bos:[I

.field fragmentShader:Ljava/lang/String;

.field private final frameBuffers:[I

.field private gaussianWeightsBuffer:Ljava/nio/FloatBuffer;

.field private gaussianWeightsHandle:I

.field private heightOfsetHandle:I

.field private scaleHeight:I

.field private scaleWidth:I

.field private sigma:D

.field private final textures:[I

.field private uTextureSamplerHandle:I

.field vertexShader:Ljava/lang/String;

.field private widthOfsetHandle:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 67
    invoke-direct {p0}, Lcom/igrs/opengl/filter/AFilter;-><init>()V

    const-string v0, "attribute vec4 aPosition;\nattribute vec2 aTexCoord;\nvarying vec2 vTexCoord;\nvoid main() {\n    vTexCoord = vec2(aTexCoord.x,1.0 - aTexCoord.y);\n    gl_Position = aPosition;\n}"

    .line 21
    iput-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->vertexShader:Ljava/lang/String;

    const-string v0, "varying highp vec2 vTexCoord;\nuniform sampler2D sTexture;\nuniform highp float widthOfset;\nuniform highp float heightOfset;\nuniform highp float gaussianWeights[961];\nuniform highp int blurRadius;\nvoid main() {\n    if(blurRadius == 0){\n        gl_FragColor = texture2D(sTexture,vTexCoord);\n    }else{\n        highp vec2 offset = vec2(widthOfset,heightOfset);\n        highp vec4 sum = vec4(0.0);\n        highp int x = 0;\n        for (int i = -blurRadius; i <= blurRadius; i++) {\n            for (int j = -blurRadius; j <= blurRadius; j++) {\n                highp float weight = gaussianWeights[x];\n                sum += (texture2D(sTexture, vTexCoord+offset*vec2(i,j))*weight);\n                x++;\n            }\n        }\n        gl_FragColor = vec4((sum.rgb - vec3(0.2)), sum.w);\n    }\n}"

    .line 28
    iput-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->fragmentShader:Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 61
    iput-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->bos:[I

    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 63
    iput-object v1, p0, Lcom/igrs/opengl/filter/BlurFilter;->frameBuffers:[I

    new-array v0, v0, [I

    .line 64
    iput-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->textures:[I

    const-wide/high16 v0, 0x4020000000000000L    # 8.0

    .line 179
    iput-wide v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->sigma:D

    const/4 v0, 0x3

    .line 180
    iput v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->blurRadius:I

    return-void
.end method


# virtual methods
.method public draw()V
    .locals 12

    .line 198
    iget-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->frameBuffers:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const v2, 0x8d40

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 199
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->scaleWidth:I

    iget v3, p0, Lcom/igrs/opengl/filter/BlurFilter;->scaleHeight:I

    invoke-static {v1, v1, v0, v3}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 200
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->mProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const v0, 0x84c0

    .line 201
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 202
    invoke-virtual {p0}, Lcom/igrs/opengl/filter/BlurFilter;->getTextureId()I

    move-result v0

    const/16 v3, 0xde1

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 203
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->uTextureSamplerHandle:I

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 205
    iget-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->bos:[I

    aget v0, v0, v1

    const v4, 0x8892

    invoke-static {v4, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 206
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->aPositionHandle:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 207
    iget v5, p0, Lcom/igrs/opengl/filter/BlurFilter;->aPositionHandle:I

    const/4 v6, 0x3

    const/16 v7, 0x1406

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    .line 209
    iget-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->bos:[I

    const/4 v5, 0x1

    aget v0, v0, v5

    invoke-static {v4, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 210
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->aTextureCoordHandle:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 211
    iget v6, p0, Lcom/igrs/opengl/filter/BlurFilter;->aTextureCoordHandle:I

    const/4 v7, 0x2

    const/16 v8, 0x1406

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    .line 213
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->widthOfsetHandle:I

    iget v6, p0, Lcom/igrs/opengl/filter/BlurFilter;->scaleWidth:I

    int-to-float v6, v6

    const/high16 v7, 0x3f800000    # 1.0f

    div-float v6, v7, v6

    invoke-static {v0, v6}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 214
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->heightOfsetHandle:I

    iget v6, p0, Lcom/igrs/opengl/filter/BlurFilter;->scaleHeight:I

    int-to-float v6, v6

    div-float/2addr v7, v6

    invoke-static {v0, v7}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 215
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->blurRadiusHandle:I

    iget v6, p0, Lcom/igrs/opengl/filter/BlurFilter;->blurRadius:I

    invoke-static {v0, v6}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 217
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->blurRadius:I

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v5

    .line 218
    iget v5, p0, Lcom/igrs/opengl/filter/BlurFilter;->gaussianWeightsHandle:I

    mul-int/2addr v0, v0

    iget-object v6, p0, Lcom/igrs/opengl/filter/BlurFilter;->gaussianWeightsBuffer:Ljava/nio/FloatBuffer;

    invoke-static {v5, v0, v6}, Landroid/opengl/GLES20;->glUniform1fv(IILjava/nio/FloatBuffer;)V

    const/4 v0, 0x5

    const/4 v5, 0x4

    .line 219
    invoke-static {v0, v1, v5}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 221
    invoke-static {v4, v1}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 222
    invoke-static {v3, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 223
    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    return-void
.end method

.method public gaussianWeights()V
    .locals 19

    move-object/from16 v0, p0

    .line 130
    iget v1, v0, Lcom/igrs/opengl/filter/BlurFilter;->blurRadius:I

    if-nez v1, :cond_0

    return-void

    .line 133
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 136
    iget v3, v0, Lcom/igrs/opengl/filter/BlurFilter;->blurRadius:I

    mul-int/lit8 v4, v3, 0x2

    add-int/lit8 v4, v4, 0x1

    .line 137
    iget-wide v5, v0, Lcom/igrs/opengl/filter/BlurFilter;->sigma:D

    const-wide/16 v7, 0x0

    cmpl-double v5, v5, v7

    if-nez v5, :cond_1

    add-int/lit8 v5, v4, -0x1

    int-to-float v5, v5

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v5, v6

    const v6, 0x3e99999a    # 0.3f

    mul-float/2addr v5, v6

    const v6, 0x3f4ccccd    # 0.8f

    add-float/2addr v5, v6

    float-to-double v5, v5

    .line 138
    iput-wide v5, v0, Lcom/igrs/opengl/filter/BlurFilter;->sigma:D

    :cond_1
    mul-int/2addr v4, v4

    .line 140
    new-array v5, v4, [F

    neg-int v3, v3

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 141
    :goto_0
    iget v9, v0, Lcom/igrs/opengl/filter/BlurFilter;->blurRadius:I

    if-gt v3, v9, :cond_3

    neg-int v9, v9

    .line 142
    :goto_1
    iget v10, v0, Lcom/igrs/opengl/filter/BlurFilter;->blurRadius:I

    if-gt v9, v10, :cond_2

    mul-int v10, v3, v3

    mul-int v11, v9, v9

    add-int/2addr v10, v11

    .line 144
    iget-wide v11, v0, Lcom/igrs/opengl/filter/BlurFilter;->sigma:D

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v11

    const-wide v15, 0x3ff921fb54442d18L    # 1.5707963267948966

    mul-double/2addr v11, v15

    neg-int v10, v10

    move/from16 v16, v7

    int-to-double v6, v10

    move-wide/from16 v17, v1

    iget-wide v1, v0, Lcom/igrs/opengl/filter/BlurFilter;->sigma:D

    invoke-static {v1, v2, v13, v14}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    mul-double/2addr v1, v13

    div-double/2addr v6, v1

    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    mul-double/2addr v11, v1

    double-to-float v1, v11

    .line 145
    aput v1, v5, v8

    add-float v7, v16, v1

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v1, v17

    goto :goto_1

    :cond_2
    move-wide/from16 v17, v1

    move/from16 v16, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    move-wide/from16 v17, v1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v4, :cond_4

    .line 151
    aget v2, v5, v1

    div-float/2addr v2, v7

    aput v2, v5, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    mul-int/lit8 v4, v4, 0x4

    .line 153
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 154
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 155
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v1

    .line 156
    invoke-virtual {v1, v5}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    iput-object v1, v0, Lcom/igrs/opengl/filter/BlurFilter;->gaussianWeightsBuffer:Ljava/nio/FloatBuffer;

    const/4 v2, 0x0

    .line 157
    invoke-virtual {v1, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 158
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "time = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long v2, v2, v17

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "=================="

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public getOutputTexture()I
    .locals 2

    .line 228
    iget-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->textures:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method protected onCreate()V
    .locals 7

    .line 71
    iget-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->vertexShader:Ljava/lang/String;

    iget-object v1, p0, Lcom/igrs/opengl/filter/BlurFilter;->fragmentShader:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/igrs/opengl/filter/BlurFilter;->createProgram(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->mProgram:I

    const-string v1, "aPosition"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->aPositionHandle:I

    .line 74
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->mProgram:I

    const-string v1, "sTexture"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->uTextureSamplerHandle:I

    .line 75
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->mProgram:I

    const-string v1, "aTexCoord"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->aTextureCoordHandle:I

    .line 77
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->mProgram:I

    const-string v1, "widthOfset"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->widthOfsetHandle:I

    .line 78
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->mProgram:I

    const-string v1, "heightOfset"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->heightOfsetHandle:I

    .line 79
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->mProgram:I

    const-string v1, "gaussianWeights"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->gaussianWeightsHandle:I

    .line 80
    iget v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->mProgram:I

    const-string v1, "blurRadius"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->blurRadiusHandle:I

    const/16 v0, 0xc

    new-array v0, v0, [F

    .line 81
    fill-array-data v0, :array_0

    const/16 v1, 0x8

    new-array v1, v1, [F

    .line 88
    fill-array-data v1, :array_1

    const/16 v2, 0x30

    .line 94
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 95
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 96
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v3

    .line 97
    invoke-virtual {v3, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    const/4 v3, 0x0

    .line 98
    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    const/16 v4, 0x20

    .line 101
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 102
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 103
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v5

    .line 104
    invoke-virtual {v5, v1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    .line 105
    invoke-virtual {v1, v3}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v5, 0x2

    .line 107
    iget-object v6, p0, Lcom/igrs/opengl/filter/BlurFilter;->bos:[I

    invoke-static {v5, v6, v3}, Landroid/opengl/GLES20;->glGenBuffers(I[II)V

    .line 108
    iget-object v5, p0, Lcom/igrs/opengl/filter/BlurFilter;->bos:[I

    aget v5, v5, v3

    const v6, 0x8892

    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    const v5, 0x88e4

    .line 109
    invoke-static {v6, v2, v0, v5}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    .line 110
    iget-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->bos:[I

    const/4 v2, 0x1

    aget v0, v0, v2

    invoke-static {v6, v0}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 111
    invoke-static {v6, v4, v1, v5}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    .line 112
    invoke-static {v6, v3}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 113
    iget-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->textures:[I

    array-length v1, v0

    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 115
    iget-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->textures:[I

    aget v0, v0, v3

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v0, 0x2801

    const v2, 0x46180400    # 9729.0f

    .line 116
    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v0, 0x2800

    .line 117
    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v0, 0x2802

    const v2, 0x812f

    .line 118
    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2803

    .line 119
    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 121
    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 123
    iget-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->frameBuffers:[I

    array-length v1, v0

    invoke-static {v1, v0, v3}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 124
    invoke-virtual {p0}, Lcom/igrs/opengl/filter/BlurFilter;->gaussianWeights()V

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        0x0
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data
.end method

.method protected onSetExpandData()V
    .locals 0

    return-void
.end method

.method protected onSizeChanged(II)V
    .locals 1

    int-to-float p1, p1

    const v0, 0x3cf5c28f    # 0.03f

    mul-float/2addr p1, v0

    float-to-int p1, p1

    int-to-float p2, p2

    mul-float/2addr p2, v0

    float-to-int p2, p2

    .line 175
    invoke-virtual {p0, p1, p2}, Lcom/igrs/opengl/filter/BlurFilter;->setScaleSize(II)V

    return-void
.end method

.method public setBlurRadius(I)V
    .locals 0

    .line 162
    iput p1, p0, Lcom/igrs/opengl/filter/BlurFilter;->blurRadius:I

    return-void
.end method

.method public setScaleSize(II)V
    .locals 13

    .line 183
    iput p1, p0, Lcom/igrs/opengl/filter/BlurFilter;->scaleWidth:I

    .line 184
    iput p2, p0, Lcom/igrs/opengl/filter/BlurFilter;->scaleHeight:I

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "2 setScaleSize ->width:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/igrs/opengl/filter/BlurFilter;->scaleWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " scaleHeight:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/opengl/filter/BlurFilter;->scaleHeight:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "qf"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    iget-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->frameBuffers:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const v2, 0x8d40

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 187
    iget-object v0, p0, Lcom/igrs/opengl/filter/BlurFilter;->textures:[I

    aget v0, v0, v1

    const/16 v3, 0xde1

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v4, 0xde1

    const/4 v5, 0x0

    const/16 v6, 0x1908

    const/4 v9, 0x0

    const/16 v10, 0x1908

    const/16 v11, 0x1401

    const/4 v12, 0x0

    move v7, p1

    move v8, p2

    .line 188
    invoke-static/range {v4 .. v12}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 189
    iget-object p1, p0, Lcom/igrs/opengl/filter/BlurFilter;->textures:[I

    aget p1, p1, v1

    const p2, 0x8ce0

    invoke-static {v2, p2, v3, p1, v1}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 190
    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 191
    invoke-virtual {p0}, Lcom/igrs/opengl/filter/BlurFilter;->gaussianWeights()V

    return-void
.end method

.method public setSigma(D)V
    .locals 0

    .line 167
    iput-wide p1, p0, Lcom/igrs/opengl/filter/BlurFilter;->sigma:D

    return-void
.end method
