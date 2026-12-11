.class public Lio/netty/handler/codec/http/websocketx/WebSocket08FrameEncoder;
.super Lio/netty/handler/codec/MessageToMessageEncoder;
.source "WebSocket08FrameEncoder.java"

# interfaces
.implements Lio/netty/handler/codec/http/websocketx/WebSocketFrameEncoder;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/handler/codec/MessageToMessageEncoder<",
        "Lio/netty/handler/codec/http/websocketx/WebSocketFrame;",
        ">;",
        "Lio/netty/handler/codec/http/websocketx/WebSocketFrameEncoder;"
    }
.end annotation


# static fields
.field private static final GATHERING_WRITE_THRESHOLD:I = 0x400

.field private static final OPCODE_BINARY:B = 0x2t

.field private static final OPCODE_CLOSE:B = 0x8t

.field private static final OPCODE_CONT:B = 0x0t

.field private static final OPCODE_PING:B = 0x9t

.field private static final OPCODE_PONG:B = 0xat

.field private static final OPCODE_TEXT:B = 0x1t

.field private static final logger:Lio/netty/util/internal/logging/InternalLogger;


# instance fields
.field private final maskPayload:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 76
    const-class v0, Lio/netty/handler/codec/http/websocketx/WebSocket08FrameEncoder;

    invoke-static {v0}, Lio/netty/util/internal/logging/InternalLoggerFactory;->getInstance(Ljava/lang/Class;)Lio/netty/util/internal/logging/InternalLogger;

    move-result-object v0

    sput-object v0, Lio/netty/handler/codec/http/websocketx/WebSocket08FrameEncoder;->logger:Lio/netty/util/internal/logging/InternalLogger;

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 0

    .line 102
    invoke-direct {p0}, Lio/netty/handler/codec/MessageToMessageEncoder;-><init>()V

    .line 103
    iput-boolean p1, p0, Lio/netty/handler/codec/http/websocketx/WebSocket08FrameEncoder;->maskPayload:Z

    return-void
.end method


# virtual methods
.method protected encode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/http/websocketx/WebSocketFrame;Ljava/util/List;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/channel/ChannelHandlerContext;",
            "Lio/netty/handler/codec/http/websocketx/WebSocketFrame;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move-object/from16 v2, p3

    .line 108
    invoke-virtual/range {p2 .. p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->content()Lio/netty/buffer/ByteBuf;

    move-result-object v3

    .line 112
    instance-of v4, v0, Lio/netty/handler/codec/http/websocketx/TextWebSocketFrame;

    const/16 v5, 0xa

    const/16 v6, 0x9

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/16 v9, 0x8

    const/4 v10, 0x0

    if-eqz v4, :cond_0

    move v4, v8

    goto :goto_0

    .line 114
    :cond_0
    instance-of v4, v0, Lio/netty/handler/codec/http/websocketx/PingWebSocketFrame;

    if-eqz v4, :cond_1

    move v4, v6

    goto :goto_0

    .line 116
    :cond_1
    instance-of v4, v0, Lio/netty/handler/codec/http/websocketx/PongWebSocketFrame;

    if-eqz v4, :cond_2

    move v4, v5

    goto :goto_0

    .line 118
    :cond_2
    instance-of v4, v0, Lio/netty/handler/codec/http/websocketx/CloseWebSocketFrame;

    if-eqz v4, :cond_3

    move v4, v9

    goto :goto_0

    .line 120
    :cond_3
    instance-of v4, v0, Lio/netty/handler/codec/http/websocketx/BinaryWebSocketFrame;

    if-eqz v4, :cond_4

    move v4, v7

    goto :goto_0

    .line 122
    :cond_4
    instance-of v4, v0, Lio/netty/handler/codec/http/websocketx/ContinuationWebSocketFrame;

    if-eqz v4, :cond_19

    move v4, v10

    .line 128
    :goto_0
    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v11

    .line 130
    sget-object v12, Lio/netty/handler/codec/http/websocketx/WebSocket08FrameEncoder;->logger:Lio/netty/util/internal/logging/InternalLogger;

    invoke-interface {v12}, Lio/netty/util/internal/logging/InternalLogger;->isTraceEnabled()Z

    move-result v13

    if-eqz v13, :cond_5

    .line 131
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v13

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string v15, "Encoding WebSocket Frame opCode={} length={}"

    invoke-interface {v12, v15, v13, v14}, Lio/netty/util/internal/logging/InternalLogger;->trace(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 135
    :cond_5
    invoke-virtual/range {p2 .. p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->isFinalFragment()Z

    move-result v12

    const/16 v13, 0x80

    if-eqz v12, :cond_6

    move v12, v13

    goto :goto_1

    :cond_6
    move v12, v10

    .line 138
    :goto_1
    invoke-virtual/range {p2 .. p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->rsv()I

    move-result v0

    rem-int/2addr v0, v9

    const/4 v14, 0x4

    shl-int/2addr v0, v14

    or-int/2addr v0, v12

    .line 139
    rem-int/lit16 v12, v4, 0x80

    or-int/2addr v0, v12

    const/16 v12, 0x7d

    if-ne v4, v6, :cond_8

    if-gt v11, v12, :cond_7

    goto :goto_2

    .line 142
    :cond_7
    new-instance v0, Lio/netty/handler/codec/TooLongFrameException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "invalid payload for PING (payload length must be <= 125, was "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lio/netty/handler/codec/TooLongFrameException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 148
    :cond_8
    :goto_2
    :try_start_0
    iget-boolean v6, v1, Lio/netty/handler/codec/http/websocketx/WebSocket08FrameEncoder;->maskPayload:Z

    if-eqz v6, :cond_9

    move v15, v14

    goto :goto_3

    :cond_9
    move v15, v10

    :goto_3
    const/16 v4, 0xff

    if-gt v11, v12, :cond_b

    add-int/2addr v15, v7

    add-int/2addr v15, v11

    .line 151
    invoke-interface/range {p1 .. p1}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v5

    invoke-interface {v5, v15}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 152
    :try_start_1
    invoke-virtual {v5, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 153
    iget-boolean v0, v1, Lio/netty/handler/codec/http/websocketx/WebSocket08FrameEncoder;->maskPayload:Z

    if-eqz v0, :cond_a

    int-to-byte v0, v11

    or-int/2addr v0, v13

    goto :goto_4

    :cond_a
    int-to-byte v0, v11

    :goto_4
    int-to-byte v0, v0

    .line 154
    invoke-virtual {v5, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v0

    move-object v4, v5

    goto/16 :goto_b

    :cond_b
    const v12, 0xffff

    if-gt v11, v12, :cond_f

    add-int/2addr v15, v14

    if-nez v6, :cond_c

    const/16 v5, 0x400

    if-gt v11, v5, :cond_d

    :cond_c
    add-int/2addr v15, v11

    .line 160
    :cond_d
    :try_start_2
    invoke-interface/range {p1 .. p1}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v5

    invoke-interface {v5, v15}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 161
    :try_start_3
    invoke-virtual {v5, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 162
    iget-boolean v0, v1, Lio/netty/handler/codec/http/websocketx/WebSocket08FrameEncoder;->maskPayload:Z

    if-eqz v0, :cond_e

    const/16 v0, 0xfe

    goto :goto_5

    :cond_e
    const/16 v0, 0x7e

    :goto_5
    invoke-virtual {v5, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    ushr-int/lit8 v0, v11, 0x8

    and-int/2addr v0, v4

    .line 163
    invoke-virtual {v5, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    and-int/lit16 v0, v11, 0xff

    .line 164
    invoke-virtual {v5, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_7

    :cond_f
    add-int/2addr v15, v5

    if-eqz v6, :cond_10

    add-int/2addr v15, v11

    .line 170
    :cond_10
    :try_start_4
    invoke-interface/range {p1 .. p1}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object v5

    invoke-interface {v5, v15}, Lio/netty/buffer/ByteBufAllocator;->buffer(I)Lio/netty/buffer/ByteBuf;

    move-result-object v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 171
    :try_start_5
    invoke-virtual {v5, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    .line 172
    iget-boolean v0, v1, Lio/netty/handler/codec/http/websocketx/WebSocket08FrameEncoder;->maskPayload:Z

    if-eqz v0, :cond_11

    move v0, v4

    goto :goto_6

    :cond_11
    const/16 v0, 0x7f

    :goto_6
    invoke-virtual {v5, v0}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    int-to-long v11, v11

    .line 173
    invoke-virtual {v5, v11, v12}, Lio/netty/buffer/ByteBuf;->writeLong(J)Lio/netty/buffer/ByteBuf;

    .line 177
    :goto_7
    iget-boolean v0, v1, Lio/netty/handler/codec/http/websocketx/WebSocket08FrameEncoder;->maskPayload:Z

    if-eqz v0, :cond_16

    .line 178
    invoke-static {}, Lio/netty/util/internal/PlatformDependent;->threadLocalRandom()Ljava/util/Random;

    move-result-object v0

    const v6, 0x7fffffff

    invoke-virtual {v0, v6}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 179
    invoke-static {v14}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    .line 180
    invoke-virtual {v5, v0}, Lio/netty/buffer/ByteBuf;->writeBytes([B)Lio/netty/buffer/ByteBuf;

    .line 182
    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->isReadable()Z

    move-result v6

    if-eqz v6, :cond_15

    .line 184
    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->order()Ljava/nio/ByteOrder;

    move-result-object v6

    .line 185
    invoke-virtual {v5}, Lio/netty/buffer/ByteBuf;->order()Ljava/nio/ByteOrder;

    move-result-object v11

    .line 187
    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->readerIndex()I

    move-result v12

    .line 188
    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->writerIndex()I

    move-result v13

    if-ne v6, v11, :cond_14

    .line 194
    aget-byte v11, v0, v10

    and-int/2addr v11, v4

    int-to-long v10, v11

    const/16 v16, 0x18

    shl-long v10, v10, v16

    aget-byte v8, v0, v8

    and-int/2addr v8, v4

    shl-int/lit8 v8, v8, 0x10

    int-to-long v14, v8

    or-long/2addr v10, v14

    aget-byte v7, v0, v7

    and-int/2addr v7, v4

    shl-int/2addr v7, v9

    int-to-long v7, v7

    or-long/2addr v7, v10

    const/4 v9, 0x3

    aget-byte v10, v0, v9

    and-int/2addr v4, v10

    int-to-long v9, v4

    or-long/2addr v7, v9

    const/16 v4, 0x20

    shl-long v9, v7, v4

    or-long/2addr v7, v9

    .line 202
    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne v6, v4, :cond_12

    .line 203
    invoke-static {v7, v8}, Ljava/lang/Long;->reverseBytes(J)J

    move-result-wide v7

    :cond_12
    add-int/lit8 v4, v13, -0x7

    :goto_8
    if-ge v12, v4, :cond_13

    .line 207
    invoke-virtual {v3, v12}, Lio/netty/buffer/ByteBuf;->getLong(I)J

    move-result-wide v9

    xor-long/2addr v9, v7

    invoke-virtual {v5, v9, v10}, Lio/netty/buffer/ByteBuf;->writeLong(J)Lio/netty/buffer/ByteBuf;

    add-int/lit8 v12, v12, 0x8

    goto :goto_8

    :cond_13
    add-int/lit8 v4, v13, -0x3

    if-ge v12, v4, :cond_14

    .line 211
    invoke-virtual {v3, v12}, Lio/netty/buffer/ByteBuf;->getInt(I)I

    move-result v4

    long-to-int v6, v7

    xor-int/2addr v4, v6

    invoke-virtual {v5, v4}, Lio/netty/buffer/ByteBuf;->writeInt(I)Lio/netty/buffer/ByteBuf;

    add-int/lit8 v12, v12, 0x4

    :cond_14
    const/4 v10, 0x0

    :goto_9
    if-ge v12, v13, :cond_15

    .line 217
    invoke-virtual {v3, v12}, Lio/netty/buffer/ByteBuf;->getByte(I)B

    move-result v4

    add-int/lit8 v6, v10, 0x1

    const/4 v7, 0x3

    and-int/lit8 v8, v10, 0x3

    .line 218
    aget-byte v8, v0, v8

    xor-int/2addr v4, v8

    invoke-virtual {v5, v4}, Lio/netty/buffer/ByteBuf;->writeByte(I)Lio/netty/buffer/ByteBuf;

    add-int/lit8 v12, v12, 0x1

    move v10, v6

    goto :goto_9

    .line 221
    :cond_15
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 223
    :cond_16
    invoke-virtual {v5}, Lio/netty/buffer/ByteBuf;->writableBytes()I

    move-result v0

    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v4

    if-lt v0, v4, :cond_17

    .line 225
    invoke-virtual {v5, v3}, Lio/netty/buffer/ByteBuf;->writeBytes(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    .line 226
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 228
    :cond_17
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->retain()Lio/netty/buffer/ByteBuf;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :goto_a
    return-void

    :catchall_1
    move-exception v0

    const/4 v4, 0x0

    :goto_b
    if-eqz v4, :cond_18

    .line 235
    invoke-virtual {v4}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 237
    :cond_18
    throw v0

    .line 125
    :cond_19
    new-instance v2, Ljava/lang/UnsupportedOperationException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Cannot encode frame of type: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method protected bridge synthetic encode(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    check-cast p2, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    invoke-virtual {p0, p1, p2, p3}, Lio/netty/handler/codec/http/websocketx/WebSocket08FrameEncoder;->encode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/http/websocketx/WebSocketFrame;Ljava/util/List;)V

    return-void
.end method
