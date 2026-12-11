.class public Lcom/igrs/medialib/DecodecThread_adb;
.super Lcom/igrs/medialib/BaseDecodecThread;
.source "DecodecThread_adb.java"


# static fields
.field private static volatile instance:Lcom/igrs/medialib/DecodecThread_adb;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private final callback:Landroid/media/MediaCodec$Callback;

.field count:I

.field private decodec:Landroid/media/MediaCodec;

.field private decoderCallback:Lcom/igrs/medialib/DecoderCallback;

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
            "Landroid/util/Pair<",
            "[B",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field private surface:Landroid/view/Surface;

.field temp:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Lcom/igrs/medialib/BaseDecodecThread;-><init>()V

    const-string v0, "DecodecThread_adb"

    .line 19
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->TAG:Ljava/lang/String;

    .line 21
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->intputDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 22
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 43
    new-instance v0, Lcom/igrs/medialib/DecodecThread_adb$1;

    invoke-direct {v0, p0}, Lcom/igrs/medialib/DecodecThread_adb$1;-><init>(Lcom/igrs/medialib/DecodecThread_adb;)V

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->callback:Landroid/media/MediaCodec$Callback;

    const/4 v0, 0x0

    .line 112
    iput v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->count:I

    const-wide/16 v0, 0x0

    .line 113
    iput-wide v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->temp:J

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/medialib/DecodecThread_adb;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/igrs/medialib/DecodecThread_adb;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/medialib/DecodecThread_adb;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/igrs/medialib/DecodecThread_adb;->checkDecode()V

    return-void
.end method

.method static synthetic access$200(Lcom/igrs/medialib/DecodecThread_adb;)Lcom/igrs/medialib/DecoderCallback;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/igrs/medialib/DecodecThread_adb;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    return-object p0
.end method

.method private declared-synchronized checkDecode()V
    .locals 11

    monitor-enter p0

    .line 128
    :try_start_0
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->intputDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 129
    :cond_0
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 130
    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_adb;->intputDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 131
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_adb;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v3, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, [B

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 132
    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread_adb;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v6, 0x0

    iget-object v0, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, [B

    array-length v7, v0

    iget-object v0, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v10}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 133
    invoke-direct {p0}, Lcom/igrs/medialib/DecodecThread_adb;->checkDecode()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 134
    monitor-exit p0

    return-void

    .line 128
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public static getInstance()Lcom/igrs/medialib/DecodecThread_adb;
    .locals 2

    .line 33
    sget-object v0, Lcom/igrs/medialib/DecodecThread_adb;->instance:Lcom/igrs/medialib/DecodecThread_adb;

    if-nez v0, :cond_1

    .line 34
    const-class v0, Lcom/igrs/medialib/DecodecThread_adb;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-object v1, Lcom/igrs/medialib/DecodecThread_adb;->instance:Lcom/igrs/medialib/DecodecThread_adb;

    if-nez v1, :cond_0

    .line 36
    new-instance v1, Lcom/igrs/medialib/DecodecThread_adb;

    invoke-direct {v1}, Lcom/igrs/medialib/DecodecThread_adb;-><init>()V

    sput-object v1, Lcom/igrs/medialib/DecodecThread_adb;->instance:Lcom/igrs/medialib/DecodecThread_adb;

    .line 38
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 40
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/medialib/DecodecThread_adb;->instance:Lcom/igrs/medialib/DecodecThread_adb;

    return-object v0
.end method

.method private setVideoDecodec(Landroid/util/Pair;Landroid/view/Surface;Landroid/util/Pair;Landroid/util/Pair;Landroid/os/Handler;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/view/Surface;",
            "Landroid/util/Pair<",
            "[B",
            "Ljava/lang/Long;",
            ">;",
            "Landroid/util/Pair<",
            "[B",
            "Ljava/lang/Long;",
            ">;",
            "Landroid/os/Handler;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p4, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz v2, :cond_1

    const-string v3, "video/hevc"

    goto :goto_1

    :cond_1
    const-string v3, "video/avc"

    .line 141
    :goto_1
    invoke-static {v3}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v4

    iput-object v4, p0, Lcom/igrs/medialib/DecodecThread_adb;->decodec:Landroid/media/MediaCodec;

    .line 142
    iget-object v4, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v3, v4, v5}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v4

    .line 144
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "setVideoDecodec codecMime: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "x"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "\n"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v5, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v3, p4, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "DecodecThread_adb"

    invoke-static {v3, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    iget-object p1, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, [B

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    const-string v3, "csd-0"

    invoke-virtual {v4, v3, p1}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    if-nez v2, :cond_2

    .line 152
    iget-object p1, p4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, [B

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    const-string v3, "csd-1"

    invoke-virtual {v4, v3, p1}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 164
    :cond_2
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_adb;->decodec:Landroid/media/MediaCodec;

    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_adb;->callback:Landroid/media/MediaCodec$Callback;

    invoke-virtual {p1, v3, p5}, Landroid/media/MediaCodec;->setCallback(Landroid/media/MediaCodec$Callback;Landroid/os/Handler;)V

    .line 167
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_adb;->decodec:Landroid/media/MediaCodec;

    const/4 p5, 0x0

    invoke-virtual {p1, v4, p2, p5, v1}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 169
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_adb;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {p1}, Landroid/media/MediaCodec;->start()V

    .line 171
    iget-object p1, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, [B

    iget-object p2, p3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Lcom/igrs/medialib/DecodecThread_adb;->decodeIn([BJ)V

    if-nez v2, :cond_3

    .line 172
    iget-object p1, p4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, [B

    iget-object p2, p4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Lcom/igrs/medialib/DecodecThread_adb;->decodeIn([BJ)V

    .line 174
    :cond_3
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_adb;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz p1, :cond_4

    .line 175
    invoke-virtual {p1, v0}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    :cond_4
    return-void
.end method


# virtual methods
.method public decodeIn([BJ)V
    .locals 4

    .line 116
    iget v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->count:I

    .line 117
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/igrs/medialib/DecodecThread_adb;->temp:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    .line 118
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->temp:J

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " rev fps----------->count:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/igrs/medialib/DecodecThread_adb;->count:I

    div-int/lit8 v1, v1, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " size:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_adb;->intputDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DecodecThread_adb"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 120
    iput v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->count:I

    .line 123
    :cond_0
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->intputDataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    new-instance v1, Landroid/util/Pair;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-direct {v1, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 124
    invoke-direct {p0}, Lcom/igrs/medialib/DecodecThread_adb;->checkDecode()V

    return-void
.end method

.method public init(Landroid/view/Surface;Lcom/igrs/medialib/DecoderCallback;)Lcom/igrs/medialib/DecodecThread_adb;
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread_adb;->surface:Landroid/view/Surface;

    .line 78
    iput-object p2, p0, Lcom/igrs/medialib/DecodecThread_adb;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    .line 79
    invoke-static {}, Lcom/igrs/medialib/DecodecThread_adb;->getInstance()Lcom/igrs/medialib/DecodecThread_adb;

    move-result-object p1

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 102
    :try_start_0
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 103
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_adb;->decodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 107
    :catch_0
    const-class v0, Lcom/igrs/medialib/DecodecThread_adb;

    monitor-enter v0

    const/4 v1, 0x0

    .line 108
    :try_start_1
    sput-object v1, Lcom/igrs/medialib/DecodecThread_adb;->instance:Lcom/igrs/medialib/DecodecThread_adb;

    .line 109
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public reset()V
    .locals 0

    return-void
.end method

.method public setConfig(Landroid/util/Pair;Landroid/util/Pair;Landroid/util/Pair;Landroid/os/Handler;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/util/Pair<",
            "[B",
            "Ljava/lang/Long;",
            ">;",
            "Landroid/util/Pair<",
            "[B",
            "Ljava/lang/Long;",
            ">;",
            "Landroid/os/Handler;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_adb;->surface:Landroid/view/Surface;

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/igrs/medialib/DecodecThread_adb;->setVideoDecodec(Landroid/util/Pair;Landroid/view/Surface;Landroid/util/Pair;Landroid/util/Pair;Landroid/os/Handler;)V

    return-void
.end method

.method public start()V
    .locals 0

    return-void
.end method
