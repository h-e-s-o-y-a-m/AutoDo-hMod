.class public Lcom/igrs/audio/AudioDecodeThread;
.super Ljava/lang/Thread;
.source "AudioDecodeThread.java"


# static fields
.field private static TAG:Ljava/lang/String; = "AudioDecode"


# instance fields
.field public audioQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field public audioTrack:Landroid/media/AudioTrack;

.field private final callback:Landroid/media/MediaCodec$Callback;

.field public decodec:Landroid/media/MediaCodec;

.field private final intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private isExit:Z

.field public loudnessEnhancer:Landroid/media/audiofx/LoudnessEnhancer;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(ZLjava/util/concurrent/LinkedBlockingQueue;Landroid/os/Handler;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;",
            "Landroid/os/Handler;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 29
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v1, 0x258

    invoke-direct {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/igrs/audio/AudioDecodeThread;->audioQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 30
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/igrs/audio/AudioDecodeThread;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 34
    new-instance v0, Lcom/igrs/audio/AudioDecodeThread$1;

    invoke-direct {v0, p0}, Lcom/igrs/audio/AudioDecodeThread$1;-><init>(Lcom/igrs/audio/AudioDecodeThread;)V

    iput-object v0, p0, Lcom/igrs/audio/AudioDecodeThread;->callback:Landroid/media/MediaCodec$Callback;

    .line 59
    iput-object p2, p0, Lcom/igrs/audio/AudioDecodeThread;->audioQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    if-eqz p1, :cond_0

    const-string p2, "audio/opus"

    goto :goto_0

    :cond_0
    const-string p2, "audio/mp4a-latm"

    .line 63
    :goto_0
    invoke-static {p2}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/audio/AudioDecodeThread;->decodec:Landroid/media/MediaCodec;

    const v1, 0xbb80

    const/4 v2, 0x2

    .line 68
    invoke-static {p2, v1, v2}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object p2

    const-string v1, "bitrate"

    const v2, 0x17700

    .line 69
    invoke-virtual {p2, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    if-eqz p1, :cond_1

    const/16 p1, 0x8

    new-array p1, p1, [B

    .line 76
    fill-array-data p1, :array_0

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    const-string v1, "csd-1"

    .line 77
    invoke-virtual {p2, v1, p1}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    const-string v1, "csd-2"

    .line 78
    invoke-virtual {p2, v1, p1}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 82
    :cond_1
    iget-object p1, p0, Lcom/igrs/audio/AudioDecodeThread;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {p1, v0, p3}, Landroid/media/MediaCodec;->setCallback(Landroid/media/MediaCodec$Callback;Landroid/os/Handler;)V

    .line 85
    iget-object p1, p0, Lcom/igrs/audio/AudioDecodeThread;->decodec:Landroid/media/MediaCodec;

    const/4 p3, 0x0

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0, v0, p3}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 87
    iget-object p1, p0, Lcom/igrs/audio/AudioDecodeThread;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {p1}, Landroid/media/MediaCodec;->start()V

    .line 89
    invoke-direct {p0}, Lcom/igrs/audio/AudioDecodeThread;->setAudioTrack()V

    .line 91
    invoke-direct {p0}, Lcom/igrs/audio/AudioDecodeThread;->setLoudnessEnhancer()V

    return-void

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method static synthetic access$000(Lcom/igrs/audio/AudioDecodeThread;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/igrs/audio/AudioDecodeThread;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 22
    sget-object v0, Lcom/igrs/audio/AudioDecodeThread;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private setAudioDecodec(Z[BLandroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method private setAudioTrack()V
    .locals 7

    const v0, 0xbb80

    const/16 v1, 0xc

    const/4 v2, 0x2

    .line 153
    invoke-static {v0, v1, v2}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v3

    mul-int/lit8 v3, v3, 0x4

    .line 155
    new-instance v4, Landroid/media/AudioTrack$Builder;

    invoke-direct {v4}, Landroid/media/AudioTrack$Builder;-><init>()V

    .line 157
    new-instance v5, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v5}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 158
    invoke-virtual {v5, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    const/4 v6, 0x0

    .line 159
    invoke-virtual {v5, v6}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    .line 163
    new-instance v6, Landroid/media/AudioFormat$Builder;

    invoke-direct {v6}, Landroid/media/AudioFormat$Builder;-><init>()V

    .line 164
    invoke-virtual {v6, v2}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    .line 165
    invoke-virtual {v6, v0}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    .line 166
    invoke-virtual {v6, v1}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    .line 168
    invoke-virtual {v4, v3}, Landroid/media/AudioTrack$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioTrack$Builder;

    .line 169
    invoke-virtual {v5}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/media/AudioTrack$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioTrack$Builder;

    .line 170
    invoke-virtual {v6}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/media/AudioTrack$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioTrack$Builder;

    .line 172
    invoke-virtual {v4}, Landroid/media/AudioTrack$Builder;->build()Landroid/media/AudioTrack;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/audio/AudioDecodeThread;->audioTrack:Landroid/media/AudioTrack;

    return-void
.end method

.method private setLoudnessEnhancer()V
    .locals 2

    .line 179
    new-instance v0, Landroid/media/audiofx/LoudnessEnhancer;

    iget-object v1, p0, Lcom/igrs/audio/AudioDecodeThread;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v1}, Landroid/media/AudioTrack;->getAudioSessionId()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/media/audiofx/LoudnessEnhancer;-><init>(I)V

    iput-object v0, p0, Lcom/igrs/audio/AudioDecodeThread;->loudnessEnhancer:Landroid/media/audiofx/LoudnessEnhancer;

    const/16 v1, 0x7d0

    .line 180
    invoke-virtual {v0, v1}, Landroid/media/audiofx/LoudnessEnhancer;->setTargetGain(I)V

    .line 181
    iget-object v0, p0, Lcom/igrs/audio/AudioDecodeThread;->loudnessEnhancer:Landroid/media/audiofx/LoudnessEnhancer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/LoudnessEnhancer;->setEnabled(Z)I

    return-void
.end method


# virtual methods
.method public onDestroy()V
    .locals 1

    const/4 v0, 0x1

    .line 126
    :try_start_0
    iput-boolean v0, p0, Lcom/igrs/audio/AudioDecodeThread;->isExit:Z

    .line 127
    invoke-static {}, Lcom/igrs/audio/AudioDecodeThread;->interrupted()Z

    .line 128
    iget-object v0, p0, Lcom/igrs/audio/AudioDecodeThread;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    .line 129
    iget-object v0, p0, Lcom/igrs/audio/AudioDecodeThread;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    .line 130
    iget-object v0, p0, Lcom/igrs/audio/AudioDecodeThread;->loudnessEnhancer:Landroid/media/audiofx/LoudnessEnhancer;

    invoke-virtual {v0}, Landroid/media/audiofx/LoudnessEnhancer;->release()V

    .line 131
    iget-object v0, p0, Lcom/igrs/audio/AudioDecodeThread;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 132
    iget-object v0, p0, Lcom/igrs/audio/AudioDecodeThread;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public playAudio(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 139
    iget-object p1, p0, Lcom/igrs/audio/AudioDecodeThread;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {p1}, Landroid/media/AudioTrack;->flush()V

    .line 140
    iget-object p1, p0, Lcom/igrs/audio/AudioDecodeThread;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {p1}, Landroid/media/AudioTrack;->play()V

    goto :goto_0

    .line 141
    :cond_0
    iget-object p1, p0, Lcom/igrs/audio/AudioDecodeThread;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {p1}, Landroid/media/AudioTrack;->pause()V

    :goto_0
    return-void
.end method

.method public run()V
    .locals 12

    .line 96
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    const/4 v0, 0x1

    .line 97
    invoke-virtual {p0, v0}, Lcom/igrs/audio/AudioDecodeThread;->playAudio(Z)V

    const/4 v1, 0x0

    .line 99
    :cond_0
    :goto_0
    iget-boolean v2, p0, Lcom/igrs/audio/AudioDecodeThread;->isExit:Z

    if-nez v2, :cond_3

    .line 101
    :try_start_0
    iget-object v2, p0, Lcom/igrs/audio/AudioDecodeThread;->audioQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/igrs/audio/AudioDecodeThread;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 102
    :cond_1
    iget-object v2, p0, Lcom/igrs/audio/AudioDecodeThread;->audioQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    if-eqz v2, :cond_0

    .line 103
    array-length v3, v2

    if-eqz v3, :cond_0

    .line 104
    iget-object v3, p0, Lcom/igrs/audio/AudioDecodeThread;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 105
    sget-object v4, Lcom/igrs/audio/AudioDecodeThread;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "checkDecode:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v2}, Lcom/igrs/common/HexUtil;->formatHexString([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    iget-object v4, p0, Lcom/igrs/audio/AudioDecodeThread;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    if-nez v1, :cond_2

    .line 109
    iget-object v5, p0, Lcom/igrs/audio/AudioDecodeThread;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x0

    array-length v8, v2

    const-wide/16 v9, 0x0

    const/4 v11, 0x2

    invoke-virtual/range {v5 .. v11}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    move v1, v0

    goto :goto_0

    .line 111
    :cond_2
    iget-object v4, p0, Lcom/igrs/audio/AudioDecodeThread;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v5, 0x0

    array-length v6, v2

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    move-object v2, v4

    move v4, v5

    move v5, v6

    move-wide v6, v7

    move v8, v9

    invoke-virtual/range {v2 .. v8}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 117
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    const-string v0, "VideoShowView  audioQueue out"

    .line 121
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void
.end method
