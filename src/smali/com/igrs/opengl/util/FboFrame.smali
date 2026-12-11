.class public Lcom/igrs/opengl/util/FboFrame;
.super Ljava/lang/Object;
.source "FboFrame.java"


# instance fields
.field private final fFrame:[I

.field private final fTexture:[I

.field private final frameColors:[I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    new-array v1, v0, [I

    .line 17
    iput-object v1, p0, Lcom/igrs/opengl/util/FboFrame;->fFrame:[I

    new-array v1, v0, [I

    .line 18
    iput-object v1, p0, Lcom/igrs/opengl/util/FboFrame;->fTexture:[I

    new-array v0, v0, [I

    .line 19
    iput-object v0, p0, Lcom/igrs/opengl/util/FboFrame;->frameColors:[I

    return-void
.end method


# virtual methods
.method public bindFrameTexture()V
    .locals 5

    .line 42
    iget-object v0, p0, Lcom/igrs/opengl/util/FboFrame;->fFrame:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const v2, 0x8d40

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 43
    iget-object v0, p0, Lcom/igrs/opengl/util/FboFrame;->fTexture:[I

    aget v0, v0, v1

    const v3, 0x8ce0

    const/16 v4, 0xde1

    invoke-static {v2, v3, v4, v0, v1}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    return-void
.end method

.method public getTextureId()I
    .locals 2

    .line 51
    iget-object v0, p0, Lcom/igrs/opengl/util/FboFrame;->fTexture:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method public initialize(II)V
    .locals 12

    .line 23
    iget-object v0, p0, Lcom/igrs/opengl/util/FboFrame;->fFrame:[I

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 24
    iget-object v0, p0, Lcom/igrs/opengl/util/FboFrame;->fTexture:[I

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 25
    iget-object v0, p0, Lcom/igrs/opengl/util/FboFrame;->fTexture:[I

    aget v0, v0, v2

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v3, 0xde1

    const/4 v4, 0x0

    const/16 v5, 0x1908

    const/4 v8, 0x0

    const/16 v9, 0x1908

    const/16 v10, 0x1401

    const/4 v11, 0x0

    move v6, p1

    move v7, p2

    .line 26
    invoke-static/range {v3 .. v11}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    const/16 p1, 0x2801

    const/16 p2, 0x2601

    .line 32
    invoke-static {v1, p1, p2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 p1, 0x2800

    .line 33
    invoke-static {v1, p1, p2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 38
    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    return-void
.end method

.method public unBindFrameBuffer()V
    .locals 2

    const v0, 0x8d40

    const/4 v1, 0x0

    .line 47
    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    return-void
.end method
