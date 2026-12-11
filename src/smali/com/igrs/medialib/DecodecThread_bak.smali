.class public Lcom/igrs/medialib/DecodecThread_bak;
.super Lcom/igrs/medialib/BaseDecodecThread;
.source "DecodecThread_bak.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private final bufferInfo:Landroid/media/MediaCodec$BufferInfo;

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

.field private thread:Ljava/lang/Thread;

.field private final timeoutUs:J

.field private width:I


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 41
    invoke-direct {p0}, Lcom/igrs/medialib/BaseDecodecThread;-><init>()V

    const-string v0, "DecodecThread_bak"

    .line 15
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->TAG:Ljava/lang/String;

    const-string v0, "video/avc"

    .line 17
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->mime_type:Ljava/lang/String;

    const/4 v0, 0x1

    .line 18
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->h264_has_time:Z

    .line 25
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->isRunning:Z

    .line 30
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->findFirstKey:Z

    const-wide/16 v1, 0x5

    .line 32
    iput-wide v1, p0, Lcom/igrs/medialib/DecodecThread_bak;->timeoutUs:J

    const/16 v1, 0x438

    .line 36
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_bak;->width:I

    const/16 v1, 0x780

    .line 37
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_bak;->height:I

    .line 55
    iput v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->d_count:I

    return-void
.end method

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

    .line 45
    invoke-direct {p0}, Lcom/igrs/medialib/BaseDecodecThread;-><init>()V

    const-string v0, "DecodecThread_bak"

    .line 15
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->TAG:Ljava/lang/String;

    const-string v1, "video/avc"

    .line 17
    iput-object v1, p0, Lcom/igrs/medialib/DecodecThread_bak;->mime_type:Ljava/lang/String;

    const/4 v1, 0x1

    .line 18
    iput-boolean v1, p0, Lcom/igrs/medialib/DecodecThread_bak;->h264_has_time:Z

    .line 25
    new-instance v1, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v1, p0, Lcom/igrs/medialib/DecodecThread_bak;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const/4 v1, 0x0

    .line 26
    iput-boolean v1, p0, Lcom/igrs/medialib/DecodecThread_bak;->isRunning:Z

    .line 30
    iput-boolean v1, p0, Lcom/igrs/medialib/DecodecThread_bak;->findFirstKey:Z

    const-wide/16 v2, 0x5

    .line 32
    iput-wide v2, p0, Lcom/igrs/medialib/DecodecThread_bak;->timeoutUs:J

    const/16 v2, 0x438

    .line 36
    iput v2, p0, Lcom/igrs/medialib/DecodecThread_bak;->width:I

    const/16 v2, 0x780

    .line 37
    iput v2, p0, Lcom/igrs/medialib/DecodecThread_bak;->height:I

    .line 55
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_bak;->d_count:I

    .line 46
    iput-object p4, p0, Lcom/igrs/medialib/DecodecThread_bak;->mime_type:Ljava/lang/String;

    .line 47
    iput-boolean p5, p0, Lcom/igrs/medialib/DecodecThread_bak;->h264_has_time:Z

    .line 48
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread_bak;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 49
    iput-object p2, p0, Lcom/igrs/medialib/DecodecThread_bak;->mSurface:Landroid/view/Surface;

    .line 50
    iput-object p3, p0, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    .line 51
    iput-object p6, p0, Lcom/igrs/medialib/DecodecThread_bak;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    .line 52
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "DecodeInputThread mime_type:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " h264_has_time:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onDestroy()V
    .locals 5

    .line 290
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "H264Decoder->destroy "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DecodecThread_bak"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 291
    iput v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->d_count:I

    .line 292
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->findFirstKey:Z

    .line 293
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->isRunning:Z

    .line 294
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 296
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 297
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 299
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

    .line 300
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 302
    :goto_0
    iput-object v2, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    .line 305
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->thread:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    .line 306
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 310
    iput-object v2, p0, Lcom/igrs/medialib/DecodecThread_bak;->thread:Ljava/lang/Thread;

    .line 311
    throw v0

    .line 310
    :catch_1
    :cond_1
    :goto_1
    iput-object v2, p0, Lcom/igrs/medialib/DecodecThread_bak;->thread:Ljava/lang/Thread;

    const-string v0, "H264Decoder->destroy end"

    .line 312
    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized reset()V
    .locals 4

    const-string v0, "H264Decoder Decoder->reset "

    const-string v1, "H264Decoder ->reset() "

    monitor-enter p0

    :try_start_0
    const-string v2, "DecodecThread_bak"

    .line 274
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " size="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_bak;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " mSurface sValid:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_bak;->mSurface:Landroid/view/Surface;

    invoke-virtual {v3}, Landroid/view/Surface;->isValid()Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 276
    :try_start_1
    invoke-virtual {p0}, Lcom/igrs/medialib/DecodecThread_bak;->onDestroy()V

    .line 278
    invoke-virtual {p0}, Lcom/igrs/medialib/DecodecThread_bak;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 280
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    const-string v2, "DecodecThread_bak"

    .line 281
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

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

    .line 282
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v0, :cond_0

    const/4 v1, -0x1

    .line 283
    invoke-virtual {v0, v1}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 286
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
    .locals 39

    move-object/from16 v1, p0

    const-string v2, "crop-bottom"

    const-string v3, "crop-top"

    const-string v4, "crop-right"

    const-string v5, "crop-left"

    const-string v6, "  d_count="

    const-string v7, "  e1="

    const-string v8, "H264Decoder DecodeThread  "

    const-string v9, " size:"

    .line 59
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    .line 72
    :goto_0
    iget-boolean v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->isRunning:Z

    const-string v13, "H264Decoder "

    const-string v14, "DecodecThread_bak"

    if-eqz v0, :cond_17

    .line 73
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    if-nez v0, :cond_0

    const-wide/16 v13, 0x32

    .line 75
    :try_start_0
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-object v13, v3

    move-object/from16 v32, v6

    move-object/from16 v21, v7

    move-object/from16 v31, v8

    move-object v3, v2

    move-object v6, v4

    move-object v2, v5

    const/4 v5, 0x0

    goto/16 :goto_14

    :cond_0
    move-object/from16 v20, v13

    const-wide/16 v12, 0x5

    move-object/from16 v21, v7

    .line 81
    :try_start_1
    invoke-virtual {v0, v12, v13}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v12
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1a

    if-ltz v12, :cond_14

    const/4 v13, 0x0

    .line 84
    :try_start_2
    iput v13, v1, Lcom/igrs/medialib/DecodecThread_bak;->d_count:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_14

    const-wide/16 v29, 0x3e8

    .line 87
    :try_start_3
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 88
    iget-boolean v13, v1, Lcom/igrs/medialib/DecodecThread_bak;->findFirstKey:Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_12

    const-string v7, "x"

    move-object/from16 v31, v8

    const-string v8, " name:"

    move-object/from16 v32, v6

    if-nez v13, :cond_7

    .line 89
    :try_start_4
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DecodeInputThread need  first key "

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v13, v1, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v13, v1, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v13}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v14, v6}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6

    move-object v6, v0

    move-object/from16 v33, v2

    const/4 v0, 0x0

    const/4 v13, 0x0

    .line 92
    :goto_1
    :try_start_5
    iget-boolean v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->isRunning:Z

    if-eqz v2, :cond_6

    if-nez v0, :cond_6

    const/4 v2, 0x1

    add-int/2addr v13, v2

    .line 94
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 95
    iget-boolean v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->h264_has_time:Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    if-eqz v2, :cond_1

    const/16 v2, 0x8

    goto :goto_2

    :cond_1
    const/4 v2, 0x0

    :goto_2
    move-object/from16 v34, v3

    :goto_3
    const/16 v3, 0x1e

    move-object/from16 v35, v4

    const-string v4, " "

    if-ge v2, v3, :cond_2

    .line 96
    :try_start_6
    aget-byte v3, v6, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v4, v35

    goto :goto_3

    :cond_2
    const/16 v2, 0x8

    new-array v3, v2, [B
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    move-object/from16 v36, v5

    const/4 v5, 0x0

    .line 100
    :try_start_7
    invoke-static {v6, v5, v3, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    .line 101
    :try_start_8
    invoke-static {v3}, Lcom/igrs/medialib/MediaUtil;->BytesToLong([B)J

    move-result-wide v2

    .line 103
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v37, v8

    move-object/from16 v8, v20

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " data->"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    iget-boolean v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->h264_has_time:Z

    if-eqz v0, :cond_3

    const/16 v0, 0x8

    goto :goto_4

    :cond_3
    const/4 v0, 0x0

    :goto_4
    invoke-static {v6, v0}, Lcom/igrs/medialib/MediaUtil;->checkIsIFrame([BI)Z

    move-result v2

    if-nez v2, :cond_4

    .line 107
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, [B

    move/from16 v20, v2

    goto/16 :goto_7

    :cond_4
    const/4 v3, 0x1

    .line 109
    iput-boolean v3, v1, Lcom/igrs/medialib/DecodecThread_bak;->findFirstKey:Z
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_10

    .line 111
    :try_start_9
    array-length v0, v6

    const/16 v3, 0x8

    sub-int/2addr v0, v3

    new-array v0, v0, [B

    .line 112
    array-length v5, v6
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2

    sub-int/2addr v5, v3

    move/from16 v20, v2

    const/4 v2, 0x0

    :try_start_a
    invoke-static {v6, v3, v0, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 114
    invoke-static {v0}, Lcom/igrs/medialib/H264SPSPaser;->getSizeFromSps([B)[I

    move-result-object v0

    if-eqz v0, :cond_5

    .line 115
    array-length v2, v0

    const/4 v3, 0x2

    if-ne v2, v3, :cond_5

    .line 116
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "H264Decoder sps size:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x0

    aget v4, v0, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x1

    aget v0, v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    .line 118
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "H264Decoder sps size null "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x8

    aget-byte v3, v6, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x9

    aget-byte v2, v6, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0xa

    aget-byte v2, v6, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0xb

    aget-byte v2, v6, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0xc

    aget-byte v2, v6, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1

    goto :goto_6

    :catch_1
    move-exception v0

    goto :goto_5

    :catch_2
    move-exception v0

    move/from16 v20, v2

    .line 121
    :goto_5
    :try_start_b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "H264Decoder sps e:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 124
    :goto_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "H264Decoder  find "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  first key dif:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v10

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_7
    move/from16 v0, v20

    move-object/from16 v3, v34

    move-object/from16 v4, v35

    move-object/from16 v5, v36

    move-object/from16 v20, v8

    move-object/from16 v8, v37

    goto/16 :goto_1

    :catch_3
    move-exception v0

    move-object/from16 v3, v33

    move-object/from16 v13, v34

    move-object/from16 v6, v35

    move-object/from16 v2, v36

    goto/16 :goto_13

    :catch_4
    move-exception v0

    move-object v2, v5

    move-object/from16 v3, v33

    move-object/from16 v13, v34

    move-object/from16 v6, v35

    goto/16 :goto_12

    :cond_6
    move-object/from16 v34, v3

    move-object/from16 v35, v4

    move-object/from16 v36, v5

    move-object/from16 v37, v8

    move-object/from16 v8, v20

    move-object v0, v6

    goto :goto_8

    :catch_5
    move-exception v0

    move-object v13, v3

    move-object v6, v4

    move-object v2, v5

    move-object/from16 v3, v33

    goto/16 :goto_12

    :catch_6
    move-exception v0

    move-object v13, v3

    move-object v6, v4

    move-object v3, v2

    goto/16 :goto_11

    :cond_7
    move-object/from16 v33, v2

    move-object/from16 v34, v3

    move-object/from16 v35, v4

    move-object/from16 v36, v5

    move-object/from16 v37, v8

    move-object/from16 v8, v20

    :goto_8
    if-eqz v0, :cond_12

    .line 128
    array-length v2, v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_10

    if-nez v2, :cond_8

    goto/16 :goto_10

    .line 139
    :cond_8
    :try_start_c
    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v2, v12}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 140
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 142
    iget-boolean v3, v1, Lcom/igrs/medialib/DecodecThread_bak;->h264_has_time:Z
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_f

    if-eqz v3, :cond_9

    const/16 v3, 0x8

    :try_start_d
    new-array v4, v3, [B
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_8

    const/4 v5, 0x0

    .line 144
    :try_start_e
    invoke-static {v0, v5, v4, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 145
    array-length v6, v0

    sub-int/2addr v6, v3

    new-array v13, v6, [B

    .line 146
    invoke-static {v0, v3, v13, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 147
    invoke-virtual {v2, v13}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 148
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    const/16 v24, 0x0

    invoke-static {v4}, Lcom/igrs/medialib/MediaUtil;->BytesToLong([B)J

    move-result-wide v2

    div-long v26, v2, v29

    const/16 v28, 0x0

    move-object/from16 v22, v0

    move/from16 v23, v12

    move/from16 v25, v6

    invoke-virtual/range {v22 .. v28}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_7

    goto :goto_a

    :catch_7
    move-exception v0

    goto :goto_9

    :catch_8
    move-exception v0

    const/4 v5, 0x0

    :goto_9
    move-object/from16 v8, v21

    move-object/from16 v12, v31

    move-object/from16 v4, v32

    move-object/from16 v3, v33

    move-object/from16 v13, v34

    move-object/from16 v6, v35

    move-object/from16 v2, v36

    goto/16 :goto_19

    :cond_9
    const/4 v5, 0x0

    .line 151
    :try_start_f
    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 152
    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    const/16 v24, 0x0

    array-length v0, v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    div-long v26, v3, v29

    const/16 v28, 0x0

    move-object/from16 v22, v2

    move/from16 v23, v12

    move/from16 v25, v0

    invoke-virtual/range {v22 .. v28}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    :goto_a
    add-int/lit8 v15, v15, 0x1

    .line 155
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_e

    sub-long v2, v2, v16

    const-wide/16 v12, 0xbb8

    cmp-long v0, v2, v12

    if-ltz v0, :cond_a

    .line 156
    :try_start_10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    .line 157
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " fps-----"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "------>count:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    div-int/lit8 v2, v15, 0x3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v2, v37

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_7

    move v15, v5

    .line 161
    :cond_a
    :try_start_11
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v3, 0x1

    invoke-virtual {v0, v2, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v0

    .line 162
    :goto_b
    iget-boolean v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->isRunning:Z
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_e

    if-eqz v2, :cond_b

    if-ltz v0, :cond_b

    .line 164
    :try_start_12
    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    const/4 v3, 0x1

    invoke-virtual {v2, v0, v3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 165
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v2, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v0
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_7

    goto :goto_b

    :cond_b
    const-wide/16 v3, 0x0

    const/4 v2, -0x2

    if-ne v0, v2, :cond_10

    .line 168
    :try_start_13
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v0

    const-string v2, "width"

    .line 169
    invoke-virtual {v0, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->width:I
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_e

    move-object/from16 v2, v36

    .line 170
    :try_start_14
    invoke-virtual {v0, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v6
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_d

    if-eqz v6, :cond_c

    move-object/from16 v6, v35

    :try_start_15
    invoke-virtual {v0, v6}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_d

    .line 171
    invoke-virtual {v0, v6}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v12

    const/4 v13, 0x1

    add-int/2addr v12, v13

    invoke-virtual {v0, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v13

    sub-int/2addr v12, v13

    iput v12, v1, Lcom/igrs/medialib/DecodecThread_bak;->width:I
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_9

    goto :goto_c

    :catch_9
    move-exception v0

    move-object/from16 v8, v21

    move-object/from16 v12, v31

    move-object/from16 v4, v32

    move-object/from16 v3, v33

    move-object/from16 v13, v34

    goto/16 :goto_19

    :cond_c
    move-object/from16 v6, v35

    :cond_d
    :goto_c
    :try_start_16
    const-string v12, "height"

    .line 173
    invoke-virtual {v0, v12}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v12

    iput v12, v1, Lcom/igrs/medialib/DecodecThread_bak;->height:I
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_c

    move-object/from16 v13, v34

    .line 174
    :try_start_17
    invoke-virtual {v0, v13}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v12
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_b

    if-eqz v12, :cond_e

    move-object/from16 v12, v33

    :try_start_18
    invoke-virtual {v0, v12}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v18

    if-eqz v18, :cond_f

    .line 175
    invoke-virtual {v0, v12}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v18

    const/16 v19, 0x1

    add-int/lit8 v18, v18, 0x1

    invoke-virtual {v0, v13}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v19

    sub-int v3, v18, v19

    iput v3, v1, Lcom/igrs/medialib/DecodecThread_bak;->height:I

    goto :goto_d

    :cond_e
    move-object/from16 v12, v33

    .line 178
    :cond_f
    :goto_d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " size changed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v1, Lcom/igrs/medialib/DecodecThread_bak;->width:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v1, Lcom/igrs/medialib/DecodecThread_bak;->height:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nMediaCodec.INFO_OUTPUT_FORMAT_CHANGED encoder output format changed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    iget-object v3, v1, Lcom/igrs/medialib/DecodecThread_bak;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v3, :cond_11

    .line 180
    iget v4, v1, Lcom/igrs/medialib/DecodecThread_bak;->width:I

    iget v7, v1, Lcom/igrs/medialib/DecodecThread_bak;->height:I

    invoke-virtual {v3, v4, v7, v0}, Lcom/igrs/medialib/DecoderCallback;->decoderSizeChage(IILandroid/media/MediaFormat;)V

    const-wide/16 v3, 0x2d

    .line 181
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_a

    goto :goto_e

    :catch_a
    move-exception v0

    move-object v3, v12

    goto/16 :goto_15

    :catch_b
    move-exception v0

    goto :goto_f

    :catch_c
    move-exception v0

    move-object/from16 v13, v34

    goto :goto_f

    :catch_d
    move-exception v0

    move-object/from16 v13, v34

    move-object/from16 v6, v35

    goto :goto_f

    :cond_10
    move-object/from16 v12, v33

    move-object/from16 v13, v34

    move-object/from16 v6, v35

    move-object/from16 v2, v36

    :cond_11
    :goto_e
    move-object v3, v12

    move-object/from16 v8, v21

    move-object/from16 v12, v31

    move-object/from16 v4, v32

    goto/16 :goto_1a

    :catch_e
    move-exception v0

    move-object/from16 v13, v34

    move-object/from16 v6, v35

    move-object/from16 v2, v36

    goto :goto_f

    :catch_f
    move-exception v0

    move-object/from16 v13, v34

    move-object/from16 v6, v35

    move-object/from16 v2, v36

    const/4 v5, 0x0

    :goto_f
    move-object/from16 v8, v21

    move-object/from16 v12, v31

    move-object/from16 v4, v32

    move-object/from16 v3, v33

    goto/16 :goto_19

    :catch_10
    move-exception v0

    move-object/from16 v3, v33

    move-object/from16 v13, v34

    move-object/from16 v6, v35

    move-object/from16 v2, v36

    goto :goto_12

    :cond_12
    :goto_10
    move-object/from16 v3, v33

    move-object/from16 v13, v34

    move-object/from16 v6, v35

    move-object/from16 v2, v36

    const/4 v5, 0x0

    .line 129
    :try_start_19
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    div-long v26, v7, v29

    const/16 v28, 0x0

    move-object/from16 v22, v0

    move/from16 v23, v12

    invoke-virtual/range {v22 .. v28}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_11

    goto :goto_14

    :catch_11
    move-exception v0

    goto :goto_13

    :catch_12
    move-exception v0

    move-object v13, v3

    move-object/from16 v32, v6

    move-object/from16 v31, v8

    move-object v3, v2

    move-object v6, v4

    :goto_11
    move-object v2, v5

    :goto_12
    const/4 v5, 0x0

    .line 133
    :goto_13
    :try_start_1a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Main get data<0 e="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    if-eqz v0, :cond_13

    const/16 v24, 0x0

    const/16 v25, 0x0

    .line 135
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    div-long v26, v7, v29

    const/16 v28, 0x0

    move-object/from16 v22, v0

    move/from16 v23, v12

    invoke-virtual/range {v22 .. v28}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_13

    :cond_13
    :goto_14
    move-object v5, v2

    move-object v2, v3

    move-object v4, v6

    move-object v3, v13

    move-object/from16 v7, v21

    move-object/from16 v8, v31

    move-object/from16 v6, v32

    goto/16 :goto_0

    :catch_13
    move-exception v0

    :goto_15
    move-object/from16 v8, v21

    move-object/from16 v12, v31

    goto :goto_16

    :catch_14
    move-exception v0

    move-object/from16 v32, v6

    move-object v6, v4

    move-object/from16 v38, v3

    move-object v3, v2

    move-object v2, v5

    move v5, v13

    move-object/from16 v13, v38

    move-object v12, v8

    move-object/from16 v8, v21

    :goto_16
    move-object/from16 v4, v32

    goto/16 :goto_19

    :cond_14
    move-object v13, v3

    move-object/from16 v32, v6

    move-object/from16 v31, v8

    move-object v3, v2

    move-object v6, v4

    move-object v2, v5

    const/4 v5, 0x0

    .line 187
    :try_start_1b
    iget v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->d_count:I

    const/4 v4, 0x1

    add-int/2addr v0, v4

    iput v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->d_count:I

    .line 188
    rem-int/lit8 v0, v0, 0x64

    if-nez v0, :cond_15

    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_bak;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    const/16 v4, 0x50

    if-lt v0, v4, :cond_15

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "H264Decoder reset DecodeThread "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, v1, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_16

    move-object/from16 v4, v32

    :try_start_1c
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v7, v1, Lcom/igrs/medialib/DecodecThread_bak;->d_count:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread_bak;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v7}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " inputBufferIndex="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    invoke-virtual/range {p0 .. p0}, Lcom/igrs/medialib/DecodecThread_bak;->reset()V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_15

    goto :goto_17

    :catch_15
    move-exception v0

    goto :goto_18

    :cond_15
    move-object/from16 v4, v32

    :goto_17
    move-object/from16 v8, v21

    move-object/from16 v12, v31

    goto/16 :goto_1a

    :catch_16
    move-exception v0

    move-object/from16 v4, v32

    .line 193
    :goto_18
    :try_start_1d
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_19

    move-object/from16 v12, v31

    :try_start_1e
    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_18

    move-object/from16 v8, v21

    :try_start_1f
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_17

    goto/16 :goto_1a

    :catch_17
    move-exception v0

    goto :goto_19

    :catch_18
    move-exception v0

    move-object/from16 v8, v21

    goto :goto_19

    :catch_19
    move-exception v0

    move-object/from16 v8, v21

    move-object/from16 v12, v31

    goto :goto_19

    :catch_1a
    move-exception v0

    move-object v13, v3

    move-object v12, v8

    move-object/from16 v8, v21

    move-object v3, v2

    move-object v2, v5

    const/4 v5, 0x0

    move-object/from16 v38, v6

    move-object v6, v4

    move-object/from16 v4, v38

    .line 197
    :goto_19
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v5, "H264Decoder DecodeThread  e="

    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " d_count:"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v7, v1, Lcom/igrs/medialib/DecodecThread_bak;->d_count:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread_bak;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v7}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 200
    :try_start_20
    iget v5, v1, Lcom/igrs/medialib/DecodecThread_bak;->d_count:I

    const/4 v7, 0x1

    add-int/2addr v5, v7

    iput v5, v1, Lcom/igrs/medialib/DecodecThread_bak;->d_count:I

    .line 201
    rem-int/lit8 v5, v5, 0x3c

    if-nez v5, :cond_16

    iget-object v5, v1, Lcom/igrs/medialib/DecodecThread_bak;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v5}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v5

    const/16 v7, 0x14

    if-lt v5, v7, :cond_16

    .line 202
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 203
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "H264Decoder DecodeThread "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v7, v1, Lcom/igrs/medialib/DecodecThread_bak;->d_count:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread_bak;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v7}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " e="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    invoke-virtual/range {p0 .. p0}, Lcom/igrs/medialib/DecodecThread_bak;->reset()V

    goto :goto_1a

    :cond_16
    const-wide/16 v21, 0x1e

    .line 206
    invoke-static/range {v21 .. v22}, Ljava/lang/Thread;->sleep(J)V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_1b

    goto :goto_1a

    :catch_1b
    move-exception v0

    .line 209
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1a
    move-object v5, v2

    move-object v2, v3

    move-object v7, v8

    move-object v8, v12

    move-object v3, v13

    move-object/from16 v38, v6

    move-object v6, v4

    move-object/from16 v4, v38

    goto/16 :goto_0

    :cond_17
    move-object v8, v13

    .line 213
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " DecodeThread( )  \n\n ===stop output DecodeThread==="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public start()V
    .locals 9

    const-string v0, "DecodecThread_bak"

    const-string v1, "H264Decoder->start "

    const/4 v2, 0x0

    .line 220
    iput v2, p0, Lcom/igrs/medialib/DecodecThread_bak;->d_count:I

    .line 221
    iput-boolean v2, p0, Lcom/igrs/medialib/DecodecThread_bak;->isRunning:Z

    .line 222
    iput-boolean v2, p0, Lcom/igrs/medialib/DecodecThread_bak;->findFirstKey:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 224
    :try_start_0
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_bak;->mSurface:Landroid/view/Surface;

    if-eqz v5, :cond_1

    .line 228
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_bak;->mime_type:Ljava/lang/String;

    iget v6, p0, Lcom/igrs/medialib/DecodecThread_bak;->width:I

    iget v7, p0, Lcom/igrs/medialib/DecodecThread_bak;->height:I

    invoke-static {v5, v6, v7}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v5

    iput-object v5, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaFormat:Landroid/media/MediaFormat;

    .line 230
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaFormat:Landroid/media/MediaFormat;

    const-string v6, "low-latency"

    invoke-virtual {v5, v6, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 232
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaFormat:Landroid/media/MediaFormat;

    const-string v6, "priority"

    invoke-virtual {v5, v6, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 234
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaFormat:Landroid/media/MediaFormat;

    const-string v6, "frame-rate"

    const/16 v7, 0x3c

    invoke-virtual {v5, v6, v7}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 235
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    iput-boolean v4, p0, Lcom/igrs/medialib/DecodecThread_bak;->isRunning:Z

    .line 237
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_bak;->mime_type:Ljava/lang/String;

    invoke-static {v5}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v5

    iput-object v5, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    .line 238
    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaFormat:Landroid/media/MediaFormat;

    iget-object v7, p0, Lcom/igrs/medialib/DecodecThread_bak;->mSurface:Landroid/view/Surface;

    invoke-virtual {v5, v6, v7, v3, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 239
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v5}, Landroid/media/MediaCodec;->start()V

    .line 240
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u786c\u89e3\u6210\u529f"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_bak;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v5, :cond_0

    .line 242
    invoke-virtual {v5, v4}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 244
    :cond_0
    iput-boolean v4, p0, Lcom/igrs/medialib/DecodecThread_bak;->isRunning:Z

    goto/16 :goto_1

    .line 225
    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " startDecoder failed, please check the MediaCodec is init correct"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v6, "H264Decoder startDecoder failed, please check the Surface"

    invoke-direct {v5, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v5

    .line 246
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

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

    .line 248
    :try_start_1
    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_bak;->mime_type:Ljava/lang/String;

    const-string v7, "video/avc"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, "OMX.google.h264.decoder"

    .line 249
    invoke-static {v6}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v6

    iput-object v6, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    goto :goto_0

    :cond_2
    const-string v6, "OMX.google.hevc.decoder"

    .line 251
    invoke-static {v6}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v6

    iput-object v6, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    .line 253
    :goto_0
    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    if-eqz v6, :cond_3

    iget-object v7, p0, Lcom/igrs/medialib/DecodecThread_bak;->mSurface:Landroid/view/Surface;

    if-eqz v7, :cond_3

    .line 254
    iget-object v8, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaFormat:Landroid/media/MediaFormat;

    invoke-virtual {v6, v8, v7, v3, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 255
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_bak;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->start()V

    .line 257
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u8f6f\u89e3\u6210\u529f"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_bak;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v2, :cond_4

    const/4 v3, 0x2

    .line 259
    invoke-virtual {v2, v3}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 261
    :cond_4
    iput-boolean v4, p0, Lcom/igrs/medialib/DecodecThread_bak;->isRunning:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 263
    :catch_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_bak;->dev_id:Ljava/lang/String;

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

    .line 264
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v0, :cond_5

    const/4 v1, -0x1

    .line 265
    invoke-virtual {v0, v1}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 269
    :cond_5
    :goto_1
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_bak;->thread:Ljava/lang/Thread;

    .line 270
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public start(Ljava/lang/String;)V
    .locals 0

    .line 216
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread_bak;->mime_type:Ljava/lang/String;

    .line 217
    invoke-virtual {p0}, Lcom/igrs/medialib/DecodecThread_bak;->start()V

    return-void
.end method
