.class public Lcom/igrs/medialib/DecodecThread_jni;
.super Ljava/lang/Object;
.source "DecodecThread_jni.java"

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

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "DecodecThread_bak"

    .line 16
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->TAG:Ljava/lang/String;

    const-string v0, "video/avc"

    .line 18
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->mime_type:Ljava/lang/String;

    const/4 v0, 0x1

    .line 19
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->h264_has_time:Z

    .line 26
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->isRunning:Z

    .line 31
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->findFirstKey:Z

    const-wide/16 v1, 0x5

    .line 33
    iput-wide v1, p0, Lcom/igrs/medialib/DecodecThread_jni;->timeoutUs:J

    const/16 v1, 0xf00

    .line 34
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_jni;->width:I

    const/16 v1, 0x870

    .line 35
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_jni;->height:I

    .line 52
    iput v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->d_count:I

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

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "DecodecThread_bak"

    .line 16
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->TAG:Ljava/lang/String;

    const-string v0, "video/avc"

    .line 18
    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->mime_type:Ljava/lang/String;

    const/4 v0, 0x1

    .line 19
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->h264_has_time:Z

    .line 26
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->isRunning:Z

    .line 31
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->findFirstKey:Z

    const-wide/16 v1, 0x5

    .line 33
    iput-wide v1, p0, Lcom/igrs/medialib/DecodecThread_jni;->timeoutUs:J

    const/16 v1, 0xf00

    .line 34
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_jni;->width:I

    const/16 v1, 0x870

    .line 35
    iput v1, p0, Lcom/igrs/medialib/DecodecThread_jni;->height:I

    .line 52
    iput v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->d_count:I

    .line 44
    iput-object p4, p0, Lcom/igrs/medialib/DecodecThread_jni;->mime_type:Ljava/lang/String;

    .line 45
    iput-boolean p5, p0, Lcom/igrs/medialib/DecodecThread_jni;->h264_has_time:Z

    .line 46
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread_jni;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 47
    iput-object p2, p0, Lcom/igrs/medialib/DecodecThread_jni;->mSurface:Landroid/view/Surface;

    .line 48
    iput-object p3, p0, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    .line 49
    iput-object p6, p0, Lcom/igrs/medialib/DecodecThread_jni;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    return-void
.end method


# virtual methods
.method public onDestroy()V
    .locals 5

    .line 286
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "H264Decoder->destroy "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DecodecThread_bak"

    invoke-static {v1, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 287
    iput v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->d_count:I

    .line 288
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->findFirstKey:Z

    .line 289
    iput-boolean v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->isRunning:Z

    .line 290
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 292
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 293
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 295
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

    .line 296
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 298
    :goto_0
    iput-object v2, p0, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    .line 301
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->thread:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    .line 302
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 306
    iput-object v2, p0, Lcom/igrs/medialib/DecodecThread_jni;->thread:Ljava/lang/Thread;

    .line 307
    throw v0

    .line 306
    :catch_1
    :cond_1
    :goto_1
    iput-object v2, p0, Lcom/igrs/medialib/DecodecThread_jni;->thread:Ljava/lang/Thread;

    const-string v0, "H264Decoder->destroy end"

    .line 308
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

    .line 270
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " size="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_jni;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " mSurface sValid:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_jni;->mSurface:Landroid/view/Surface;

    invoke-virtual {v3}, Landroid/view/Surface;->isValid()Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 272
    :try_start_1
    invoke-virtual {p0}, Lcom/igrs/medialib/DecodecThread_jni;->onDestroy()V

    const-wide/16 v1, 0x1f4

    .line 273
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 274
    invoke-virtual {p0}, Lcom/igrs/medialib/DecodecThread_jni;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 276
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    const-string v2, "DecodecThread_bak"

    .line 277
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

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

    .line 278
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v0, :cond_0

    const/4 v1, -0x1

    .line 279
    invoke-virtual {v0, v1}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 282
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
    .locals 34

    move-object/from16 v1, p0

    const-string v2, "crop-bottom"

    const-string v3, "crop-top"

    const-string v4, "crop-right"

    const-string v5, "crop-left"

    const-string v6, " size:"

    .line 56
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    .line 66
    :goto_0
    iget-boolean v0, v1, Lcom/igrs/medialib/DecodecThread_jni;->isRunning:Z

    const-string v15, "H264Decoder "

    const-string v10, "DecodecThread_bak"

    if-eqz v0, :cond_13

    .line 67
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    if-nez v0, :cond_0

    const-wide/16 v10, 0x32

    .line 69
    :try_start_0
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-object v10, v2

    move-object v2, v5

    move-wide/from16 v32, v7

    move/from16 v28, v12

    const/4 v5, 0x0

    move-object v8, v3

    move-object v7, v4

    const-wide/16 v3, 0x0

    goto/16 :goto_15

    :cond_0
    move-object/from16 v17, v10

    const-wide/16 v9, 0x5

    .line 75
    :try_start_1
    invoke-virtual {v0, v9, v10}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v9
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_16

    if-ltz v9, :cond_11

    const-wide/16 v26, 0x3e8

    .line 79
    :try_start_2
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_jni;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 80
    iget-boolean v10, v1, Lcom/igrs/medialib/DecodecThread_jni;->findFirstKey:Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_14

    move/from16 v28, v12

    const-string v11, " name:"

    if-nez v10, :cond_6

    .line 81
    :try_start_3
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "DecodeInputThread need  first key "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v12, v1, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v12, v1, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v12}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_5

    move-object/from16 v12, v17

    :try_start_4
    invoke-static {v12, v10}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    move-object/from16 v29, v2

    const/4 v10, 0x0

    const/16 v17, 0x0

    .line 84
    :goto_1
    :try_start_5
    iget-boolean v2, v1, Lcom/igrs/medialib/DecodecThread_jni;->isRunning:Z

    if-eqz v2, :cond_5

    if-nez v10, :cond_5

    const/4 v2, 0x1

    add-int/lit8 v10, v17, 0x1

    .line 86
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    move-object/from16 v17, v3

    .line 87
    :try_start_6
    iget-boolean v3, v1, Lcom/igrs/medialib/DecodecThread_jni;->h264_has_time:Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    if-eqz v3, :cond_1

    const/16 v3, 0x8

    goto :goto_2

    :cond_1
    const/4 v3, 0x0

    :goto_2
    move-object/from16 v30, v4

    :goto_3
    const/16 v4, 0x1e

    if-ge v3, v4, :cond_2

    .line 88
    :try_start_7
    aget-byte v4, v0, v3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v4
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    move-object/from16 v31, v5

    :try_start_8
    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v5, v31

    goto :goto_3

    :catch_1
    move-exception v0

    move-object v2, v5

    move-wide/from16 v32, v7

    move-object/from16 v8, v17

    move-object/from16 v10, v29

    move-object/from16 v7, v30

    goto/16 :goto_10

    :cond_2
    move-object/from16 v31, v5

    .line 90
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " data->"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v12, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    iget-boolean v2, v1, Lcom/igrs/medialib/DecodecThread_jni;->h264_has_time:Z

    if-eqz v2, :cond_3

    const/16 v2, 0x8

    goto :goto_4

    :cond_3
    const/4 v2, 0x0

    :goto_4
    invoke-static {v0, v2}, Lcom/igrs/medialib/MediaUtil;->checkIsIFrame([BI)Z

    move-result v2

    if-nez v2, :cond_4

    .line 93
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_jni;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0xbb8

    invoke-virtual {v0, v4, v5, v3}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    goto :goto_5

    :cond_4
    const/4 v3, 0x1

    .line 95
    iput-boolean v3, v1, Lcom/igrs/medialib/DecodecThread_jni;->findFirstKey:Z

    .line 96
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DecodeInputThread  find "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  first key dif:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v7

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    move-object/from16 v3, v17

    move-object/from16 v4, v30

    move-object/from16 v5, v31

    move/from16 v17, v10

    move v10, v2

    goto/16 :goto_1

    :catch_2
    move-exception v0

    move-object v2, v5

    move-wide/from16 v32, v7

    move-object/from16 v8, v17

    move-object/from16 v10, v29

    const/4 v5, 0x0

    goto/16 :goto_13

    :cond_5
    move-object/from16 v17, v3

    move-object/from16 v30, v4

    move-object/from16 v31, v5

    goto :goto_7

    :catch_3
    move-exception v0

    move-object v2, v5

    move-wide/from16 v32, v7

    move-object/from16 v10, v29

    goto/16 :goto_12

    :catch_4
    move-exception v0

    goto :goto_6

    :catch_5
    move-exception v0

    move-object/from16 v12, v17

    :goto_6
    move-object v10, v2

    move-object v2, v5

    move-wide/from16 v32, v7

    goto/16 :goto_12

    :cond_6
    move-object/from16 v29, v2

    move-object/from16 v30, v4

    move-object/from16 v31, v5

    move-object/from16 v12, v17

    move-object/from16 v17, v3

    :goto_7
    if-eqz v0, :cond_10

    .line 100
    array-length v2, v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_12

    if-nez v2, :cond_7

    goto/16 :goto_11

    .line 110
    :cond_7
    :try_start_9
    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v2, v9}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 111
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 113
    iget-boolean v3, v1, Lcom/igrs/medialib/DecodecThread_jni;->h264_has_time:Z
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_11

    if-eqz v3, :cond_8

    const/16 v3, 0x8

    :try_start_a
    new-array v4, v3, [B
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_8

    const/4 v5, 0x0

    .line 115
    :try_start_b
    invoke-static {v0, v5, v4, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 116
    array-length v10, v0

    sub-int/2addr v10, v3

    new-array v3, v10, [B
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_7

    move-wide/from16 v32, v7

    const/16 v7, 0x8

    .line 117
    :try_start_c
    invoke-static {v0, v7, v3, v5, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 118
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 119
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    const/16 v21, 0x0

    invoke-static {v4}, Lcom/igrs/medialib/MediaUtil;->BytesToLong([B)J

    move-result-wide v2

    div-long v23, v2, v26

    const/16 v25, 0x0

    move-object/from16 v19, v0

    move/from16 v20, v9

    move/from16 v22, v10

    invoke-virtual/range {v19 .. v25}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_6

    goto :goto_a

    :catch_6
    move-exception v0

    goto :goto_8

    :catch_7
    move-exception v0

    move-wide/from16 v32, v7

    goto :goto_8

    :catch_8
    move-exception v0

    move-wide/from16 v32, v7

    const/4 v5, 0x0

    :goto_8
    move-object/from16 v8, v17

    move/from16 v18, v28

    :goto_9
    move-object/from16 v10, v29

    move-object/from16 v7, v30

    move-object/from16 v2, v31

    const-wide/16 v3, 0x0

    goto/16 :goto_1a

    :cond_8
    move-wide/from16 v32, v7

    const/4 v5, 0x0

    .line 122
    :try_start_d
    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 123
    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    const/16 v21, 0x0

    array-length v0, v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    div-long v23, v3, v26

    const/16 v25, 0x0

    move-object/from16 v19, v2

    move/from16 v20, v9

    move/from16 v22, v0

    invoke-virtual/range {v19 .. v25}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_10

    :goto_a
    add-int/lit8 v18, v28, 0x1

    .line 126
    :try_start_e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v13

    const-wide/16 v7, 0xbb8

    cmp-long v0, v2, v7

    if-ltz v0, :cond_9

    .line 127
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 128
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " fps-----"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "------>count:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    div-int/lit8 v2, v18, 0x3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_jni;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    move/from16 v18, v5

    .line 132
    :cond_9
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_jni;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v3, 0xa

    invoke-virtual {v0, v2, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v0

    .line 133
    :goto_b
    iget-boolean v2, v1, Lcom/igrs/medialib/DecodecThread_jni;->isRunning:Z
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_f

    if-eqz v2, :cond_a

    if-ltz v0, :cond_a

    .line 135
    :try_start_f
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    div-long v2, v2, v26

    .line 136
    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_jni;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v2, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 138
    iget-object v4, v1, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v4, v0, v2, v3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IJ)V

    .line 174
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 175
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_jni;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_9

    const-wide/16 v3, 0x0

    :try_start_10
    invoke-virtual {v0, v2, v3, v4}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v0

    goto :goto_b

    :catch_9
    move-exception v0

    const-wide/16 v3, 0x0

    goto/16 :goto_e

    :cond_a
    const-wide/16 v3, 0x0

    const/4 v2, -0x2

    if-ne v0, v2, :cond_e

    .line 179
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v0

    const-string v2, "width"

    .line 180
    invoke-virtual {v0, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/igrs/medialib/DecodecThread_jni;->width:I
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_e

    move-object/from16 v2, v31

    .line 181
    :try_start_11
    invoke-virtual {v0, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v7
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_d

    if-eqz v7, :cond_b

    move-object/from16 v7, v30

    :try_start_12
    invoke-virtual {v0, v7}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_c

    .line 182
    invoke-virtual {v0, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x1

    add-int/2addr v8, v9

    invoke-virtual {v0, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v9

    sub-int/2addr v8, v9

    iput v8, v1, Lcom/igrs/medialib/DecodecThread_jni;->width:I

    goto :goto_c

    :cond_b
    move-object/from16 v7, v30

    :cond_c
    :goto_c
    const-string v8, "height"

    .line 184
    invoke-virtual {v0, v8}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v8

    iput v8, v1, Lcom/igrs/medialib/DecodecThread_jni;->height:I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_c

    move-object/from16 v8, v17

    .line 185
    :try_start_13
    invoke-virtual {v0, v8}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v9
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_b

    move-object/from16 v10, v29

    if-eqz v9, :cond_d

    :try_start_14
    invoke-virtual {v0, v10}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_d

    .line 186
    invoke-virtual {v0, v10}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v9

    const/4 v11, 0x1

    add-int/2addr v9, v11

    invoke-virtual {v0, v8}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v11

    sub-int/2addr v9, v11

    iput v9, v1, Lcom/igrs/medialib/DecodecThread_jni;->height:I

    .line 189
    :cond_d
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v11, v1, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " size changed: "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v11, v1, Lcom/igrs/medialib/DecodecThread_jni;->width:I

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "x"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v11, v1, Lcom/igrs/medialib/DecodecThread_jni;->height:I

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "\nMediaCodec.INFO_OUTPUT_FORMAT_CHANGED encoder output format changed: "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    iget-object v9, v1, Lcom/igrs/medialib/DecodecThread_jni;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v9, :cond_f

    .line 191
    iget v11, v1, Lcom/igrs/medialib/DecodecThread_jni;->width:I

    iget v15, v1, Lcom/igrs/medialib/DecodecThread_jni;->height:I

    invoke-virtual {v9, v11, v15, v0}, Lcom/igrs/medialib/DecoderCallback;->decoderSizeChage(IILandroid/media/MediaFormat;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_a

    goto :goto_f

    :catch_a
    move-exception v0

    goto/16 :goto_1a

    :catch_b
    move-exception v0

    goto :goto_d

    :catch_c
    move-exception v0

    move-object/from16 v8, v17

    :goto_d
    move-object/from16 v10, v29

    goto/16 :goto_1a

    :catch_d
    move-exception v0

    move-object/from16 v8, v17

    move-object/from16 v10, v29

    move-object/from16 v7, v30

    goto/16 :goto_1a

    :catch_e
    move-exception v0

    :goto_e
    move-object/from16 v8, v17

    move-object/from16 v10, v29

    move-object/from16 v7, v30

    move-object/from16 v2, v31

    goto/16 :goto_1a

    :cond_e
    move-object/from16 v8, v17

    move-object/from16 v10, v29

    move-object/from16 v7, v30

    move-object/from16 v2, v31

    :cond_f
    :goto_f
    move/from16 v12, v18

    goto/16 :goto_17

    :catch_f
    move-exception v0

    move-object/from16 v8, v17

    goto/16 :goto_9

    :catch_10
    move-exception v0

    move-object/from16 v8, v17

    move-object/from16 v10, v29

    move-object/from16 v7, v30

    move-object/from16 v2, v31

    goto/16 :goto_18

    :catch_11
    move-exception v0

    move-wide/from16 v32, v7

    move-object/from16 v8, v17

    move-object/from16 v10, v29

    move-object/from16 v7, v30

    move-object/from16 v2, v31

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    goto/16 :goto_19

    :catch_12
    move-exception v0

    move-wide/from16 v32, v7

    move-object/from16 v8, v17

    move-object/from16 v10, v29

    move-object/from16 v7, v30

    move-object/from16 v2, v31

    :goto_10
    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    goto :goto_14

    :cond_10
    :goto_11
    move-wide/from16 v32, v7

    move-object/from16 v8, v17

    move-object/from16 v10, v29

    move-object/from16 v7, v30

    move-object/from16 v2, v31

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    .line 101
    :try_start_15
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v15

    div-long v23, v15, v26

    const/16 v25, 0x0

    move-object/from16 v19, v0

    move/from16 v20, v9

    invoke-virtual/range {v19 .. v25}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_13

    goto :goto_15

    :catch_13
    move-exception v0

    goto :goto_14

    :catch_14
    move-exception v0

    move-object v10, v2

    move-object v2, v5

    move-wide/from16 v32, v7

    move/from16 v28, v12

    move-object/from16 v12, v17

    :goto_12
    const/4 v5, 0x0

    move-object v8, v3

    :goto_13
    move-object v7, v4

    const-wide/16 v3, 0x0

    .line 105
    :goto_14
    :try_start_16
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Main get data<0 e="

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v15

    div-long v23, v15, v26

    const/16 v25, 0x0

    move-object/from16 v19, v0

    move/from16 v20, v9

    invoke-virtual/range {v19 .. v25}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_15

    :goto_15
    move-object v5, v2

    move-object v4, v7

    move-object v3, v8

    move-object v2, v10

    move/from16 v12, v28

    :goto_16
    move-wide/from16 v7, v32

    goto/16 :goto_0

    :catch_15
    move-exception v0

    goto :goto_19

    :cond_11
    move-object v10, v2

    move-object v2, v5

    move-wide/from16 v32, v7

    move/from16 v28, v12

    const/4 v5, 0x0

    move-object v8, v3

    move-object v7, v4

    const-wide/16 v3, 0x0

    :goto_17
    move-object v5, v2

    move-object v4, v7

    move-object v3, v8

    move-object v2, v10

    goto :goto_16

    :catch_16
    move-exception v0

    move-object v10, v2

    move-object v2, v5

    move-wide/from16 v32, v7

    move/from16 v28, v12

    move-object/from16 v12, v17

    const/4 v5, 0x0

    move-object v8, v3

    move-object v7, v4

    :goto_18
    const-wide/16 v3, 0x0

    :goto_19
    move/from16 v18, v28

    .line 199
    :goto_1a
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "H264Decoder DecodeThread  e="

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 202
    :try_start_17
    iget v9, v1, Lcom/igrs/medialib/DecodecThread_jni;->d_count:I

    const/4 v11, 0x1

    add-int/2addr v9, v11

    iput v9, v1, Lcom/igrs/medialib/DecodecThread_jni;->d_count:I

    .line 203
    rem-int/lit8 v9, v9, 0x3c

    if-nez v9, :cond_12

    iget-object v9, v1, Lcom/igrs/medialib/DecodecThread_jni;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v9}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v9

    const/16 v11, 0x14

    if-lt v9, v11, :cond_12

    .line 204
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 205
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "H264Decoder DecodeThread "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v11, v1, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "  d_count="

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v11, v1, Lcom/igrs/medialib/DecodecThread_jni;->d_count:I

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v11, v1, Lcom/igrs/medialib/DecodecThread_jni;->mH264DataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v11}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " e="

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    invoke-virtual/range {p0 .. p0}, Lcom/igrs/medialib/DecodecThread_jni;->reset()V

    goto :goto_1b

    :cond_12
    const-wide/16 v15, 0x1e

    .line 208
    invoke-static/range {v15 .. v16}, Ljava/lang/Thread;->sleep(J)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_17

    goto :goto_1b

    :catch_17
    move-exception v0

    .line 211
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "H264Decoder DecodeThread  "

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, v1, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "  e1="

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1b
    move-object v5, v2

    move-object v4, v7

    move-object v3, v8

    move-object v2, v10

    move/from16 v12, v18

    goto/16 :goto_16

    :cond_13
    move-object v12, v10

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " DecodeThread( )  \n\n ===stop output DecodeThread==="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public start()V
    .locals 9

    const-string v0, "DecodecThread_bak"

    const-string v1, "H264Decoder->start "

    const/4 v2, 0x0

    .line 219
    iput v2, p0, Lcom/igrs/medialib/DecodecThread_jni;->d_count:I

    .line 220
    iput-boolean v2, p0, Lcom/igrs/medialib/DecodecThread_jni;->isRunning:Z

    .line 221
    iput-boolean v2, p0, Lcom/igrs/medialib/DecodecThread_jni;->findFirstKey:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 223
    :try_start_0
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_jni;->mSurface:Landroid/view/Surface;

    if-eqz v5, :cond_1

    .line 227
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_jni;->mime_type:Ljava/lang/String;

    iget v6, p0, Lcom/igrs/medialib/DecodecThread_jni;->width:I

    iget v7, p0, Lcom/igrs/medialib/DecodecThread_jni;->height:I

    invoke-static {v5, v6, v7}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v5

    iput-object v5, p0, Lcom/igrs/medialib/DecodecThread_jni;->mMediaFormat:Landroid/media/MediaFormat;

    const-string v6, "low-latency"

    .line 228
    invoke-virtual {v5, v6, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 229
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    iput-boolean v4, p0, Lcom/igrs/medialib/DecodecThread_jni;->isRunning:Z

    .line 231
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_jni;->mime_type:Ljava/lang/String;

    invoke-static {v5}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v5

    iput-object v5, p0, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    .line 232
    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_jni;->mMediaFormat:Landroid/media/MediaFormat;

    iget-object v7, p0, Lcom/igrs/medialib/DecodecThread_jni;->mSurface:Landroid/view/Surface;

    invoke-virtual {v5, v6, v7, v3, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 233
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v5}, Landroid/media/MediaCodec;->start()V

    .line 236
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u786c\u89e3\u6210\u529f"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    iget-object v5, p0, Lcom/igrs/medialib/DecodecThread_jni;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v5, :cond_0

    .line 238
    invoke-virtual {v5, v4}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 240
    :cond_0
    iput-boolean v4, p0, Lcom/igrs/medialib/DecodecThread_jni;->isRunning:Z

    goto/16 :goto_1

    .line 224
    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " startDecoder failed, please check the MediaCodec is init correct"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v6, "H264Decoder startDecoder failed, please check the Surface"

    invoke-direct {v5, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v5

    .line 242
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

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

    .line 244
    :try_start_1
    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_jni;->mime_type:Ljava/lang/String;

    const-string v7, "video/avc"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, "OMX.google.h264.decoder"

    .line 245
    invoke-static {v6}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v6

    iput-object v6, p0, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    goto :goto_0

    :cond_2
    const-string v6, "OMX.google.hevc.decoder"

    .line 247
    invoke-static {v6}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v6

    iput-object v6, p0, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    .line 249
    :goto_0
    iget-object v6, p0, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    if-eqz v6, :cond_3

    iget-object v7, p0, Lcom/igrs/medialib/DecodecThread_jni;->mSurface:Landroid/view/Surface;

    if-eqz v7, :cond_3

    .line 250
    iget-object v8, p0, Lcom/igrs/medialib/DecodecThread_jni;->mMediaFormat:Landroid/media/MediaFormat;

    invoke-virtual {v6, v8, v7, v3, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 251
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_jni;->mMediaCodec:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->start()V

    .line 253
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u8f6f\u89e3\u6210\u529f"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_jni;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v2, :cond_4

    const/4 v3, 0x2

    .line 255
    invoke-virtual {v2, v3}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 257
    :cond_4
    iput-boolean v4, p0, Lcom/igrs/medialib/DecodecThread_jni;->isRunning:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 259
    :catch_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_jni;->dev_id:Ljava/lang/String;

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

    .line 260
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v0, :cond_5

    const/4 v1, -0x1

    .line 261
    invoke-virtual {v0, v1}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 265
    :cond_5
    :goto_1
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_jni;->thread:Ljava/lang/Thread;

    .line 266
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
