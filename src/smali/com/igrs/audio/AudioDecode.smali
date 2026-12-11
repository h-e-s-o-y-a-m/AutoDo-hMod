.class public Lcom/igrs/audio/AudioDecode;
.super Ljava/lang/Object;
.source "AudioDecode.java"


# static fields
.field private static TAG:Ljava/lang/String; = "AudioDecode"


# instance fields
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

.field private final intputDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field public loudnessEnhancer:Landroid/media/audiofx/LoudnessEnhancer;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Z[BLandroid/os/Handler;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Lcom/igrs/audio/AudioDecode$1;

    invoke-direct {v0, p0}, Lcom/igrs/audio/AudioDecode$1;-><init>(Lcom/igrs/audio/AudioDecode;)V

    iput-object v0, p0, Lcom/igrs/audio/AudioDecode;->callback:Landroid/media/MediaCodec$Callback;

    .line 81
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/igrs/audio/AudioDecode;->intputDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 82
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/igrs/audio/AudioDecode;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 54
    sget-object v0, Lcom/igrs/audio/AudioDecode;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AudioDecode useOpus:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " csd0:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    invoke-direct {p0, p1, p2, p3}, Lcom/igrs/audio/AudioDecode;->setAudioDecodec(Z[BLandroid/os/Handler;)V

    .line 58
    invoke-direct {p0}, Lcom/igrs/audio/AudioDecode;->setAudioTrack()V

    .line 60
    invoke-direct {p0}, Lcom/igrs/audio/AudioDecode;->setLoudnessEnhancer()V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/audio/AudioDecode;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/igrs/audio/AudioDecode;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/audio/AudioDecode;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/igrs/audio/AudioDecode;->checkDecode()V

    return-void
.end method

.method private declared-synchronized checkDecode()V
    .locals 10

    monitor-enter p0

    .line 91
    :try_start_0
    iget-object v0, p0, Lcom/igrs/audio/AudioDecode;->intputDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/igrs/audio/AudioDecode;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 92
    :cond_0
    iget-object v0, p0, Lcom/igrs/audio/AudioDecode;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 93
    iget-object v1, p0, Lcom/igrs/audio/AudioDecode;->intputDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_2

    .line 94
    array-length v2, v1

    if-nez v2, :cond_1

    goto :goto_0

    .line 97
    :cond_1
    iget-object v2, p0, Lcom/igrs/audio/AudioDecode;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 98
    iget-object v3, p0, Lcom/igrs/audio/AudioDecode;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x0

    array-length v6, v1

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v9}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 99
    invoke-direct {p0}, Lcom/igrs/audio/AudioDecode;->checkDecode()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 100
    monitor-exit p0

    return-void

    .line 95
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    .line 91
    :cond_3
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private setAudioDecodec(Z[BLandroid/os/Handler;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    sget-object v0, Lcom/igrs/audio/AudioDecode;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setAudioDecodec useOpus:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " csd0:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const-string v0, "audio/opus"

    goto :goto_0

    :cond_0
    const-string v0, "audio/mp4a-latm"

    .line 108
    :goto_0
    invoke-static {v0}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/audio/AudioDecode;->decodec:Landroid/media/MediaCodec;

    const v1, 0xbb80

    const/4 v2, 0x2

    .line 113
    invoke-static {v0, v1, v2}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v0

    const-string v1, "bitrate"

    const v2, 0x17700

    .line 114
    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    if-eqz p2, :cond_1

    .line 117
    sget-object v1, Lcom/igrs/audio/AudioDecode;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "useOpus:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff0ccsd0:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p2}, Lcom/igrs/common/HexUtil;->formatHexString([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "csd-0"

    .line 118
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    :cond_1
    if-eqz p1, :cond_2

    const/16 p1, 0x8

    new-array p1, p1, [B

    .line 121
    fill-array-data p1, :array_0

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    const-string p2, "csd-1"

    .line 122
    invoke-virtual {v0, p2, p1}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    const-string p2, "csd-2"

    .line 123
    invoke-virtual {v0, p2, p1}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 127
    :cond_2
    iget-object p1, p0, Lcom/igrs/audio/AudioDecode;->decodec:Landroid/media/MediaCodec;

    iget-object p2, p0, Lcom/igrs/audio/AudioDecode;->callback:Landroid/media/MediaCodec$Callback;

    invoke-virtual {p1, p2, p3}, Landroid/media/MediaCodec;->setCallback(Landroid/media/MediaCodec$Callback;Landroid/os/Handler;)V

    .line 130
    iget-object p1, p0, Lcom/igrs/audio/AudioDecode;->decodec:Landroid/media/MediaCodec;

    const/4 p2, 0x0

    const/4 p3, 0x0

    invoke-virtual {p1, v0, p3, p3, p2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 132
    iget-object p1, p0, Lcom/igrs/audio/AudioDecode;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {p1}, Landroid/media/MediaCodec;->start()V

    return-void

    nop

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

.method private setAudioTrack()V
    .locals 7

    .line 137
    sget-object v0, Lcom/igrs/audio/AudioDecode;->TAG:Ljava/lang/String;

    const-string v1, "setAudioTrack"

    invoke-static {v0, v1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0xbb80

    const/16 v1, 0xc

    const/4 v2, 0x2

    .line 140
    invoke-static {v0, v1, v2}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v3

    mul-int/lit8 v3, v3, 0x4

    .line 142
    new-instance v4, Landroid/media/AudioTrack$Builder;

    invoke-direct {v4}, Landroid/media/AudioTrack$Builder;-><init>()V

    .line 144
    new-instance v5, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v5}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 145
    invoke-virtual {v5, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    const/4 v6, 0x0

    .line 146
    invoke-virtual {v5, v6}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    .line 150
    new-instance v6, Landroid/media/AudioFormat$Builder;

    invoke-direct {v6}, Landroid/media/AudioFormat$Builder;-><init>()V

    .line 151
    invoke-virtual {v6, v2}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    .line 152
    invoke-virtual {v6, v0}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    .line 153
    invoke-virtual {v6, v1}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    .line 155
    invoke-virtual {v4, v3}, Landroid/media/AudioTrack$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioTrack$Builder;

    .line 156
    invoke-virtual {v5}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/media/AudioTrack$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioTrack$Builder;

    .line 157
    invoke-virtual {v6}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/media/AudioTrack$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioTrack$Builder;

    .line 159
    invoke-virtual {v4}, Landroid/media/AudioTrack$Builder;->build()Landroid/media/AudioTrack;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/audio/AudioDecode;->audioTrack:Landroid/media/AudioTrack;

    .line 160
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;-><init>()V

    const-string v1, "0"

    iput-object v1, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;

    return-void
.end method

.method private setLoudnessEnhancer()V
    .locals 2

    .line 167
    new-instance v0, Landroid/media/audiofx/LoudnessEnhancer;

    iget-object v1, p0, Lcom/igrs/audio/AudioDecode;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v1}, Landroid/media/AudioTrack;->getAudioSessionId()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/media/audiofx/LoudnessEnhancer;-><init>(I)V

    iput-object v0, p0, Lcom/igrs/audio/AudioDecode;->loudnessEnhancer:Landroid/media/audiofx/LoudnessEnhancer;

    const/16 v1, 0x7d0

    .line 168
    invoke-virtual {v0, v1}, Landroid/media/audiofx/LoudnessEnhancer;->setTargetGain(I)V

    .line 169
    iget-object v0, p0, Lcom/igrs/audio/AudioDecode;->loudnessEnhancer:Landroid/media/audiofx/LoudnessEnhancer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/LoudnessEnhancer;->setEnabled(Z)I

    return-void
.end method


# virtual methods
.method public decodeIn([B)V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/igrs/audio/AudioDecode;->intputDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 87
    invoke-direct {p0}, Lcom/igrs/audio/AudioDecode;->checkDecode()V

    return-void
.end method

.method public playAudio(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 76
    iget-object p1, p0, Lcom/igrs/audio/AudioDecode;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {p1}, Landroid/media/AudioTrack;->flush()V

    .line 77
    iget-object p1, p0, Lcom/igrs/audio/AudioDecode;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {p1}, Landroid/media/AudioTrack;->play()V

    goto :goto_0

    .line 78
    :cond_0
    iget-object p1, p0, Lcom/igrs/audio/AudioDecode;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {p1}, Landroid/media/AudioTrack;->pause()V

    :goto_0
    return-void
.end method

.method public release()V
    .locals 1

    .line 65
    :try_start_0
    iget-object v0, p0, Lcom/igrs/audio/AudioDecode;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    .line 66
    iget-object v0, p0, Lcom/igrs/audio/AudioDecode;->audioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    .line 67
    iget-object v0, p0, Lcom/igrs/audio/AudioDecode;->loudnessEnhancer:Landroid/media/audiofx/LoudnessEnhancer;

    invoke-virtual {v0}, Landroid/media/audiofx/LoudnessEnhancer;->release()V

    .line 68
    iget-object v0, p0, Lcom/igrs/audio/AudioDecode;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 69
    iget-object v0, p0, Lcom/igrs/audio/AudioDecode;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
