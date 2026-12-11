.class public Lcom/igrs/medialib/EncodeThread;
.super Ljava/lang/Thread;
.source "EncodeThread.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/medialib/EncodeThread$EncoderCallback;
    }
.end annotation


# static fields
.field private static final h264_has_time:Z = true


# instance fields
.field protected final LOCK_needEnCoder:Ljava/lang/Object;

.field private MAX_BIT:F

.field private MIN_BIT:F

.field private encoderCallback:Lcom/igrs/medialib/EncodeThread$EncoderCallback;

.field private findFirstKey:Z

.field private information:[B

.field protected volatile isExit:Z

.field private mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

.field private mEncoder:Landroid/media/MediaCodec;

.field private maxFps:I

.field private mime_type:Ljava/lang/String;

.field private needCount:I

.field private volatile needEncode:Z

.field private surface:Landroid/view/Surface;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lcom/igrs/medialib/EncodeThread;->isExit:Z

    .line 23
    iput-boolean v0, p0, Lcom/igrs/medialib/EncodeThread;->needEncode:Z

    .line 24
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/igrs/medialib/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    .line 28
    new-instance v1, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v1, p0, Lcom/igrs/medialib/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const/16 v1, 0x16

    .line 29
    iput v1, p0, Lcom/igrs/medialib/EncodeThread;->maxFps:I

    const-string v1, "video/hevc"

    .line 31
    iput-object v1, p0, Lcom/igrs/medialib/EncodeThread;->mime_type:Ljava/lang/String;

    .line 34
    iput-boolean v0, p0, Lcom/igrs/medialib/EncodeThread;->findFirstKey:Z

    .line 48
    iput v0, p0, Lcom/igrs/medialib/EncodeThread;->needCount:I

    const v0, 0x49127c00    # 600000.0f

    .line 302
    iput v0, p0, Lcom/igrs/medialib/EncodeThread;->MIN_BIT:F

    const v0, 0x4a371b00    # 3000000.0f

    .line 303
    iput v0, p0, Lcom/igrs/medialib/EncodeThread;->MAX_BIT:F

    .line 38
    invoke-virtual {v1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x3c

    .line 39
    iput v0, p0, Lcom/igrs/medialib/EncodeThread;->maxFps:I

    :cond_0
    return-void
.end method


# virtual methods
.method public onDestroy()V
    .locals 2

    const-string v0, "EncodeThread onDestroy"

    .line 495
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 496
    iput-boolean v0, p0, Lcom/igrs/medialib/EncodeThread;->isExit:Z

    const/4 v1, 0x0

    .line 497
    iput-object v1, p0, Lcom/igrs/medialib/EncodeThread;->encoderCallback:Lcom/igrs/medialib/EncodeThread$EncoderCallback;

    .line 498
    iget-object v1, p0, Lcom/igrs/medialib/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    monitor-enter v1

    .line 499
    :try_start_0
    iput-boolean v0, p0, Lcom/igrs/medialib/EncodeThread;->needEncode:Z

    .line 500
    iget-object v0, p0, Lcom/igrs/medialib/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 501
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 502
    invoke-virtual {p0}, Lcom/igrs/medialib/EncodeThread;->interrupt()V

    return-void

    :catchall_0
    move-exception v0

    .line 501
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public onStop()V
    .locals 3

    .line 64
    iget-object v0, p0, Lcom/igrs/medialib/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 65
    :try_start_0
    iput-boolean v1, p0, Lcom/igrs/medialib/EncodeThread;->needEncode:Z

    .line 66
    iget-object v1, p0, Lcom/igrs/medialib/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 67
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 68
    iget-object v0, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    if-eqz v0, :cond_0

    .line 70
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 71
    iget-object v0, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    const/4 v0, 0x0

    .line 72
    iput-object v0, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 74
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 75
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "EncodeThread->prepareEncoder->e:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void

    :catchall_0
    move-exception v1

    .line 67
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public declared-synchronized prepareEncoder(III)Landroid/view/Surface;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x1

    .line 299
    :try_start_0
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/igrs/medialib/EncodeThread;->prepareEncoder(IIII)Landroid/view/Surface;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized prepareEncoder(IIII)Landroid/view/Surface;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    const/4 v5, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 310
    :try_start_0
    invoke-virtual/range {v0 .. v5}, Lcom/igrs/medialib/EncodeThread;->prepareEncoder(IIIII)Landroid/view/Surface;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized prepareEncoder(IIIII)Landroid/view/Surface;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "EncodeThread->prepareEncoder->bit:"

    const-string v1, "EncodeThread->prepareEncoder->"

    const-string v2, "bitType:"

    monitor-enter p0

    :try_start_0
    const-string v3, "EncodeThread"

    .line 318
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ",mime_type:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ",fps:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    iput p3, p0, Lcom/igrs/medialib/EncodeThread;->maxFps:I

    const/4 v2, 0x1

    if-ne p5, v2, :cond_0

    const-string v3, "video/avc"

    goto :goto_0

    :cond_0
    const-string v3, "video/hevc"

    .line 320
    :goto_0
    iput-object v3, p0, Lcom/igrs/medialib/EncodeThread;->mime_type:Ljava/lang/String;

    const/4 v3, 0x0

    if-lez p1, :cond_18

    if-gtz p2, :cond_1

    goto/16 :goto_8

    .line 324
    :cond_1
    rem-int/lit8 v4, p1, 0x4

    .line 325
    rem-int/lit8 v5, p2, 0x4

    .line 326
    rem-int/lit8 v6, p1, 0x4

    if-eqz v6, :cond_2

    sub-int/2addr p1, v4

    .line 329
    :cond_2
    rem-int/lit8 v4, p2, 0x4

    if-eqz v4, :cond_3

    sub-int/2addr p2, v5

    .line 332
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "x"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " maxFps:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 333
    iget-object p3, p0, Lcom/igrs/medialib/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    monitor-enter p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v1, 0x0

    .line 334
    :try_start_1
    iput-boolean v1, p0, Lcom/igrs/medialib/EncodeThread;->needEncode:Z

    .line 335
    iget-object v4, p0, Lcom/igrs/medialib/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->notifyAll()V

    .line 336
    monitor-exit p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 337
    :try_start_2
    iget-object p3, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p3, :cond_4

    .line 339
    :try_start_3
    invoke-virtual {p3}, Landroid/media/MediaCodec;->stop()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catch_0
    move-exception p3

    .line 341
    :try_start_4
    invoke-virtual {p3}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 344
    :goto_1
    :try_start_5
    iget-object p3, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {p3}, Landroid/media/MediaCodec;->release()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catch_1
    move-exception p3

    .line 346
    :try_start_6
    invoke-virtual {p3}, Ljava/lang/Exception;->printStackTrace()V

    .line 348
    :goto_2
    iput-object v3, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    :cond_4
    const/4 p3, 0x2

    if-ne p4, v2, :cond_6

    if-ne p5, v2, :cond_5

    const/high16 p4, 0x700000

    goto :goto_3

    :cond_5
    const/high16 p4, 0x300000

    goto :goto_3

    :cond_6
    if-ne p4, p3, :cond_8

    if-ne p5, v2, :cond_7

    const/high16 p4, 0x200000

    goto :goto_3

    :cond_7
    const p4, 0x166666

    goto :goto_3

    :cond_8
    const/4 p5, 0x3

    if-ne p4, p5, :cond_9

    const p4, 0xccccc

    goto :goto_3

    :cond_9
    const/4 p5, 0x4

    if-ne p4, p5, :cond_a

    const/high16 p4, 0x80000

    goto :goto_3

    :cond_a
    const p4, 0x33333

    .line 368
    :goto_3
    iget-object p5, p0, Lcom/igrs/medialib/EncodeThread;->mime_type:Ljava/lang/String;

    invoke-static {p5}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object p5

    iput-object p5, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    .line 369
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p5

    const-string v0, " maxFps:"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    iget v0, p0, Lcom/igrs/medialib/EncodeThread;->maxFps:I

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p5

    const-string v0, " name:"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    iget-object v0, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p5}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const-string p5, "max-fps-to-encoder"

    .line 371
    iget-object v0, p0, Lcom/igrs/medialib/EncodeThread;->mime_type:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/fix/EncoderTuning;->apply(Landroid/media/MediaFormat;)V

    const-string p2, "color-format"

    const v0, 0x7f000789

    .line 375
    invoke-virtual {p1, p2, v0}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string p2, "bitrate"

    .line 376
    invoke-virtual {p1, p2, p4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string p2, "i-frame-interval"

    const/16 p4, 0x1e

    .line 377
    invoke-virtual {p1, p2, p4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string p2, "frame-rate"

    const/16 p4, 0x3c

    .line 378
    invoke-virtual {p1, p2, p4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string p2, "repeat-previous-frame-after"

    const/16 p4, 0x3e8

    .line 380
    invoke-virtual {p1, p2, p4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 382
    iget p2, p0, Lcom/igrs/medialib/EncodeThread;->maxFps:I

    int-to-float p2, p2

    invoke-virtual {p1, p5, p2}, Landroid/media/MediaFormat;->setFloat(Ljava/lang/String;F)V

    const-string p2, "EncodeThread Build.VERSION_CODES.N=24"

    .line 383
    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 388
    :try_start_7
    iget-object p2, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {p2}, Landroid/media/MediaCodec;->getCodecInfo()Landroid/media/MediaCodecInfo;

    move-result-object p2

    .line 389
    iget-object p4, p0, Lcom/igrs/medialib/EncodeThread;->mime_type:Ljava/lang/String;

    invoke-virtual {p2, p4}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object p2

    const-string p4, "video/hevc"

    .line 390
    iget-object p5, p0, Lcom/igrs/medialib/EncodeThread;->mime_type:Ljava/lang/String;

    invoke-virtual {p4, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_c

    .line 391
    iget-object p2, p2, Landroid/media/MediaCodecInfo$CodecCapabilities;->profileLevels:[Landroid/media/MediaCodecInfo$CodecProfileLevel;

    array-length p3, p2

    move p4, v1

    move p5, p4

    :goto_4
    if-ge v1, p3, :cond_15

    aget-object v0, p2, v1

    .line 393
    iget v4, v0, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    if-ne v4, v2, :cond_b

    .line 395
    iget p4, v0, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    .line 396
    iget p5, v0, Landroid/media/MediaCodecInfo$CodecProfileLevel;->level:I

    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 400
    :cond_c
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p4

    iget-object p4, p4, Lcom/igrs/medialib/ScreenRecordManager;->tempProfilesMap:Ljava/util/Map;

    invoke-interface {p4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result p4

    if-nez p4, :cond_10

    .line 401
    iget-object p2, p2, Landroid/media/MediaCodecInfo$CodecCapabilities;->profileLevels:[Landroid/media/MediaCodecInfo$CodecProfileLevel;

    array-length p4, p2

    move p5, v1

    :goto_5
    if-ge p5, p4, :cond_10

    aget-object v0, p2, p5

    .line 403
    iget v4, v0, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    const/16 v5, 0x8

    if-ne v4, v5, :cond_d

    .line 404
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v4

    iput v5, v4, Lcom/igrs/medialib/ScreenRecordManager;->tempProfileHigh:I

    .line 405
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v4

    iget-object v4, v4, Lcom/igrs/medialib/ScreenRecordManager;->tempProfilesMap:Ljava/util/Map;

    iget v5, v0, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 407
    :cond_d
    iget v4, v0, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    if-ne v4, v2, :cond_e

    .line 408
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v4

    iput v2, v4, Lcom/igrs/medialib/ScreenRecordManager;->tempBaseline:I

    .line 409
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v4

    iget-object v4, v4, Lcom/igrs/medialib/ScreenRecordManager;->tempProfilesMap:Ljava/util/Map;

    iget v5, v0, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 411
    :cond_e
    iget v4, v0, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    if-ne v4, p3, :cond_f

    .line 412
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v4

    iput p3, v4, Lcom/igrs/medialib/ScreenRecordManager;->tempProfileMain:I

    .line 413
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v4

    iget-object v4, v4, Lcom/igrs/medialib/ScreenRecordManager;->tempProfilesMap:Ljava/util/Map;

    iget v5, v0, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f
    add-int/lit8 p5, p5, 0x1

    goto :goto_5

    .line 425
    :cond_10
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p2

    iget p2, p2, Lcom/igrs/medialib/ScreenRecordManager;->tempProfileHigh:I

    if-eqz p2, :cond_11

    const-string p2, "EncodeThread"

    const-string p3, "tempProfileHigh"

    .line 426
    invoke-static {p2, p3}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 427
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p2

    iget-object p2, p2, Lcom/igrs/medialib/ScreenRecordManager;->tempProfilesMap:Ljava/util/Map;

    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p3

    iget p3, p3, Lcom/igrs/medialib/ScreenRecordManager;->tempProfileHigh:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/media/MediaCodecInfo$CodecProfileLevel;

    .line 428
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p3

    iput v1, p3, Lcom/igrs/medialib/ScreenRecordManager;->tempProfileHigh:I

    goto :goto_6

    .line 429
    :cond_11
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p2

    iget p2, p2, Lcom/igrs/medialib/ScreenRecordManager;->tempProfileMain:I

    if-eqz p2, :cond_12

    const-string p2, "EncodeThread"

    const-string p3, "tempProfileMain"

    .line 430
    invoke-static {p2, p3}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p2

    iget-object p2, p2, Lcom/igrs/medialib/ScreenRecordManager;->tempProfilesMap:Ljava/util/Map;

    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p3

    iget p3, p3, Lcom/igrs/medialib/ScreenRecordManager;->tempProfileMain:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/media/MediaCodecInfo$CodecProfileLevel;

    .line 432
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p3

    iput v1, p3, Lcom/igrs/medialib/ScreenRecordManager;->tempProfileMain:I

    goto :goto_6

    .line 433
    :cond_12
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p2

    iget p2, p2, Lcom/igrs/medialib/ScreenRecordManager;->tempBaseline:I

    if-eqz p2, :cond_13

    const-string p2, "EncodeThread"

    const-string p3, "tempBaseline"

    .line 434
    invoke-static {p2, p3}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 435
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p2

    iget-object p2, p2, Lcom/igrs/medialib/ScreenRecordManager;->tempProfilesMap:Ljava/util/Map;

    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p3

    iget p3, p3, Lcom/igrs/medialib/ScreenRecordManager;->tempBaseline:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/media/MediaCodecInfo$CodecProfileLevel;

    .line 436
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object p3

    iput v1, p3, Lcom/igrs/medialib/ScreenRecordManager;->tempBaseline:I

    goto :goto_6

    :cond_13
    const-string p2, "EncodeThread"

    const-string p3, "\u7f16\u7801\u5668\u542f\u52a8\u5931\u8d25"

    .line 438
    invoke-static {p2, p3}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    iget-object p2, p0, Lcom/igrs/medialib/EncodeThread;->encoderCallback:Lcom/igrs/medialib/EncodeThread$EncoderCallback;

    if-eqz p2, :cond_14

    .line 440
    sget-object p3, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->STATE_FALSE:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    invoke-interface {p2, p3}, Lcom/igrs/medialib/EncodeThread$EncoderCallback;->encodeStateChange(Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;)V

    .line 441
    invoke-virtual {p0}, Lcom/igrs/medialib/EncodeThread;->onDestroy()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 442
    monitor-exit p0

    return-object v3

    :cond_14
    move-object p2, v3

    .line 445
    :goto_6
    :try_start_8
    iget p4, p2, Landroid/media/MediaCodecInfo$CodecProfileLevel;->profile:I

    .line 446
    iget p5, p2, Landroid/media/MediaCodecInfo$CodecProfileLevel;->level:I

    :cond_15
    if-lez p4, :cond_16

    if-lez p5, :cond_16

    .line 450
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "EncodeThread cprofile: have found profile="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "; level="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_7

    :catch_2
    :try_start_9
    const-string p2, "EncodeThread cprofile: config exception ........"

    .line 456
    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 467
    :cond_16
    :goto_7
    :try_start_a
    iget-object p2, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {p2, p1, v3, v3, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 468
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "EncodeThread suf mediaFormat:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_3
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 475
    :try_start_b
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "EncodeThread suf mediaFormat:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 477
    iget-object p1, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {p1}, Landroid/media/MediaCodec;->createInputSurface()Landroid/view/Surface;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/medialib/EncodeThread;->surface:Landroid/view/Surface;

    .line 478
    iget-object p1, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {p1}, Landroid/media/MediaCodec;->start()V

    .line 481
    iget-object p1, p0, Lcom/igrs/medialib/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    monitor-enter p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 482
    :try_start_c
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "EncodeThread LOCK_needEnCoder -----------needEncode="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-boolean p3, p0, Lcom/igrs/medialib/EncodeThread;->needEncode:Z

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 483
    iput-boolean v2, p0, Lcom/igrs/medialib/EncodeThread;->needEncode:Z

    .line 484
    iget-object p2, p0, Lcom/igrs/medialib/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/Object;->notifyAll()V

    .line 485
    monitor-exit p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 487
    :try_start_d
    iget-object p1, p0, Lcom/igrs/medialib/EncodeThread;->encoderCallback:Lcom/igrs/medialib/EncodeThread$EncoderCallback;

    if-eqz p1, :cond_17

    .line 488
    sget-object p2, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->STATE_SUCCESS:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    invoke-interface {p1, p2}, Lcom/igrs/medialib/EncodeThread$EncoderCallback;->encodeStateChange(Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;)V

    .line 490
    :cond_17
    iget-object p1, p0, Lcom/igrs/medialib/EncodeThread;->surface:Landroid/view/Surface;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p2

    .line 485
    :try_start_e
    monitor-exit p1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    :try_start_f
    throw p2

    :catch_3
    move-exception p1

    .line 470
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "EncodeThread suf mediaFormat  e:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 471
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 472
    throw p1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    :catchall_1
    move-exception p1

    .line 336
    :try_start_10
    monitor-exit p3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    :try_start_11
    throw p1
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    .line 322
    :cond_18
    :goto_8
    monitor-exit p0

    return-object v3

    :catchall_2
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public printCodecsInfo()V
    .locals 10

    .line 275
    new-instance v0, Landroid/media/MediaCodecList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/media/MediaCodecList;-><init>(I)V

    .line 276
    invoke-virtual {v0}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 277
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 278
    aget-object v3, v0, v2

    .line 279
    invoke-virtual {v3}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    .line 280
    invoke-virtual {v3}, Landroid/media/MediaCodecInfo;->getCanonicalName()Ljava/lang/String;

    .line 281
    invoke-virtual {v3}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    .line 282
    invoke-virtual {v3}, Landroid/media/MediaCodecInfo;->isVendor()Z

    .line 283
    invoke-virtual {v3}, Landroid/media/MediaCodecInfo;->isSoftwareOnly()Z

    .line 284
    invoke-virtual {v3}, Landroid/media/MediaCodecInfo;->isHardwareAccelerated()Z

    .line 285
    invoke-virtual {v3}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v4

    .line 286
    array-length v5, v4

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_0

    aget-object v7, v4, v6

    .line 287
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "printCodecsInfo type:"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 288
    invoke-virtual {v3, v7}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v7

    .line 289
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "printCodecsInfo"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getDefaultFormat()Landroid/media/MediaFormat;

    move-result-object v7

    invoke-virtual {v7}, Landroid/media/MediaFormat;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public declared-synchronized requestBitrate(I)V
    .locals 4

    const-string v0, "EncodeThread  requestBitrate:"

    const-string v1, "EncodeThread  requestKey--e:"

    monitor-enter p0

    :try_start_0
    const-string v2, "EncodeThread  requestBitrate"

    .line 96
    invoke-static {v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 97
    iget-object v2, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    if-eqz v2, :cond_6

    .line 98
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const/4 v3, 0x1

    if-ne p1, v3, :cond_1

    .line 101
    iget-object p1, p0, Lcom/igrs/medialib/EncodeThread;->mime_type:Ljava/lang/String;

    const-string v3, "video/avc"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const p1, 0x432380

    goto :goto_0

    :cond_0
    const p1, 0x2dc6c0

    goto :goto_0

    :cond_1
    const/4 v3, 0x2

    if-ne p1, v3, :cond_3

    .line 103
    iget-object p1, p0, Lcom/igrs/medialib/EncodeThread;->mime_type:Ljava/lang/String;

    const-string v3, "video/avc"

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const p1, 0x1e8480

    goto :goto_0

    :cond_2
    const p1, 0x155cc0

    goto :goto_0

    :cond_3
    const/4 v3, 0x3

    if-ne p1, v3, :cond_4

    const p1, 0xccccc

    goto :goto_0

    :cond_4
    const/4 v3, 0x4

    if-ne p1, v3, :cond_5

    const/high16 p1, 0x80000

    goto :goto_0

    :cond_5
    const p1, 0x33333

    .line 111
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const-string v0, "video-bitrate"

    .line 112
    invoke-virtual {v2, v0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 113
    iget-object p1, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {p1, v2}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 116
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 119
    :cond_6
    :goto_1
    monitor-exit p0

    return-void

    :goto_2
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized requestKey()V
    .locals 4

    const-string v0, "EncodeThread  requestKey--e:"

    monitor-enter p0

    :try_start_0
    const-string v1, "EncodeThread  requestKey"

    .line 82
    invoke-static {v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 83
    iget-object v1, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    if-eqz v1, :cond_0

    .line 84
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "request-sync"

    const/4 v3, 0x0

    .line 85
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 86
    iget-object v2, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v2, v1}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 89
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 90
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 92
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    throw v0
.end method

.method public run()V
    .locals 13

    .line 123
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    move v3, v0

    move v4, v3

    .line 130
    :cond_0
    :goto_0
    iget-boolean v5, p0, Lcom/igrs/medialib/EncodeThread;->isExit:Z

    if-nez v5, :cond_b

    .line 132
    :try_start_0
    iget-object v5, p0, Lcom/igrs/medialib/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    monitor-enter v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 133
    :try_start_1
    iget-boolean v6, p0, Lcom/igrs/medialib/EncodeThread;->needEncode:Z

    const/4 v7, 0x1

    if-eqz v6, :cond_8

    iget-object v6, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    if-nez v6, :cond_1

    goto/16 :goto_6

    .line 143
    :cond_1
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 144
    :try_start_2
    iget-object v5, p0, Lcom/igrs/medialib/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v8, 0x2710

    invoke-virtual {v6, v5, v8, v9}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    if-ltz v5, :cond_7

    add-int/lit8 v3, v3, 0x1

    .line 150
    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v1

    const-wide/16 v10, 0xbb8

    cmp-long v4, v8, v10

    if-ltz v4, :cond_2

    .line 151
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-string v4, "fps"

    .line 152
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "EncodeThread-->encode----------->count:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    div-int/lit8 v8, v3, 0x3

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    move v3, v0

    .line 156
    :cond_2
    iget-object v4, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v4, v5}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 158
    iget-object v6, p0, Lcom/igrs/medialib/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v6, v6, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/4 v8, 0x2

    if-ne v6, v8, :cond_4

    .line 160
    iget-object v6, p0, Lcom/igrs/medialib/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v6, v6, Landroid/media/MediaCodec$BufferInfo;->size:I

    new-array v6, v6, [B

    iput-object v6, p0, Lcom/igrs/medialib/EncodeThread;->information:[B

    .line 161
    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 162
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    move v6, v0

    .line 163
    :goto_1
    iget-object v7, p0, Lcom/igrs/medialib/EncodeThread;->information:[B

    array-length v7, v7

    if-ge v6, v7, :cond_3

    .line 164
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lcom/igrs/medialib/EncodeThread;->information:[B

    aget-byte v8, v8, v6

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 166
    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "EncodeThread information->length:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/igrs/medialib/EncodeThread;->information:[B

    array-length v7, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 167
    :cond_4
    iget-object v6, p0, Lcom/igrs/medialib/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v6, v6, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const-wide/16 v8, 0x3e8

    if-ne v6, v7, :cond_5

    .line 168
    iput-boolean v7, p0, Lcom/igrs/medialib/EncodeThread;->findFirstKey:Z

    .line 176
    iget-object v6, p0, Lcom/igrs/medialib/EncodeThread;->information:[B

    array-length v6, v6

    add-int/lit8 v6, v6, 0x8

    iget-object v7, p0, Lcom/igrs/medialib/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v7, v7, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v6, v7

    new-array v7, v6, [B

    .line 178
    iget-object v10, p0, Lcom/igrs/medialib/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v10, v10, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    mul-long/2addr v10, v8

    invoke-static {v10, v11}, Lcom/igrs/medialib/MediaUtil;->LongToBytes(J)[B

    move-result-object v8

    .line 179
    array-length v9, v8

    invoke-static {v8, v0, v7, v0, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 180
    iget-object v9, p0, Lcom/igrs/medialib/EncodeThread;->information:[B

    array-length v10, v8

    array-length v11, v9

    invoke-static {v9, v0, v7, v10, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 181
    array-length v8, v8

    iget-object v9, p0, Lcom/igrs/medialib/EncodeThread;->information:[B

    array-length v9, v9

    add-int/2addr v8, v9

    iget-object v9, p0, Lcom/igrs/medialib/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v9, v9, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v4, v7, v8, v9}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 188
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "EncodeThread frame=>:: k, mOutputBits size="

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v8, p0, Lcom/igrs/medialib/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v8, v8, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " length:"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 189
    iget-object v4, p0, Lcom/igrs/medialib/EncodeThread;->encoderCallback:Lcom/igrs/medialib/EncodeThread$EncoderCallback;

    if-eqz v4, :cond_6

    iget-boolean v4, p0, Lcom/igrs/medialib/EncodeThread;->needEncode:Z

    if-eqz v4, :cond_6

    iget-boolean v4, p0, Lcom/igrs/medialib/EncodeThread;->findFirstKey:Z

    if-eqz v4, :cond_6

    .line 190
    iget-object v4, p0, Lcom/igrs/medialib/EncodeThread;->encoderCallback:Lcom/igrs/medialib/EncodeThread$EncoderCallback;

    # AutoDoFix: следующий sendVideoMessage несёт ключевой кадр
    invoke-static {}, Lcom/igrs/fix/VideoGate;->markKeyFrame()V

    invoke-interface {v4, v7}, Lcom/igrs/medialib/EncodeThread$EncoderCallback;->sendVideoMessage([B)V

    goto :goto_2

    .line 194
    :cond_5
    iget-object v6, p0, Lcom/igrs/medialib/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v6, v6, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/lit8 v6, v6, 0x8

    new-array v6, v6, [B

    .line 196
    iget-object v7, p0, Lcom/igrs/medialib/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v10, v7, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    mul-long/2addr v10, v8

    invoke-static {v10, v11}, Lcom/igrs/medialib/MediaUtil;->LongToBytes(J)[B

    move-result-object v7

    .line 197
    array-length v8, v7

    invoke-static {v7, v0, v6, v0, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 198
    array-length v7, v7

    iget-object v8, p0, Lcom/igrs/medialib/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v8, v8, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v4, v6, v7, v8}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 215
    iget-object v4, p0, Lcom/igrs/medialib/EncodeThread;->encoderCallback:Lcom/igrs/medialib/EncodeThread$EncoderCallback;

    if-eqz v4, :cond_6

    iget-boolean v4, p0, Lcom/igrs/medialib/EncodeThread;->needEncode:Z

    if-eqz v4, :cond_6

    iget-boolean v4, p0, Lcom/igrs/medialib/EncodeThread;->findFirstKey:Z

    if-eqz v4, :cond_6

    .line 216
    iget-object v4, p0, Lcom/igrs/medialib/EncodeThread;->encoderCallback:Lcom/igrs/medialib/EncodeThread$EncoderCallback;

    invoke-interface {v4, v6}, Lcom/igrs/medialib/EncodeThread$EncoderCallback;->sendVideoMessage([B)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 224
    :cond_6
    :goto_2
    :try_start_4
    iget-object v4, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    :goto_3
    invoke-virtual {v4, v5, v0}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_4

    :catchall_0
    move-exception v4

    goto :goto_5

    :catch_0
    move-exception v4

    .line 222
    :try_start_5
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 224
    :try_start_6
    iget-object v4, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    goto :goto_3

    :goto_4
    move v4, v0

    goto/16 :goto_0

    :catch_1
    move-exception v4

    move v5, v0

    goto/16 :goto_8

    :goto_5
    iget-object v6, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v6, v5, v0}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 225
    throw v4
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    :cond_7
    const/4 v6, -0x1

    if-ne v5, v6, :cond_0

    const-wide/16 v6, 0x3

    .line 229
    :try_start_7
    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V

    add-int/lit8 v4, v4, 0x1

    .line 231
    rem-int/lit16 v6, v4, 0x1f4

    if-nez v6, :cond_0

    iget-boolean v6, p0, Lcom/igrs/medialib/EncodeThread;->isExit:Z

    if-nez v6, :cond_0

    .line 232
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "EncodeThread   error_count="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\uff0cINFO_TRY_AGAIN_LATER index:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ",surface is valid "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/igrs/medialib/EncodeThread;->surface:Landroid/view/Surface;

    invoke-virtual {v6}, Landroid/view/Surface;->isValid()Z

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 233
    iget-object v5, p0, Lcom/igrs/medialib/EncodeThread;->encoderCallback:Lcom/igrs/medialib/EncodeThread$EncoderCallback;

    if-eqz v5, :cond_b

    .line 234
    sget-object v6, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->STATE_ERROR:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    invoke-interface {v5, v6}, Lcom/igrs/medialib/EncodeThread$EncoderCallback;->encodeStateChange(Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    goto/16 :goto_9

    .line 134
    :cond_8
    :goto_6
    :try_start_8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "EncodeThread  run wait 11 needEncode:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-boolean v8, p0, Lcom/igrs/medialib/EncodeThread;->needEncode:Z

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " mEncoder is null="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    if-nez v8, :cond_9

    goto :goto_7

    :cond_9
    move v7, v0

    :goto_7
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 136
    :try_start_9
    iget-object v6, p0, Lcom/igrs/medialib/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    invoke-virtual {v6}, Ljava/lang/Object;->wait()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 140
    :try_start_a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "EncodeThread  run wait 11 out needEncode:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-boolean v7, p0, Lcom/igrs/medialib/EncodeThread;->needEncode:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 141
    monitor-exit v5

    goto/16 :goto_0

    .line 138
    :catch_2
    monitor-exit v5

    goto/16 :goto_9

    :catchall_1
    move-exception v6

    .line 143
    monitor-exit v5
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    :try_start_b
    throw v6
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3

    :catch_3
    move-exception v5

    move-object v12, v5

    move v5, v4

    move-object v4, v12

    .line 241
    :goto_8
    :try_start_c
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "EncodeThread Exception   error_count="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " e="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const-wide/16 v6, 0x6

    .line 242
    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V

    add-int/lit8 v5, v5, 0x1

    .line 244
    rem-int/lit16 v4, v5, 0x1f4

    if-nez v4, :cond_a

    iget-boolean v4, p0, Lcom/igrs/medialib/EncodeThread;->isExit:Z

    if-nez v4, :cond_a

    .line 245
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "EncodeThread   error_count="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 246
    iget-object v4, p0, Lcom/igrs/medialib/EncodeThread;->encoderCallback:Lcom/igrs/medialib/EncodeThread$EncoderCallback;

    if-eqz v4, :cond_b

    .line 247
    sget-object v6, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->STATE_ERROR:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    invoke-interface {v4, v6}, Lcom/igrs/medialib/EncodeThread$EncoderCallback;->encodeStateChange(Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_4

    goto :goto_9

    :catch_4
    move-exception v4

    .line 252
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "EncodeThread IllegalStateException    e1="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :cond_a
    move v4, v5

    goto/16 :goto_0

    .line 256
    :cond_b
    :goto_9
    iget-object v0, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    if-eqz v0, :cond_c

    .line 258
    :try_start_d
    invoke-virtual {v0}, Landroid/media/MediaCodec;->flush()V

    .line 259
    iget-object v0, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_5

    goto :goto_a

    :catch_5
    move-exception v0

    .line 261
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 264
    :goto_a
    :try_start_e
    iget-object v0, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_6

    goto :goto_b

    :catch_6
    move-exception v0

    .line 266
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_b
    const/4 v0, 0x0

    .line 268
    iput-object v0, p0, Lcom/igrs/medialib/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    .line 270
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EncodeThread  exit---end---------------------stopSelf---------------- isExit:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/igrs/medialib/EncodeThread;->isExit:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public setEncoderCallback(Lcom/igrs/medialib/EncodeThread$EncoderCallback;)V
    .locals 0

    .line 508
    iput-object p1, p0, Lcom/igrs/medialib/EncodeThread;->encoderCallback:Lcom/igrs/medialib/EncodeThread$EncoderCallback;

    return-void
.end method

.method public setMaxFps(I)V
    .locals 2

    .line 44
    iput p1, p0, Lcom/igrs/medialib/EncodeThread;->maxFps:I

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EncodeThread  setMaxFps:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void
.end method

.method public setPause(Z)V
    .locals 3

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EncodeThread  setPause:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 52
    iget-object v0, p0, Lcom/igrs/medialib/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v1

    .line 53
    :goto_0
    :try_start_0
    iput-boolean v2, p0, Lcom/igrs/medialib/EncodeThread;->needEncode:Z

    .line 54
    iget-object v2, p0, Lcom/igrs/medialib/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 55
    iput-boolean v1, p0, Lcom/igrs/medialib/EncodeThread;->findFirstKey:Z

    if-nez p1, :cond_1

    .line 57
    iput v1, p0, Lcom/igrs/medialib/EncodeThread;->needCount:I

    .line 58
    invoke-virtual {p0}, Lcom/igrs/medialib/EncodeThread;->requestKey()V

    .line 60
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
