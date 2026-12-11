.class public Lcom/igrs/opengl/filter/TextureFilter;
.super Lcom/igrs/opengl/filter/AFilter;
.source "TextureFilter.java"


# instance fields
.field private final fFrame:[I

.field private final fTexture:[I

.field private h:I

.field private final mBeautyFilter:Lcom/igrs/opengl/filter/Beauty;

.field mCameraTexture:[I

.field private final mFilter:Lcom/igrs/opengl/filter/OesFilter;

.field private final mGroupFilter:Lcom/igrs/opengl/filter/GroupFilter;

.field private mSurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private viewH:I

.field private viewW:I

.field private w:I

.field private x:I

.field private y:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 31
    invoke-direct {p0}, Lcom/igrs/opengl/filter/AFilter;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->viewW:I

    .line 22
    iput v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->viewH:I

    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 24
    iput-object v1, p0, Lcom/igrs/opengl/filter/TextureFilter;->fFrame:[I

    new-array v1, v0, [I

    .line 25
    iput-object v1, p0, Lcom/igrs/opengl/filter/TextureFilter;->fTexture:[I

    new-array v0, v0, [I

    .line 81
    iput-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mCameraTexture:[I

    const/16 v0, 0x140

    .line 94
    iput v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->w:I

    const/16 v0, 0xf0

    iput v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->h:I

    .line 32
    new-instance v0, Lcom/igrs/opengl/filter/OesFilter;

    invoke-direct {v0}, Lcom/igrs/opengl/filter/OesFilter;-><init>()V

    iput-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mFilter:Lcom/igrs/opengl/filter/OesFilter;

    .line 33
    new-instance v0, Lcom/igrs/opengl/filter/GroupFilter;

    invoke-direct {v0}, Lcom/igrs/opengl/filter/GroupFilter;-><init>()V

    iput-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mGroupFilter:Lcom/igrs/opengl/filter/GroupFilter;

    .line 34
    new-instance v1, Lcom/igrs/opengl/filter/Beauty;

    invoke-direct {v1}, Lcom/igrs/opengl/filter/Beauty;-><init>()V

    iput-object v1, p0, Lcom/igrs/opengl/filter/TextureFilter;->mBeautyFilter:Lcom/igrs/opengl/filter/Beauty;

    const/4 v2, 0x3

    .line 35
    invoke-virtual {v1, v2}, Lcom/igrs/opengl/filter/Beauty;->setFlag(I)V

    .line 36
    invoke-virtual {v0, v1}, Lcom/igrs/opengl/filter/GroupFilter;->addFilter(Lcom/igrs/opengl/filter/AFilter;)V

    return-void
.end method

.method private deleteFrameBuffer()V
    .locals 3

    .line 133
    iget-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->fFrame:[I

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    .line 134
    iget-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->fTexture:[I

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    return-void
.end method


# virtual methods
.method public adjustCodecSize(II)V
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mFilter:Lcom/igrs/opengl/filter/OesFilter;

    invoke-virtual {v0, p1, p2}, Lcom/igrs/opengl/filter/OesFilter;->setSize(II)V

    .line 129
    iget-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mGroupFilter:Lcom/igrs/opengl/filter/GroupFilter;

    invoke-virtual {v0, p1, p2}, Lcom/igrs/opengl/filter/GroupFilter;->setSize(II)V

    return-void
.end method

.method public draw()V
    .locals 7

    const/16 v0, 0xb71

    .line 51
    :try_start_0
    invoke-static {v0}, Landroid/opengl/GLES20;->glIsEnabled(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 53
    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 55
    :cond_0
    iget-object v2, p0, Lcom/igrs/opengl/filter/TextureFilter;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v2, :cond_1

    .line 56
    invoke-virtual {v2}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 59
    :cond_1
    iget-object v2, p0, Lcom/igrs/opengl/filter/TextureFilter;->fFrame:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    const v4, 0x8d40

    invoke-static {v4, v2}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 60
    iget-object v2, p0, Lcom/igrs/opengl/filter/TextureFilter;->fTexture:[I

    aget v2, v2, v3

    const v5, 0x8ce0

    const/16 v6, 0xde1

    invoke-static {v4, v5, v6, v2, v3}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 63
    iget-object v2, p0, Lcom/igrs/opengl/filter/TextureFilter;->fFrame:[I

    aget v2, v2, v3

    iget-object v4, p0, Lcom/igrs/opengl/filter/TextureFilter;->fTexture:[I

    aget v4, v4, v3

    invoke-static {v2, v4}, Lcom/igrs/opengl/util/EasyGlUtils;->bindFrameTexture(II)V

    .line 64
    iget v2, p0, Lcom/igrs/opengl/filter/TextureFilter;->x:I

    iget v4, p0, Lcom/igrs/opengl/filter/TextureFilter;->y:I

    iget v5, p0, Lcom/igrs/opengl/filter/TextureFilter;->w:I

    iget v6, p0, Lcom/igrs/opengl/filter/TextureFilter;->h:I

    invoke-static {v2, v4, v5, v6}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 65
    iget-object v2, p0, Lcom/igrs/opengl/filter/TextureFilter;->mFilter:Lcom/igrs/opengl/filter/OesFilter;

    invoke-virtual {v2}, Lcom/igrs/opengl/filter/OesFilter;->draw()V

    .line 66
    invoke-static {}, Lcom/igrs/opengl/util/EasyGlUtils;->unBindFrameBuffer()V

    if-eqz v1, :cond_2

    .line 68
    invoke-static {v0}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 70
    :cond_2
    iget-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mGroupFilter:Lcom/igrs/opengl/filter/GroupFilter;

    iget-object v1, p0, Lcom/igrs/opengl/filter/TextureFilter;->fTexture:[I

    aget v1, v1, v3

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/filter/GroupFilter;->setTextureId(I)V

    .line 71
    iget-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mGroupFilter:Lcom/igrs/opengl/filter/GroupFilter;

    invoke-virtual {v0}, Lcom/igrs/opengl/filter/GroupFilter;->draw()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 75
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    return-void

    .line 79
    :goto_1
    throw v0
.end method

.method public getOutputTexture()I
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mGroupFilter:Lcom/igrs/opengl/filter/GroupFilter;

    invoke-virtual {v0}, Lcom/igrs/opengl/filter/GroupFilter;->getOutputTexture()I

    move-result v0

    return v0
.end method

.method public getTexture()Landroid/graphics/SurfaceTexture;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    return-object v0
.end method

.method protected onCreate()V
    .locals 3

    .line 84
    iget-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mFilter:Lcom/igrs/opengl/filter/OesFilter;

    invoke-virtual {v0}, Lcom/igrs/opengl/filter/OesFilter;->create()V

    .line 85
    iget-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mGroupFilter:Lcom/igrs/opengl/filter/GroupFilter;

    invoke-virtual {v0}, Lcom/igrs/opengl/filter/GroupFilter;->create()V

    .line 86
    iget-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mBeautyFilter:Lcom/igrs/opengl/filter/Beauty;

    invoke-virtual {v0}, Lcom/igrs/opengl/filter/Beauty;->create()V

    .line 89
    iget-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mCameraTexture:[I

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 90
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lcom/igrs/opengl/filter/TextureFilter;->mCameraTexture:[I

    aget v1, v1, v2

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 91
    iget-object v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->mFilter:Lcom/igrs/opengl/filter/OesFilter;

    iget-object v1, p0, Lcom/igrs/opengl/filter/TextureFilter;->mCameraTexture:[I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/filter/OesFilter;->setTextureId(I)V

    return-void
.end method

.method protected onSizeChanged(II)V
    .locals 9

    .line 111
    iget v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->viewW:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->viewH:I

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    .line 112
    iput v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->x:I

    .line 113
    iput v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->y:I

    .line 114
    iput p1, p0, Lcom/igrs/opengl/filter/TextureFilter;->w:I

    .line 115
    iput p2, p0, Lcom/igrs/opengl/filter/TextureFilter;->h:I

    .line 116
    iput p1, p0, Lcom/igrs/opengl/filter/TextureFilter;->viewW:I

    .line 117
    iput p2, p0, Lcom/igrs/opengl/filter/TextureFilter;->viewH:I

    .line 118
    iget-object v1, p0, Lcom/igrs/opengl/filter/TextureFilter;->mFilter:Lcom/igrs/opengl/filter/OesFilter;

    invoke-virtual {v1, p1, p2}, Lcom/igrs/opengl/filter/OesFilter;->setSize(II)V

    .line 119
    iget-object v1, p0, Lcom/igrs/opengl/filter/TextureFilter;->mGroupFilter:Lcom/igrs/opengl/filter/GroupFilter;

    invoke-virtual {v1, p1, p2}, Lcom/igrs/opengl/filter/GroupFilter;->setSize(II)V

    .line 121
    invoke-direct {p0}, Lcom/igrs/opengl/filter/TextureFilter;->deleteFrameBuffer()V

    const/4 v1, 0x1

    .line 122
    iget-object v2, p0, Lcom/igrs/opengl/filter/TextureFilter;->fFrame:[I

    invoke-static {v1, v2, v0}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    const/4 v3, 0x1

    .line 123
    iget-object v4, p0, Lcom/igrs/opengl/filter/TextureFilter;->fTexture:[I

    const/4 v5, 0x0

    const/16 v6, 0x1908

    move v7, p1

    move v8, p2

    invoke-static/range {v3 .. v8}, Lcom/igrs/opengl/util/EasyGlUtils;->genTexturesWithParameter(I[IIIII)V

    :cond_1
    return-void
.end method

.method public setPreviewSize(II)V
    .locals 5

    .line 96
    iget v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->viewW:I

    int-to-float v1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v1, v2

    iget v3, p0, Lcom/igrs/opengl/filter/TextureFilter;->viewH:I

    int-to-float v4, v3

    div-float/2addr v1, v4

    int-to-float v4, p1

    mul-float/2addr v4, v2

    int-to-float v2, p2

    div-float/2addr v4, v2

    cmpl-float v1, v1, v4

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 97
    iput v2, p0, Lcom/igrs/opengl/filter/TextureFilter;->x:I

    .line 98
    iput v2, p0, Lcom/igrs/opengl/filter/TextureFilter;->y:I

    .line 99
    iput v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->w:I

    .line 100
    iput v3, p0, Lcom/igrs/opengl/filter/TextureFilter;->h:I

    goto :goto_0

    :cond_0
    mul-int/lit8 v1, v3, 0x1

    mul-int/2addr v1, p1

    .line 102
    div-int/2addr v1, p2

    sub-int/2addr v0, v1

    .line 103
    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/igrs/opengl/filter/TextureFilter;->x:I

    .line 104
    iput v2, p0, Lcom/igrs/opengl/filter/TextureFilter;->y:I

    .line 105
    iput v1, p0, Lcom/igrs/opengl/filter/TextureFilter;->w:I

    .line 106
    iput v3, p0, Lcom/igrs/opengl/filter/TextureFilter;->h:I

    :goto_0
    return-void
.end method
