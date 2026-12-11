.class public Lcom/igrs/medialib/H264Parser;
.super Ljava/lang/Object;
.source "H264Parser.java"


# static fields
.field static i:I = 0x0

.field private static sleepTime:I = 0x28


# instance fields
.field private final TAG:Ljava/lang/String;

.field private byteBuffer:Ljava/nio/ByteBuffer;

.field bytes:[B

.field bytes_time:[B

.field cacheList:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field data:[B

.field private isExit:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/util/concurrent/LinkedBlockingQueue;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;)V"
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "H264Parser"

    .line 13
    iput-object v0, p0, Lcom/igrs/medialib/H264Parser;->TAG:Ljava/lang/String;

    const/high16 v1, 0x200000

    .line 15
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/medialib/H264Parser;->byteBuffer:Ljava/nio/ByteBuffer;

    .line 16
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    const-string v1, "H264Parser 1w"

    .line 21
    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    :goto_0
    iget-boolean v1, p0, Lcom/igrs/medialib/H264Parser;->isExit:Z

    const/4 v2, 0x4

    const/4 v3, -0x1

    if-nez v1, :cond_3

    .line 24
    :try_start_0
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v1

    if-ne v1, v3, :cond_0

    goto :goto_1

    .line 26
    :cond_0
    iget-object v4, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 27
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-ge v1, v2, :cond_1

    goto :goto_0

    .line 30
    :cond_1
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-direct {p0, v1}, Lcom/igrs/medialib/H264Parser;->ishead(Ljava/util/LinkedList;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 32
    :cond_2
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 39
    :catch_0
    :cond_3
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "H264Parser 1 w:"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-virtual {v4}, Ljava/util/LinkedList;->size()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    new-instance v4, Lcom/igrs/medialib/H264Parser$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lcom/igrs/medialib/H264Parser$$ExternalSyntheticLambda0;-><init>(Lcom/igrs/medialib/H264Parser;)V

    invoke-virtual {v1, v4}, Ljava/util/LinkedList;->forEach(Ljava/util/function/Consumer;)V

    .line 42
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    new-instance v4, Lcom/igrs/medialib/H264Parser$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lcom/igrs/medialib/H264Parser$$ExternalSyntheticLambda1;-><init>(Lcom/igrs/medialib/H264Parser;)V

    invoke-virtual {v1, v4}, Ljava/util/LinkedList;->forEach(Ljava/util/function/Consumer;)V

    .line 43
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    const-string v1, "H264Parser 2w"

    .line 45
    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :goto_2
    iget-boolean v1, p0, Lcom/igrs/medialib/H264Parser;->isExit:Z

    if-nez v1, :cond_8

    .line 48
    :try_start_1
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v1

    if-ne v1, v3, :cond_4

    goto/16 :goto_3

    .line 50
    :cond_4
    iget-object v4, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 51
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-ge v1, v2, :cond_5

    goto :goto_2

    .line 54
    :cond_5
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-direct {p0, v1}, Lcom/igrs/medialib/H264Parser;->ishead(Ljava/util/LinkedList;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 55
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    const/16 v4, 0x32

    if-ge v1, v4, :cond_6

    .line 56
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    new-instance v4, Lcom/igrs/medialib/H264Parser$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Lcom/igrs/medialib/H264Parser$$ExternalSyntheticLambda2;-><init>(Lcom/igrs/medialib/H264Parser;)V

    invoke-virtual {v1, v4}, Ljava/util/LinkedList;->forEach(Ljava/util/function/Consumer;)V

    .line 57
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    goto :goto_2

    .line 61
    :cond_6
    :try_start_2
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, v1}, Lcom/igrs/medialib/H264Parser;->getByte(Ljava/nio/ByteBuffer;)[B

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 65
    :catch_1
    :try_start_3
    sget v1, Lcom/igrs/medialib/H264Parser;->sleepTime:I

    int-to-long v4, v1

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 70
    :try_start_4
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 71
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    new-instance v4, Lcom/igrs/medialib/H264Parser$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Lcom/igrs/medialib/H264Parser$$ExternalSyntheticLambda3;-><init>(Lcom/igrs/medialib/H264Parser;)V

    invoke-virtual {v1, v4}, Ljava/util/LinkedList;->forEach(Ljava/util/function/Consumer;)V

    .line 72
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    goto :goto_2

    :catch_2
    move-exception p1

    .line 67
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 74
    :cond_7
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->byteBuffer:Ljava/nio/ByteBuffer;

    iget-object v4, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    int-to-byte v4, v4

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 75
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto/16 :goto_2

    .line 81
    :catch_3
    :cond_8
    :goto_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "H264Parser 2 w:"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    iget-object p1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    new-instance v1, Lcom/igrs/medialib/H264Parser$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/igrs/medialib/H264Parser$$ExternalSyntheticLambda4;-><init>(Lcom/igrs/medialib/H264Parser;)V

    invoke-virtual {p1, v1}, Ljava/util/LinkedList;->forEach(Ljava/util/function/Consumer;)V

    .line 85
    :try_start_5
    iget-object p1, p0, Lcom/igrs/medialib/H264Parser;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1}, Lcom/igrs/medialib/H264Parser;->getByte(Ljava/nio/ByteBuffer;)[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    .line 88
    :catch_4
    iget-object p1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->clear()V

    const/4 p1, 0x0

    .line 89
    iput-object p1, p0, Lcom/igrs/medialib/H264Parser;->cacheList:Ljava/util/LinkedList;

    const-string p1, "H264Parser 2 w: end"

    .line 92
    invoke-static {v0, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private ishead(Ljava/util/LinkedList;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 107
    sget v0, Lcom/igrs/medialib/H264Parser;->i:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lcom/igrs/medialib/H264Parser;->i:I

    .line 108
    invoke-virtual {p1}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-eq v0, v2, :cond_0

    return v3

    .line 109
    :cond_0
    invoke-virtual {p1, v3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 110
    invoke-virtual {p1, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v4, 0x2

    .line 111
    invoke-virtual {p1, v4}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x3

    .line 112
    invoke-virtual {p1, v5}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez v0, :cond_1

    if-nez v2, :cond_1

    if-eq v4, v1, :cond_2

    :cond_1
    if-nez v0, :cond_3

    if-nez v2, :cond_3

    if-nez v4, :cond_3

    if-ne p1, v1, :cond_3

    :cond_2
    return v1

    :cond_3
    return v3
.end method


# virtual methods
.method public getByte(Ljava/nio/ByteBuffer;)[B
    .locals 5

    .line 124
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 126
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    sub-int/2addr v0, v1

    .line 128
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/igrs/medialib/H264Parser;->data:[B

    .line 129
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v0, 0x8

    .line 131
    new-array v1, v1, [B

    iput-object v1, p0, Lcom/igrs/medialib/H264Parser;->bytes:[B

    .line 132
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    invoke-static {v1, v2}, Lcom/igrs/common/Common;->LongToBytes(J)[B

    move-result-object v1

    iput-object v1, p0, Lcom/igrs/medialib/H264Parser;->bytes_time:[B

    .line 133
    iget-object v2, p0, Lcom/igrs/medialib/H264Parser;->bytes:[B

    array-length v3, v1

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 134
    iget-object v1, p0, Lcom/igrs/medialib/H264Parser;->data:[B

    iget-object v2, p0, Lcom/igrs/medialib/H264Parser;->bytes:[B

    const/16 v3, 0x8

    invoke-static {v1, v4, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 135
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 136
    iget-object p1, p0, Lcom/igrs/medialib/H264Parser;->bytes:[B

    return-object p1
.end method

.method synthetic lambda$new$0$com-igrs-medialib-H264Parser(Ljava/lang/Integer;)V
    .locals 2

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "H264Parser 1 t:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "H264Parser"

    invoke-static {v0, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$1$com-igrs-medialib-H264Parser(Ljava/lang/Integer;)V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/igrs/medialib/H264Parser;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method synthetic lambda$new$2$com-igrs-medialib-H264Parser(Ljava/lang/Integer;)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/igrs/medialib/H264Parser;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method synthetic lambda$new$3$com-igrs-medialib-H264Parser(Ljava/lang/Integer;)V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/igrs/medialib/H264Parser;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method synthetic lambda$new$4$com-igrs-medialib-H264Parser(Ljava/lang/Integer;)V
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/igrs/medialib/H264Parser;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public setExit()V
    .locals 1

    const/4 v0, 0x1

    .line 96
    iput-boolean v0, p0, Lcom/igrs/medialib/H264Parser;->isExit:Z

    .line 97
    iget-object v0, p0, Lcom/igrs/medialib/H264Parser;->byteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    const/4 v0, 0x0

    .line 98
    iput-object v0, p0, Lcom/igrs/medialib/H264Parser;->byteBuffer:Ljava/nio/ByteBuffer;

    .line 99
    iput-object v0, p0, Lcom/igrs/medialib/H264Parser;->data:[B

    .line 100
    iput-object v0, p0, Lcom/igrs/medialib/H264Parser;->bytes:[B

    .line 101
    iput-object v0, p0, Lcom/igrs/medialib/H264Parser;->bytes_time:[B

    return-void
.end method
