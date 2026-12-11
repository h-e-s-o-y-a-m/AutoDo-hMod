.class public Lcom/igrs/mp4/AACEncoder;
.super Ljava/lang/Object;
.source "AACEncoder.java"


# instance fields
.field private aEncoder:Landroid/media/MediaCodec;

.field private volatile aEncoderEnd:Z

.field private audioEnCoderListener:Lcom/igrs/mp4/AudioEnCoderListener;

.field private volatile audioEncoderLoop:Z

.field private audioEncoderThread:Ljava/lang/Thread;

.field private audioFormat:Landroid/media/MediaFormat;

.field private audioQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private bitRate:I

.field private inputBufferArray:[Ljava/nio/ByteBuffer;

.field private mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

.field private outputBufferArray:[Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/igrs/mp4/AACEncoder;->audioEncoderLoop:Z

    .line 24
    iput-boolean v0, p0, Lcom/igrs/mp4/AACEncoder;->aEncoderEnd:Z

    .line 33
    new-instance v1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v1, p0, Lcom/igrs/mp4/AACEncoder;->audioQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v1, 0x7d00

    .line 34
    iput v1, p0, Lcom/igrs/mp4/AACEncoder;->bitRate:I

    .line 36
    new-instance v1, Landroid/media/MediaFormat;

    invoke-direct {v1}, Landroid/media/MediaFormat;-><init>()V

    iput-object v1, p0, Lcom/igrs/mp4/AACEncoder;->audioFormat:Landroid/media/MediaFormat;

    const-string v2, "mime"

    const-string v3, "audio/mp4a-latm"

    .line 37
    invoke-virtual {v1, v2, v3}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    iget-object v1, p0, Lcom/igrs/mp4/AACEncoder;->audioFormat:Landroid/media/MediaFormat;

    const-string v2, "aac-profile"

    const/4 v4, 0x2

    invoke-virtual {v1, v2, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 39
    iget-object v1, p0, Lcom/igrs/mp4/AACEncoder;->audioFormat:Landroid/media/MediaFormat;

    const-string v2, "bitrate"

    iget v4, p0, Lcom/igrs/mp4/AACEncoder;->bitRate:I

    invoke-virtual {v1, v2, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 40
    iget-object v1, p0, Lcom/igrs/mp4/AACEncoder;->audioFormat:Landroid/media/MediaFormat;

    const-string v2, "channel-count"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 41
    iget-object v1, p0, Lcom/igrs/mp4/AACEncoder;->audioFormat:Landroid/media/MediaFormat;

    const-string v2, "max-input-size"

    const/high16 v5, 0x100000

    invoke-virtual {v1, v2, v5}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 42
    iget-object v1, p0, Lcom/igrs/mp4/AACEncoder;->audioFormat:Landroid/media/MediaFormat;

    const-string v2, "sample-rate"

    const/16 v5, 0x3e80

    invoke-virtual {v1, v2, v5}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 44
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " =lgd= =====format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/igrs/mp4/AACEncoder;->audioFormat:Landroid/media/MediaFormat;

    invoke-virtual {v2}, Landroid/media/MediaFormat;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 46
    :try_start_0
    invoke-static {v3}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/mp4/AACEncoder;->aEncoder:Landroid/media/MediaCodec;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    new-array v2, v4, [Ljava/lang/Object;

    .line 51
    invoke-virtual {v1}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v0

    const-string v0, "= =lgd= =\u7f16\u7801\u5668:%s\u521b\u5efa\u5b8c\u6210"

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception v0

    .line 48
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 49
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "===liuguodong===\u521d\u59cb\u5316\u97f3\u9891\u7f16\u7801\u5668\u5931\u8d25"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method static synthetic access$002(Lcom/igrs/mp4/AACEncoder;Z)Z
    .locals 0

    .line 18
    iput-boolean p1, p0, Lcom/igrs/mp4/AACEncoder;->aEncoderEnd:Z

    return p1
.end method

.method static synthetic access$100(Lcom/igrs/mp4/AACEncoder;)Landroid/media/MediaFormat;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/igrs/mp4/AACEncoder;->audioFormat:Landroid/media/MediaFormat;

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/mp4/AACEncoder;)Landroid/media/MediaCodec;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/igrs/mp4/AACEncoder;->aEncoder:Landroid/media/MediaCodec;

    return-object p0
.end method

.method static synthetic access$202(Lcom/igrs/mp4/AACEncoder;Landroid/media/MediaCodec;)Landroid/media/MediaCodec;
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/igrs/mp4/AACEncoder;->aEncoder:Landroid/media/MediaCodec;

    return-object p1
.end method

.method static synthetic access$302(Lcom/igrs/mp4/AACEncoder;[Ljava/nio/ByteBuffer;)[Ljava/nio/ByteBuffer;
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/igrs/mp4/AACEncoder;->inputBufferArray:[Ljava/nio/ByteBuffer;

    return-object p1
.end method

.method static synthetic access$402(Lcom/igrs/mp4/AACEncoder;[Ljava/nio/ByteBuffer;)[Ljava/nio/ByteBuffer;
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/igrs/mp4/AACEncoder;->outputBufferArray:[Ljava/nio/ByteBuffer;

    return-object p1
.end method

.method static synthetic access$502(Lcom/igrs/mp4/AACEncoder;Landroid/media/MediaCodec$BufferInfo;)Landroid/media/MediaCodec$BufferInfo;
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/igrs/mp4/AACEncoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    return-object p1
.end method

.method static synthetic access$600(Lcom/igrs/mp4/AACEncoder;)Z
    .locals 0

    .line 18
    iget-boolean p0, p0, Lcom/igrs/mp4/AACEncoder;->audioEncoderLoop:Z

    return p0
.end method

.method static synthetic access$700(Lcom/igrs/mp4/AACEncoder;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/igrs/mp4/AACEncoder;->audioQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method private startAudioEncode()V
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder;->aEncoder:Landroid/media/MediaCodec;

    if-eqz v0, :cond_1

    .line 81
    iget-boolean v0, p0, Lcom/igrs/mp4/AACEncoder;->audioEncoderLoop:Z

    if-nez v0, :cond_0

    .line 84
    new-instance v0, Lcom/igrs/mp4/AACEncoder$1;

    invoke-direct {v0, p0}, Lcom/igrs/mp4/AACEncoder$1;-><init>(Lcom/igrs/mp4/AACEncoder;)V

    iput-object v0, p0, Lcom/igrs/mp4/AACEncoder;->audioEncoderThread:Ljava/lang/Thread;

    const/4 v0, 0x1

    .line 117
    iput-boolean v0, p0, Lcom/igrs/mp4/AACEncoder;->audioEncoderLoop:Z

    .line 118
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder;->audioEncoderThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    .line 82
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, " =lgd= \u97f3\u9891\u7f16\u7801\u7ebf\u7a0b\u5fc5\u987b\u5148\u505c\u6b62==="

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 79
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, " =lgd= =\u8bf7\u521d\u59cb\u5316\u97f3\u9891\u7f16\u7801\u5668====="

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private stopAudioEncode()V
    .locals 1

    const-string v0, "== =lgd= ==stop Audio \u7f16\u7801..."

    .line 122
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 123
    iput-boolean v0, p0, Lcom/igrs/mp4/AACEncoder;->aEncoderEnd:Z

    .line 124
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder;->audioEncoderThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 125
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_0
    return-void
.end method


# virtual methods
.method public encodeAudioData([B)V
    .locals 10

    .line 132
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder;->aEncoder:Landroid/media/MediaCodec;

    const-wide/16 v1, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v4

    if-ltz v4, :cond_0

    .line 134
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder;->inputBufferArray:[Ljava/nio/ByteBuffer;

    aget-object v0, v0, v4

    .line 135
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 136
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 137
    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 138
    iget-object v3, p0, Lcom/igrs/mp4/AACEncoder;->aEncoder:Landroid/media/MediaCodec;

    const/4 v5, 0x0

    array-length v6, p1

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 141
    :cond_0
    iget-object p1, p0, Lcom/igrs/mp4/AACEncoder;->aEncoder:Landroid/media/MediaCodec;

    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result p1

    const/4 v0, -0x2

    if-ne p1, v0, :cond_1

    .line 145
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder;->audioEnCoderListener:Lcom/igrs/mp4/AudioEnCoderListener;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/igrs/mp4/AACEncoder;->aEncoderEnd:Z

    if-nez v0, :cond_1

    .line 146
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder;->audioEnCoderListener:Lcom/igrs/mp4/AudioEnCoderListener;

    iget-object v3, p0, Lcom/igrs/mp4/AACEncoder;->aEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v3}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v3

    invoke-interface {v0, v3}, Lcom/igrs/mp4/AudioEnCoderListener;->getOutputFormat(Landroid/media/MediaFormat;)V

    :cond_1
    :goto_0
    if-ltz p1, :cond_3

    .line 151
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder;->outputBufferArray:[Ljava/nio/ByteBuffer;

    aget-object v0, v0, p1

    .line 152
    iget-object v3, p0, Lcom/igrs/mp4/AACEncoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v3, v3, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 153
    iget-object v3, p0, Lcom/igrs/mp4/AACEncoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v3, v3, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget-object v4, p0, Lcom/igrs/mp4/AACEncoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v4, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v3, v4

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 154
    iget-object v3, p0, Lcom/igrs/mp4/AACEncoder;->audioEnCoderListener:Lcom/igrs/mp4/AudioEnCoderListener;

    if-eqz v3, :cond_2

    iget-boolean v3, p0, Lcom/igrs/mp4/AACEncoder;->aEncoderEnd:Z

    if-nez v3, :cond_2

    .line 155
    iget-object v3, p0, Lcom/igrs/mp4/AACEncoder;->audioEnCoderListener:Lcom/igrs/mp4/AudioEnCoderListener;

    iget-object v4, p0, Lcom/igrs/mp4/AACEncoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    invoke-interface {v3, v0, v4}, Lcom/igrs/mp4/AudioEnCoderListener;->getAudioBuffer(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 158
    :cond_2
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder;->aEncoder:Landroid/media/MediaCodec;

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 159
    iget-object p1, p0, Lcom/igrs/mp4/AACEncoder;->aEncoder:Landroid/media/MediaCodec;

    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    invoke-virtual {p1, v0, v1, v2}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result p1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public putPcm([B)V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/igrs/mp4/AACEncoder;->audioQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    if-eqz v0, :cond_0

    .line 56
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 58
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public setAudioEnCoderListener(Lcom/igrs/mp4/AudioEnCoderListener;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/igrs/mp4/AACEncoder;->audioEnCoderListener:Lcom/igrs/mp4/AudioEnCoderListener;

    return-void
.end method

.method public start()V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/igrs/mp4/AACEncoder;->startAudioEncode()V

    return-void
.end method

.method public stop()V
    .locals 0

    .line 74
    invoke-direct {p0}, Lcom/igrs/mp4/AACEncoder;->stopAudioEncode()V

    return-void
.end method
