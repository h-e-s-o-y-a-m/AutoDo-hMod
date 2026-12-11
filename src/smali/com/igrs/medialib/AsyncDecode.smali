.class public Lcom/igrs/medialib/AsyncDecode;
.super Ljava/lang/Object;
.source "AsyncDecode.java"


# instance fields
.field private final TAG:Ljava/lang/String;

.field private bytes_time:[B

.field private data:[B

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

.field private width:I


# direct methods
.method public constructor <init>(Ljava/util/concurrent/LinkedBlockingQueue;Landroid/view/Surface;Ljava/lang/String;Ljava/lang/String;ZLcom/igrs/medialib/DecoderCallback;)V
    .locals 4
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

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "AsyncDecode"

    .line 25
    iput-object v0, p0, Lcom/igrs/medialib/AsyncDecode;->TAG:Ljava/lang/String;

    const/4 v1, 0x0

    .line 32
    iput-boolean v1, p0, Lcom/igrs/medialib/AsyncDecode;->isRunning:Z

    .line 36
    iput-boolean v1, p0, Lcom/igrs/medialib/AsyncDecode;->findFirstKey:Z

    const/16 v1, 0xf00

    .line 38
    iput v1, p0, Lcom/igrs/medialib/AsyncDecode;->width:I

    const/16 v2, 0x870

    .line 39
    iput v2, p0, Lcom/igrs/medialib/AsyncDecode;->height:I

    .line 42
    iput-object p4, p0, Lcom/igrs/medialib/AsyncDecode;->mime_type:Ljava/lang/String;

    .line 43
    iput-boolean p5, p0, Lcom/igrs/medialib/AsyncDecode;->h264_has_time:Z

    .line 44
    iput-object p1, p0, Lcom/igrs/medialib/AsyncDecode;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 45
    iput-object p2, p0, Lcom/igrs/medialib/AsyncDecode;->mSurface:Landroid/view/Surface;

    .line 46
    iput-object p3, p0, Lcom/igrs/medialib/AsyncDecode;->dev_id:Ljava/lang/String;

    .line 47
    iput-object p6, p0, Lcom/igrs/medialib/AsyncDecode;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    const-string v3, "H264Decoder->start "

    if-eqz p2, :cond_1

    .line 52
    invoke-static {p4, v1, v2}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object p2

    iput-object p2, p0, Lcom/igrs/medialib/AsyncDecode;->mMediaFormat:Landroid/media/MediaFormat;

    const-string v1, "low-latency"

    const/4 v2, 0x1

    .line 53
    invoke-virtual {p2, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 54
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    iput-boolean v2, p0, Lcom/igrs/medialib/AsyncDecode;->isRunning:Z

    .line 57
    :try_start_0
    invoke-static {p4}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object p2

    iput-object p2, p0, Lcom/igrs/medialib/AsyncDecode;->mMediaCodec:Landroid/media/MediaCodec;

    .line 58
    invoke-direct {p0}, Lcom/igrs/medialib/AsyncDecode;->start()V

    .line 59
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u786c\u89e3\u6210\u529f has_time:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " size:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p6, :cond_0

    .line 61
    invoke-virtual {p6, v2}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 63
    :cond_0
    iput-boolean v2, p0, Lcom/igrs/medialib/AsyncDecode;->isRunning:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 65
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 49
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " startDecoder failed, please check the MediaCodec is init correct"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "H264Decoder startDecoder failed, please check the Surface"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/igrs/medialib/AsyncDecode;)[B
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/igrs/medialib/AsyncDecode;->data:[B

    return-object p0
.end method

.method static synthetic access$002(Lcom/igrs/medialib/AsyncDecode;[B)[B
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/igrs/medialib/AsyncDecode;->data:[B

    return-object p1
.end method

.method static synthetic access$100(Lcom/igrs/medialib/AsyncDecode;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/igrs/medialib/AsyncDecode;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/medialib/AsyncDecode;)Z
    .locals 0

    .line 24
    iget-boolean p0, p0, Lcom/igrs/medialib/AsyncDecode;->findFirstKey:Z

    return p0
.end method

.method static synthetic access$202(Lcom/igrs/medialib/AsyncDecode;Z)Z
    .locals 0

    .line 24
    iput-boolean p1, p0, Lcom/igrs/medialib/AsyncDecode;->findFirstKey:Z

    return p1
.end method

.method static synthetic access$300(Lcom/igrs/medialib/AsyncDecode;)Z
    .locals 0

    .line 24
    iget-boolean p0, p0, Lcom/igrs/medialib/AsyncDecode;->h264_has_time:Z

    return p0
.end method

.method static synthetic access$400(Lcom/igrs/medialib/AsyncDecode;)[B
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/igrs/medialib/AsyncDecode;->bytes_time:[B

    return-object p0
.end method

.method static synthetic access$402(Lcom/igrs/medialib/AsyncDecode;[B)[B
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/igrs/medialib/AsyncDecode;->bytes_time:[B

    return-object p1
.end method

.method static synthetic access$500(Lcom/igrs/medialib/AsyncDecode;)Landroid/media/MediaCodec;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/igrs/medialib/AsyncDecode;->mMediaCodec:Landroid/media/MediaCodec;

    return-object p0
.end method

.method static synthetic access$600(Lcom/igrs/medialib/AsyncDecode;)I
    .locals 0

    .line 24
    iget p0, p0, Lcom/igrs/medialib/AsyncDecode;->width:I

    return p0
.end method

.method static synthetic access$602(Lcom/igrs/medialib/AsyncDecode;I)I
    .locals 0

    .line 24
    iput p1, p0, Lcom/igrs/medialib/AsyncDecode;->width:I

    return p1
.end method

.method static synthetic access$700(Lcom/igrs/medialib/AsyncDecode;)I
    .locals 0

    .line 24
    iget p0, p0, Lcom/igrs/medialib/AsyncDecode;->height:I

    return p0
.end method

.method static synthetic access$702(Lcom/igrs/medialib/AsyncDecode;I)I
    .locals 0

    .line 24
    iput p1, p0, Lcom/igrs/medialib/AsyncDecode;->height:I

    return p1
.end method

.method static synthetic access$800(Lcom/igrs/medialib/AsyncDecode;)Ljava/lang/String;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/igrs/medialib/AsyncDecode;->dev_id:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$900(Lcom/igrs/medialib/AsyncDecode;)Lcom/igrs/medialib/DecoderCallback;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/igrs/medialib/AsyncDecode;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    return-object p0
.end method

.method private start()V
    .locals 5

    .line 74
    iget-object v0, p0, Lcom/igrs/medialib/AsyncDecode;->mMediaCodec:Landroid/media/MediaCodec;

    new-instance v1, Lcom/igrs/medialib/AsyncDecode$1;

    invoke-direct {v1, p0}, Lcom/igrs/medialib/AsyncDecode$1;-><init>(Lcom/igrs/medialib/AsyncDecode;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaCodec;->setCallback(Landroid/media/MediaCodec$Callback;)V

    .line 147
    iget-object v0, p0, Lcom/igrs/medialib/AsyncDecode;->mMediaCodec:Landroid/media/MediaCodec;

    iget-object v1, p0, Lcom/igrs/medialib/AsyncDecode;->mMediaFormat:Landroid/media/MediaFormat;

    iget-object v2, p0, Lcom/igrs/medialib/AsyncDecode;->mSurface:Landroid/view/Surface;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 148
    iget-object v0, p0, Lcom/igrs/medialib/AsyncDecode;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    return-void
.end method


# virtual methods
.method public onDestroy()V
    .locals 2

    .line 152
    iget-object v0, p0, Lcom/igrs/medialib/AsyncDecode;->mMediaCodec:Landroid/media/MediaCodec;

    if-eqz v0, :cond_0

    const-string v0, "onDestroy->start"

    const-string v1, "AsyncDecode"

    .line 153
    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    iget-object v0, p0, Lcom/igrs/medialib/AsyncDecode;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 155
    iget-object v0, p0, Lcom/igrs/medialib/AsyncDecode;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    const/4 v0, 0x0

    .line 156
    iput-object v0, p0, Lcom/igrs/medialib/AsyncDecode;->mMediaCodec:Landroid/media/MediaCodec;

    const-string v0, "onDestroy->end"

    .line 157
    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
