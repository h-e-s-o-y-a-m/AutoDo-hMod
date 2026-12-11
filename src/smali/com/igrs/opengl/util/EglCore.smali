.class public Lcom/igrs/opengl/util/EglCore;
.super Ljava/lang/Object;
.source "EglCore.java"


# instance fields
.field private mEglHelper:Lcom/igrs/opengl/util/EGLHelper;


# direct methods
.method public constructor <init>(II)V
    .locals 2

    const/4 v0, 0x0

    .line 19
    move-object v1, v0

    check-cast v1, Landroid/opengl/EGLContext;

    invoke-direct {p0, v0, p1, p2}, Lcom/igrs/opengl/util/EglCore;-><init>(Landroid/opengl/EGLContext;II)V

    return-void
.end method

.method public constructor <init>(Landroid/opengl/EGLContext;II)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    invoke-static {v0, p1, v0, p2, p3}, Lcom/igrs/opengl/util/EGL14Helper;->createEGLSurface(Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;Landroid/view/Surface;II)Lcom/igrs/opengl/util/EGL14Helper;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/opengl/util/EglCore;->mEglHelper:Lcom/igrs/opengl/util/EGLHelper;

    return-void
.end method

.method public constructor <init>(Landroid/opengl/EGLContext;Landroid/view/Surface;)V
    .locals 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 60
    invoke-static {v0, p1, p2, v1, v1}, Lcom/igrs/opengl/util/EGL14Helper;->createEGLSurface(Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;Landroid/view/Surface;II)Lcom/igrs/opengl/util/EGL14Helper;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/opengl/util/EglCore;->mEglHelper:Lcom/igrs/opengl/util/EGLHelper;

    return-void
.end method

.method public constructor <init>(Landroid/view/Surface;)V
    .locals 2

    const/4 v0, 0x0

    .line 28
    move-object v1, v0

    check-cast v1, Landroid/opengl/EGLContext;

    invoke-direct {p0, v0, p1}, Lcom/igrs/opengl/util/EglCore;-><init>(Landroid/opengl/EGLContext;Landroid/view/Surface;)V

    return-void
.end method

.method public constructor <init>(Ljavax/microedition/khronos/egl/EGLContext;II)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 50
    invoke-static {v0, p1, v0, p2, p3}, Lcom/igrs/opengl/util/EGL10Helper;->createEGLSurface(Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;Landroid/view/Surface;II)Lcom/igrs/opengl/util/EGL10Helper;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/opengl/util/EglCore;->mEglHelper:Lcom/igrs/opengl/util/EGLHelper;

    return-void
.end method

.method public constructor <init>(Ljavax/microedition/khronos/egl/EGLContext;Landroid/view/Surface;)V
    .locals 2

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 70
    invoke-static {v0, p1, p2, v1, v1}, Lcom/igrs/opengl/util/EGL10Helper;->createEGLSurface(Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;Landroid/view/Surface;II)Lcom/igrs/opengl/util/EGL10Helper;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/opengl/util/EglCore;->mEglHelper:Lcom/igrs/opengl/util/EGLHelper;

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/igrs/opengl/util/EglCore;->mEglHelper:Lcom/igrs/opengl/util/EGLHelper;

    invoke-interface {v0}, Lcom/igrs/opengl/util/EGLHelper;->destroy()V

    const/4 v0, 0x0

    .line 91
    iput-object v0, p0, Lcom/igrs/opengl/util/EglCore;->mEglHelper:Lcom/igrs/opengl/util/EGLHelper;

    return-void
.end method

.method public getEglContext()Ljava/lang/Object;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/igrs/opengl/util/EglCore;->mEglHelper:Lcom/igrs/opengl/util/EGLHelper;

    invoke-interface {v0}, Lcom/igrs/opengl/util/EGLHelper;->getContext()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public makeCurrent()V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/igrs/opengl/util/EglCore;->mEglHelper:Lcom/igrs/opengl/util/EGLHelper;

    invoke-interface {v0}, Lcom/igrs/opengl/util/EGLHelper;->makeCurrent()V

    return-void
.end method

.method public setPresentationTime(J)V
    .locals 2

    .line 96
    iget-object v0, p0, Lcom/igrs/opengl/util/EglCore;->mEglHelper:Lcom/igrs/opengl/util/EGLHelper;

    instance-of v1, v0, Lcom/igrs/opengl/util/EGL14Helper;

    if-eqz v1, :cond_0

    .line 97
    check-cast v0, Lcom/igrs/opengl/util/EGL14Helper;

    invoke-virtual {v0, p1, p2}, Lcom/igrs/opengl/util/EGL14Helper;->setPresentationTime(J)V

    :cond_0
    return-void
.end method

.method public swapBuffer()V
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/igrs/opengl/util/EglCore;->mEglHelper:Lcom/igrs/opengl/util/EGLHelper;

    invoke-interface {v0}, Lcom/igrs/opengl/util/EGLHelper;->swapBuffers()Z

    return-void
.end method

.method public unmakeCurrent()V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/igrs/opengl/util/EglCore;->mEglHelper:Lcom/igrs/opengl/util/EGLHelper;

    invoke-interface {v0}, Lcom/igrs/opengl/util/EGLHelper;->unmakeCurrent()V

    return-void
.end method
