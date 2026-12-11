.class public Lcom/igrs/opengl/filter/CameraFilter;
.super Lcom/igrs/opengl/filter/OesFilter;
.source "CameraFilter.java"


# instance fields
.field private final fboFrame:Lcom/igrs/opengl/util/FboFrame;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 26
    invoke-direct {p0}, Lcom/igrs/opengl/filter/OesFilter;-><init>()V

    .line 23
    new-instance v0, Lcom/igrs/opengl/util/FboFrame;

    invoke-direct {v0}, Lcom/igrs/opengl/util/FboFrame;-><init>()V

    iput-object v0, p0, Lcom/igrs/opengl/filter/CameraFilter;->fboFrame:Lcom/igrs/opengl/util/FboFrame;

    .line 27
    invoke-virtual {p0}, Lcom/igrs/opengl/filter/CameraFilter;->getMatrix()[F

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/igrs/opengl/util/MatrixUtils;->flip([FZZ)[F

    return-void
.end method


# virtual methods
.method public draw()V
    .locals 3

    const/16 v0, 0xb71

    .line 38
    invoke-static {v0}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 40
    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 42
    :cond_0
    iget-object v2, p0, Lcom/igrs/opengl/filter/CameraFilter;->fboFrame:Lcom/igrs/opengl/util/FboFrame;

    invoke-virtual {v2}, Lcom/igrs/opengl/util/FboFrame;->bindFrameTexture()V

    .line 43
    invoke-super {p0}, Lcom/igrs/opengl/filter/OesFilter;->draw()V

    .line 44
    iget-object v2, p0, Lcom/igrs/opengl/filter/CameraFilter;->fboFrame:Lcom/igrs/opengl/util/FboFrame;

    invoke-virtual {v2}, Lcom/igrs/opengl/util/FboFrame;->unBindFrameBuffer()V

    if-eqz v1, :cond_1

    .line 46
    invoke-static {v0}, Landroid/opengl/GLES20;->glEnable(I)V

    :cond_1
    return-void
.end method

.method public getOutputTexture()I
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/igrs/opengl/filter/CameraFilter;->fboFrame:Lcom/igrs/opengl/util/FboFrame;

    invoke-virtual {v0}, Lcom/igrs/opengl/util/FboFrame;->getTextureId()I

    move-result v0

    return v0
.end method

.method protected onSizeChanged(II)V
    .locals 1

    .line 32
    invoke-super {p0, p1, p2}, Lcom/igrs/opengl/filter/OesFilter;->onSizeChanged(II)V

    .line 33
    iget-object v0, p0, Lcom/igrs/opengl/filter/CameraFilter;->fboFrame:Lcom/igrs/opengl/util/FboFrame;

    invoke-virtual {v0, p1, p2}, Lcom/igrs/opengl/util/FboFrame;->initialize(II)V

    return-void
.end method

.method public setLocalViewRotation(ZI)V
    .locals 2

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CameraFilter->setLocalViewRotation-----flag:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const/16 v0, 0x8

    if-eqz p2, :cond_6

    const/4 v1, 0x1

    if-eq p2, v1, :cond_4

    const/4 v1, 0x2

    if-eq p2, v1, :cond_2

    const/4 v1, 0x3

    if-eq p2, v1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const-string p2, "\u53cd\u5411\u6a2a\u5c4f"

    .line 117
    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    new-array p1, v0, [F

    .line 119
    fill-array-data p1, :array_0

    goto :goto_0

    :cond_1
    new-array p1, v0, [F

    .line 126
    fill-array-data p1, :array_1

    goto :goto_0

    :cond_2
    const-string p2, "\u53cd\u5411\u7ad6\u5c4f"

    .line 98
    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    new-array p1, v0, [F

    .line 100
    fill-array-data p1, :array_2

    goto :goto_0

    :cond_3
    new-array p1, v0, [F

    .line 107
    fill-array-data p1, :array_3

    goto :goto_0

    :cond_4
    const-string p2, "\u8bbe\u7f6e\u6a2a\u5c4f"

    .line 79
    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    if-eqz p1, :cond_5

    new-array p1, v0, [F

    .line 81
    fill-array-data p1, :array_4

    goto :goto_0

    :cond_5
    new-array p1, v0, [F

    .line 88
    fill-array-data p1, :array_5

    goto :goto_0

    :cond_6
    const-string p2, "\u8bbe\u7f6e\u7ad6\u5c4f"

    .line 60
    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    if-eqz p1, :cond_7

    new-array p1, v0, [F

    .line 62
    fill-array-data p1, :array_6

    goto :goto_0

    :cond_7
    new-array p1, v0, [F

    .line 69
    fill-array-data p1, :array_7

    :goto_0
    if-eqz p1, :cond_8

    .line 139
    iget-object p2, p0, Lcom/igrs/opengl/filter/CameraFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p2}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 140
    iget-object p2, p0, Lcom/igrs/opengl/filter/CameraFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p2, p1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 141
    iget-object p1, p0, Lcom/igrs/opengl/filter/CameraFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    :cond_8
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_4
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_5
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_6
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

    :array_7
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
