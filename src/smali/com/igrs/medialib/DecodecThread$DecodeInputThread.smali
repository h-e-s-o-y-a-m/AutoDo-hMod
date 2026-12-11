.class Lcom/igrs/medialib/DecodecThread$DecodeInputThread;
.super Ljava/lang/Thread;
.source "DecodecThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/DecodecThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DecodeInputThread"
.end annotation


# instance fields
.field private bytes_time:[B

.field count:I

.field private data:[B

.field private errInputCount:I

.field private err_count:I

.field private h264Data:[B

.field inputBufferIndex:I

.field lastTime:J

.field temp:J

.field private tempData:[B

.field final synthetic this$0:Lcom/igrs/medialib/DecodecThread;


# direct methods
.method private constructor <init>(Lcom/igrs/medialib/DecodecThread;)V
    .locals 2

    .line 281
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x0

    .line 288
    iput p1, p0, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->count:I

    const-wide/16 v0, 0x0

    .line 289
    iput-wide v0, p0, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->temp:J

    .line 291
    iput-wide v0, p0, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->lastTime:J

    .line 293
    iput p1, p0, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->err_count:I

    .line 294
    iput p1, p0, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->errInputCount:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/igrs/medialib/DecodecThread;Lcom/igrs/medialib/DecodecThread$1;)V
    .locals 0

    .line 281
    invoke-direct {p0, p1}, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;-><init>(Lcom/igrs/medialib/DecodecThread;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    move-object/from16 v1, p0

    .line 299
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "DecodeInputThread DecodeInputThread run isRunning:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v2}, Lcom/igrs/medialib/DecodecThread;->access$200(Lcom/igrs/medialib/DecodecThread;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " mMediaCodec:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v2}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " size:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v3}, Lcom/igrs/medialib/DecodecThread;->access$400(Lcom/igrs/medialib/DecodecThread;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "DecodecThread"

    invoke-static {v3, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    :catch_0
    :cond_0
    :goto_0
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$200(Lcom/igrs/medialib/DecodecThread;)Z

    move-result v0

    const-string v4, "H264Decoder "

    if-eqz v0, :cond_15

    .line 301
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v0

    if-nez v0, :cond_1

    const-wide/16 v4, 0x32

    .line 303
    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 309
    :try_start_1
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v0

    const-wide/16 v7, 0x2710

    invoke-virtual {v0, v7, v8}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v0

    iput v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->inputBufferIndex:I

    if-ltz v0, :cond_10

    .line 311
    sget v0, Lcom/igrs/medialib/DecodecThread;->debug_di_count:I

    add-int/2addr v0, v5

    sput v0, Lcom/igrs/medialib/DecodecThread;->debug_di_count:I

    .line 312
    iput v6, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->errInputCount:I

    .line 313
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->lastTime:J

    .line 314
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 317
    :cond_2
    :goto_1
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$200(Lcom/igrs/medialib/DecodecThread;)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    const/16 v7, 0x8

    if-eqz v0, :cond_8

    .line 320
    :try_start_2
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$500(Lcom/igrs/medialib/DecodecThread;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$400(Lcom/igrs/medialib/DecodecThread;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    const/4 v8, 0x2

    if-ge v0, v8, :cond_3

    const-wide/16 v7, 0x5

    .line 321
    invoke-static {v7, v8}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_1

    .line 324
    :cond_3
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$600(Lcom/igrs/medialib/DecodecThread;)[B

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$700(Lcom/igrs/medialib/DecodecThread;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 325
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$600(Lcom/igrs/medialib/DecodecThread;)[B

    move-result-object v0

    iput-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->data:[B

    .line 326
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    const/4 v8, 0x0

    invoke-static {v0, v8}, Lcom/igrs/medialib/DecodecThread;->access$602(Lcom/igrs/medialib/DecodecThread;[B)[B

    .line 327
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0, v6}, Lcom/igrs/medialib/DecodecThread;->access$702(Lcom/igrs/medialib/DecodecThread;Z)Z

    goto :goto_2

    .line 330
    :cond_4
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$400(Lcom/igrs/medialib/DecodecThread;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->data:[B

    if-eqz v0, :cond_5

    .line 331
    array-length v0, v0

    if-lez v0, :cond_5

    .line 332
    sget v0, Lcom/igrs/medialib/DecodecThread;->debug_h_count:I

    add-int/2addr v0, v5

    sput v0, Lcom/igrs/medialib/DecodecThread;->debug_h_count:I

    goto :goto_2

    .line 333
    :cond_5
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->tempData:[B

    if-eqz v0, :cond_6

    .line 334
    iput-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->data:[B

    .line 338
    :cond_6
    :goto_2
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->data:[B

    if-eqz v0, :cond_2

    .line 339
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$500(Lcom/igrs/medialib/DecodecThread;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 340
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->data:[B

    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v8}, Lcom/igrs/medialib/DecodecThread;->access$800(Lcom/igrs/medialib/DecodecThread;)Z

    move-result v8

    if-eqz v8, :cond_7

    move v8, v7

    goto :goto_3

    :cond_7
    move v8, v6

    :goto_3
    invoke-static {v0, v8}, Lcom/igrs/medialib/MediaUtil;->checkIsIFrame([BI)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 343
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0, v5}, Lcom/igrs/medialib/DecodecThread;->access$502(Lcom/igrs/medialib/DecodecThread;Z)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    .line 351
    :try_start_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "DecodeInputThread Main get data<0 e="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 354
    :cond_8
    :goto_4
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->data:[B

    if-eqz v0, :cond_0

    array-length v8, v0

    if-nez v8, :cond_9

    goto/16 :goto_0

    .line 357
    :cond_9
    iput-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->tempData:[B

    .line 359
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$800(Lcom/igrs/medialib/DecodecThread;)Z

    move-result v0

    if-eqz v0, :cond_a

    new-array v0, v7, [B

    .line 360
    iput-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->bytes_time:[B

    .line 361
    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->data:[B

    invoke-static {v8, v6, v0, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 362
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->bytes_time:[B

    invoke-static {v0}, Lcom/igrs/medialib/MediaUtil;->BytesToLong([B)J

    move-result-wide v8

    .line 364
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->data:[B

    array-length v10, v0

    sub-int/2addr v10, v7

    new-array v10, v10, [B

    iput-object v10, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->h264Data:[B

    .line 365
    array-length v11, v0

    sub-int/2addr v11, v7

    invoke-static {v0, v7, v10, v6, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_5

    .line 367
    :cond_a
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->data:[B

    iput-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->h264Data:[B

    .line 368
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    const-wide/16 v9, 0x3e8

    div-long v8, v7, v9

    :goto_5
    move-wide v14, v8

    .line 370
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->h264Data:[B

    invoke-static {v0, v6}, Lcom/igrs/medialib/MediaUtil;->checkIsIFrame([BI)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 373
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->h264Data:[B

    invoke-static {v0}, Lcom/igrs/medialib/H264SPSPaser;->getSizeFromSps([B)[I

    move-result-object v0

    if-eqz v0, :cond_c

    .line 375
    aget v7, v0, v6

    .line 376
    aget v0, v0, v5

    .line 378
    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v8}, Lcom/igrs/medialib/DecodecThread;->access$900(Lcom/igrs/medialib/DecodecThread;)I

    move-result v8

    if-ne v8, v7, :cond_b

    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v8}, Lcom/igrs/medialib/DecodecThread;->access$1000(Lcom/igrs/medialib/DecodecThread;)I

    move-result v8

    if-eq v8, v0, :cond_c

    .line 379
    :cond_b
    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v8, v5}, Lcom/igrs/medialib/DecodecThread;->access$702(Lcom/igrs/medialib/DecodecThread;Z)Z

    .line 380
    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    iget-object v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->data:[B

    invoke-static {v8, v9}, Lcom/igrs/medialib/DecodecThread;->access$602(Lcom/igrs/medialib/DecodecThread;[B)[B

    .line 381
    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v8, v7}, Lcom/igrs/medialib/DecodecThread;->access$902(Lcom/igrs/medialib/DecodecThread;I)I

    .line 382
    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v8, v0}, Lcom/igrs/medialib/DecodecThread;->access$1002(Lcom/igrs/medialib/DecodecThread;I)I

    .line 383
    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-virtual {v8, v7, v0}, Lcom/igrs/medialib/DecodecThread;->reset(II)V

    goto/16 :goto_9

    .line 388
    :cond_c
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v0

    if-nez v0, :cond_d

    return-void

    .line 395
    :cond_d
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v0

    iget v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->inputBufferIndex:I

    invoke-virtual {v0, v7}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 398
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 399
    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->h264Data:[B

    array-length v8, v7

    invoke-virtual {v0, v7, v6, v8}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 401
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v10

    iget v11, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->inputBufferIndex:I

    const/4 v12, 0x0

    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->h264Data:[B

    array-length v13, v0

    const/16 v16, 0x0

    invoke-virtual/range {v10 .. v16}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 402
    sget v0, Lcom/igrs/medialib/DecodecThread;->debug_q_count:I

    add-int/2addr v0, v5

    sput v0, Lcom/igrs/medialib/DecodecThread;->debug_q_count:I

    .line 403
    iget v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->count:I

    add-int/2addr v0, v5

    iput v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->count:I

    .line 404
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-wide v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->temp:J

    sub-long/2addr v7, v9

    const-wide/16 v9, 0xbb8

    cmp-long v0, v7, v9

    if-ltz v0, :cond_f

    .line 405
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->temp:J

    .line 406
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "fps DecodeInputThread decoder-----"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v7}, Lcom/igrs/medialib/DecodecThread;->access$1100(Lcom/igrs/medialib/DecodecThread;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, "------>count:"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->count:I

    div-int/lit8 v7, v7, 0x3

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v7}, Lcom/igrs/medialib/DecodecThread;->access$400(Lcom/igrs/medialib/DecodecThread;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " name:"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v7}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v7

    invoke-virtual {v7}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 407
    iput v6, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->count:I

    goto :goto_6

    :cond_e
    const-string v0, "DecodeInputThread inputBuffer is null"

    .line 410
    invoke-static {v3, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    :cond_f
    :goto_6
    iput v6, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->err_count:I

    goto/16 :goto_0

    .line 414
    :cond_10
    iget v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->errInputCount:I

    add-int/2addr v0, v5

    iput v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->errInputCount:I

    .line 418
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "DecodeInputThread dequeueInputBuffer:"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->inputBufferIndex:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " \uff0csize="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v7}, Lcom/igrs/medialib/DecodecThread;->access$400(Lcom/igrs/medialib/DecodecThread;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ",errInputCount:"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->errInputCount:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto/16 :goto_0

    :catch_2
    move-exception v0

    .line 424
    iget v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->err_count:I

    add-int/2addr v7, v5

    iput v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->err_count:I

    .line 425
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "DecodeInputThread DecodeThread  e="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 426
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 427
    instance-of v7, v0, Landroid/media/MediaCodec$CodecException;

    const-string v8, " e="

    const-string v9, "  err_count="

    if-eqz v7, :cond_11

    .line 428
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v10, "DecodeInputThread CodecException->isRecoverable:"

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v10, v0

    check-cast v10, Landroid/media/MediaCodec$CodecException;

    invoke-virtual {v10}, Landroid/media/MediaCodec$CodecException;->isRecoverable()Z

    move-result v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, " isTransient"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v10}, Landroid/media/MediaCodec$CodecException;->isTransient()Z

    move-result v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v10, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v10}, Lcom/igrs/medialib/DecodecThread;->access$1100(Lcom/igrs/medialib/DecodecThread;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->err_count:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v9}, Lcom/igrs/medialib/DecodecThread;->access$400(Lcom/igrs/medialib/DecodecThread;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    .line 429
    :cond_11
    instance-of v7, v0, Ljava/lang/IllegalStateException;

    if-eqz v7, :cond_12

    .line 430
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v10, "DecodeInputThread IllegalStateException->"

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v10, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v10}, Lcom/igrs/medialib/DecodecThread;->access$1100(Lcom/igrs/medialib/DecodecThread;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->err_count:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v9}, Lcom/igrs/medialib/DecodecThread;->access$400(Lcom/igrs/medialib/DecodecThread;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    :cond_12
    :goto_7
    :try_start_4
    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v7}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v7
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    const-string v8, " \n\n ="

    const-string v9, ") err_count:"

    if-eqz v7, :cond_13

    .line 434
    :try_start_5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v10, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v10}, Lcom/igrs/medialib/DecodecThread;->access$1100(Lcom/igrs/medialib/DecodecThread;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, " <"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v10, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v10}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v10

    invoke-virtual {v10}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, "> DecodeInputThread("

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->err_count:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    .line 436
    :cond_13
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v10, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v10}, Lcom/igrs/medialib/DecodecThread;->access$1100(Lcom/igrs/medialib/DecodecThread;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, " <mMediaCodec is null> DecodeInputThread("

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->err_count:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 444
    :catch_3
    :goto_8
    :try_start_6
    iget v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->err_count:I

    const/16 v7, 0x50

    if-le v0, v7, :cond_14

    .line 445
    iput v6, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->err_count:I

    .line 446
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$1200(Lcom/igrs/medialib/DecodecThread;)I

    move-result v5

    iget-object v6, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v6}, Lcom/igrs/medialib/DecodecThread;->access$1300(Lcom/igrs/medialib/DecodecThread;)I

    move-result v6

    invoke-virtual {v0, v5, v6}, Lcom/igrs/medialib/DecodecThread;->reset(II)V

    goto/16 :goto_0

    :cond_14
    const/16 v7, 0x32

    if-le v0, v7, :cond_0

    .line 449
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0, v5}, Lcom/igrs/medialib/DecodecThread;->access$702(Lcom/igrs/medialib/DecodecThread;Z)Z

    .line 450
    iput v6, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->err_count:I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    goto/16 :goto_0

    .line 458
    :catch_4
    :cond_15
    :goto_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v2}, Lcom/igrs/medialib/DecodecThread;->access$1100(Lcom/igrs/medialib/DecodecThread;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " DecodeThread("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/igrs/medialib/DecodecThread$DecodeInputThread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")  === output DecodeInputThread==="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
