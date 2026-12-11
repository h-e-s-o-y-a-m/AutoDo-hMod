.class Lcom/igrs/medialib/DecodecThread_s$1;
.super Landroid/media/MediaCodec$Callback;
.source "DecodecThread_s.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/medialib/DecodecThread_s;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private c:I

.field private count:I

.field private data:[B

.field private e_count:I

.field private lastTime:J

.field private rev_count:I

.field private startTime:J

.field private temp:J

.field final synthetic this$0:Lcom/igrs/medialib/DecodecThread_s;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/DecodecThread_s;)V
    .locals 2

    .line 82
    iput-object p1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-direct {p0}, Landroid/media/MediaCodec$Callback;-><init>()V

    const-wide/16 v0, 0x0

    .line 87
    iput-wide v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->temp:J

    .line 90
    iput-wide v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->lastTime:J

    .line 91
    iput-wide v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->startTime:J

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaCodec;Landroid/media/MediaCodec$CodecException;)V
    .locals 0

    return-void
.end method

.method public onInputBufferAvailable(Landroid/media/MediaCodec;I)V
    .locals 12

    const-string v8, " size:"

    const-string v9, "DecodecThread"

    const-string v0, "DecodecThread DecodeThread inputBufferIndex:"

    const-string v1, "onInputBufferAvailable dequeueInputBuffer:"

    .line 99
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x1

    if-ltz p2, :cond_6

    const/4 v11, 0x0

    .line 101
    iput v11, p0, Lcom/igrs/medialib/DecodecThread_s$1;->e_count:I

    .line 102
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->lastTime:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v1, 0x8

    .line 105
    :try_start_1
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_s;->access$000(Lcom/igrs/medialib/DecodecThread_s;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->data:[B

    .line 106
    iget v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->rev_count:I

    add-int/2addr v0, v10

    iput v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->rev_count:I

    .line 108
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_s;->access$100(Lcom/igrs/medialib/DecodecThread_s;)Z

    move-result v0

    if-nez v0, :cond_2

    move v0, v11

    .line 110
    :goto_0
    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v3}, Lcom/igrs/medialib/DecodecThread_s;->access$200(Lcom/igrs/medialib/DecodecThread_s;)Z

    move-result v3

    if-eqz v3, :cond_2

    if-nez v0, :cond_2

    .line 111
    iget v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->c:I

    add-int/2addr v0, v10

    iput v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->c:I

    .line 112
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->data:[B

    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v3}, Lcom/igrs/medialib/DecodecThread_s;->access$300(Lcom/igrs/medialib/DecodecThread_s;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v1

    goto :goto_1

    :cond_0
    move v3, v11

    :goto_1
    invoke-static {v0, v3}, Lcom/igrs/medialib/MediaUtil;->checkIsIFrame([BI)Z

    move-result v0

    if-nez v0, :cond_1

    .line 114
    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v3}, Lcom/igrs/medialib/DecodecThread_s;->access$000(Lcom/igrs/medialib/DecodecThread_s;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    iput-object v3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->data:[B

    .line 115
    iget v3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->rev_count:I

    add-int/2addr v3, v10

    iput v3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->rev_count:I

    goto :goto_0

    .line 117
    :cond_1
    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v3, v10}, Lcom/igrs/medialib/DecodecThread_s;->access$102(Lcom/igrs/medialib/DecodecThread_s;Z)Z

    .line 118
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DecodecThread DecodeInputThread  find "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v4}, Lcom/igrs/medialib/DecodecThread_s;->access$400(Lcom/igrs/medialib/DecodecThread_s;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  first key dif:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/igrs/medialib/DecodecThread_s$1;->startTime:J

    sub-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    .line 122
    :cond_2
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->data:[B

    if-eqz v0, :cond_3

    array-length v0, v0

    if-nez v0, :cond_4

    :cond_3
    const-string v0, "DecodecThread Main get data is null or length=0"

    .line 123
    invoke-static {v9, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 126
    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DecodecThread Main get data<0 e="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 129
    :cond_4
    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->startTime:J

    .line 131
    invoke-virtual {p1, p2}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 133
    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v3}, Lcom/igrs/medialib/DecodecThread_s;->access$300(Lcom/igrs/medialib/DecodecThread_s;)Z

    move-result v3

    const-wide/16 v4, 0x3e8

    if-eqz v3, :cond_5

    .line 154
    iget-object v3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->data:[B

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/16 v3, 0x8

    .line 155
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->data:[B

    array-length v0, v0

    sub-int/2addr v0, v1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    div-long v5, v6, v4

    const/4 v7, 0x0

    move-object v1, p1

    move v2, p2

    move v4, v0

    invoke-virtual/range {v1 .. v7}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    goto :goto_3

    .line 158
    :cond_5
    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->data:[B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v3, 0x0

    .line 159
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->data:[B

    array-length v0, v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    div-long v5, v6, v4

    const/4 v7, 0x0

    move-object v1, p1

    move v2, p2

    move v4, v0

    invoke-virtual/range {v1 .. v7}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 161
    :goto_3
    iget v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->count:I

    add-int/2addr v0, v10

    iput v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->count:I

    .line 162
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->temp:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0xbb8

    cmp-long v0, v1, v3

    if-ltz v0, :cond_9

    .line 163
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->temp:J

    const-string v0, "fps"

    .line 164
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DecodecThread decoder-----"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v2}, Lcom/igrs/medialib/DecodecThread_s;->access$400(Lcom/igrs/medialib/DecodecThread_s;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "------>count:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->count:I

    div-int/lit8 v2, v2, 0x3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v2}, Lcom/igrs/medialib/DecodecThread_s;->access$000(Lcom/igrs/medialib/DecodecThread_s;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " name:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v2}, Lcom/igrs/medialib/DecodecThread_s;->access$500(Lcom/igrs/medialib/DecodecThread_s;)Landroid/media/MediaCodec;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    iput v11, p0, Lcom/igrs/medialib/DecodecThread_s$1;->count:I

    goto/16 :goto_4

    :cond_6
    const/4 v1, -0x1

    if-ne p2, v1, :cond_7

    .line 169
    iget v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->e_count:I

    add-int/2addr v0, v10

    iput v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->e_count:I

    goto/16 :goto_4

    .line 172
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_4

    :catch_1
    move-exception v0

    .line 176
    :try_start_3
    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v1}, Lcom/igrs/medialib/DecodecThread_s;->access$608(Lcom/igrs/medialib/DecodecThread_s;)I

    .line 177
    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v1}, Lcom/igrs/medialib/DecodecThread_s;->access$600(Lcom/igrs/medialib/DecodecThread_s;)I

    move-result v1

    rem-int/lit8 v1, v1, 0x3c

    if-nez v1, :cond_8

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v1}, Lcom/igrs/medialib/DecodecThread_s;->access$000(Lcom/igrs/medialib/DecodecThread_s;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v1

    const/16 v2, 0x14

    if-lt v1, v2, :cond_8

    .line 178
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DecodecThread DecodeThread "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v2}, Lcom/igrs/medialib/DecodecThread_s;->access$400(Lcom/igrs/medialib/DecodecThread_s;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  d_count="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v2}, Lcom/igrs/medialib/DecodecThread_s;->access$600(Lcom/igrs/medialib/DecodecThread_s;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v2}, Lcom/igrs/medialib/DecodecThread_s;->access$000(Lcom/igrs/medialib/DecodecThread_s;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " e="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-virtual {v0}, Lcom/igrs/medialib/DecodecThread_s;->reset()V

    goto :goto_4

    :cond_8
    const-wide/16 v1, 0x1e

    .line 182
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_4

    :catch_2
    move-exception v0

    .line 185
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DecodecThread DecodeThread  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v2}, Lcom/igrs/medialib/DecodecThread_s;->access$400(Lcom/igrs/medialib/DecodecThread_s;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  e1="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :goto_4
    return-void
.end method

.method public onOutputBufferAvailable(Landroid/media/MediaCodec;ILandroid/media/MediaCodec$BufferInfo;)V
    .locals 12

    const-string v0, "crop-bottom"

    const-string v1, "crop-top"

    const-string v2, "crop-right"

    const-string v3, "crop-left"

    const-string v4, " size:"

    const-string v5, "DecodecThread"

    const-string v6, "-->DecodecThread out decoder----- dev_id ------>count:"

    const-string v7, "DecodecThread "

    const-string v8, "-->DecodecThread out render="

    const-string v9, "-->DecodecThread out render=false size:"

    const-string v10, "DecodecThread outputBufferIndex:"

    .line 193
    :try_start_0
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x1

    if-ltz p2, :cond_5

    .line 195
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 196
    iget v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->count:I

    add-int/2addr v0, v10

    iput v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->count:I

    .line 197
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_s;->access$000(Lcom/igrs/medialib/DecodecThread_s;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0
    :try_end_0
    .catch Landroid/media/MediaCodec$CodecException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v1, 0x3c

    const-string v2, " name:"

    const-string v3, "fps"

    const/4 v11, 0x0

    if-le v0, v1, :cond_0

    .line 198
    :try_start_1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_s;->access$000(Lcom/igrs/medialib/DecodecThread_s;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_s;->access$500(Lcom/igrs/medialib/DecodecThread_s;)Landroid/media/MediaCodec;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v3, p3}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    invoke-virtual {p1, p2, v11}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    goto :goto_3

    .line 200
    :cond_0
    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_s;->access$000(Lcom/igrs/medialib/DecodecThread_s;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    const/16 v1, 0x1e

    if-le v0, v1, :cond_3

    .line 201
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->count:I

    rem-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_1

    move v0, v10

    goto :goto_0

    :cond_1
    move v0, v11

    :goto_0
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_s;->access$000(Lcom/igrs/medialib/DecodecThread_s;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_s;->access$500(Lcom/igrs/medialib/DecodecThread_s;)Landroid/media/MediaCodec;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v3, p3}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    iget p3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->count:I

    rem-int/lit8 p3, p3, 0x2

    if-nez p3, :cond_2

    goto :goto_1

    :cond_2
    move v10, v11

    :goto_1
    invoke-virtual {p1, p2, v10}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    goto :goto_3

    .line 204
    :cond_3
    iget p3, p3, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-eqz p3, :cond_4

    goto :goto_2

    :cond_4
    move v10, v11

    :goto_2
    invoke-virtual {p1, p2, v10}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 207
    :goto_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->temp:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0xbb8

    cmp-long p1, p1, v0

    if-ltz p1, :cond_a

    .line 208
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->temp:J

    .line 209
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->count:I

    div-int/lit8 p2, p2, 0x3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p2}, Lcom/igrs/medialib/DecodecThread_s;->access$000(Lcom/igrs/medialib/DecodecThread_s;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p2}, Lcom/igrs/medialib/DecodecThread_s;->access$500(Lcom/igrs/medialib/DecodecThread_s;)Landroid/media/MediaCodec;

    move-result-object p2

    invoke-virtual {p2}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    iput v11, p0, Lcom/igrs/medialib/DecodecThread_s$1;->count:I

    goto/16 :goto_4

    :cond_5
    const/4 p3, -0x3

    if-ne p2, p3, :cond_6

    .line 215
    invoke-virtual {p1}, Landroid/media/MediaCodec;->getOutputBuffers()[Ljava/nio/ByteBuffer;

    goto/16 :goto_4

    :cond_6
    const/4 p3, -0x2

    if-ne p2, p3, :cond_9

    .line 217
    invoke-virtual {p1}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object p1

    .line 218
    iget-object p2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    const-string p3, "width"

    invoke-virtual {p1, p3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p3

    invoke-static {p2, p3}, Lcom/igrs/medialib/DecodecThread_s;->access$702(Lcom/igrs/medialib/DecodecThread_s;I)I

    .line 219
    invoke-virtual {p1, v3}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-virtual {p1, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 220
    iget-object p2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-virtual {p1, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p3

    add-int/2addr p3, v10

    invoke-virtual {p1, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v2

    sub-int/2addr p3, v2

    invoke-static {p2, p3}, Lcom/igrs/medialib/DecodecThread_s;->access$702(Lcom/igrs/medialib/DecodecThread_s;I)I

    .line 222
    :cond_7
    iget-object p2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    const-string p3, "height"

    invoke-virtual {p1, p3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p3

    invoke-static {p2, p3}, Lcom/igrs/medialib/DecodecThread_s;->access$802(Lcom/igrs/medialib/DecodecThread_s;I)I

    .line 223
    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_8

    .line 224
    iget-object p2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-virtual {p1, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p3

    add-int/2addr p3, v10

    invoke-virtual {p1, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr p3, v0

    invoke-static {p2, p3}, Lcom/igrs/medialib/DecodecThread_s;->access$802(Lcom/igrs/medialib/DecodecThread_s;I)I

    .line 227
    :cond_8
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p3}, Lcom/igrs/medialib/DecodecThread_s;->access$400(Lcom/igrs/medialib/DecodecThread_s;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " decoderSizeChage: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p3}, Lcom/igrs/medialib/DecodecThread_s;->access$700(Lcom/igrs/medialib/DecodecThread_s;)I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "x"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p3}, Lcom/igrs/medialib/DecodecThread_s;->access$800(Lcom/igrs/medialib/DecodecThread_s;)I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\nMediaCodec.INFO_OUTPUT_FORMAT_CHANGED encoder output format changed: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v5, p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    iget-object p2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p2}, Lcom/igrs/medialib/DecodecThread_s;->access$900(Lcom/igrs/medialib/DecodecThread_s;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object p2

    if-eqz p2, :cond_a

    .line 229
    iget-object p2, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p2}, Lcom/igrs/medialib/DecodecThread_s;->access$900(Lcom/igrs/medialib/DecodecThread_s;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object p2

    iget-object p3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p3}, Lcom/igrs/medialib/DecodecThread_s;->access$700(Lcom/igrs/medialib/DecodecThread_s;)I

    move-result p3

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_s;->access$800(Lcom/igrs/medialib/DecodecThread_s;)I

    move-result v0

    invoke-virtual {p2, p3, v0, p1}, Lcom/igrs/medialib/DecoderCallback;->decoderSizeChage(IILandroid/media/MediaFormat;)V

    goto/16 :goto_4

    :cond_9
    const-wide/16 p1, 0xa

    .line 233
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Landroid/media/MediaCodec$CodecException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_4

    :catch_0
    move-exception p1

    .line 238
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p3}, Lcom/igrs/medialib/DecodecThread_s;->access$400(Lcom/igrs/medialib/DecodecThread_s;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " <"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p3}, Lcom/igrs/medialib/DecodecThread_s;->access$500(Lcom/igrs/medialib/DecodecThread_s;)Landroid/media/MediaCodec;

    move-result-object p3

    invoke-virtual {p3}, Landroid/media/MediaCodec;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "> DecodeOutputThread("

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-virtual {p3}, Lcom/igrs/medialib/DecodecThread_s;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ") err_count: \n\n ="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :catch_1
    move-exception p1

    .line 236
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "DecodecThread DecodeOutputThread CodecException->isRecoverable:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/media/MediaCodec$CodecException;->isRecoverable()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " isTransient"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Landroid/media/MediaCodec$CodecException;->isTransient()Z

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p3}, Lcom/igrs/medialib/DecodecThread_s;->access$400(Lcom/igrs/medialib/DecodecThread_s;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "  d_count="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p3}, Lcom/igrs/medialib/DecodecThread_s;->access$600(Lcom/igrs/medialib/DecodecThread_s;)I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p3}, Lcom/igrs/medialib/DecodecThread_s;->access$000(Lcom/igrs/medialib/DecodecThread_s;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " e="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Landroid/media/MediaCodec$CodecException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    :goto_4
    return-void
.end method

.method public onOutputFormatChanged(Landroid/media/MediaCodec;Landroid/media/MediaFormat;)V
    .locals 2

    .line 249
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    const-string v0, "width"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/igrs/medialib/DecodecThread_s;->access$702(Lcom/igrs/medialib/DecodecThread_s;I)I

    const-string p1, "crop-left"

    .line 250
    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "crop-right"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 251
    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    sub-int/2addr v0, p1

    invoke-static {v1, v0}, Lcom/igrs/medialib/DecodecThread_s;->access$702(Lcom/igrs/medialib/DecodecThread_s;I)I

    .line 253
    :cond_0
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    const-string v0, "height"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/igrs/medialib/DecodecThread_s;->access$802(Lcom/igrs/medialib/DecodecThread_s;I)I

    const-string p1, "crop-top"

    .line 254
    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "crop-bottom"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 255
    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    sub-int/2addr v0, p1

    invoke-static {v1, v0}, Lcom/igrs/medialib/DecodecThread_s;->access$802(Lcom/igrs/medialib/DecodecThread_s;I)I

    .line 257
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "DecodecThread "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_s;->access$400(Lcom/igrs/medialib/DecodecThread_s;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " decoderSizeChage: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_s;->access$700(Lcom/igrs/medialib/DecodecThread_s;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "x"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_s;->access$800(Lcom/igrs/medialib/DecodecThread_s;)I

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

    const-string v0, "DecodecThread"

    invoke-static {v0, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p1}, Lcom/igrs/medialib/DecodecThread_s;->access$900(Lcom/igrs/medialib/DecodecThread_s;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 259
    iget-object p1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {p1}, Lcom/igrs/medialib/DecodecThread_s;->access$900(Lcom/igrs/medialib/DecodecThread_s;)Lcom/igrs/medialib/DecoderCallback;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v0}, Lcom/igrs/medialib/DecodecThread_s;->access$700(Lcom/igrs/medialib/DecodecThread_s;)I

    move-result v0

    iget-object v1, p0, Lcom/igrs/medialib/DecodecThread_s$1;->this$0:Lcom/igrs/medialib/DecodecThread_s;

    invoke-static {v1}, Lcom/igrs/medialib/DecodecThread_s;->access$800(Lcom/igrs/medialib/DecodecThread_s;)I

    move-result v1

    invoke-virtual {p1, v0, v1, p2}, Lcom/igrs/medialib/DecoderCallback;->decoderSizeChage(IILandroid/media/MediaFormat;)V

    :cond_2
    return-void
.end method
