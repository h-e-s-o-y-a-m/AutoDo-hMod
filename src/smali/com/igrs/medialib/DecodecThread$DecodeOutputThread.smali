.class Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;
.super Ljava/lang/Thread;
.source "DecodecThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/DecodecThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DecodeOutputThread"
.end annotation


# instance fields
.field private IDEAL_FRAME_DURATION_NS:J

.field private final MAX_ALLOWED_RENDER_TIME_NS:J

.field private final TARGET_FRAMES_PER_SECOND:I

.field private final bufferInfo:Landroid/media/MediaCodec$BufferInfo;

.field countWarning:J

.field private err_count:I

.field private frame_dif:I

.field private lastTimestampNs:J

.field private nextFrameDueNs:J

.field outputBufferIndex:I

.field outputBuffers:Ljava/nio/ByteBuffer;

.field private previousFrameStartNs:J

.field private startTime:J

.field final synthetic this$0:Lcom/igrs/medialib/DecodecThread;

.field private totalBytesDecoded:I


# direct methods
.method private constructor <init>(Lcom/igrs/medialib/DecodecThread;)V
    .locals 2

    .line 462
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 463
    new-instance p1, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {p1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const/4 p1, 0x0

    .line 465
    iput p1, p0, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->err_count:I

    const-wide/16 v0, 0x0

    .line 466
    iput-wide v0, p0, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->countWarning:J

    const/16 v0, 0x1e

    .line 467
    iput v0, p0, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->TARGET_FRAMES_PER_SECOND:I

    const-wide/16 v0, 0x21

    .line 468
    iput-wide v0, p0, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->IDEAL_FRAME_DURATION_NS:J

    const-wide/16 v0, 0x64

    .line 469
    iput-wide v0, p0, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->MAX_ALLOWED_RENDER_TIME_NS:J

    .line 476
    iput p1, p0, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->frame_dif:I

    .line 477
    iput p1, p0, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->totalBytesDecoded:I

    .line 478
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->startTime:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/igrs/medialib/DecodecThread;Lcom/igrs/medialib/DecodecThread$1;)V
    .locals 0

    .line 462
    invoke-direct {p0, p1}, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;-><init>(Lcom/igrs/medialib/DecodecThread;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    move-object/from16 v1, p0

    const-string v2, "crop-bottom"

    const-string v3, "crop-top"

    const-string v4, "crop-right"

    const-string v5, "crop-left"

    .line 482
    :catch_0
    :cond_0
    :goto_0
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$200(Lcom/igrs/medialib/DecodecThread;)Z

    move-result v0

    const-string v6, "DecodecThread"

    if-eqz v0, :cond_d

    .line 483
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v0

    const-wide/16 v7, 0x32

    if-nez v0, :cond_1

    .line 485
    :try_start_0
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 492
    :cond_1
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v0

    iget-object v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;

    const-wide/16 v10, 0x2710

    invoke-virtual {v0, v9, v10, v11}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v0

    iput v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->outputBufferIndex:I

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-ltz v0, :cond_a

    .line 494
    sget v0, Lcom/igrs/medialib/DecodecThread;->debug_do_count:I

    add-int/2addr v0, v10

    sput v0, Lcom/igrs/medialib/DecodecThread;->debug_do_count:I

    .line 503
    iget v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->totalBytesDecoded:I

    iget-object v11, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget v11, v11, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v0, v11

    iput v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->totalBytesDecoded:I

    .line 504
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    iget-wide v13, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->startTime:J

    sub-long/2addr v11, v13

    const-wide/32 v13, 0xf4240

    div-long/2addr v11, v13

    const-wide/16 v13, 0x3e8

    cmp-long v0, v11, v13

    if-lez v0, :cond_2

    .line 506
    iget v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->totalBytesDecoded:I

    mul-int/lit8 v0, v0, 0x8

    int-to-long v7, v0

    div-long/2addr v7, v11

    long-to-float v0, v7

    .line 507
    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v7}, Lcom/igrs/medialib/DecodecThread;->access$1400(Lcom/igrs/medialib/DecodecThread;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object v7

    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v8}, Lcom/igrs/medialib/DecodecThread;->access$400(Lcom/igrs/medialib/DecodecThread;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v8

    const/4 v11, 0x4

    invoke-virtual {v7, v11, v0, v8}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(IFI)V

    .line 509
    iput v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->totalBytesDecoded:I

    .line 510
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    iput-wide v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->startTime:J

    .line 512
    :cond_2
    iput v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->err_count:I

    .line 513
    iget-wide v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->nextFrameDueNs:J

    const-wide/16 v11, 0x0

    cmp-long v0, v7, v11

    if-nez v0, :cond_3

    .line 514
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->previousFrameStartNs:J

    .line 515
    iget-wide v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->IDEAL_FRAME_DURATION_NS:J

    add-long/2addr v7, v9

    iput-wide v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->nextFrameDueNs:J

    .line 517
    :cond_3
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$800(Lcom/igrs/medialib/DecodecThread;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 518
    iget-wide v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->lastTimestampNs:J

    cmp-long v0, v7, v11

    if-eqz v0, :cond_5

    .line 519
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v7, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-wide v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->lastTimestampNs:J

    sub-long/2addr v7, v9

    .line 520
    div-long/2addr v7, v13

    const-wide/16 v9, 0x32

    cmp-long v0, v7, v9

    if-lez v0, :cond_4

    const-wide/16 v7, 0x2

    .line 522
    iput-wide v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->IDEAL_FRAME_DURATION_NS:J

    goto :goto_1

    .line 524
    :cond_4
    iput-wide v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->IDEAL_FRAME_DURATION_NS:J

    .line 529
    :cond_5
    :goto_1
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->bufferInfo:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v7, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iput-wide v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->lastTimestampNs:J

    .line 535
    :cond_6
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v0

    iget v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->outputBufferIndex:I

    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v8}, Lcom/igrs/medialib/DecodecThread;->access$1500(Lcom/igrs/medialib/DecodecThread;)Z

    move-result v8

    invoke-virtual {v0, v7, v8}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 537
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 538
    iget-wide v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->previousFrameStartNs:J

    sub-long v9, v7, v9

    const-wide/16 v13, 0x64

    cmp-long v0, v9, v13

    if-lez v0, :cond_7

    const-wide/16 v13, 0x12c

    cmp-long v0, v9, v13

    if-lez v0, :cond_7

    const-wide/16 v13, 0x7d0

    cmp-long v0, v9, v13

    if-gez v0, :cond_7

    .line 546
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    const/4 v13, 0x0

    invoke-static {v0, v13}, Lcom/igrs/medialib/DecodecThread;->access$1602(Lcom/igrs/medialib/DecodecThread;I)I

    .line 547
    iget-wide v13, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->countWarning:J

    const-wide/16 v15, 0x1

    add-long/2addr v13, v15

    iput-wide v13, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->countWarning:J

    .line 548
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$1400(Lcom/igrs/medialib/DecodecThread;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 549
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "renderStart Warning: Frame took too long to render ("

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, " ms). Consider optimizing or adjusting settings."

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    iput-wide v11, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->countWarning:J

    .line 551
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$1400(Lcom/igrs/medialib/DecodecThread;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object v0

    const/4 v9, 0x3

    invoke-virtual {v0, v9}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 555
    :cond_7
    iget-wide v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->nextFrameDueNs:J

    sub-long/2addr v9, v7

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    cmp-long v0, v9, v11

    if-lez v0, :cond_9

    .line 558
    :try_start_1
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$400(Lcom/igrs/medialib/DecodecThread;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    const/4 v13, 0x1

    if-ge v0, v13, :cond_8

    const/4 v0, 0x1

    :cond_8
    int-to-long v13, v0

    .line 562
    div-long/2addr v9, v13

    cmp-long v0, v9, v11

    if-lez v0, :cond_9

    .line 565
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_1
    move-exception v0

    .line 568
    :try_start_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "renderStart  InterruptedException ="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto/16 :goto_3

    .line 573
    :cond_9
    :goto_2
    iput-wide v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->previousFrameStartNs:J

    .line 574
    iget-wide v9, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->IDEAL_FRAME_DURATION_NS:J

    add-long/2addr v7, v9

    iput-wide v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->nextFrameDueNs:J

    goto/16 :goto_0

    :cond_a
    const/4 v7, -0x2

    if-ne v0, v7, :cond_0

    .line 576
    iget-object v0, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread;->access$300(Lcom/igrs/medialib/DecodecThread;)Landroid/media/MediaCodec;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v0

    .line 577
    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    const-string v8, "width"

    invoke-virtual {v0, v8}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v8

    invoke-static {v7, v8}, Lcom/igrs/medialib/DecodecThread;->access$1202(Lcom/igrs/medialib/DecodecThread;I)I

    .line 578
    invoke-virtual {v0, v5}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-virtual {v0, v4}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 579
    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-virtual {v0, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x1

    add-int/2addr v8, v9

    invoke-virtual {v0, v5}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v9

    sub-int/2addr v8, v9

    invoke-static {v7, v8}, Lcom/igrs/medialib/DecodecThread;->access$1202(Lcom/igrs/medialib/DecodecThread;I)I

    .line 581
    :cond_b
    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    const-string v8, "height"

    invoke-virtual {v0, v8}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v8

    invoke-static {v7, v8}, Lcom/igrs/medialib/DecodecThread;->access$1302(Lcom/igrs/medialib/DecodecThread;I)I

    .line 582
    invoke-virtual {v0, v3}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-virtual {v0, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 583
    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-virtual {v0, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x1

    add-int/2addr v8, v9

    invoke-virtual {v0, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v9

    sub-int/2addr v8, v9

    invoke-static {v7, v8}, Lcom/igrs/medialib/DecodecThread;->access$1302(Lcom/igrs/medialib/DecodecThread;I)I

    .line 585
    :cond_c
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "DecodeOutputThread size changed: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v8}, Lcom/igrs/medialib/DecodecThread;->access$1200(Lcom/igrs/medialib/DecodecThread;)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "x"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v8}, Lcom/igrs/medialib/DecodecThread;->access$1300(Lcom/igrs/medialib/DecodecThread;)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\nMediaCodec.INFO_OUTPUT_FORMAT_CHANGED encoder output format changed: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 586
    iget-object v6, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v6}, Lcom/igrs/medialib/DecodecThread;->access$1400(Lcom/igrs/medialib/DecodecThread;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object v6

    if-eqz v6, :cond_0

    .line 587
    iget-object v6, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/igrs/medialib/DecodecThread;->access$1502(Lcom/igrs/medialib/DecodecThread;Z)Z

    .line 588
    iget-object v6, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v6}, Lcom/igrs/medialib/DecodecThread;->access$1400(Lcom/igrs/medialib/DecodecThread;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object v6

    iget-object v7, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v7}, Lcom/igrs/medialib/DecodecThread;->access$1200(Lcom/igrs/medialib/DecodecThread;)I

    move-result v7

    iget-object v8, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v8}, Lcom/igrs/medialib/DecodecThread;->access$1300(Lcom/igrs/medialib/DecodecThread;)I

    move-result v8

    invoke-virtual {v6, v7, v8, v0}, Lcom/igrs/medialib/DecoderCallback;->decoderSizeChage(IILandroid/media/MediaFormat;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_0

    .line 615
    :cond_d
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "H264Decoder "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->this$0:Lcom/igrs/medialib/DecodecThread;

    invoke-static {v2}, Lcom/igrs/medialib/DecodecThread;->access$1100(Lcom/igrs/medialib/DecodecThread;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " DecodeThread("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/igrs/medialib/DecodecThread$DecodeOutputThread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")  === output DecodeOutputThread==="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
