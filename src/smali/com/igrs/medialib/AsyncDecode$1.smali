.class Lcom/igrs/medialib/AsyncDecode$1;
.super Landroid/media/MediaCodec$Callback;
.source "AsyncDecode.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/medialib/AsyncDecode;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/AsyncDecode;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/AsyncDecode;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-direct {p0}, Landroid/media/MediaCodec$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaCodec;Landroid/media/MediaCodec$CodecException;)V
    .locals 0

    .line 127
    invoke-virtual {p1}, Landroid/media/MediaCodec;->reset()V

    return-void
.end method

.method public onInputBufferAvailable(Landroid/media/MediaCodec;I)V
    .locals 10

    const-string v1, "\u89e3\u7801\u524d isKey:"

    .line 77
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onInputBufferAvailable index="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "AsyncDecode"

    invoke-static {v3, v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-ltz p2, :cond_4

    .line 79
    invoke-virtual {p1, p2}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 80
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 82
    :try_start_0
    iget-object v4, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v4}, Lcom/igrs/medialib/AsyncDecode;->access$100(Lcom/igrs/medialib/AsyncDecode;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v4, v5}, Lcom/igrs/medialib/AsyncDecode;->access$002(Lcom/igrs/medialib/AsyncDecode;[B)[B

    .line 83
    iget-object v4, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v4}, Lcom/igrs/medialib/AsyncDecode;->access$200(Lcom/igrs/medialib/AsyncDecode;)Z

    move-result v4

    const/4 v5, 0x0

    const/16 v6, 0x8

    if-nez v4, :cond_2

    .line 84
    iget-object v4, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v4}, Lcom/igrs/medialib/AsyncDecode;->access$000(Lcom/igrs/medialib/AsyncDecode;)[B

    move-result-object v4

    iget-object v7, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v7}, Lcom/igrs/medialib/AsyncDecode;->access$300(Lcom/igrs/medialib/AsyncDecode;)Z

    move-result v7

    if-eqz v7, :cond_0

    move v7, v6

    goto :goto_0

    :cond_0
    move v7, v5

    :goto_0
    invoke-static {v4, v7}, Lcom/igrs/medialib/MediaUtil;->checkIsIFrame([BI)Z

    move-result v4

    .line 85
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v4, :cond_1

    .line 87
    iget-object v1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lcom/igrs/medialib/AsyncDecode;->access$202(Lcom/igrs/medialib/AsyncDecode;Z)Z

    goto :goto_1

    :cond_1
    return-void

    .line 92
    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v1}, Lcom/igrs/medialib/AsyncDecode;->access$300(Lcom/igrs/medialib/AsyncDecode;)Z

    move-result v1

    const-wide/16 v3, 0x3e8

    if-eqz v1, :cond_3

    .line 93
    iget-object v1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    new-array v7, v6, [B

    invoke-static {v1, v7}, Lcom/igrs/medialib/AsyncDecode;->access$402(Lcom/igrs/medialib/AsyncDecode;[B)[B

    .line 94
    iget-object v1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v1}, Lcom/igrs/medialib/AsyncDecode;->access$000(Lcom/igrs/medialib/AsyncDecode;)[B

    move-result-object v1

    iget-object v7, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v7}, Lcom/igrs/medialib/AsyncDecode;->access$400(Lcom/igrs/medialib/AsyncDecode;)[B

    move-result-object v7

    invoke-static {v1, v5, v7, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 95
    iget-object v1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v1}, Lcom/igrs/medialib/AsyncDecode;->access$400(Lcom/igrs/medialib/AsyncDecode;)[B

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/medialib/MediaUtil;->BytesToLong([B)J

    move-result-wide v7

    .line 96
    iget-object v1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v1}, Lcom/igrs/medialib/AsyncDecode;->access$000(Lcom/igrs/medialib/AsyncDecode;)[B

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 97
    iget-object v1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v1}, Lcom/igrs/medialib/AsyncDecode;->access$500(Lcom/igrs/medialib/AsyncDecode;)Landroid/media/MediaCodec;

    move-result-object v1

    const/16 v5, 0x8

    iget-object v2, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v2}, Lcom/igrs/medialib/AsyncDecode;->access$000(Lcom/igrs/medialib/AsyncDecode;)[B

    move-result-object v2

    array-length v2, v2

    add-int/lit8 v6, v2, -0x8

    div-long/2addr v7, v3

    const/4 v9, 0x0

    move v2, p2

    move v3, v5

    move v4, v6

    move-wide v5, v7

    move v7, v9

    invoke-virtual/range {v1 .. v7}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    goto :goto_2

    .line 99
    :cond_3
    iget-object v1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v1}, Lcom/igrs/medialib/AsyncDecode;->access$000(Lcom/igrs/medialib/AsyncDecode;)[B

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 100
    iget-object v1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v1}, Lcom/igrs/medialib/AsyncDecode;->access$500(Lcom/igrs/medialib/AsyncDecode;)Landroid/media/MediaCodec;

    move-result-object v1

    const/4 v5, 0x0

    iget-object v2, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v2}, Lcom/igrs/medialib/AsyncDecode;->access$000(Lcom/igrs/medialib/AsyncDecode;)[B

    move-result-object v2

    array-length v6, v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    div-long/2addr v7, v3

    const/4 v9, 0x0

    move v2, p2

    move v3, v5

    move v4, v6

    move-wide v5, v7

    move v7, v9

    invoke-virtual/range {v1 .. v7}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 103
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_4
    const/4 v3, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x4

    move-object v1, p1

    move v2, p2

    .line 107
    invoke-virtual/range {v1 .. v7}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    :goto_2
    return-void
.end method

.method public onOutputBufferAvailable(Landroid/media/MediaCodec;ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 0

    .line 119
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "onOutputBufferAvailable index="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "AsyncDecode"

    invoke-static {p3, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-ltz p2, :cond_0

    .line 121
    iget-object p1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {p1}, Lcom/igrs/medialib/AsyncDecode;->access$500(Lcom/igrs/medialib/AsyncDecode;)Landroid/media/MediaCodec;

    move-result-object p1

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    :cond_0
    return-void
.end method

.method public onOutputFormatChanged(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .locals 2

    .line 132
    iget-object p1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    const-string v0, "width"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/igrs/medialib/AsyncDecode;->access$602(Lcom/igrs/medialib/AsyncDecode;I)I

    const-string p1, "crop-left"

    .line 133
    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "crop-right"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 134
    iget-object v1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    sub-int/2addr v0, p1

    invoke-static {v1, v0}, Lcom/igrs/medialib/AsyncDecode;->access$602(Lcom/igrs/medialib/AsyncDecode;I)I

    .line 136
    :cond_0
    iget-object p1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    const-string v0, "height"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/igrs/medialib/AsyncDecode;->access$702(Lcom/igrs/medialib/AsyncDecode;I)I

    const-string p1, "crop-top"

    .line 137
    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "crop-bottom"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 138
    iget-object v1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    sub-int/2addr v0, p1

    invoke-static {v1, v0}, Lcom/igrs/medialib/AsyncDecode;->access$702(Lcom/igrs/medialib/AsyncDecode;I)I

    .line 141
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "H264Decoder "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v0}, Lcom/igrs/medialib/AsyncDecode;->access$800(Lcom/igrs/medialib/AsyncDecode;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " size changed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v0}, Lcom/igrs/medialib/AsyncDecode;->access$600(Lcom/igrs/medialib/AsyncDecode;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "x"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v0}, Lcom/igrs/medialib/AsyncDecode;->access$700(Lcom/igrs/medialib/AsyncDecode;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\nMediaCodec.INFO_OUTPUT_FORMAT_CHANGED encoder output format changed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AsyncDecode"

    invoke-static {v0, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    iget-object p1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {p1}, Lcom/igrs/medialib/AsyncDecode;->access$900(Lcom/igrs/medialib/AsyncDecode;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 143
    iget-object p1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {p1}, Lcom/igrs/medialib/AsyncDecode;->access$900(Lcom/igrs/medialib/AsyncDecode;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v0}, Lcom/igrs/medialib/AsyncDecode;->access$600(Lcom/igrs/medialib/AsyncDecode;)I

    move-result v0

    iget-object v1, p0, Lcom/igrs/medialib/AsyncDecode$1;->this$0:Lcom/igrs/medialib/AsyncDecode;

    invoke-static {v1}, Lcom/igrs/medialib/AsyncDecode;->access$700(Lcom/igrs/medialib/AsyncDecode;)I

    move-result v1

    invoke-virtual {p1, v0, v1, p2}, Lcom/igrs/medialib/DecoderCallback;->decoderSizeChage(IILandroid/media/MediaFormat;)V

    :cond_2
    return-void
.end method
