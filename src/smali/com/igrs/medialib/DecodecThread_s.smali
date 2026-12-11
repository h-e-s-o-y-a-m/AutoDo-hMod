.class public Lcom/igrs/medialib/DecodecThread_s;
.super Ljava/lang/Thread;
.source "DecodecThread_s.java"


# instance fields
.field private final TAG:Ljava/lang/String;

.field private d_count:I

.field private decoderCallback:Lcom/igrs/medialib/DecoderCallback;

.field private dev_id:Ljava/lang/String;

.field private findFirstKey:Z

.field private h264_has_time:Z

.field private height:I

.field private isRunning:Z

.field private mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private mMediaCodec:Landroid/media/MediaCodec;

.field private mMediaFormat:Landroid/media/MediaFormat;

.field private mSurface:Landroid/view/Surface;

.field private mime_type:Ljava/lang/String;

.field private final timeoutUs:J

.field private width:I


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const-string v0, "DecodecThread"

    .line 16
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_s;->TAG:Ljava/lang/String;

    const-string v0, "video/avc"

    .line 17
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_s;->mime_type:Ljava/lang/String;

    const/4 v0, 0x1

    .line 18
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_s;->h264_has_time:Z

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_s;->isRunning:Z

    .line 29
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_s;->findFirstKey:Z

    const-wide/16 v1, 0x5

    .line 31
    iput-wide v1, p0, Lcom/igrs/medialib/DecodecThread_s;->timeoutUs:J

    const/16 v1, 0xf00

    .line 32
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_s;->width:I

    const/16 v1, 0x870

    .line 33
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_s;->height:I

    .line 58
    iput v0, p0, Lcom/igrs/medialib/DecodecThread_s;->d_count:I

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/LinkedBlockingQueue;Landroid/view/Surface;Ljava/lang/String;Ljava/lang/String;ZLcom/igrs/medialib/DecoderCallback;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;",
            "Landroid/view/Surface;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Lcom/igrs/medialib/DecoderCallback;",
            ")V"
        }
    .end annotation

    .line 49
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const-string v0, "DecodecThread"

    .line 16
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_s;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_s;->isRunning:Z

    .line 29
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_s;->findFirstKey:Z

    const-wide/16 v1, 0x5

    .line 31
    iput-wide v1, p0, Lcom/igrs/medialib/DecodecThread_s;->timeoutUs:J

    const/16 v1, 0xf00

    .line 32
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_s;->width:I

    const/16 v1, 0x870

    .line 33
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_s;->height:I

    .line 58
    iput v0, p0, Lcom/igrs/medialib/DecodecThread_s;->d_count:I

    .line 50
    iput-object p4, p0, Lcom/igrs/medialib/DecodecThread_s;->mime_type:Ljava/lang/String;

    .line 51
    iput-boolean p5, p0, Lcom/igrs/medialib/DecodecThread_s;->h264_has_time:Z

    .line 52
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread_s;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 53
    iput-object p2, p0, Lcom/igrs/medialib/DecodecThread_s;->mSurface:Landroid/view/Surface;

    .line 54
    iput-object p3, p0, Lcom/igrs/medialib/DecodecThread_s;->dev_id:Ljava/lang/String;

    .line 55
    iput-object p6, p0, Lcom/igrs/medialib/DecodecThread_s;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/medialib/DecodecThread_s;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/igrs/medialib/DecodecThread_s;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/medialib/DecodecThread_s;)Z
    .locals 0

    .line 14
    iget-boolean p0, p0, Lcom/igrs/medialib/DecodecThread_s;->findFirstKey:Z

    return p0
.end method

.method static synthetic access$102(Lcom/igrs/medialib/DecodecThread_s;Z)Z
    .locals 0

    .line 14
    iput-boolean p1, p0, Lcom/igrs/medialib/DecodecThread_s;->findFirstKey:Z

    return p1
.end method

.method static synthetic access$200(Lcom/igrs/medialib/DecodecThread_s;)Z
    .locals 0

    .line 14
    iget-boolean p0, p0, Lcom/igrs/medialib/DecodecThread_s;->isRunning:Z

    return p0
.end method

.method static synthetic access$300(Lcom/igrs/medialib/DecodecThread_s;)Z
    .locals 0

    .line 14
    iget-boolean p0, p0, Lcom/igrs/medialib/DecodecThread_s;->h264_has_time:Z

    return p0
.end method

.method static synthetic access$400(Lcom/igrs/medialib/DecodecThread_s;)Ljava/lang/String;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/igrs/medialib/DecodecThread_s;->dev_id:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/igrs/medialib/DecodecThread_s;)Landroid/media/MediaCodec;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaCodec:Landroid/media/MediaCodec;

    return-object p0
.end method

.method static synthetic access$600(Lcom/igrs/medialib/DecodecThread_s;)I
    .locals 0

    .line 14
    iget p0, p0, Lcom/igrs/medialib/DecodecThread_s;->d_count:I

    return p0
.end method

.method static synthetic access$608(Lcom/igrs/medialib/DecodecThread_s;)I
    .locals 2

    .line 14
    iget v0, p0, Lcom/igrs/medialib/DecodecThread_s;->d_count:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/igrs/medialib/DecodecThread_s;->d_count:I

    return v0
.end method

.method static synthetic access$700(Lcom/igrs/medialib/DecodecThread_s;)I
    .locals 0

    .line 14
    iget p0, p0, Lcom/igrs/medialib/DecodecThread_s;->width:I

    return p0
.end method

.method static synthetic access$702(Lcom/igrs/medialib/DecodecThread_s;I)I
    .locals 0

    .line 14
    iput p1, p0, Lcom/igrs/medialib/DecodecThread_s;->width:I

    return p1
.end method

.method static synthetic access$800(Lcom/igrs/medialib/DecodecThread_s;)I
    .locals 0

    .line 14
    iget p0, p0, Lcom/igrs/medialib/DecodecThread_s;->height:I

    return p0
.end method

.method static synthetic access$802(Lcom/igrs/medialib/DecodecThread_s;I)I
    .locals 0

    .line 14
    iput p1, p0, Lcom/igrs/medialib/DecodecThread_s;->height:I

    return p1
.end method

.method static synthetic access$900(Lcom/igrs/medialib/DecodecThread_s;)Lcom/igrs/medialib/DecoderCallback;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/igrs/medialib/DecodecThread_s;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    return-object p0
.end method


# virtual methods
.method public onDestroy()V
    .locals 4

    .line 324
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "H264Decoder->destroy "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_s;->dev_id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DecodecThread"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 325
    iput v0, p0, Lcom/igrs/medialib/DecodecThread_s;->d_count:I

    .line 326
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_s;->findFirstKey:Z

    .line 327
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_s;->isRunning:Z

    :try_start_0
    new-array v0, v0, [B

    .line 330
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V

    .line 331
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V

    .line 332
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V

    .line 333
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V

    .line 334
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V

    .line 335
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 339
    :catch_0
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaCodec:Landroid/media/MediaCodec;

    if-eqz v0, :cond_0

    .line 342
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 344
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 347
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "H264Decoder->mMediaCodec->destroy e:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 350
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaCodec:Landroid/media/MediaCodec;

    .line 352
    :cond_0
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    const-string v0, "H264Decoder->destroy end"

    .line 353
    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized reset()V
    .locals 4

    const-string v0, "H264Decoder Decoder->reset "

    const-string v1, "H264Decoder ->reset() "

    monitor-enter p0

    :try_start_0
    const-string v2, "DecodecThread"

    .line 303
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_s;->dev_id:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " size="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_s;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " mSurface sValid:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_s;->mSurface:Landroid/view/Surface;

    invoke-virtual {v3}, Landroid/view/Surface;->isValid()Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 305
    :try_start_1
    invoke-virtual {p0}, Lcom/igrs/medialib/DecodecThread_s;->onDestroy()V

    const-wide/16 v1, 0x1f4

    .line 306
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 307
    invoke-virtual {p0}, Lcom/igrs/medialib/DecodecThread_s;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 310
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    const-string v2, "DecodecThread"

    .line 311
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s;->dev_id:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " try drest e:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 317
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public run()V
    .locals 0

    .line 62
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    return-void
.end method

.method public start()V
    .locals 9

    const-string v0, "DecodecThread"

    const-string v1, "H264Decoder->start "

    const/4 v2, 0x0

    .line 67
    iput v2, p0, Lcom/igrs/medialib/DecodecThread_s;->d_count:I

    .line 68
    iput-boolean v2, p0, Lcom/igrs/medialib/DecodecThread_s;->isRunning:Z

    .line 69
    iput-boolean v2, p0, Lcom/igrs/medialib/DecodecThread_s;->findFirstKey:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 71
    :try_start_0
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_s;->mSurface:Landroid/view/Surface;

    if-eqz v5, :cond_0

    .line 75
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_s;->mime_type:Ljava/lang/String;

    iget v6, p0, Lcom/igrs/medialib/DecodecThread_s;->width:I

    iget v7, p0, Lcom/igrs/medialib/DecodecThread_s;->height:I

    invoke-static {v5, v6, v7}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v5

    iput-object v5, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaFormat:Landroid/media/MediaFormat;

    const-string v6, "low-latency"

    .line 76
    invoke-virtual {v5, v6, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 78
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_s;->dev_id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    iput-boolean v4, p0, Lcom/igrs/medialib/DecodecThread_s;->isRunning:Z

    .line 80
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_s;->mime_type:Ljava/lang/String;

    invoke-static {v5}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v5

    iput-object v5, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaCodec:Landroid/media/MediaCodec;

    .line 81
    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaFormat:Landroid/media/MediaFormat;

    iget-object v7, p0, Lcom/igrs/medialib/DecodecThread_s;->mSurface:Landroid/view/Surface;

    invoke-virtual {v5, v6, v7, v3, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 82
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaCodec:Landroid/media/MediaCodec;

    new-instance v6, Lcom/igrs/medialib/DecodecThread_s$1;

    invoke-direct {v6, p0}, Lcom/igrs/medialib/DecodecThread_s$1;-><init>(Lcom/igrs/medialib/DecodecThread_s;)V

    invoke-virtual {v5, v6}, Landroid/media/MediaCodec;->setCallback(Landroid/media/MediaCodec$Callback;)V

    .line 265
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v5}, Landroid/media/MediaCodec;->start()V

    .line 268
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_s;->dev_id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u786c\u89e3\u6210\u529f has_time:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v6, p0, Lcom/igrs/medialib/DecodecThread_s;->h264_has_time:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " size:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_s;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v6}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    iput-boolean v4, p0, Lcom/igrs/medialib/DecodecThread_s;->isRunning:Z

    goto/16 :goto_1

    .line 72
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_s;->dev_id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " startDecoder failed, please check the MediaCodec is init correct"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v6, "H264Decoder startDecoder failed, please check the Surface"

    invoke-direct {v5, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v5

    .line 274
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/igrs/medialib/DecodecThread_s;->dev_id:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u786c\u89e3\u5931\u8d25  e:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    :try_start_1
    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_s;->mime_type:Ljava/lang/String;

    const-string v7, "video/avc"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "OMX.google.h264.decoder"

    .line 277
    invoke-static {v6}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v6

    iput-object v6, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaCodec:Landroid/media/MediaCodec;

    goto :goto_0

    :cond_1
    const-string v6, "OMX.google.hevc.decoder"

    .line 279
    invoke-static {v6}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v6

    iput-object v6, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaCodec:Landroid/media/MediaCodec;

    .line 281
    :goto_0
    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaCodec:Landroid/media/MediaCodec;

    if-eqz v6, :cond_2

    iget-object v7, p0, Lcom/igrs/medialib/DecodecThread_s;->mSurface:Landroid/view/Surface;

    if-eqz v7, :cond_2

    .line 282
    iget-object v8, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaFormat:Landroid/media/MediaFormat;

    invoke-virtual {v6, v8, v7, v3, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 283
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->start()V

    .line 285
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_s;->dev_id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u8f6f\u89e3\u6210\u529f"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    iput-boolean v4, p0, Lcom/igrs/medialib/DecodecThread_s;->isRunning:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 291
    :catch_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_s;->dev_id:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u8f6f\u89e3\u5931\u8d25  e:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v5}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
