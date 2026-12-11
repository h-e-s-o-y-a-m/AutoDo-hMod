.class public Lcom/igrs/opengl/gles/EglSurfaceBase;
.super Ljava/lang/Object;
.source "EglSurfaceBase.java"


# static fields
.field protected static final TAG:Ljava/lang/String; = "EglSurfaceBase"


# instance fields
.field private mEGLSurface:Landroid/opengl/EGLSurface;

.field protected mEglCore:Lcom/igrs/opengl/gles/EglCore;

.field protected mHeight:I

.field protected mWidth:I


# direct methods
.method protected constructor <init>(Lcom/igrs/opengl/gles/EglCore;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    const/4 v0, -0x1

    .line 35
    iput v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mWidth:I

    .line 36
    iput v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mHeight:I

    .line 39
    iput-object p1, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEglCore:Lcom/igrs/opengl/gles/EglCore;

    return-void
.end method


# virtual methods
.method public createOffscreenSurface(II)V
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne v0, v1, :cond_0

    .line 66
    iget-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEglCore:Lcom/igrs/opengl/gles/EglCore;

    invoke-virtual {v0, p1, p2}, Lcom/igrs/opengl/gles/EglCore;->createOffscreenSurface(II)Landroid/opengl/EGLSurface;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    .line 67
    iput p1, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mWidth:I

    .line 68
    iput p2, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mHeight:I

    return-void

    .line 64
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "surface already created"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createWindowSurface(Ljava/lang/Object;)V
    .locals 2

    .line 48
    iget-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne v0, v1, :cond_0

    .line 51
    iget-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEglCore:Lcom/igrs/opengl/gles/EglCore;

    invoke-virtual {v0, p1}, Lcom/igrs/opengl/gles/EglCore;->createWindowSurface(Ljava/lang/Object;)Landroid/opengl/EGLSurface;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    return-void

    .line 49
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "surface already created"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getHeight()I
    .locals 3

    .line 90
    iget v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mHeight:I

    if-gez v0, :cond_0

    .line 91
    iget-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEglCore:Lcom/igrs/opengl/gles/EglCore;

    iget-object v1, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    const/16 v2, 0x3056

    invoke-virtual {v0, v1, v2}, Lcom/igrs/opengl/gles/EglCore;->querySurface(Landroid/opengl/EGLSurface;I)I

    move-result v0

    :cond_0
    return v0
.end method

.method public getWidth()I
    .locals 3

    .line 79
    iget v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mWidth:I

    if-gez v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEglCore:Lcom/igrs/opengl/gles/EglCore;

    iget-object v1, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    const/16 v2, 0x3057

    invoke-virtual {v0, v1, v2}, Lcom/igrs/opengl/gles/EglCore;->querySurface(Landroid/opengl/EGLSurface;I)I

    move-result v0

    :cond_0
    return v0
.end method

.method public makeCurrent()V
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEglCore:Lcom/igrs/opengl/gles/EglCore;

    iget-object v1, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/gles/EglCore;->makeCurrent(Landroid/opengl/EGLSurface;)V

    return-void
.end method

.method public makeCurrentReadFrom(Lcom/igrs/opengl/gles/EglSurfaceBase;)V
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEglCore:Lcom/igrs/opengl/gles/EglCore;

    iget-object v1, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    iget-object p1, p1, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    invoke-virtual {v0, v1, p1}, Lcom/igrs/opengl/gles/EglCore;->makeCurrent(Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;)V

    return-void
.end method

.method public releaseEglSurface()V
    .locals 2

    .line 101
    iget-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEglCore:Lcom/igrs/opengl/gles/EglCore;

    iget-object v1, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/gles/EglCore;->releaseSurface(Landroid/opengl/EGLSurface;)V

    .line 102
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    const/4 v0, -0x1

    .line 103
    iput v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mHeight:I

    iput v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mWidth:I

    return-void
.end method

.method public setPresentationTime(J)V
    .locals 2

    .line 140
    iget-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEglCore:Lcom/igrs/opengl/gles/EglCore;

    iget-object v1, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    invoke-virtual {v0, v1, p1, p2}, Lcom/igrs/opengl/gles/EglCore;->setPresentationTime(Landroid/opengl/EGLSurface;J)V

    return-void
.end method

.method public swapBuffers()Z
    .locals 3

    .line 127
    iget-object v0, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEglCore:Lcom/igrs/opengl/gles/EglCore;

    iget-object v1, p0, Lcom/igrs/opengl/gles/EglSurfaceBase;->mEGLSurface:Landroid/opengl/EGLSurface;

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/gles/EglCore;->swapBuffers(Landroid/opengl/EGLSurface;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v1, "EglSurfaceBase"

    const-string v2, "WARNING: swapBuffers() failed"

    .line 129
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0
.end method
