.class public Lcom/igrs/opengl/filter/PicFilter;
.super Lcom/igrs/opengl/filter/AFilter;
.source "PicFilter.java"


# instance fields
.field private coord:[F

.field private decoderCallback:Lcom/igrs/medialib/DecoderCallback;

.field fragmentShaderSource:Ljava/lang/String;

.field private mBuffer:Ljava/nio/ByteBuffer;

.field public pHeight:I

.field public pWidth:I

.field vertexShaderSource:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 53
    invoke-direct {p0}, Lcom/igrs/opengl/filter/AFilter;-><init>()V

    const/16 v0, 0x1e0

    .line 25
    iput v0, p0, Lcom/igrs/opengl/filter/PicFilter;->pWidth:I

    const/16 v1, 0x280

    .line 26
    iput v1, p0, Lcom/igrs/opengl/filter/PicFilter;->pHeight:I

    mul-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x4

    .line 28
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/opengl/filter/PicFilter;->mBuffer:Ljava/nio/ByteBuffer;

    const-string v0, "attribute vec4 vPosition;\nattribute vec2 vCoord;\nuniform mat4 vMatrix;\n\nvarying vec2 textureCoordinate;\n\nvoid main(){\n    gl_Position = vMatrix*vPosition;\n    textureCoordinate = vCoord;\n}"

    .line 32
    iput-object v0, p0, Lcom/igrs/opengl/filter/PicFilter;->vertexShaderSource:Ljava/lang/String;

    const-string v0, "precision mediump float;\nvarying vec2 textureCoordinate;\nuniform sampler2D vTexture;\nvoid main() {\n    gl_FragColor = texture2D( vTexture, textureCoordinate );\n}"

    .line 44
    iput-object v0, p0, Lcom/igrs/opengl/filter/PicFilter;->fragmentShaderSource:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public draw()V
    .locals 10

    :try_start_0
    const-string v0, "PicFilter onDrawFrame-----screenshot------"

    .line 96
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 97
    iget-object v0, p0, Lcom/igrs/opengl/filter/PicFilter;->mBuffer:Ljava/nio/ByteBuffer;

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 99
    iget v0, p0, Lcom/igrs/opengl/filter/PicFilter;->pWidth:I

    iget v1, p0, Lcom/igrs/opengl/filter/PicFilter;->pHeight:I

    const/4 v2, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/opengl/GLES20;->glViewport(IIII)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 101
    iget v5, p0, Lcom/igrs/opengl/filter/PicFilter;->pWidth:I

    iget v6, p0, Lcom/igrs/opengl/filter/PicFilter;->pHeight:I

    const/16 v7, 0x1908

    const/16 v8, 0x1401

    iget-object v9, p0, Lcom/igrs/opengl/filter/PicFilter;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-static/range {v3 .. v9}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    .line 102
    iget-object v0, p0, Lcom/igrs/opengl/filter/PicFilter;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 103
    iget v0, p0, Lcom/igrs/opengl/filter/PicFilter;->pWidth:I

    iget v1, p0, Lcom/igrs/opengl/filter/PicFilter;->pHeight:I

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 104
    iget-object v1, p0, Lcom/igrs/opengl/filter/PicFilter;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 105
    iget-object v1, p0, Lcom/igrs/opengl/filter/PicFilter;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v1, :cond_0

    .line 106
    invoke-virtual {v1, v2, v0}, Lcom/igrs/medialib/DecoderCallback;->setOnFrameAvailableListener(ILandroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 109
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/igrs/opengl/filter/PicFilter;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 113
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    .line 116
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catch_2
    move-exception v0

    .line 120
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_0
    return-void

    .line 122
    :goto_1
    throw v0
.end method

.method protected onCreate()V
    .locals 2

    .line 58
    iget-object v0, p0, Lcom/igrs/opengl/filter/PicFilter;->vertexShaderSource:Ljava/lang/String;

    iget-object v1, p0, Lcom/igrs/opengl/filter/PicFilter;->fragmentShaderSource:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/igrs/opengl/filter/PicFilter;->createProgram(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onSizeChanged(II)V
    .locals 0

    return-void
.end method

.method public setDecoderCallback(Lcom/igrs/medialib/DecoderCallback;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/igrs/opengl/filter/PicFilter;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    return-void
.end method

.method public setLocalViewMirror(Z)V
    .locals 2

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PicFilter-----setLocalViewMirror:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const/16 v0, 0x8

    if-eqz p1, :cond_0

    new-array p1, v0, [F

    .line 73
    fill-array-data p1, :array_0

    iput-object p1, p0, Lcom/igrs/opengl/filter/PicFilter;->coord:[F

    goto :goto_0

    :cond_0
    new-array p1, v0, [F

    .line 80
    fill-array-data p1, :array_1

    iput-object p1, p0, Lcom/igrs/opengl/filter/PicFilter;->coord:[F

    .line 87
    :goto_0
    iget-object p1, p0, Lcom/igrs/opengl/filter/PicFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p1}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 88
    iget-object p1, p0, Lcom/igrs/opengl/filter/PicFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    iget-object v0, p0, Lcom/igrs/opengl/filter/PicFilter;->coord:[F

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 89
    iget-object p1, p0, Lcom/igrs/opengl/filter/PicFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-void

    :array_0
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

    :array_1
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method
