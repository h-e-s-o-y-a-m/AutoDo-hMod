.class public Lcom/igrs/opengl/ShowRenderer;
.super Ljava/lang/Object;
.source "ShowRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/opengl/ShowRenderer$EncoderHandler;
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

.field private green:F

.field height:I

.field private final location_lock:Ljava/lang/Object;

.field private mEglCore:Lcom/igrs/opengl/util/EglCore;

.field mFrameNum:I

.field private volatile mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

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
    .locals 4

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mReadyFence:Ljava/lang/Object;

    .line 203
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->location_lock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 204
    iput v0, p0, Lcom/igrs/opengl/ShowRenderer;->mFrameNum:I

    const-wide/16 v1, 0x0

    .line 205
    iput-wide v1, p0, Lcom/igrs/opengl/ShowRenderer;->temp:J

    .line 206
    iput v0, p0, Lcom/igrs/opengl/ShowRenderer;->count:I

    .line 271
    new-instance v0, Lcom/igrs/opengl/filter/OesFilter;

    invoke-direct {v0}, Lcom/igrs/opengl/filter/OesFilter;-><init>()V

    iput-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    .line 48
    iput-object p1, p0, Lcom/igrs/opengl/ShowRenderer;->surface:Landroid/view/Surface;

    .line 50
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr v1, v3

    iput v1, p0, Lcom/igrs/opengl/ShowRenderer;->red:F

    .line 51
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    iput v1, p0, Lcom/igrs/opengl/ShowRenderer;->green:F

    .line 52
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    iput v1, p0, Lcom/igrs/opengl/ShowRenderer;->blue:F

    .line 54
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/opengl/ShowRenderer;->eglContext:Landroid/opengl/EGLContext;

    .line 55
    new-instance v2, Lcom/igrs/opengl/util/EglCore;

    invoke-direct {v2, v1, p1}, Lcom/igrs/opengl/util/EglCore;-><init>(Landroid/opengl/EGLContext;Landroid/view/Surface;)V

    iput-object v2, p0, Lcom/igrs/opengl/ShowRenderer;->mEglCore:Lcom/igrs/opengl/util/EglCore;

    .line 56
    invoke-virtual {v2}, Lcom/igrs/opengl/util/EglCore;->makeCurrent()V

    .line 57
    invoke-static {}, Lcom/igrs/opengl/RsVideoCore;->getInstance()Lcom/igrs/opengl/RsVideoCore;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/opengl/RsVideoCore;->getTextureId()I

    move-result p1

    iput p1, p0, Lcom/igrs/opengl/ShowRenderer;->mTextureId:I

    .line 58
    invoke-virtual {v0}, Lcom/igrs/opengl/filter/AFilter;->create()V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/opengl/ShowRenderer;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/igrs/opengl/ShowRenderer;->handleStartRecording()V

    return-void
.end method

.method static synthetic access$100(Lcom/igrs/opengl/ShowRenderer;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/igrs/opengl/ShowRenderer;->handleStopRecording()V

    return-void
.end method

.method static synthetic access$200(Lcom/igrs/opengl/ShowRenderer;J)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/igrs/opengl/ShowRenderer;->handleFrameAvailable(J)V

    return-void
.end method

.method static synthetic access$300(Lcom/igrs/opengl/ShowRenderer;II)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/igrs/opengl/ShowRenderer;->handleUpdateSize(II)V

    return-void
.end method

.method static synthetic access$400(Lcom/igrs/opengl/ShowRenderer;Landroid/opengl/EGLContext;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/igrs/opengl/ShowRenderer;->handleUpdateSharedContext(Landroid/opengl/EGLContext;)V

    return-void
.end method

.method static synthetic access$500(Lcom/igrs/opengl/ShowRenderer;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/igrs/opengl/ShowRenderer;->handleDestroy()V

    return-void
.end method

.method private drawBox(I)V
    .locals 4

    mul-int/lit8 p1, p1, 0x4

    .line 229
    rem-int/lit8 p1, p1, 0x5a

    const/16 v0, 0xc11

    .line 230
    invoke-static {v0}, Landroid/opengl/GLES20;->glEnable(I)V

    const/16 v1, 0x64

    const/16 v2, 0x1e

    .line 231
    invoke-static {p1, v1, v2, v2}, Landroid/opengl/GLES20;->glScissor(IIII)V

    .line 232
    iget p1, p0, Lcom/igrs/opengl/ShowRenderer;->red:F

    iget v1, p0, Lcom/igrs/opengl/ShowRenderer;->green:F

    iget v2, p0, Lcom/igrs/opengl/ShowRenderer;->blue:F

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {p1, v1, v2, v3}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 p1, 0x4000

    .line 233
    invoke-static {p1}, Landroid/opengl/GLES20;->glClear(I)V

    .line 234
    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    return-void
.end method

.method private handleDestroy()V
    .locals 1

    .line 244
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    .line 245
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mEglCore:Lcom/igrs/opengl/util/EglCore;

    if-eqz v0, :cond_0

    .line 246
    invoke-virtual {v0}, Lcom/igrs/opengl/util/EglCore;->unmakeCurrent()V

    .line 247
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mEglCore:Lcom/igrs/opengl/util/EglCore;

    invoke-virtual {v0}, Lcom/igrs/opengl/util/EglCore;->destroy()V

    const/4 v0, 0x0

    .line 248
    iput-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mEglCore:Lcom/igrs/opengl/util/EglCore;

    :cond_0
    return-void
.end method

.method private handleFrameAvailable(J)V
    .locals 4

    const-string p1, "show->onFrameAvailable------"

    .line 210
    :try_start_0
    iget p2, p0, Lcom/igrs/opengl/ShowRenderer;->count:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lcom/igrs/opengl/ShowRenderer;->count:I

    .line 211
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/igrs/opengl/ShowRenderer;->temp:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long p2, v0, v2

    const/4 v0, 0x0

    if-ltz p2, :cond_0

    .line 212
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/igrs/opengl/ShowRenderer;->temp:J

    const-string p2, "fps"

    .line 213
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p0, Lcom/igrs/opengl/ShowRenderer;->width:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "x"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/igrs/opengl/ShowRenderer;->height:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "---->count:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/igrs/opengl/ShowRenderer;->count:I

    div-int/lit8 v1, v1, 0x3

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    iput v0, p0, Lcom/igrs/opengl/ShowRenderer;->count:I

    .line 216
    :cond_0
    iget p1, p0, Lcom/igrs/opengl/ShowRenderer;->width:I

    iget p2, p0, Lcom/igrs/opengl/ShowRenderer;->height:I

    invoke-static {v0, v0, p1, p2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 217
    iget-object p1, p0, Lcom/igrs/opengl/ShowRenderer;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    iget p2, p0, Lcom/igrs/opengl/ShowRenderer;->mTextureId:I

    invoke-virtual {p1, p2}, Lcom/igrs/opengl/filter/AFilter;->setTextureId(I)V

    .line 218
    iget-object p1, p0, Lcom/igrs/opengl/ShowRenderer;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    invoke-virtual {p1}, Lcom/igrs/opengl/filter/AFilter;->draw()V

    .line 219
    iget p1, p0, Lcom/igrs/opengl/ShowRenderer;->mFrameNum:I

    add-int/lit8 p2, p1, 0x1

    iput p2, p0, Lcom/igrs/opengl/ShowRenderer;->mFrameNum:I

    invoke-direct {p0, p1}, Lcom/igrs/opengl/ShowRenderer;->drawBox(I)V

    .line 221
    iget-object p1, p0, Lcom/igrs/opengl/ShowRenderer;->mEglCore:Lcom/igrs/opengl/util/EglCore;

    invoke-virtual {p1}, Lcom/igrs/opengl/util/EglCore;->swapBuffer()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 223
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private handleStartRecording()V
    .locals 0

    return-void
.end method

.method private handleStopRecording()V
    .locals 1

    const-string v0, "handleStopRecording"

    .line 238
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 239
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    return-void
.end method

.method private handleUpdateSharedContext(Landroid/opengl/EGLContext;)V
    .locals 2

    .line 253
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EncoderRenderer->handleUpdatedSharedContext "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method private handleUpdateSize(II)V
    .locals 1

    .line 258
    iput p1, p0, Lcom/igrs/opengl/ShowRenderer;->width:I

    .line 259
    iput p2, p0, Lcom/igrs/opengl/ShowRenderer;->height:I

    .line 260
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    invoke-virtual {v0, p1, p2}, Lcom/igrs/opengl/filter/AFilter;->setSize(II)V

    return-void
.end method


# virtual methods
.method public adjustCodecSize(II)V
    .locals 4

    const-string v0, "EncoderRenderer->adjustCodecSize:"

    .line 263
    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer;->mReadyFence:Ljava/lang/Object;

    monitor-enter v1

    .line 264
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

    iget-boolean v2, p0, Lcom/igrs/opengl/ShowRenderer;->mReady:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 265
    iget-boolean v0, p0, Lcom/igrs/opengl/ShowRenderer;->mReady:Z

    if-nez v0, :cond_0

    .line 266
    monitor-exit v1

    return-void

    .line 268
    :cond_0
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    iget-object v2, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    const/4 v3, 0x3

    invoke-virtual {v2, v3, p1, p2}, Lcom/igrs/opengl/ShowRenderer$EncoderHandler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/igrs/opengl/ShowRenderer$EncoderHandler;->sendMessage(Landroid/os/Message;)Z

    .line 269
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

    .line 91
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    if-eqz v0, :cond_0

    .line 92
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Lcom/igrs/opengl/ShowRenderer$EncoderHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/ShowRenderer$EncoderHandler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public frameAvailable(J)V
    .locals 3

    .line 97
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mReadyFence:Ljava/lang/Object;

    monitor-enter v0

    .line 98
    :try_start_0
    iget-boolean v1, p0, Lcom/igrs/opengl/ShowRenderer;->mReady:Z

    if-nez v1, :cond_0

    .line 99
    monitor-exit v0

    return-void

    .line 101
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    const/4 v2, 0x2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lcom/igrs/opengl/ShowRenderer$EncoderHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/igrs/opengl/ShowRenderer$EncoderHandler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception p1

    .line 101
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public run()V
    .locals 2

    .line 142
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 143
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mReadyFence:Ljava/lang/Object;

    monitor-enter v0

    .line 144
    :try_start_0
    new-instance v1, Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    invoke-direct {v1, p0}, Lcom/igrs/opengl/ShowRenderer$EncoderHandler;-><init>(Lcom/igrs/opengl/ShowRenderer;)V

    iput-object v1, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    const/4 v1, 0x1

    .line 145
    iput-boolean v1, p0, Lcom/igrs/opengl/ShowRenderer;->mReady:Z

    .line 146
    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer;->mReadyFence:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 147
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 148
    invoke-static {}, Landroid/os/Looper;->loop()V

    const-string v0, "Encoder thread exiting"

    .line 149
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 150
    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer;->mReadyFence:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x0

    .line 151
    :try_start_1
    iput-boolean v0, p0, Lcom/igrs/opengl/ShowRenderer;->mRunning:Z

    iput-boolean v0, p0, Lcom/igrs/opengl/ShowRenderer;->mReady:Z

    const/4 v0, 0x0

    .line 152
    iput-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    .line 153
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

    .line 147
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public setCoordMatrix(Ljava/nio/FloatBuffer;)V
    .locals 3

    .line 116
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mReadyFence:Ljava/lang/Object;

    monitor-enter v0

    .line 117
    :try_start_0
    iget-boolean v1, p0, Lcom/igrs/opengl/ShowRenderer;->mReady:Z

    if-nez v1, :cond_0

    .line 118
    monitor-exit v0

    return-void

    .line 120
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 121
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v0, v2

    iput v0, p0, Lcom/igrs/opengl/ShowRenderer;->red:F

    .line 122
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Lcom/igrs/opengl/ShowRenderer;->green:F

    .line 123
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Lcom/igrs/opengl/ShowRenderer;->blue:F

    .line 126
    :try_start_1
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->location_lock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 127
    :try_start_2
    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    invoke-virtual {v1, p1}, Lcom/igrs/opengl/filter/AFilter;->setCoordMatrix(Ljava/nio/FloatBuffer;)V

    .line 128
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

    .line 130
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void

    :catchall_1
    move-exception p1

    .line 120
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1
.end method

.method public setTextureId(I)V
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mReadyFence:Ljava/lang/Object;

    monitor-enter v0

    .line 107
    :try_start_0
    iget-boolean v1, p0, Lcom/igrs/opengl/ShowRenderer;->mReady:Z

    if-nez v1, :cond_0

    .line 108
    monitor-exit v0

    return-void

    .line 110
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 111
    iput p1, p0, Lcom/igrs/opengl/ShowRenderer;->mTextureId:I

    .line 112
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    invoke-virtual {v0, p1}, Lcom/igrs/opengl/filter/AFilter;->setTextureId(I)V

    return-void

    :catchall_0
    move-exception p1

    .line 110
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

    .line 65
    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 66
    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer;->mReadyFence:Ljava/lang/Object;

    monitor-enter v1

    .line 67
    :try_start_0
    iget-boolean v2, p0, Lcom/igrs/opengl/ShowRenderer;->mRunning:Z

    if-eqz v2, :cond_0

    .line 68
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/igrs/opengl/ShowRenderer;->mReady:Z

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->w(Ljava/lang/String;)V

    .line 69
    monitor-exit v1

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 71
    iput-boolean v0, p0, Lcom/igrs/opengl/ShowRenderer;->mRunning:Z

    .line 72
    new-instance v0, Ljava/lang/Thread;

    const-string v2, "TextureMovieEncoder"

    invoke-direct {v0, p0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 73
    :catch_0
    :goto_0
    iget-boolean v0, p0, Lcom/igrs/opengl/ShowRenderer;->mReady:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    .line 75
    :try_start_1
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mReadyFence:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 80
    :cond_1
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 81
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/igrs/opengl/ShowRenderer$EncoderHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/ShowRenderer$EncoderHandler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v0

    .line 80
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public stopRecording()V
    .locals 3

    .line 85
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    if-eqz v0, :cond_0

    .line 86
    iget-object v0, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    iget-object v1, p0, Lcom/igrs/opengl/ShowRenderer;->mHandler:Lcom/igrs/opengl/ShowRenderer$EncoderHandler;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/igrs/opengl/ShowRenderer$EncoderHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/ShowRenderer$EncoderHandler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method
