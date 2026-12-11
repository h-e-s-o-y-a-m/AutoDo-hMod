.class public Lcom/igrs/opengl/PicRenderer;
.super Ljava/lang/Object;
.source "PicRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/opengl/PicRenderer$PicRendererHandler;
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
.field count:I

.field private decoderCallback:Lcom/igrs/medialib/DecoderCallback;

.field height:I

.field private lastLocationTime:J

.field private mBuffer:Ljava/nio/ByteBuffer;

.field mFrameNum:I

.field private volatile mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

.field public final mHeight:I

.field private mReady:Z

.field private final mReadyFence:Ljava/lang/Object;

.field private mRunning:Z

.field private final mShowFilter:Lcom/igrs/opengl/filter/AFilter;

.field private mTextureId:I

.field public final mWidth:I

.field temp:J

.field width:I


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mReadyFence:Ljava/lang/Object;

    const/16 v0, 0x1e0

    .line 57
    iput v0, p0, Lcom/igrs/opengl/PicRenderer;->mWidth:I

    const/16 v0, 0x280

    .line 58
    iput v0, p0, Lcom/igrs/opengl/PicRenderer;->mHeight:I

    .line 60
    new-instance v0, Lcom/igrs/opengl/filter/OesFilter;

    invoke-direct {v0}, Lcom/igrs/opengl/filter/OesFilter;-><init>()V

    iput-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    const-wide/16 v1, 0x0

    .line 120
    iput-wide v1, p0, Lcom/igrs/opengl/PicRenderer;->lastLocationTime:J

    const/4 v3, 0x0

    .line 190
    iput v3, p0, Lcom/igrs/opengl/PicRenderer;->mFrameNum:I

    .line 191
    iput-wide v1, p0, Lcom/igrs/opengl/PicRenderer;->temp:J

    .line 192
    iput v3, p0, Lcom/igrs/opengl/PicRenderer;->count:I

    .line 63
    invoke-virtual {v0}, Lcom/igrs/opengl/filter/AFilter;->create()V

    const v1, 0x12c000

    .line 64
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/opengl/PicRenderer;->mBuffer:Ljava/nio/ByteBuffer;

    .line 65
    invoke-virtual {v0}, Lcom/igrs/opengl/filter/AFilter;->getMatrix()[F

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v3, v1}, Lcom/igrs/opengl/util/MatrixUtils;->flip([FZZ)[F

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/opengl/PicRenderer;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/igrs/opengl/PicRenderer;->handleStartRecording()V

    return-void
.end method

.method static synthetic access$100(Lcom/igrs/opengl/PicRenderer;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/igrs/opengl/PicRenderer;->handleStopRecording()V

    return-void
.end method

.method static synthetic access$200(Lcom/igrs/opengl/PicRenderer;J)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/igrs/opengl/PicRenderer;->handleFrameAvailable(J)V

    return-void
.end method

.method static synthetic access$300(Lcom/igrs/opengl/PicRenderer;II)V
    .locals 0

    .line 37
    invoke-direct {p0, p1, p2}, Lcom/igrs/opengl/PicRenderer;->handleUpdateSize(II)V

    return-void
.end method

.method static synthetic access$400(Lcom/igrs/opengl/PicRenderer;Landroid/opengl/EGLContext;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/igrs/opengl/PicRenderer;->handleUpdateSharedContext(Landroid/opengl/EGLContext;)V

    return-void
.end method

.method static synthetic access$500(Lcom/igrs/opengl/PicRenderer;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/igrs/opengl/PicRenderer;->handleDestroy()V

    return-void
.end method

.method private handleDestroy()V
    .locals 1

    .line 237
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    return-void
.end method

.method private handleFrameAvailable(J)V
    .locals 9

    const-string p1, "PicRenderer onDrawFrame-----screenshot------mTextureId:"

    const-string p2, "PicRenderer show->onFrameAvailable----------->count:"

    .line 195
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v0, :cond_1

    .line 197
    :try_start_0
    iget v0, p0, Lcom/igrs/opengl/PicRenderer;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/igrs/opengl/PicRenderer;->count:I

    .line 198
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/igrs/opengl/PicRenderer;->temp:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    .line 199
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/igrs/opengl/PicRenderer;->temp:J

    const-string v0, "fps"

    .line 200
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lcom/igrs/opengl/PicRenderer;->count:I

    div-int/lit8 p2, p2, 0x3

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    iput v1, p0, Lcom/igrs/opengl/PicRenderer;->count:I

    .line 204
    :cond_0
    iget p2, p0, Lcom/igrs/opengl/PicRenderer;->width:I

    iget v0, p0, Lcom/igrs/opengl/PicRenderer;->height:I

    invoke-static {v1, v1, p2, v0}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 205
    iget-object p2, p0, Lcom/igrs/opengl/PicRenderer;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    invoke-static {}, Lcom/igrs/opengl/RsVideoCore;->getInstance()Lcom/igrs/opengl/RsVideoCore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/opengl/RsVideoCore;->getTextureId()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/igrs/opengl/filter/AFilter;->setTextureId(I)V

    .line 206
    iget-object p2, p0, Lcom/igrs/opengl/PicRenderer;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    invoke-virtual {p2}, Lcom/igrs/opengl/filter/AFilter;->draw()V

    .line 208
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p0, Lcom/igrs/opengl/PicRenderer;->mTextureId:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 209
    iget-object p1, p0, Lcom/igrs/opengl/PicRenderer;->mBuffer:Ljava/nio/ByteBuffer;

    sget-object p2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/16 v4, 0x1e0

    const/16 v5, 0x280

    const/16 v6, 0x1908

    const/16 v7, 0x1401

    .line 210
    iget-object v8, p0, Lcom/igrs/opengl/PicRenderer;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-static/range {v2 .. v8}, Landroid/opengl/GLES20;->glReadPixels(IIIIIILjava/nio/Buffer;)V

    .line 211
    iget-object p1, p0, Lcom/igrs/opengl/PicRenderer;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 213
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 p2, 0x1e0

    const/16 v0, 0x280

    invoke-static {p2, v0, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 214
    iget-object p2, p0, Lcom/igrs/opengl/PicRenderer;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, p2}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 215
    iget-object p2, p0, Lcom/igrs/opengl/PicRenderer;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    invoke-virtual {p2, v1, p1}, Lcom/igrs/medialib/DecoderCallback;->setOnFrameAvailableListener(ILandroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 217
    :try_start_1
    iget-object p1, p0, Lcom/igrs/opengl/PicRenderer;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 221
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 224
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method private handleStartRecording()V
    .locals 1

    .line 187
    invoke-static {}, Lcom/igrs/opengl/RsVideoCore;->getInstance()Lcom/igrs/opengl/RsVideoCore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/opengl/RsVideoCore;->getTextureId()I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/PicRenderer;->mTextureId:I

    return-void
.end method

.method private handleStopRecording()V
    .locals 1

    const-string v0, "handleStopRecording"

    .line 231
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 232
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    return-void
.end method

.method private handleUpdateSharedContext(Landroid/opengl/EGLContext;)V
    .locals 2

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PicRenderer->handleUpdatedSharedContext "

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

    .line 248
    iput p1, p0, Lcom/igrs/opengl/PicRenderer;->width:I

    .line 249
    iput p2, p0, Lcom/igrs/opengl/PicRenderer;->height:I

    .line 250
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    invoke-virtual {v0, p1, p2}, Lcom/igrs/opengl/filter/AFilter;->setSize(II)V

    return-void
.end method


# virtual methods
.method public adjustCodecSize(II)V
    .locals 4

    const-string v0, "PicRenderer->adjustCodecSize:"

    .line 254
    iget-object v1, p0, Lcom/igrs/opengl/PicRenderer;->mReadyFence:Ljava/lang/Object;

    monitor-enter v1

    .line 255
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " PicRendererH:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " title:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " mReady:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Lcom/igrs/opengl/PicRenderer;->mReady:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 256
    iget-boolean v0, p0, Lcom/igrs/opengl/PicRenderer;->mReady:Z

    if-nez v0, :cond_0

    .line 257
    monitor-exit v1

    return-void

    .line 259
    :cond_0
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    iget-object v2, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    const/4 v3, 0x3

    invoke-virtual {v2, v3, p1, p2}, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;->sendMessage(Landroid/os/Message;)Z

    .line 260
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

    .line 95
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    iget-object v1, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public frameAvailable(J)V
    .locals 3

    .line 102
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mReadyFence:Ljava/lang/Object;

    monitor-enter v0

    .line 103
    :try_start_0
    iget-boolean v1, p0, Lcom/igrs/opengl/PicRenderer;->mReady:Z

    if-nez v1, :cond_0

    .line 104
    monitor-exit v0

    return-void

    .line 106
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 107
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    iget-object v1, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    const/4 v2, 0x2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception p1

    .line 106
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public run()V
    .locals 2

    .line 130
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 131
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mReadyFence:Ljava/lang/Object;

    monitor-enter v0

    .line 132
    :try_start_0
    new-instance v1, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    invoke-direct {v1, p0}, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;-><init>(Lcom/igrs/opengl/PicRenderer;)V

    iput-object v1, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    const/4 v1, 0x1

    .line 133
    iput-boolean v1, p0, Lcom/igrs/opengl/PicRenderer;->mReady:Z

    .line 134
    iget-object v1, p0, Lcom/igrs/opengl/PicRenderer;->mReadyFence:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 135
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 136
    invoke-static {}, Landroid/os/Looper;->loop()V

    const-string v0, "PicRenderer thread exiting"

    .line 137
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 138
    iget-object v1, p0, Lcom/igrs/opengl/PicRenderer;->mReadyFence:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x0

    .line 139
    :try_start_1
    iput-boolean v0, p0, Lcom/igrs/opengl/PicRenderer;->mRunning:Z

    iput-boolean v0, p0, Lcom/igrs/opengl/PicRenderer;->mReady:Z

    const/4 v0, 0x0

    .line 140
    iput-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    .line 141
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

    .line 135
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public setDecoderCallback(Lcom/igrs/medialib/DecoderCallback;)V
    .locals 0

    .line 267
    iput-object p1, p0, Lcom/igrs/opengl/PicRenderer;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    return-void
.end method

.method public setTextureId(I)V
    .locals 2

    .line 111
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mReadyFence:Ljava/lang/Object;

    monitor-enter v0

    .line 112
    :try_start_0
    iget-boolean v1, p0, Lcom/igrs/opengl/PicRenderer;->mReady:Z

    if-nez v1, :cond_0

    .line 113
    monitor-exit v0

    return-void

    .line 115
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 116
    iput p1, p0, Lcom/igrs/opengl/PicRenderer;->mTextureId:I

    .line 117
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    invoke-virtual {v0, p1}, Lcom/igrs/opengl/filter/AFilter;->setTextureId(I)V

    return-void

    :catchall_0
    move-exception p1

    .line 115
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public startRecording()V
    .locals 3

    const-string v0, "PicRenderer thread already running  mReady:"

    const-string v1, "PicRenderer: startRecording()"

    .line 69
    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 70
    iget-object v1, p0, Lcom/igrs/opengl/PicRenderer;->mReadyFence:Ljava/lang/Object;

    monitor-enter v1

    .line 71
    :try_start_0
    iget-boolean v2, p0, Lcom/igrs/opengl/PicRenderer;->mRunning:Z

    if-eqz v2, :cond_0

    .line 72
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/igrs/opengl/PicRenderer;->mReady:Z

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->w(Ljava/lang/String;)V

    .line 73
    monitor-exit v1

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 75
    iput-boolean v0, p0, Lcom/igrs/opengl/PicRenderer;->mRunning:Z

    .line 76
    new-instance v0, Ljava/lang/Thread;

    const-string v2, "TextureMoviePicRenderer"

    invoke-direct {v0, p0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 77
    :catch_0
    :goto_0
    iget-boolean v0, p0, Lcom/igrs/opengl/PicRenderer;->mReady:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_1

    .line 79
    :try_start_1
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mReadyFence:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 84
    :cond_1
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 85
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    iget-object v1, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v0

    .line 84
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public stopRecording()V
    .locals 3

    .line 89
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    iget-object v1, p0, Lcom/igrs/opengl/PicRenderer;->mHandler:Lcom/igrs/opengl/PicRenderer$PicRendererHandler;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method
