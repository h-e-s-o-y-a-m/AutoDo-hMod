.class public Lcom/igrs/medialib/DecodecThread_car;
.super Lcom/igrs/medialib/BaseDecodecThread;
.source "DecodecThread_car.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private final callback:Landroid/media/MediaCodec$Callback;

.field private d_count:I

.field private decoderCallback:Lcom/igrs/medialib/DecoderCallback;

.field private height:I

.field private final intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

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

.field private thread:Ljava/lang/Thread;

.field private width:I


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 74
    invoke-direct {p0}, Lcom/igrs/medialib/BaseDecodecThread;-><init>()V

    const-string v0, "DecodecThread_bak"

    .line 18
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_car;->TAG:Ljava/lang/String;

    const-string v0, "video/hevc"

    .line 21
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_car;->mime_type:Ljava/lang/String;

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_car;->isRunning:Z

    const/16 v1, 0x438

    .line 31
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_car;->width:I

    const/16 v1, 0x780

    .line 32
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_car;->height:I

    .line 36
    new-instance v1, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v2, 0x32

    invoke-direct {v1, v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v1, p0, Lcom/igrs/medialib/DecodecThread_car;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 38
    new-instance v1, Lcom/igrs/medialib/DecodecThread_car$1;

    invoke-direct {v1, p0}, Lcom/igrs/medialib/DecodecThread_car$1;-><init>(Lcom/igrs/medialib/DecodecThread_car;)V

    iput-object v1, p0, Lcom/igrs/medialib/DecodecThread_car;->callback:Landroid/media/MediaCodec$Callback;

    .line 84
    iput v0, p0, Lcom/igrs/medialib/DecodecThread_car;->d_count:I

    return-void
.end method

.method public constructor <init>(Landroid/view/Surface;Ljava/lang/String;Lcom/igrs/medialib/DecoderCallback;)V
    .locals 3

    .line 77
    invoke-direct {p0}, Lcom/igrs/medialib/BaseDecodecThread;-><init>()V

    const-string v0, "DecodecThread_bak"

    .line 18
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_car;->TAG:Ljava/lang/String;

    const-string v0, "video/hevc"

    .line 21
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_car;->mime_type:Ljava/lang/String;

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_car;->isRunning:Z

    const/16 v1, 0x438

    .line 31
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_car;->width:I

    const/16 v1, 0x780

    .line 32
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_car;->height:I

    .line 36
    new-instance v1, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v2, 0x32

    invoke-direct {v1, v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v1, p0, Lcom/igrs/medialib/DecodecThread_car;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 38
    new-instance v1, Lcom/igrs/medialib/DecodecThread_car$1;

    invoke-direct {v1, p0}, Lcom/igrs/medialib/DecodecThread_car$1;-><init>(Lcom/igrs/medialib/DecodecThread_car;)V

    iput-object v1, p0, Lcom/igrs/medialib/DecodecThread_car;->callback:Landroid/media/MediaCodec$Callback;

    .line 84
    iput v0, p0, Lcom/igrs/medialib/DecodecThread_car;->d_count:I

    .line 78
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread_car;->mSurface:Landroid/view/Surface;

    .line 79
    iput-object p3, p0, Lcom/igrs/medialib/DecodecThread_car;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    .line 80
    iput-object p2, p0, Lcom/igrs/medialib/DecodecThread_car;->mime_type:Ljava/lang/String;

    .line 81
    invoke-static {}, Lcom/igrs/medialib/VideoManage;->getInstance()Lcom/igrs/medialib/VideoManage;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/medialib/VideoManage;->dataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread_car;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/medialib/DecodecThread_car;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/igrs/medialib/DecodecThread_car;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/medialib/DecodecThread_car;)I
    .locals 0

    .line 16
    iget p0, p0, Lcom/igrs/medialib/DecodecThread_car;->width:I

    return p0
.end method

.method static synthetic access$102(Lcom/igrs/medialib/DecodecThread_car;I)I
    .locals 0

    .line 16
    iput p1, p0, Lcom/igrs/medialib/DecodecThread_car;->width:I

    return p1
.end method

.method static synthetic access$200(Lcom/igrs/medialib/DecodecThread_car;)I
    .locals 0

    .line 16
    iget p0, p0, Lcom/igrs/medialib/DecodecThread_car;->height:I

    return p0
.end method

.method static synthetic access$202(Lcom/igrs/medialib/DecodecThread_car;I)I
    .locals 0

    .line 16
    iput p1, p0, Lcom/igrs/medialib/DecodecThread_car;->height:I

    return p1
.end method

.method static synthetic access$300(Lcom/igrs/medialib/DecodecThread_car;)Lcom/igrs/medialib/DecoderCallback;
    .locals 0

    .line 16
    iget-object p0, p0, Lcom/igrs/medialib/DecodecThread_car;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    return-object p0
.end method


# virtual methods
.method public onDestroy()V
    .locals 5

    const-string v0, "H264Decoder->destroy "

    const-string v1, "DecodecThread_bak"

    .line 278
    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 279
    iput v0, p0, Lcom/igrs/medialib/DecodecThread_car;->d_count:I

    .line 280
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_car;->isRunning:Z

    .line 281
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 283
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 284
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 286
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "H264Decoder->mMediaCodec->destroy e:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 289
    :goto_0
    iput-object v2, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    .line 292
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_car;->thread:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    .line 293
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 297
    iput-object v2, p0, Lcom/igrs/medialib/DecodecThread_car;->thread:Ljava/lang/Thread;

    .line 298
    throw v0

    .line 297
    :catch_1
    :cond_1
    :goto_1
    iput-object v2, p0, Lcom/igrs/medialib/DecodecThread_car;->thread:Ljava/lang/Thread;

    const-string v0, "H264Decoder->destroy end"

    .line 299
    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized reset()V
    .locals 4

    const-string v0, "H264Decoder Decoder->reset  try drest e:"

    const-string v1, "H264Decoder ->reset()  size="

    monitor-enter p0

    :try_start_0
    const-string v2, "DecodecThread_bak"

    .line 262
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_car;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " mSurface sValid:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_car;->mSurface:Landroid/view/Surface;

    invoke-virtual {v3}, Landroid/view/Surface;->isValid()Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 264
    :try_start_1
    invoke-virtual {p0}, Lcom/igrs/medialib/DecodecThread_car;->onDestroy()V

    .line 266
    invoke-virtual {p0}, Lcom/igrs/medialib/DecodecThread_car;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 268
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    const-string v2, "DecodecThread_bak"

    .line 269
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_car;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v0, :cond_0

    const/4 v1, -0x1

    .line 271
    invoke-virtual {v0, v1}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 274
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public run()V
    .locals 25

    move-object/from16 v1, p0

    const-string v2, " size:"

    .line 88
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v0, -0x8

    .line 95
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    move v8, v5

    move v9, v8

    .line 96
    :catch_0
    :goto_0
    iget-boolean v0, v1, Lcom/igrs/medialib/DecodecThread_car;->isRunning:Z

    const-string v10, "DecodecThread_bak"

    if-eqz v0, :cond_a

    .line 97
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    if-nez v0, :cond_0

    const-wide/16 v10, 0x32

    .line 99
    :try_start_0
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    const/4 v11, 0x1

    .line 105
    :try_start_1
    iput v5, v1, Lcom/igrs/medialib/DecodecThread_car;->d_count:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_e

    .line 107
    :try_start_2
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_car;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    const/16 v12, 0x8

    if-nez v8, :cond_5

    .line 109
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "DecodeInputThread need  first key   name:"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v14, v1, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v14}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_c

    move v14, v5

    move v13, v8

    move-object v8, v0

    move v0, v14

    .line 112
    :goto_1
    :try_start_3
    iget-boolean v15, v1, Lcom/igrs/medialib/DecodecThread_car;->isRunning:Z

    if-eqz v15, :cond_4

    if-nez v0, :cond_4

    add-int/2addr v14, v11

    .line 114
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_7

    move v15, v12

    :goto_2
    const/16 v11, 0x1e

    const-string v5, " "

    if-ge v15, v11, :cond_1

    .line 116
    :try_start_4
    aget-byte v11, v8, v15

    invoke-virtual {v0, v11}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    add-int/lit8 v15, v15, 0x1

    const/4 v5, 0x0

    goto :goto_2

    :catch_1
    move-exception v0

    move-wide/from16 v23, v3

    move v8, v13

    goto/16 :goto_8

    :cond_1
    :try_start_5
    new-array v11, v12, [B
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_6

    const/4 v15, 0x0

    .line 120
    :try_start_6
    invoke-static {v8, v15, v11, v15, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5

    move/from16 v17, v13

    .line 121
    :try_start_7
    invoke-static {v11}, Lcom/igrs/medialib/MediaUtil;->BytesToLong([B)J

    move-result-wide v12

    .line 123
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "H264Decoder "

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " data->"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v11, 0x8

    .line 124
    invoke-static {v8, v11}, Lcom/igrs/medialib/MediaUtil;->checkIsIFrame([BI)Z

    move-result v12

    if-nez v12, :cond_2

    .line 127
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_car;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, [B
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    move v5, v12

    move/from16 v13, v17

    goto/16 :goto_4

    .line 131
    :cond_2
    :try_start_8
    array-length v0, v8

    const/16 v11, 0x8

    sub-int/2addr v0, v11

    new-array v0, v0, [B

    .line 132
    array-length v13, v8

    sub-int/2addr v13, v11

    const/4 v15, 0x0

    invoke-static {v8, v11, v0, v15, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 134
    invoke-static {v0}, Lcom/igrs/medialib/H264SPSPaser;->getSizeFromSps([B)[I

    move-result-object v0

    if-eqz v0, :cond_3

    .line 135
    array-length v11, v0

    const/4 v13, 0x2

    if-ne v11, v13, :cond_3

    .line 136
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "H264Decoder sps size:"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v11, 0x0

    aget v13, v0, v11

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v11, "x"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/4 v11, 0x1

    aget v0, v0, v11

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 138
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "H264Decoder sps size null "

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v11, 0x8

    aget-byte v13, v8, v11

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v11, 0x9

    aget-byte v11, v8, v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v11, 0xa

    aget-byte v11, v8, v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v11, 0xb

    aget-byte v11, v8, v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v5, 0xc

    aget-byte v5, v8, v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_3

    :catch_2
    move-exception v0

    .line 141
    :try_start_9
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "H264Decoder sps e:"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v10, v5}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 144
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "H264Decoder  find  first key dif:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    move v5, v12

    sub-long v11, v17, v3

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3

    const/4 v13, 0x1

    :goto_4
    move v0, v5

    const/4 v5, 0x0

    const/4 v11, 0x1

    const/16 v12, 0x8

    goto/16 :goto_1

    :catch_3
    move-exception v0

    move-wide/from16 v23, v3

    const/4 v8, 0x1

    goto/16 :goto_8

    :catch_4
    move-exception v0

    goto :goto_5

    :catch_5
    move-exception v0

    move/from16 v17, v13

    move-wide/from16 v23, v3

    move v14, v15

    goto :goto_6

    :catch_6
    move-exception v0

    move/from16 v17, v13

    :goto_5
    move-wide/from16 v23, v3

    move/from16 v8, v17

    goto/16 :goto_8

    :cond_4
    move/from16 v17, v13

    move-object v0, v8

    move/from16 v8, v17

    goto :goto_7

    :catch_7
    move-exception v0

    move/from16 v17, v13

    move-wide/from16 v23, v3

    move v14, v5

    :goto_6
    move/from16 v8, v17

    goto/16 :goto_a

    :cond_5
    :goto_7
    if-eqz v0, :cond_7

    .line 148
    :try_start_a
    array-length v5, v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_b

    if-nez v5, :cond_6

    goto/16 :goto_9

    .line 157
    :cond_6
    :try_start_b
    iget-object v5, v1, Lcom/igrs/medialib/DecodecThread_car;->intputBufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v5}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 158
    iget-object v11, v1, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v11

    .line 159
    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    const/16 v12, 0x8

    new-array v13, v12, [B
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_a

    const/4 v14, 0x0

    .line 163
    :try_start_c
    invoke-static {v0, v14, v13, v14, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 164
    array-length v15, v0

    sub-int/2addr v15, v12

    new-array v12, v15, [B
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_9

    move-wide/from16 v23, v3

    const/16 v3, 0x8

    .line 165
    :try_start_d
    invoke-static {v0, v3, v12, v14, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 166
    invoke-virtual {v11, v12}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 167
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v17

    const/16 v18, 0x0

    invoke-static {v13}, Lcom/igrs/medialib/MediaUtil;->BytesToLong([B)J

    move-result-wide v3

    const-wide/16 v11, 0x3e8

    div-long v20, v3, v11

    const/16 v22, 0x0

    move-object/from16 v16, v0

    move/from16 v19, v15

    invoke-virtual/range {v16 .. v22}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    add-int/lit8 v9, v9, 0x1

    .line 174
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v6

    const-wide/16 v11, 0xbb8

    cmp-long v0, v3, v11

    if-ltz v0, :cond_9

    .line 175
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_d

    .line 176
    :try_start_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " fps----------->count:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    div-int/lit8 v5, v9, 0x3

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, v1, Lcom/igrs/medialib/DecodecThread_car;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v5}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " name:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, v1, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v5}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_8

    move-wide v6, v3

    move v9, v14

    goto/16 :goto_c

    :catch_8
    move-exception v0

    move-wide v6, v3

    goto :goto_b

    :catch_9
    move-exception v0

    move-wide/from16 v23, v3

    goto :goto_b

    :catch_a
    move-exception v0

    move-wide/from16 v23, v3

    const/4 v14, 0x0

    goto :goto_b

    :catch_b
    move-exception v0

    move-wide/from16 v23, v3

    :goto_8
    const/4 v14, 0x0

    goto :goto_a

    :cond_7
    :goto_9
    move-wide/from16 v23, v3

    const/4 v14, 0x0

    goto/16 :goto_c

    :catch_c
    move-exception v0

    move-wide/from16 v23, v3

    move v14, v5

    .line 152
    :goto_a
    :try_start_f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "find  first e="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_d

    goto/16 :goto_c

    :catch_d
    move-exception v0

    goto :goto_b

    :catch_e
    move-exception v0

    move-wide/from16 v23, v3

    move v14, v5

    .line 180
    :goto_b
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "H264Decoder DecodeThread  e="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " d_count:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v1, Lcom/igrs/medialib/DecodecThread_car;->d_count:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lcom/igrs/medialib/DecodecThread_car;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v4}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 183
    :try_start_10
    iget v3, v1, Lcom/igrs/medialib/DecodecThread_car;->d_count:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, v1, Lcom/igrs/medialib/DecodecThread_car;->d_count:I

    .line 184
    rem-int/lit8 v3, v3, 0x3c

    if-nez v3, :cond_8

    iget-object v3, v1, Lcom/igrs/medialib/DecodecThread_car;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v3

    const/16 v4, 0x14

    if-lt v3, v4, :cond_8

    .line 185
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 186
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "H264Decoder DecodeThread   d_count="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v1, Lcom/igrs/medialib/DecodecThread_car;->d_count:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lcom/igrs/medialib/DecodecThread_car;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v4}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " e="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    invoke-virtual/range {p0 .. p0}, Lcom/igrs/medialib/DecodecThread_car;->reset()V

    goto :goto_c

    :cond_8
    const-wide/16 v3, 0x1e

    .line 189
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_f

    goto :goto_c

    :catch_f
    move-exception v0

    .line 192
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "H264Decoder DecodeThread    e1="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :goto_c
    move v5, v14

    move-wide/from16 v3, v23

    goto/16 :goto_0

    :cond_a
    const-string v0, "H264Decoder  DecodeThread( )  \n\n ===stop output DecodeThread==="

    .line 196
    invoke-static {v10, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public start()V
    .locals 8

    const-string v0, "DecodecThread_bak"

    const/4 v1, 0x0

    .line 205
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_car;->d_count:I

    .line 206
    iput-boolean v1, p0, Lcom/igrs/medialib/DecodecThread_car;->isRunning:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 208
    :try_start_0
    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread_car;->mSurface:Landroid/view/Surface;

    if-eqz v4, :cond_1

    .line 212
    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread_car;->mime_type:Ljava/lang/String;

    iget v5, p0, Lcom/igrs/medialib/DecodecThread_car;->width:I

    iget v6, p0, Lcom/igrs/medialib/DecodecThread_car;->height:I

    invoke-static {v4, v5, v6}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v4

    iput-object v4, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaFormat:Landroid/media/MediaFormat;

    const-string v4, "H264Decoder->start "

    .line 219
    invoke-static {v0, v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    iput-boolean v3, p0, Lcom/igrs/medialib/DecodecThread_car;->isRunning:Z

    .line 221
    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread_car;->mime_type:Ljava/lang/String;

    invoke-static {v4}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v4

    iput-object v4, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    .line 223
    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_car;->callback:Landroid/media/MediaCodec$Callback;

    new-instance v6, Landroid/os/Handler;

    invoke-direct {v6}, Landroid/os/Handler;-><init>()V

    invoke-virtual {v4, v5, v6}, Landroid/media/MediaCodec;->setCallback(Landroid/media/MediaCodec$Callback;Landroid/os/Handler;)V

    .line 226
    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaFormat:Landroid/media/MediaFormat;

    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_car;->mSurface:Landroid/view/Surface;

    invoke-virtual {v4, v5, v6, v2, v1}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 227
    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v4}, Landroid/media/MediaCodec;->start()V

    const-string v4, "H264Decoder->start  \u786c\u89e3\u6210\u529f"

    .line 228
    invoke-static {v0, v4}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread_car;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v4, :cond_0

    .line 230
    invoke-virtual {v4, v3}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 232
    :cond_0
    iput-boolean v3, p0, Lcom/igrs/medialib/DecodecThread_car;->isRunning:Z

    goto/16 :goto_1

    :cond_1
    const-string v4, "H264Decoder->start  startDecoder failed, please check the MediaCodec is init correct"

    .line 209
    invoke-static {v0, v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "H264Decoder startDecoder failed, please check the Surface"

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v4

    .line 234
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "H264Decoder->start  \u786c\u89e3\u5931\u8d25  e:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    :try_start_1
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_car;->mime_type:Ljava/lang/String;

    const-string v6, "video/avc"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "OMX.google.h264.decoder"

    .line 237
    invoke-static {v5}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v5

    iput-object v5, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    goto :goto_0

    :cond_2
    const-string v5, "OMX.google.hevc.decoder"

    .line 239
    invoke-static {v5}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v5

    iput-object v5, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    .line 241
    :goto_0
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    if-eqz v5, :cond_3

    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_car;->mSurface:Landroid/view/Surface;

    if-eqz v6, :cond_3

    .line 242
    iget-object v7, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaFormat:Landroid/media/MediaFormat;

    invoke-virtual {v5, v7, v6, v2, v1}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 243
    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_car;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v1}, Landroid/media/MediaCodec;->start()V

    :cond_3
    const-string v1, "H264Decoder->start  \u8f6f\u89e3\u6210\u529f"

    .line 245
    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_car;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v1, :cond_4

    const/4 v2, 0x2

    .line 247
    invoke-virtual {v1, v2}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 249
    :cond_4
    iput-boolean v3, p0, Lcom/igrs/medialib/DecodecThread_car;->isRunning:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 251
    :catch_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "H264Decoder->start  \u8f6f\u89e3\u5931\u8d25  e:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_car;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v0, :cond_5

    const/4 v1, -0x1

    .line 253
    invoke-virtual {v0, v1}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 257
    :cond_5
    :goto_1
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_car;->thread:Ljava/lang/Thread;

    .line 258
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public start(Ljava/lang/String;)V
    .locals 0

    .line 200
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread_car;->mime_type:Ljava/lang/String;

    .line 201
    invoke-virtual {p0}, Lcom/igrs/medialib/DecodecThread_car;->start()V

    return-void
.end method
