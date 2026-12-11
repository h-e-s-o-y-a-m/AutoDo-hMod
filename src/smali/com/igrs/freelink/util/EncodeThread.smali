.class public Lcom/igrs/freelink/util/EncodeThread;
.super Ljava/lang/Thread;
.source "EncodeThread.java"


# instance fields
.field protected final LOCK_needEnCoder:Ljava/lang/Object;

.field private fps:I

.field private height:I

.field private information:[B

.field protected isExit:Z

.field private lastKey:J

.field private mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

.field private mEncoder:Landroid/media/MediaCodec;

.field private maxFps:I

.field private needEncode:Z

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lcom/igrs/freelink/util/EncodeThread;->isExit:Z

    .line 33
    iput-boolean v0, p0, Lcom/igrs/freelink/util/EncodeThread;->needEncode:Z

    .line 34
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    .line 38
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/util/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const/16 v0, 0x16

    .line 39
    iput v0, p0, Lcom/igrs/freelink/util/EncodeThread;->maxFps:I

    const-wide/16 v0, 0x0

    .line 85
    iput-wide v0, p0, Lcom/igrs/freelink/util/EncodeThread;->lastKey:J

    return-void
.end method


# virtual methods
.method public onDestroy()V
    .locals 2

    .line 358
    invoke-virtual {p0}, Lcom/igrs/freelink/util/EncodeThread;->interrupt()V

    const/4 v0, 0x1

    .line 359
    iput-boolean v0, p0, Lcom/igrs/freelink/util/EncodeThread;->isExit:Z

    const/4 v1, 0x0

    .line 360
    sput v1, Lcom/igrs/util/RuntimeInfo;->info_fps:I

    .line 361
    sput v1, Lcom/igrs/util/RuntimeInfo;->info_bit:I

    .line 362
    iget-object v1, p0, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    monitor-enter v1

    .line 363
    :try_start_0
    iput-boolean v0, p0, Lcom/igrs/freelink/util/EncodeThread;->needEncode:Z

    .line 364
    iget-object v0, p0, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 365
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 366
    iget-object v0, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    if-eqz v0, :cond_0

    .line 368
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaCodec;->flush()V

    .line 369
    iget-object v0, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 373
    :catch_0
    :try_start_2
    iget-object v0, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    const/4 v0, 0x0

    .line 376
    iput-object v0, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 365
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public onStop()V
    .locals 3

    .line 69
    iget-object v0, p0, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 70
    :try_start_0
    iput-boolean v1, p0, Lcom/igrs/freelink/util/EncodeThread;->needEncode:Z

    .line 71
    iget-object v1, p0, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 72
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    iget-object v0, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    if-eqz v0, :cond_0

    .line 75
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 76
    iget-object v0, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    const/4 v0, 0x0

    .line 77
    iput-object v0, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 79
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 80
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

    .line 72
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public prepareEncoder(III)Landroid/view/Surface;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "EncodeThread suf mediaFormat:"

    const/4 v1, 0x0

    .line 246
    sput v1, Lcom/igrs/util/RuntimeInfo;->info_fps:I

    const/16 v2, 0x1e

    .line 248
    iput v2, p0, Lcom/igrs/freelink/util/EncodeThread;->maxFps:I

    const/4 v2, 0x0

    if-lez p1, :cond_4

    if-gtz p2, :cond_0

    goto/16 :goto_0

    .line 252
    :cond_0
    rem-int/lit8 v3, p1, 0x2

    if-eqz v3, :cond_1

    add-int/lit8 p1, p1, -0x1

    .line 255
    :cond_1
    rem-int/lit8 v3, p2, 0x2

    if-eqz v3, :cond_2

    add-int/lit8 p2, p2, -0x1

    .line 258
    :cond_2
    iput p1, p0, Lcom/igrs/freelink/util/EncodeThread;->width:I

    .line 259
    iput p2, p0, Lcom/igrs/freelink/util/EncodeThread;->height:I

    .line 260
    iput p3, p0, Lcom/igrs/freelink/util/EncodeThread;->fps:I

    .line 262
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v3, "EncodeThread->prepareEncoder->"

    invoke-direct {p3, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v3, "x"

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 263
    iget-object p3, p0, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    monitor-enter p3

    .line 264
    :try_start_0
    iput-boolean v1, p0, Lcom/igrs/freelink/util/EncodeThread;->needEncode:Z

    .line 265
    iget-object v1, p0, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 266
    monitor-exit p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 267
    iget-object p3, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    if-eqz p3, :cond_3

    .line 269
    :try_start_1
    invoke-virtual {p3}, Landroid/media/MediaCodec;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 273
    :catch_0
    :try_start_2
    iget-object p3, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {p3}, Landroid/media/MediaCodec;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 276
    :catch_1
    iput-object v2, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    .line 279
    :cond_3
    sget p3, Lcom/igrs/util/RuntimeInfo;->mScreenWidth:F

    sget v1, Lcom/igrs/util/RuntimeInfo;->mScreenHeight:F

    mul-float/2addr p3, v1

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr p3, v1

    float-to-int p3, p3

    const-string v1, "video/avc"

    .line 282
    invoke-static {v1}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    .line 283
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "EncodeThread->prepareEncoder->bit:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " maxFps:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/igrs/freelink/util/EncodeThread;->maxFps:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " name:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v3}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    const-string v1, "max-fps-to-encoder"

    const-string v3, "video/avc"

    .line 285
    invoke-static {v3, p1, p2}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/fix/EncoderTuning;->apply(Landroid/media/MediaFormat;)V

    const-string p2, "color-format"

    const v3, 0x7f000789

    .line 287
    invoke-virtual {p1, p2, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string p2, "bitrate"

    .line 288
    invoke-virtual {p1, p2, p3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string p2, "i-frame-interval"

    const/4 p3, 0x5

    .line 289
    invoke-virtual {p1, p2, p3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string p2, "frame-rate"

    const/16 p3, 0x3c

    .line 290
    invoke-virtual {p1, p2, p3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string p2, "repeat-previous-frame-after"

    const p3, 0x186a0

    .line 292
    invoke-virtual {p1, p2, p3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 294
    iget p2, p0, Lcom/igrs/freelink/util/EncodeThread;->maxFps:I

    int-to-float p2, p2

    invoke-virtual {p1, v1, p2}, Landroid/media/MediaFormat;->setFloat(Ljava/lang/String;F)V

    const-string p2, "EncodeThread Build.VERSION_CODES.N=24"

    .line 295
    invoke-static {p2}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 333
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "EncodeThread try  mediaFormat:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 335
    :try_start_3
    iget-object p2, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    const/4 p3, 0x1

    invoke-virtual {p2, p1, v2, v2, p3}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 336
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 344
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "EncodeThread suf mediaFormat:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 346
    iget-object p2, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {p2}, Landroid/media/MediaCodec;->createInputSurface()Landroid/view/Surface;

    move-result-object p2

    .line 347
    iget-object v0, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    const-string v0, "bitrate"

    .line 349
    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    sput p1, Lcom/igrs/util/RuntimeInfo;->info_bit:I

    .line 350
    iget-object p1, p0, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    monitor-enter p1

    .line 351
    :try_start_4
    iput-boolean p3, p0, Lcom/igrs/freelink/util/EncodeThread;->needEncode:Z

    .line 352
    iget-object p3, p0, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    invoke-virtual {p3}, Ljava/lang/Object;->notifyAll()V

    .line 353
    monitor-exit p1

    return-object p2

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p2

    :catch_2
    move-exception p1

    .line 338
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "EncodeThread suf mediaFormat  e:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 339
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v2

    :catchall_1
    move-exception p1

    .line 266
    :try_start_5
    monitor-exit p3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1

    :cond_4
    :goto_0
    return-object v2
.end method

.method public declared-synchronized requestKey()V
    .locals 5

    const-string v0, "EncodeThread  requestKey--e:"

    monitor-enter p0

    .line 89
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/igrs/freelink/util/EncodeThread;->lastKey:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr v1, v3

    const-wide/16 v3, 0xbb8

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    .line 90
    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    const-string v1, "EncodeThread  requestKey"

    .line 92
    invoke-static {v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 93
    iget-object v1, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    if-eqz v1, :cond_1

    .line 94
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/igrs/freelink/util/EncodeThread;->lastKey:J

    .line 95
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "request-sync"

    const/4 v3, 0x0

    .line 96
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 97
    iget-object v2, p0, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v2, v1}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 100
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 101
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 103
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    throw v0
.end method

.method public run()V
    .locals 18

    move-object/from16 v1, p0

    .line 107
    invoke-super/range {p0 .. p0}, Ljava/lang/Thread;->run()V

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    move v7, v2

    move v8, v7

    move v9, v8

    move-wide v5, v3

    .line 119
    :cond_0
    :goto_0
    iget-boolean v0, v1, Lcom/igrs/freelink/util/EncodeThread;->isExit:Z

    if-nez v0, :cond_c

    const/4 v12, 0x1

    .line 121
    :try_start_0
    iget-object v13, v1, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    monitor-enter v13
    :try_end_0
    .catch Landroid/media/MediaCodec$CodecException; {:try_start_0 .. :try_end_0} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7

    .line 122
    :try_start_1
    iget-boolean v0, v1, Lcom/igrs/freelink/util/EncodeThread;->needEncode:Z

    if-eqz v0, :cond_a

    sget-boolean v0, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    if-nez v0, :cond_1

    goto/16 :goto_4

    .line 128
    :cond_1
    monitor-exit v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 130
    :try_start_2
    iget-object v0, v1, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    iget-object v13, v1, Lcom/igrs/freelink/util/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v14, 0x5

    invoke-virtual {v0, v13, v14, v15}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v13
    :try_end_2
    .catch Landroid/media/MediaCodec$CodecException; {:try_start_2 .. :try_end_2} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_8
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_7

    if-ltz v13, :cond_8

    add-int/lit8 v7, v7, 0x1

    .line 134
    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sub-long/2addr v14, v3

    const-wide/16 v16, 0xbb8

    cmp-long v0, v14, v16

    if-ltz v0, :cond_2

    .line 135
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 136
    div-int/lit8 v0, v7, 0x3

    sput v0, Lcom/igrs/util/RuntimeInfo;->info_fps:I

    const-string v0, "fps"

    .line 137
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "EncodeThread-->encode----------->count:"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget v14, Lcom/igrs/util/RuntimeInfo;->info_fps:I

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    move v7, v2

    .line 141
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sub-long/2addr v14, v5

    const-wide/16 v16, 0x3e8

    cmp-long v0, v14, v16

    if-lez v0, :cond_3

    .line 142
    sput v9, Lcom/igrs/util/RuntimeInfo;->info_bit:I
    :try_end_3
    .catch Landroid/media/MediaCodec$CodecException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 144
    :try_start_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5
    :try_end_4
    .catch Landroid/media/MediaCodec$CodecException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    move v9, v2

    goto :goto_1

    :catch_0
    move-exception v0

    move v8, v2

    move v9, v8

    goto/16 :goto_5

    :catch_1
    move-exception v0

    move v8, v2

    move v9, v8

    goto/16 :goto_6

    :catch_2
    move-exception v0

    move v8, v2

    move v9, v8

    goto/16 :goto_7

    .line 146
    :cond_3
    :goto_1
    :try_start_5
    iget-object v0, v1, Lcom/igrs/freelink/util/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    mul-int/lit8 v0, v0, 0x8

    add-int/2addr v9, v0

    .line 148
    iget-object v0, v1, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0, v13}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 150
    iget-object v8, v1, Lcom/igrs/freelink/util/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v8, v8, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/4 v14, 0x2

    if-ne v8, v14, :cond_5

    .line 152
    iget-object v8, v1, Lcom/igrs/freelink/util/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v8, v8, Landroid/media/MediaCodec$BufferInfo;->size:I

    new-array v8, v8, [B

    iput-object v8, v1, Lcom/igrs/freelink/util/EncodeThread;->information:[B

    .line 153
    invoke-virtual {v0, v8}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 154
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    move v8, v2

    .line 155
    :goto_2
    iget-object v14, v1, Lcom/igrs/freelink/util/EncodeThread;->information:[B

    array-length v15, v14

    if-ge v8, v15, :cond_4

    .line 156
    aget-byte v14, v14, v8

    invoke-virtual {v0, v14}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v14

    const-string v15, ","

    invoke-virtual {v14, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 158
    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "EncodeThread information->length:"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v14, v1, Lcom/igrs/freelink/util/EncodeThread;->information:[B

    array-length v14, v14

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v14, "\n"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 159
    :cond_5
    iget-object v8, v1, Lcom/igrs/freelink/util/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v8, v8, Landroid/media/MediaCodec$BufferInfo;->flags:I

    if-ne v8, v12, :cond_6

    .line 161
    iget-object v8, v1, Lcom/igrs/freelink/util/EncodeThread;->information:[B

    array-length v8, v8

    add-int/lit8 v8, v8, 0x8

    iget-object v14, v1, Lcom/igrs/freelink/util/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v14, v14, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v8, v14

    new-array v14, v8, [B

    .line 163
    iget-object v15, v1, Lcom/igrs/freelink/util/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v10, v15, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    mul-long v10, v10, v16

    invoke-static {v10, v11}, Lcom/igrs/util/Common;->LongToBytes(J)[B

    move-result-object v10

    .line 164
    array-length v11, v10

    invoke-static {v10, v2, v14, v2, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 165
    iget-object v11, v1, Lcom/igrs/freelink/util/EncodeThread;->information:[B

    array-length v15, v10

    array-length v12, v11

    invoke-static {v11, v2, v14, v15, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 166
    array-length v10, v10

    iget-object v11, v1, Lcom/igrs/freelink/util/EncodeThread;->information:[B

    array-length v11, v11

    add-int/2addr v10, v11

    iget-object v11, v1, Lcom/igrs/freelink/util/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v11, v11, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v0, v14, v10, v11}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "EncodeThread frame=>:: k, mOutputBits size="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v10, v1, Lcom/igrs/freelink/util/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v10, v10, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " length:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 174
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object v0

    # AutoDoFix: следующий sendVideoMessage несёт ключевой кадр
    invoke-static {}, Lcom/igrs/fix/VideoGate;->markKeyFrame()V

    invoke-virtual {v0, v14}, Lcom/igrs/NettyClient;->sendVideoMessage([B)V

    goto :goto_3

    .line 177
    :cond_6
    iget-object v8, v1, Lcom/igrs/freelink/util/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v8, v8, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/lit8 v8, v8, 0x8

    new-array v8, v8, [B

    .line 178
    iget-object v10, v1, Lcom/igrs/freelink/util/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v10, v10, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    mul-long v10, v10, v16

    invoke-static {v10, v11}, Lcom/igrs/util/Common;->LongToBytes(J)[B

    move-result-object v10

    .line 179
    array-length v11, v10

    invoke-static {v10, v2, v8, v2, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 180
    array-length v10, v10

    iget-object v11, v1, Lcom/igrs/freelink/util/EncodeThread;->mBufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v11, v11, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v0, v8, v10, v11}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 188
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object v0

    invoke-virtual {v0, v8}, Lcom/igrs/NettyClient;->sendVideoMessage([B)V

    .line 192
    :cond_7
    :goto_3
    iget-object v0, v1, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0, v13, v2}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V
    :try_end_5
    .catch Landroid/media/MediaCodec$CodecException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    move v8, v2

    goto/16 :goto_0

    :catch_3
    move-exception v0

    move v8, v2

    goto/16 :goto_5

    :catch_4
    move-exception v0

    move v8, v2

    goto/16 :goto_6

    :catch_5
    move-exception v0

    move v8, v2

    goto/16 :goto_7

    :cond_8
    const/4 v0, -0x1

    if-ne v13, v0, :cond_0

    add-int/lit8 v8, v8, 0x1

    .line 198
    :try_start_6
    rem-int/lit8 v0, v8, 0x64

    if-nez v0, :cond_9

    iget-boolean v0, v1, Lcom/igrs/freelink/util/EncodeThread;->isExit:Z

    if-nez v0, :cond_9

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "EncodeThread   error_count="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " index:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 201
    iget-object v0, v1, Lcom/igrs/freelink/util/EncodeThread;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->flush()V

    .line 202
    invoke-virtual/range {p0 .. p0}, Lcom/igrs/freelink/util/EncodeThread;->onStop()V

    .line 203
    iget v0, v1, Lcom/igrs/freelink/util/EncodeThread;->width:I

    iget v10, v1, Lcom/igrs/freelink/util/EncodeThread;->height:I

    iget v11, v1, Lcom/igrs/freelink/util/EncodeThread;->fps:I

    invoke-virtual {v1, v0, v10, v11}, Lcom/igrs/freelink/util/EncodeThread;->prepareEncoder(III)Landroid/view/Surface;

    goto/16 :goto_0

    :cond_9
    const-wide/16 v10, 0x1e

    .line 206
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_6
    .catch Landroid/media/MediaCodec$CodecException; {:try_start_6 .. :try_end_6} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_6 .. :try_end_6} :catch_8

    goto/16 :goto_0

    :catch_6
    move-exception v0

    .line 209
    :try_start_7
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "EncodeThread Encode index:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "  e1="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_7
    .catch Landroid/media/MediaCodec$CodecException; {:try_start_7 .. :try_end_7} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_7 .. :try_end_7} :catch_8
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    goto/16 :goto_0

    .line 123
    :cond_a
    :goto_4
    :try_start_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "EncodeThread  run wait needEncode:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v10, v1, Lcom/igrs/freelink/util/EncodeThread;->needEncode:Z

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " tcp_connected:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v10, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 124
    iget-object v0, v1, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "EncodeThread  run wait out needEncode:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v10, v1, Lcom/igrs/freelink/util/EncodeThread;->needEncode:Z

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " tcp_connected:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v10, Lcom/igrs/util/RuntimeInfo;->tcp_connected:Z

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 126
    monitor-exit v13

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    .line 128
    monitor-exit v13
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :try_start_9
    throw v0
    :try_end_9
    .catch Landroid/media/MediaCodec$CodecException; {:try_start_9 .. :try_end_9} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_9} :catch_8
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_7

    :catch_7
    move-exception v0

    .line 235
    :goto_5
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "EncodeThread IllegalStateException  -Exception:"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 236
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_0

    :catch_8
    move-exception v0

    :goto_6
    const/4 v10, 0x1

    add-int/2addr v8, v10

    .line 218
    :try_start_a
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "EncodeThread IllegalStateException  error_count="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " e="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 219
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    .line 221
    rem-int/lit8 v0, v8, 0x50

    if-nez v0, :cond_b

    iget-boolean v0, v1, Lcom/igrs/freelink/util/EncodeThread;->isExit:Z

    if-nez v0, :cond_b

    .line 222
    iget-object v10, v1, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    monitor-enter v10
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_9

    .line 223
    :try_start_b
    iput-boolean v2, v1, Lcom/igrs/freelink/util/EncodeThread;->needEncode:Z

    .line 224
    iget-object v0, v1, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 225
    monitor-exit v10
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 226
    :try_start_c
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v10, Lcom/igrs/event/EncodeEvent;

    sget-object v11, Lcom/igrs/event/EncodeEvent$State;->RETRY:Lcom/igrs/event/EncodeEvent$State;

    invoke-direct {v10, v11}, Lcom/igrs/event/EncodeEvent;-><init>(Lcom/igrs/event/EncodeEvent$State;)V

    invoke-virtual {v0, v10}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_9

    goto/16 :goto_0

    :catchall_1
    move-exception v0

    .line 225
    :try_start_d
    monitor-exit v10
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    :try_start_e
    throw v0

    :cond_b
    const-wide/16 v10, 0x1e

    .line 228
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_9

    goto/16 :goto_0

    :catch_9
    move-exception v0

    .line 232
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "EncodeThread IllegalStateException    e1="

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto/16 :goto_0

    :catch_a
    move-exception v0

    .line 214
    :goto_7
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "EncodeThread CodecException->isRecoverable:"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/media/MediaCodec$CodecException;->isRecoverable()Z

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " isTransient"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v0}, Landroid/media/MediaCodec$CodecException;->isTransient()Z

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "  error_count="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " e="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v0}, Landroid/media/MediaCodec$CodecException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 239
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "EncodeThread  exit---end---------------------stopSelf---------------- isExit:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, v1, Lcom/igrs/freelink/util/EncodeThread;->isExit:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public setMaxFps(I)V
    .locals 2

    .line 53
    iput p1, p0, Lcom/igrs/freelink/util/EncodeThread;->maxFps:I

    .line 54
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
    .locals 2

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EncodeThread  setPause:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    monitor-enter v0

    if-nez p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 60
    :goto_0
    :try_start_0
    iput-boolean v1, p0, Lcom/igrs/freelink/util/EncodeThread;->needEncode:Z

    .line 61
    iget-object v1, p0, Lcom/igrs/freelink/util/EncodeThread;->LOCK_needEnCoder:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    if-nez p1, :cond_1

    .line 63
    invoke-virtual {p0}, Lcom/igrs/freelink/util/EncodeThread;->requestKey()V

    .line 65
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
