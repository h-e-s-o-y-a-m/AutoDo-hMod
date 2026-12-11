.class public Lcom/igrs/opengl/ShowRenderer_bak;
.super Ljava/lang/Object;
.source "ShowRenderer_bak.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Ljava/util/Observer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;
    }
.end annotation


# static fields
.field private static final MSG_FRAME_AVAILABLE:I = 0x2

.field private static final MSG_QUIT:I = 0x5

.field private static final MSG_START_RECORDING:I = 0x0

.field private static final MSG_STOP_RECORDING:I = 0x1

.field private static final MSG_UPDATE_SHARED_CONTEXT:I = 0x4

.field private static final MSG_UPDATE_SIZE:I = 0x3


# instance fields
.field private blue:F

.field count:I

.field private final eglContext:Landroid/opengl/EGLContext;

.field private eglCore:Lcom/igrs/opengl/gles/EglCore;

.field private green:F

.field height:I

.field private final location_lock:Ljava/lang/Object;

.field mFrameNum:I

.field private volatile mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

.field private mInputEncoderSurface:Lcom/igrs/opengl/gles/WindowSurface;

.field private mReady:Z

.field private final mReadyFence:Ljava/lang/Object;

.field private mRunning:Z

.field private final mShowFilter:Lcom/igrs/opengl/filter/AFilter;

.field private mTextureId:I

.field private red:F

.field surface:Landroid/view/Surface;

.field temp:J

.field width:I


# direct methods
.method public constructor <init>(Landroid/view/Surface;)V
    .locals 3

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReadyFence:Ljava/lang/Object;

    const-wide/16 v0, 0x0

    .line 174
    iput-wide v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->temp:J

    const/4 v0, 0x0

    .line 175
    iput v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->count:I

    .line 240
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->location_lock:Ljava/lang/Object;

    .line 241
    iput v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mFrameNum:I

    .line 315
    new-instance v0, Lcom/igrs/opengl/filter/OesFilter;

    invoke-direct {v0}, Lcom/igrs/opengl/filter/OesFilter;-><init>()V

    iput-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    .line 66
    iput-object p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->surface:Landroid/view/Surface;

    .line 68
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    const/16 v1, 0xff

    invoke-virtual {p1, v1}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    int-to-float p1, p1

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr p1, v2

    iput p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->red:F

    .line 69
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    invoke-virtual {p1, v1}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v2

    iput p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->green:F

    .line 70
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    invoke-virtual {p1, v1}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v2

    iput p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->blue:F

    .line 72
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->eglContext:Landroid/opengl/EGLContext;

    .line 73
    new-instance v1, Lcom/igrs/opengl/gles/EglCore;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lcom/igrs/opengl/gles/EglCore;-><init>(Landroid/opengl/EGLContext;I)V

    iput-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->eglCore:Lcom/igrs/opengl/gles/EglCore;

    .line 74
    invoke-static {}, Lcom/igrs/opengl/RsVideoCore;->getInstance()Lcom/igrs/opengl/RsVideoCore;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/opengl/RsVideoCore;->getTextureId()I

    move-result p1

    iput p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mTextureId:I

    .line 75
    invoke-virtual {v0}, Lcom/igrs/opengl/filter/AFilter;->create()V

    .line 79
    invoke-static {}, Lcom/igrs/opengl/RsVideoCore;->getInstance()Lcom/igrs/opengl/RsVideoCore;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/igrs/opengl/RsVideoCore;->addObserver(Ljava/util/Observer;)V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/opengl/ShowRenderer_bak;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/igrs/opengl/ShowRenderer_bak;->handleStartRecording()V

    return-void
.end method

.method static synthetic access$100(Lcom/igrs/opengl/ShowRenderer_bak;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/igrs/opengl/ShowRenderer_bak;->handleStopRecording()V

    return-void
.end method

.method static synthetic access$200(Lcom/igrs/opengl/ShowRenderer_bak;J)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/igrs/opengl/ShowRenderer_bak;->handleFrameAvailable(J)V

    return-void
.end method

.method static synthetic access$300(Lcom/igrs/opengl/ShowRenderer_bak;II)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/igrs/opengl/ShowRenderer_bak;->handleUpdateSize(II)V

    return-void
.end method

.method static synthetic access$400(Lcom/igrs/opengl/ShowRenderer_bak;Landroid/opengl/EGLContext;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/igrs/opengl/ShowRenderer_bak;->handleUpdateSharedContext(Landroid/opengl/EGLContext;)V

    return-void
.end method

.method static synthetic access$500(Lcom/igrs/opengl/ShowRenderer_bak;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/igrs/opengl/ShowRenderer_bak;->handleDestroy()V

    return-void
.end method

.method private drawBox(I)V
    .locals 4

    .line 263
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mInputEncoderSurface:Lcom/igrs/opengl/gles/WindowSurface;

    invoke-virtual {v0}, Lcom/igrs/opengl/gles/WindowSurface;->getWidth()I

    move-result v0

    mul-int/lit8 p1, p1, 0x4

    const/16 v1, 0x1e

    sub-int/2addr v0, v1

    .line 264
    rem-int/2addr p1, v0

    const/16 v0, 0xc11

    .line 265
    invoke-static {v0}, Landroid/opengl/GLES20;->glEnable(I)V

    const/16 v2, 0x64

    .line 266
    invoke-static {p1, v2, v1, v1}, Landroid/opengl/GLES20;->glScissor(IIII)V

    .line 267
    iget p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->red:F

    iget v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->green:F

    iget v2, p0, Lcom/igrs/opengl/ShowRenderer_bak;->blue:F

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p1, v1, v2, v3}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 p1, 0x4000

    .line 268
    invoke-static {p1}, Landroid/opengl/GLES20;->glClear(I)V

    .line 269
    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    return-void
.end method

.method private handleDestroy()V
    .locals 2

    .line 282
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    .line 283
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mInputEncoderSurface:Lcom/igrs/opengl/gles/WindowSurface;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 284
    invoke-virtual {v0}, Lcom/igrs/opengl/gles/WindowSurface;->release()V

    .line 285
    iput-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mInputEncoderSurface:Lcom/igrs/opengl/gles/WindowSurface;

    .line 287
    :cond_0
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->eglCore:Lcom/igrs/opengl/gles/EglCore;

    if-eqz v0, :cond_1

    .line 288
    invoke-virtual {v0}, Lcom/igrs/opengl/gles/EglCore;->release()V

    .line 289
    iput-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->eglCore:Lcom/igrs/opengl/gles/EglCore;

    .line 291
    :cond_1
    invoke-static {}, Lcom/igrs/opengl/RsVideoCore;->getInstance()Lcom/igrs/opengl/RsVideoCore;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/igrs/opengl/RsVideoCore;->deleteObserver(Ljava/util/Observer;)V

    return-void
.end method

.method private handleFrameAvailable(J)V
    .locals 5

    const-string v0, "show->onFrameAvailable------"

    .line 245
    :try_start_0
    iget v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->count:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->count:I

    .line 246
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/igrs/opengl/ShowRenderer_bak;->temp:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0xbb8

    cmp-long v1, v1, v3

    const/4 v2, 0x0

    if-ltz v1, :cond_0

    .line 247
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/igrs/opengl/ShowRenderer_bak;->temp:J

    const-string v1, "fps"

    .line 248
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->width:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "x"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/igrs/opengl/ShowRenderer_bak;->height:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "---->count:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/igrs/opengl/ShowRenderer_bak;->count:I

    div-int/lit8 v3, v3, 0x3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    iput v2, p0, Lcom/igrs/opengl/ShowRenderer_bak;->count:I

    .line 251
    :cond_0
    iget v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->width:I

    iget v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->height:I

    invoke-static {v2, v2, v0, v1}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 252
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    iget v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mTextureId:I

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/filter/AFilter;->setTextureId(I)V

    .line 253
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    invoke-virtual {v0}, Lcom/igrs/opengl/filter/AFilter;->draw()V

    .line 255
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mInputEncoderSurface:Lcom/igrs/opengl/gles/WindowSurface;

    invoke-virtual {v0, p1, p2}, Lcom/igrs/opengl/gles/WindowSurface;->setPresentationTime(J)V

    .line 256
    iget-object p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mInputEncoderSurface:Lcom/igrs/opengl/gles/WindowSurface;

    invoke-virtual {p1}, Lcom/igrs/opengl/gles/WindowSurface;->swapBuffers()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 258
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private handleStartRecording()V
    .locals 4

    .line 235
    new-instance v0, Lcom/igrs/opengl/gles/WindowSurface;

    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->eglCore:Lcom/igrs/opengl/gles/EglCore;

    iget-object v2, p0, Lcom/igrs/opengl/ShowRenderer_bak;->surface:Landroid/view/Surface;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/igrs/opengl/gles/WindowSurface;-><init>(Lcom/igrs/opengl/gles/EglCore;Landroid/view/Surface;Z)V

    iput-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mInputEncoderSurface:Lcom/igrs/opengl/gles/WindowSurface;

    .line 236
    invoke-virtual {v0}, Lcom/igrs/opengl/gles/WindowSurface;->makeCurrent()V

    return-void
.end method

.method private handleStopRecording()V
    .locals 1

    const-string v0, "handleStopRecording"

    .line 273
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 274
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    .line 275
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mInputEncoderSurface:Lcom/igrs/opengl/gles/WindowSurface;

    if-eqz v0, :cond_0

    .line 276
    invoke-virtual {v0}, Lcom/igrs/opengl/gles/WindowSurface;->release()V

    const/4 v0, 0x0

    .line 277
    iput-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mInputEncoderSurface:Lcom/igrs/opengl/gles/WindowSurface;

    :cond_0
    return-void
.end method

.method private handleUpdateSharedContext(Landroid/opengl/EGLContext;)V
    .locals 2

    .line 295
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EncoderRenderer->handleUpdatedSharedContext "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 296
    iget-object p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mInputEncoderSurface:Lcom/igrs/opengl/gles/WindowSurface;

    invoke-virtual {p1}, Lcom/igrs/opengl/gles/WindowSurface;->releaseEglSurface()V

    .line 297
    iget-object p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mInputEncoderSurface:Lcom/igrs/opengl/gles/WindowSurface;

    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->eglCore:Lcom/igrs/opengl/gles/EglCore;

    invoke-virtual {p1, v0}, Lcom/igrs/opengl/gles/WindowSurface;->recreate(Lcom/igrs/opengl/gles/EglCore;)V

    .line 298
    iget-object p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mInputEncoderSurface:Lcom/igrs/opengl/gles/WindowSurface;

    invoke-virtual {p1}, Lcom/igrs/opengl/gles/WindowSurface;->makeCurrent()V

    return-void
.end method

.method private handleUpdateSize(II)V
    .locals 1

    .line 302
    iput p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->width:I

    .line 303
    iput p2, p0, Lcom/igrs/opengl/ShowRenderer_bak;->height:I

    .line 304
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    invoke-virtual {v0, p1, p2}, Lcom/igrs/opengl/filter/AFilter;->setSize(II)V

    return-void
.end method


# virtual methods
.method public adjustCodecSize(II)V
    .locals 4

    const-string v0, "EncoderRenderer->adjustCodecSize:"

    .line 307
    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReadyFence:Ljava/lang/Object;

    monitor-enter v1

    .line 308
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " encoderH:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " mReady:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReady:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 309
    iget-boolean v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReady:Z

    if-nez v0, :cond_0

    .line 310
    monitor-exit v1

    return-void

    .line 312
    :cond_0
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    iget-object v2, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    const/4 v3, 0x3

    invoke-virtual {v2, v3, p1, p2}, Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;->sendMessage(Landroid/os/Message;)Z

    .line 313
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public destroy()V
    .locals 3

    .line 109
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    if-eqz v0, :cond_0

    .line 110
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public frameAvailable(J)V
    .locals 3

    .line 115
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReadyFence:Ljava/lang/Object;

    monitor-enter v0

    .line 116
    :try_start_0
    iget-boolean v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReady:Z

    if-nez v1, :cond_0

    .line 117
    monitor-exit v0

    return-void

    .line 119
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 120
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    const/4 v2, 0x2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception p1

    .line 119
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public run()V
    .locals 2

    .line 160
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 161
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReadyFence:Ljava/lang/Object;

    monitor-enter v0

    .line 162
    :try_start_0
    new-instance v1, Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    invoke-direct {v1, p0}, Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;-><init>(Lcom/igrs/opengl/ShowRenderer_bak;)V

    iput-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    const/4 v1, 0x1

    .line 163
    iput-boolean v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReady:Z

    .line 164
    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReadyFence:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 165
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 166
    invoke-static {}, Landroid/os/Looper;->loop()V

    const-string v0, "Encoder thread exiting"

    .line 167
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 168
    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReadyFence:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x0

    .line 169
    :try_start_1
    iput-boolean v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mRunning:Z

    iput-boolean v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReady:Z

    const/4 v0, 0x0

    .line 170
    iput-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    .line 171
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catchall_1
    move-exception v1

    .line 165
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public setCoordMatrix(Ljava/nio/FloatBuffer;)V
    .locals 3

    .line 134
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReadyFence:Ljava/lang/Object;

    monitor-enter v0

    .line 135
    :try_start_0
    iget-boolean v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReady:Z

    if-nez v1, :cond_0

    .line 136
    monitor-exit v0

    return-void

    .line 138
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 139
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v0, v2

    iput v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->red:F

    .line 140
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->green:F

    .line 141
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->blue:F

    .line 144
    :try_start_1
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->location_lock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 145
    :try_start_2
    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    invoke-virtual {v1, p1}, Lcom/igrs/opengl/filter/AFilter;->setCoordMatrix(Ljava/nio/FloatBuffer;)V

    .line 146
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    move-exception p1

    .line 148
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void

    :catchall_1
    move-exception p1

    .line 138
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1
.end method

.method public setTextureId(I)V
    .locals 2

    .line 124
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReadyFence:Ljava/lang/Object;

    monitor-enter v0

    .line 125
    :try_start_0
    iget-boolean v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReady:Z

    if-nez v1, :cond_0

    .line 126
    monitor-exit v0

    return-void

    .line 128
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 129
    iput p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mTextureId:I

    .line 130
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    invoke-virtual {v0, p1}, Lcom/igrs/opengl/filter/AFilter;->setTextureId(I)V

    return-void

    :catchall_0
    move-exception p1

    .line 128
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public startRecording()V
    .locals 3

    const-string v0, "Encoder thread already running  mReady:"

    const-string v1, "Encoder: startRecording()"

    .line 83
    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 84
    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReadyFence:Ljava/lang/Object;

    monitor-enter v1

    .line 85
    :try_start_0
    iget-boolean v2, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mRunning:Z

    if-eqz v2, :cond_0

    .line 86
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReady:Z

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->w(Ljava/lang/String;)V

    .line 87
    monitor-exit v1

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 89
    iput-boolean v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mRunning:Z

    .line 90
    new-instance v0, Ljava/lang/Thread;

    const-string v2, "TextureMovieEncoder"

    invoke-direct {v0, p0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 91
    :catch_0
    :goto_0
    iget-boolean v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReady:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    .line 93
    :try_start_1
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mReadyFence:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 98
    :cond_1
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 99
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v0

    .line 98
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public stopRecording()V
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    if-eqz v0, :cond_0

    .line 104
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->mHandler:Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/ShowRenderer_bak$EncoderHandler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public update(Ljava/util/Observable;Ljava/lang/Object;)V
    .locals 4

    const-string p1, "VideoShowView->onFrameAvailable-----update------>count:"

    .line 180
    :try_start_0
    iget v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->count:I

    .line 181
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/igrs/opengl/ShowRenderer_bak;->temp:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    .line 182
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/igrs/opengl/ShowRenderer_bak;->temp:J

    const-string v0, "fps"

    .line 183
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->count:I

    div-int/lit8 p1, p1, 0x3

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 184
    iput p1, p0, Lcom/igrs/opengl/ShowRenderer_bak;->count:I

    .line 186
    :cond_0
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/igrs/opengl/ShowRenderer_bak;->frameAvailable(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 188
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
